/**
 * Inactive User Cleanup
 *
 * Every learner account records when it last used the app (users.last_active_at).
 * Once a day, accounts that have not been used for INACTIVE_USER_DELETE_MONTHS
 * (default 6) are deleted together with all their data (progress, quiz results,
 * stars, access) via UserModel.deleteUser.
 */
const { pool } = require('../config/db');
const config = require('../config/env');
const logger = require('../utils/logger');
const UserModel = require('../models/userModel');

const INACTIVE_MONTHS = parseInt(process.env.INACTIVE_USER_DELETE_MONTHS, 10) || 6;
const CLEANUP_INTERVAL_MS = 24 * 60 * 60 * 1000; // once a day
const TOUCH_THROTTLE_MS = 60 * 60 * 1000; // write last_active_at at most hourly per user
const BATCH_SIZE = 500;

const isPostgres = config.db.client === 'postgres' || config.db.client === 'postgresql';

// userId -> time we last wrote last_active_at (keeps DB writes low)
const lastTouched = new Map();
let columnReady = false;

/**
 * Add users.last_active_at if it is missing. Existing users start "active now",
 * so everyone gets the full grace period from the day this feature goes live.
 */
async function ensureColumn() {
  if (columnReady) return;
  try {
    if (isPostgres) {
      await pool.query('ALTER TABLE users ADD COLUMN IF NOT EXISTS last_active_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP');
    } else {
      await pool.query('ALTER TABLE users ADD COLUMN last_active_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP');
    }
  } catch (e) {
    // MySQL has no "ADD COLUMN IF NOT EXISTS": ignore "duplicate column".
    if (!/duplicate column/i.test(e.message || '') && e.code !== 'ER_DUP_FIELDNAME') throw e;
  }
  columnReady = true;
}

/** Record that a user is using the app. Fire-and-forget; never throws. */
function markActive(userId) {
  if (!columnReady || !userId || userId === 'child') return;
  const id = String(userId);
  const now = Date.now();
  const prev = lastTouched.get(id);
  if (prev && now - prev < TOUCH_THROTTLE_MS) return;
  lastTouched.set(id, now);

  pool
    .query('UPDATE users SET last_active_at = CURRENT_TIMESTAMP WHERE id = ?', [id])
    .catch((e) => {
      lastTouched.delete(id);
      logger.warn(`Could not update last_active_at for ${id}: ${e.message}`);
    });
}

/** Delete every account that has been inactive for INACTIVE_MONTHS or more. */
async function deleteInactiveUsers() {
  await ensureColumn();
  // Rows that never got a timestamp start their grace period now.
  await pool.query('UPDATE users SET last_active_at = CURRENT_TIMESTAMP WHERE last_active_at IS NULL');

  const cutoff = new Date();
  cutoff.setMonth(cutoff.getMonth() - INACTIVE_MONTHS);

  let deleted = 0;
  for (;;) {
    const [rows] = await pool.query(
      'SELECT id FROM users WHERE last_active_at IS NOT NULL AND last_active_at < ? LIMIT ?',
      [cutoff, BATCH_SIZE]
    );
    if (!rows.length) break;

    for (const { id } of rows) {
      try {
        if (await UserModel.deleteUser(id)) deleted++;
        lastTouched.delete(String(id));
      } catch (e) {
        logger.error(`Inactive cleanup: failed to delete user ${id}: ${e.message}`);
        return deleted; // stop this run; retry tomorrow instead of looping on the same row
      }
    }
    if (rows.length < BATCH_SIZE) break;
  }

  if (deleted > 0) {
    logger.info(`🧹 Deleted ${deleted} account(s) inactive for ${INACTIVE_MONTHS}+ months`);
  }
  return deleted;
}

/** Prepare the column, run a cleanup now, then once a day. */
function startInactiveUserCleanup() {
  const run = () =>
    deleteInactiveUsers().catch((e) => logger.error(`Inactive user cleanup failed: ${e.message}`));

  run();
  const timer = setInterval(run, CLEANUP_INTERVAL_MS);
  if (timer.unref) timer.unref();
  return timer;
}

module.exports = {
  INACTIVE_MONTHS,
  ensureColumn,
  markActive,
  deleteInactiveUsers,
  startInactiveUserCleanup,
};

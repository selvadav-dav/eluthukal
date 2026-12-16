/**
 * Marks a learner as active whenever the app talks to the API for them:
 * a user Bearer token, or a /progress/:userId or /users/profile/:id request.
 * Used by the 6-month inactive-account cleanup (services/inactiveUserService).
 */
const jwt = require('jsonwebtoken');
const config = require('../config/env');
const { markActive } = require('../services/inactiveUserService');

const USER_ID_PATHS = [/^\/progress\/([^/]+)/, /^\/users\/profile\/([^/]+)/];

function trackUserActivity(req, res, next) {
  try {
    let userId = null;

    const auth = req.headers.authorization;
    if (auth && auth.startsWith('Bearer ')) {
      try {
        const decoded = jwt.verify(auth.slice(7), config.jwt.secret);
        if (decoded && decoded.role === 'user') userId = decoded.id;
      } catch (_) {
        // invalid/expired token: the route's own auth will reject it
      }
    }

    if (!userId) {
      for (const re of USER_ID_PATHS) {
        const m = req.path.match(re);
        if (m) {
          userId = decodeURIComponent(m[1]);
          break;
        }
      }
    }

    if (userId) markActive(userId);
  } catch (_) {
    // activity tracking must never break a request
  }
  next();
}

module.exports = { trackUserActivity };

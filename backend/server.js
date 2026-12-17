/**
 * =====================================================================
 * AGARAM - Tamil Children's Educational Platform Backend API
 * Node.js + Express.js + MySQL REST API
 * =====================================================================
 */
const path = require('path');
const express = require('express');
const helmet = require('helmet');
const morgan = require('morgan');
const cors = require('cors');

const config = require('./src/config/env');
const corsOptions = require('./src/config/cors');
const { testConnection } = require('./src/config/db');
const apiV1Router = require('./src/routes');
const { notFoundHandler, globalErrorHandler } = require('./src/middleware/errorMiddleware');
const { successResponse } = require('./src/utils/apiResponse');
const logger = require('./src/utils/logger');
const UserAuthController = require('./src/controllers/userAuthController');
const { trackUserActivity } = require('./src/middleware/activityMiddleware');
const { startInactiveUserCleanup } = require('./src/services/inactiveUserService');

const app = express();

// Security Headers
app.use(helmet({
  crossOriginResourcePolicy: { policy: 'cross-origin' }, // Allows mobile apps & web admin to load uploaded media
}));

// CORS Configuration
app.use(cors(corsOptions));

// HTTP Request Logger
if (config.env !== 'test') {
  app.use(morgan('dev'));
}

// Body Parsers
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true, limit: '10mb' }));

// Static Media Serving for Uploaded Images, Audio, and Video files, plus default assets
app.use('/uploads', express.static(path.join(__dirname, 'uploads')));
app.use('/assets', express.static(path.join(__dirname, '../frontend/assets')));
app.use('/assets', express.static(path.join(__dirname, '../assets')));

// ---------------------------------------------------------------------
// Health Check Endpoint
// ---------------------------------------------------------------------
app.get('/api/health', (req, res) => {
  return successResponse(res, 'AGARAM API is healthy', {
    service: 'agaram-backend',
    version: '1.0.0',
    uptime: `${Math.floor(process.uptime())}s`,
    timestamp: new Date().toISOString(),
  });
});

// Root friendly welcome endpoint
app.get('/', (req, res) => {
  return successResponse(res, 'Welcome to AGARAM Tamil Educational Platform API', {
    healthCheck: '/api/health',
    apiDocs: '/api/v1',
  });
});

// ---------------------------------------------------------------------
// Public legal pages (Google Play: privacy policy, terms, account deletion)
// Page text lives in src/legal/*.html, generated from the app's
// frontend/lib/data/terms_content.dart so the web and app always match.
// ---------------------------------------------------------------------
const fs = require('fs');

const SUPPORT_EMAIL = 'macvelsoftwaresolution@gmail.com';
const readLegal = (name) => fs.readFileSync(path.join(__dirname, 'src', 'legal', name), 'utf8');
const PRIVACY_HTML = readLegal('privacy-policy.html');
const TERMS_HTML = readLegal('terms.html');

const legalPage = (title, body) => `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${title} - DEVI TAMIL APP</title>
  <style>
    body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans Tamil", sans-serif; line-height: 1.6; max-width: 820px; margin: 40px auto; padding: 0 20px; color: #2B2D42; background: #FBF8F3; }
    h1 { color: #FF9F1C; text-align: center; font-size: 1.5em; }
    h2 { color: #2EC4B6; margin-top: 28px; }
    h3 { margin: 18px 0 4px; font-size: 1.02em; }
    p { margin: 6px 0; text-align: justify; }
    .meta { text-align: center; color: #555; }
    .ta { background: #FFF7EA; border-radius: 12px; padding: 4px 18px 12px; margin: 18px 0; }
    .card { background: white; padding: 30px; border-radius: 16px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
    label { display: block; font-weight: 600; margin-top: 14px; }
    input { width: 100%; box-sizing: border-box; padding: 10px 12px; margin-top: 6px; border: 1px solid #ccc; border-radius: 10px; font-size: 16px; }
    button { margin-top: 20px; padding: 12px 22px; background: #E53E3E; color: white; border: 0; border-radius: 10px; font-size: 16px; font-weight: 700; cursor: pointer; }
    .ok { background: #E6FFFA; border: 1px solid #2EC4B6; padding: 14px; border-radius: 10px; }
    .err { background: #FFEBEB; border: 1px solid #E53E3E; padding: 14px; border-radius: 10px; }
  </style>
</head>
<body>
  <div class="card">
${body}
  </div>
</body>
</html>`;

// Privacy Policy Endpoint for Google OAuth & Play Store
app.get('/privacy-policy', (req, res) => {
  res.send(legalPage('Privacy Policy', PRIVACY_HTML));
});

// Terms of Service Endpoint
app.get('/terms', (req, res) => {
  res.send(legalPage('Terms & Conditions', TERMS_HTML));
});

// Account deletion page (Google Play requires a web link; Privacy Policy clause 8.3)
const deleteAccountForm = (message = '') => legalPage('Delete Account', `
    <h1>Delete your DEVI TAMIL APP account</h1>
    <p class="meta">Devi Tamil app by Macvel Software Solutions Pvt Ltd</p>
    <p>Sign in with the email and password of the account you want to delete. This permanently removes the profile, learning progress, quiz results and stars from our servers. <strong>This cannot be undone.</strong></p>
    <p>For a child's account, this must be done by the parent or guardian who created it.</p>
    ${message}
    <form method="POST" action="/delete-account">
      <label for="email">Email</label>
      <input id="email" name="email" type="email" autocomplete="email" required>
      <label for="password">Password</label>
      <input id="password" name="password" type="password" autocomplete="current-password" required>
      <button type="submit">Permanently delete my account</button>
    </form>
    <h2>What is deleted and what we keep</h2>
    <p><strong>Deleted immediately:</strong> your profile (name, email, phone number, age), learning progress, quiz results, stars and content-access records.</p>
    <p><strong>Kept only where the law requires:</strong> limited records such as transaction records for tax and accounting, and security logs, for the period the law requires (Privacy Policy clause 8.4). Copies in our backups are overwritten within thirty (30) days.</p>
    <h2>Signed in with Google, or can't sign in?</h2>
    <p>Email <a href="mailto:${SUPPORT_EMAIL}">${SUPPORT_EMAIL}</a> from your registered email address with the subject "Account Deletion Request". We will complete the deletion within thirty (30) days of a verified request and confirm it to you in writing.</p>
    <p>You can also delete your account inside the app: Home → My Profile (என் சுயவிவரம்) → Delete account.</p>
    <p><a href="/privacy-policy">Privacy Policy</a> · <a href="/terms">Terms &amp; Conditions</a></p>
`);

app.get('/delete-account', (req, res) => {
  res.send(deleteAccountForm());
});

app.post('/delete-account', async (req, res, next) => {
  try {
    const result = await UserAuthController.deleteByCredentials(req.body.email, req.body.password);
    if (!result.ok) {
      return res.status(result.status).send(
        deleteAccountForm(`<p class="err">${result.message} Please try again.</p>`)
      );
    }
    return res.send(legalPage('Account Deleted', `
    <h1>Account deleted</h1>
    <p class="ok">Your DEVI TAMIL APP account and all of its data have been permanently deleted.</p>
    `));
  } catch (error) {
    next(error);
  }
});
// ---------------------------------------------------------------------
// API Routes (Version 1: /api/v1)
// ---------------------------------------------------------------------
app.use(config.apiPrefix, trackUserActivity, apiV1Router);

// ---------------------------------------------------------------------
// Error Handling
// ---------------------------------------------------------------------
app.use(notFoundHandler);
app.use(globalErrorHandler);

// ---------------------------------------------------------------------
// Server Initialization
// ---------------------------------------------------------------------
const PORT = config.port;

async function startServer() {
  // Test MySQL connection
  await testConnection();

  const server = app.listen(PORT, () => {
    logger.info(`====================================================`);
    logger.info(`🌟 AGARAM Backend Server running on port ${PORT}`);
    logger.info(`🌐 Environment: ${config.env}`);
    logger.info(`🩺 Health check: http://localhost:${PORT}/api/health`);
    logger.info(`📚 API Base: http://localhost:${PORT}${config.apiPrefix}`);
    logger.info(`====================================================`);
  });

  // Graceful Shutdown
  const shutdown = () => {
    logger.info('🛑 Shutting down AGARAM server gracefully...');
    server.close(() => {
      logger.info('💤 Server closed.');
      process.exit(0);
    });
  };

  process.on('SIGTERM', shutdown);
  process.on('SIGINT', shutdown);

  return server;
}

if (require.main === module) {
  startServer();
}

module.exports = { app, startServer };

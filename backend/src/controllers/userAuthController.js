/**
 * Child User Profile & Session Controller
 */
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const { markActive } = require('../services/inactiveUserService');
let OAuth2Client;
try {
  ({ OAuth2Client } = require('google-auth-library'));
} catch (e) {
  OAuth2Client = null;
}
const UserModel = require('../models/userModel');
const config = require('../config/env');
const { successResponse, errorResponse } = require('../utils/apiResponse');

// Comma-separated list of accepted OAuth client IDs (the Web client ID that the
// Flutter app passes as serverClientId; add more if other platforms need it).
const GOOGLE_CLIENT_IDS = (process.env.GOOGLE_CLIENT_ID || '')
  .split(',')
  .map((id) => id.trim())
  .filter(Boolean);
const googleClient = OAuth2Client ? new OAuth2Client() : null;

class UserAuthController {
  /**
   * Register a new user with Name, Email, Phone, Password
   */
  static async register(req, res, next) {
    try {
      const { name, childName, email, phone, phoneNumber, password, age, avatarAsset } = req.body;
      const fullName = (name || childName || '').trim();
      const userPhone = (phone || phoneNumber || '').trim();

      if (!fullName) {
        return errorResponse(res, 'உங்கள் பெயரை உள்ளிடவும் (Name is required)', null, 400);
      }

      if (!email || !email.includes('@')) {
        return errorResponse(res, 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும் (Valid email is required)', null, 400);
      }

      if (!password || password.length < 6) {
        return errorResponse(res, 'கடவுச்சொல் குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும் (Password must be at least 6 characters)', null, 400);
      }

      // Check if email already registered
      const existingUser = await UserModel.findByEmail(email);
      if (existingUser) {
        return errorResponse(res, 'இந்த மின்னஞ்சல் ஏற்கனவே பதிவு செய்யப்பட்டுள்ளது. (Email already registered)', null, 409);
      }

      // Hash password
      const salt = await bcrypt.genSalt(10);
      const passwordHash = await bcrypt.hash(password, salt);

      // Unique user ID
      const userId = `user_${Date.now()}_${Math.random().toString(36).substring(2, 7)}`;

      const user = await UserModel.create({
        id: userId,
        name: fullName,
        email: email.trim().toLowerCase(),
        phone: userPhone || null,
        passwordHash,
        age: age || 5,
        avatarAsset: avatarAsset || 'assets/images/welcome.png',
      });

      // Generate JWT
      markActive(user.id);
      const token = jwt.sign(
        {
          id: user.id,
          email: user.email,
          name: user.child_name,
          role: 'user',
        },
        config.jwt.secret,
        { expiresIn: config.jwt.expiresIn || '30d' }
      );

      return successResponse(
        res,
        'பதிவு வெற்றிகரமாக முடிந்தது! (Registration successful)',
        {
          token,
          user: {
            id: user.id,
            name: user.child_name,
            child_name: user.child_name,
            email: user.email,
            phone: user.phone || userPhone || null,
            age: user.age,
            avatarAsset: user.avatar_asset,
            avatar_asset: user.avatar_asset,
            totalStars: user.total_stars,
            total_stars: user.total_stars,
            createdAt: user.created_at,
          },
        },
        201
      );
    } catch (error) {
      next(error);
    }
  }

  /**
   * Google Sign-In / Registration
   */
  static async googleLogin(req, res, next) {
    try {
      const { idToken, name, photoUrl } = req.body;

      if (!googleClient || GOOGLE_CLIENT_IDS.length === 0) {
        console.error('Google login is not configured: install google-auth-library and set GOOGLE_CLIENT_ID');
        return errorResponse(res, 'Google உள்நுழைவு தற்போது கிடைக்கவில்லை. (Google Sign-In is not configured)', null, 503);
      }

      if (!idToken) {
        return errorResponse(res, 'Google token கிடைக்கவில்லை. (Google idToken is required)', null, 400);
      }

      // 1. Verify the idToken with Google. The email comes only from the verified
      //    token, never from the request body.
      let payload;
      try {
        const ticket = await googleClient.verifyIdToken({ idToken, audience: GOOGLE_CLIENT_IDS });
        payload = ticket.getPayload();
      } catch (tokenErr) {
        console.warn('Google idToken verification failed:', tokenErr.message);
        return errorResponse(res, 'Google உள்நுழைவு சரிபார்ப்பு தோல்வி. (Invalid Google token)', null, 401);
      }

      if (!payload || !payload.email || payload.email_verified === false) {
        return errorResponse(res, 'Google கணக்கிலிருந்து மின்னஞ்சல் கிடைக்கவில்லை. (Google email not verified)', null, 401);
      }

      const userEmail = payload.email.trim().toLowerCase();
      const userName = (payload.name || name || '').trim();
      const userAvatar = payload.picture || photoUrl || 'assets/images/welcome.png';

      // 2. Check if user already exists
      let user = await UserModel.findByEmail(userEmail);
      if (!user) {
        const userId = `user_${Date.now()}_${Math.random().toString(36).substring(2, 7)}`;
        user = await UserModel.create({
          id: userId,
          name: userName || 'குழந்தை',
          email: userEmail,
          passwordHash: null,
          age: 5,
          avatarAsset: userAvatar,
        });
      }

      // 3. Generate JWT
      markActive(user.id);
      const token = jwt.sign(
        {
          id: user.id,
          email: user.email,
          name: user.child_name,
          role: 'user',
        },
        config.jwt.secret,
        { expiresIn: config.jwt.expiresIn || '30d' }
      );

      return successResponse(
        res,
        'Google மூலம் வெற்றிகரமாக உள்நுழைந்துவிட்டது! (Google Sign-In successful)',
        {
          token,
          user: {
            id: user.id,
            name: user.child_name,
            child_name: user.child_name,
            email: user.email,
            age: user.age,
            avatarAsset: user.avatar_asset,
            avatar_asset: user.avatar_asset,
            totalStars: user.total_stars,
            total_stars: user.total_stars,
            createdAt: user.created_at,
          },
        }
      );
    } catch (error) {
      next(error);
    }
  }

  /**
   * Login with Email and Password
   */
  static async login(req, res, next) {
    try {
      const { email, username, identifier, password } = req.body;
      const credential = (email || username || identifier || req.body.name || '').trim();

      if (!credential || !password) {
        return errorResponse(res, 'மின்னஞ்சல் அல்லது பயனர் பெயர் மற்றும் கடவுச்சொல் தேவை (Username/Email and password are required)', null, 400);
      }

      const user = await UserModel.findByEmail(credential);
      if (!user || !user.is_active) {
        return errorResponse(res, 'மின்னஞ்சல் அல்லது கடவுச்சொல் தவறாக உள்ளது. (Invalid email or password)', null, 401);
      }

      if (!user.password_hash) {
        return errorResponse(res, 'மின்னஞ்சல் அல்லது கடவுச்சொல் தவறாக உள்ளது. (Invalid credentials)', null, 401);
      }

      const isMatch = await bcrypt.compare(password, user.password_hash);
      if (!isMatch) {
        return errorResponse(res, 'மின்னஞ்சல் அல்லது கடவுச்சொல் தவறாக உள்ளது. (Invalid email or password)', null, 401);
      }

      // Generate JWT
      markActive(user.id);
      const token = jwt.sign(
        {
          id: user.id,
          email: user.email,
          name: user.child_name,
          role: 'user',
        },
        config.jwt.secret,
        { expiresIn: config.jwt.expiresIn || '30d' }
      );

      return successResponse(res, 'உள்நுழைவு வெற்றிகரமாக முடிந்தது! (Login successful)', {
        token,
        user: {
          id: user.id,
          name: user.child_name,
          child_name: user.child_name,
          email: user.email,
          age: user.age,
          avatarAsset: user.avatar_asset,
          avatar_asset: user.avatar_asset,
          totalStars: user.total_stars,
          total_stars: user.total_stars,
          createdAt: user.created_at,
        },
      });
    } catch (error) {
      next(error);
    }
  }

  /**
   * Get Current Authenticated User Profile
   */
  static async me(req, res, next) {
    try {
      const user = await UserModel.findById(req.user.id);
      if (!user) {
        return errorResponse(res, 'பயனர் விவரம் கிடைக்கவில்லை (User not found)', null, 404);
      }

      return successResponse(res, 'Profile fetched successfully', {
        id: user.id,
        name: user.child_name,
        child_name: user.child_name,
        email: user.email,
        age: user.age,
        avatarAsset: user.avatar_asset,
        avatar_asset: user.avatar_asset,
        totalStars: user.total_stars,
        total_stars: user.total_stars,
        createdAt: user.created_at,
      });
    } catch (error) {
      next(error);
    }
  }

  /**
   * Delete the signed-in user's account and all of their data.
   * Required by Google Play (in-app account deletion).
   */
  static async deleteMe(req, res, next) {
    try {
      const deleted = await UserModel.deleteUser(req.user.id);
      if (!deleted) {
        return errorResponse(res, 'பயனர் விவரம் கிடைக்கவில்லை (User not found)', null, 404);
      }
      return successResponse(res, 'கணக்கு நீக்கப்பட்டது (Account deleted)', null);
    } catch (error) {
      next(error);
    }
  }

  /**
   * Verify email + password and delete that account. Shared by the
   * API route and the public /delete-account web page.
   * Returns { ok: true } or { ok: false, status, message }.
   */
  static async deleteByCredentials(email, password) {
    const credential = (email || '').trim();
    if (!credential || !password) {
      return { ok: false, status: 400, message: 'Email and password are required.' };
    }
    const user = await UserModel.findByEmail(credential);
    if (!user || !user.password_hash || !(await bcrypt.compare(password, user.password_hash))) {
      return { ok: false, status: 401, message: 'Invalid email or password.' };
    }
    await UserModel.deleteUser(user.id);
    return { ok: true };
  }

  static async deleteWithCredentials(req, res, next) {
    try {
      const result = await UserAuthController.deleteByCredentials(req.body.email, req.body.password);
      if (!result.ok) return errorResponse(res, result.message, null, result.status);
      return successResponse(res, 'கணக்கு நீக்கப்பட்டது (Account deleted)', null);
    } catch (error) {
      next(error);
    }
  }

  /**
   * Legacy Register or Initialize Child Profile (Guest session support)
   */
  static async registerOrInit(req, res, next) {
    try {
      // If password and email are provided, delegate to real register
      if (req.body.password && req.body.email) {
        return UserAuthController.register(req, res, next);
      }

      const { id, childName, age, avatarAsset } = req.body;
      const userId = id || `child_${Date.now()}`;

      const user = await UserModel.createOrUpdate({
        id: userId,
        childName,
        age,
        avatarAsset,
      });

      return successResponse(res, 'Child profile saved successfully', user, 201);
    } catch (error) {
      next(error);
    }
  }

  /**
   * Fetch Profile by ID
   */
  static async getProfile(req, res, next) {
    try {
      const { id } = req.params;
      const user = await UserModel.findById(id);

      if (!user) {
        return errorResponse(res, 'Child profile not found', null, 404);
      }

      return successResponse(res, 'Profile fetched successfully', user);
    } catch (error) {
      next(error);
    }
  }

  /**
   * Update Child Profile
   */
  static async updateProfile(req, res, next) {
    try {
      const { id } = req.params;
      const { childName, age, avatarAsset, totalStars, stars } = req.body;

      const user = await UserModel.updateProfile(id, {
        childName,
        age,
        avatarAsset,
        totalStars,
        stars,
      });

      if (!user) {
        return errorResponse(res, 'Child profile not found', null, 404);
      }

      return successResponse(res, 'Profile updated successfully', user);
    } catch (error) {
      next(error);
    }
  }
}

module.exports = UserAuthController;

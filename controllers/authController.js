const bcrypt = require('bcrypt');
const { findByEmail, getUserRoles, getUserPermissions } = require('../models/authModel');

/**
 * GET /login — Tampilkan halaman login
 */
async function showLogin(req, res) {
  try {
    // Kalau sudah login, langsung redirect ke dashboard
    if (req.session && req.session.user) {
      return res.redirect('/dashboard');
    }
    return res.render('auth/login', { error: null });
  } catch (err) {
    console.error('showLogin error:', err);
    return res.status(500).send('Internal Server Error');
  }
}

/**
 * POST /login — Proses login
 */
async function processLogin(req, res) {
  const { email, password } = req.body;

  try {
    // 1. Validasi input
    if (!email || !password) {
      return res.render('auth/login', {
        error: 'Email dan password wajib diisi.',
      });
    }

    // 2. Cari user berdasarkan email
    const user = await findByEmail(email.trim());
    if (!user) {
      return res.render('auth/login', {
        error: 'Email atau password salah.',
      });
    }

    // 3. Verifikasi password dengan bcrypt
    const passwordMatch = await bcrypt.compare(password, user.password);
    if (!passwordMatch) {
      return res.render('auth/login', {
        error: 'Email atau password salah.',
      });
    }

    // 4. Ambil roles dan permissions
    const roles = await getUserRoles(user.id);
    const permissions = await getUserPermissions(user.id);

    // 5. Simpan data ke session (tanpa password)
    req.session.user = {
      id: user.id,
      name: user.name,
      email: user.email,
      roles,
      permissions,
    };

    // 6. Redirect ke dashboard
    return res.redirect('/dashboard');
  } catch (err) {
    console.error('processLogin error:', err);
    return res.render('auth/login', {
      error: 'Terjadi kesalahan pada server. Silakan coba lagi.',
    });
  }
}

/**
 * GET /logout — Hapus session dan redirect ke login
 */
function logout(req, res) {
  req.session.destroy((err) => {
    if (err) {
      console.error('logout session destroy error:', err);
    }
    res.redirect('/login');
  });
}

module.exports = { showLogin, processLogin, logout };

const express = require('express');
const router = express.Router();
const { showLogin, processLogin, logout } = require('../controllers/authController');

// Redirect root ke login
router.get('/', (req, res) => res.redirect('/login'));

// Halaman login
router.get('/login', showLogin);

// Proses login
router.post('/login', processLogin);

// Logout
router.get('/logout', logout);

module.exports = router;

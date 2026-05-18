const express = require('express');
const router = express.Router();
const { isAuthenticated } = require('../middleware/authMiddleware');

// GET /dashboard — hanya bisa diakses jika sudah login
router.get('/dashboard', isAuthenticated, (req, res) => {
  return res.render('dashboard/index', {
    user: req.session.user,
  });
});

module.exports = router;

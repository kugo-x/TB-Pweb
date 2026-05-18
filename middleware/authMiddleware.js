/**
 * Middleware: cek apakah user sudah login via session
 */
function isAuthenticated(req, res, next) {
  if (req.session && req.session.user) {
    return next();
  }
  return res.redirect('/login');
}

/**
 * Middleware factory: cek apakah user punya role tertentu
 * @param {string} roleName
 */
function hasRole(roleName) {
  return function (req, res, next) {
    if (!req.session || !req.session.user) {
      return res.redirect('/login');
    }

    const roles = req.session.user.roles || [];
    const allowed = roles.some((r) => r.name === roleName);

    if (!allowed) {
      return res.status(403).render('errors/403', {
        user: req.session.user,
        message: `Anda tidak memiliki role: "${roleName}"`,
      });
    }

    return next();
  };
}

/**
 * Middleware factory: cek apakah user punya permission tertentu
 * @param {string} permissionName
 */
function hasPermission(permissionName) {
  return function (req, res, next) {
    if (!req.session || !req.session.user) {
      return res.redirect('/login');
    }

    const permissions = req.session.user.permissions || [];
    const allowed = permissions.some((p) => p.name === permissionName);

    if (!allowed) {
      return res.status(403).render('errors/403', {
        user: req.session.user,
        message: `Anda tidak memiliki izin: "${permissionName}"`,
      });
    }

    return next();
  };
}

module.exports = { isAuthenticated, hasRole, hasPermission };

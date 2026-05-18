const db = require('../config/db');

/**
 * Cari user berdasarkan email
 * @param {string} email
 * @returns {Promise<object|null>}
 */
function findByEmail(email) {
  return new Promise((resolve, reject) => {
    const sql = 'SELECT * FROM users WHERE email = ? LIMIT 1';
    db.query(sql, [email], (err, results) => {
      if (err) return reject(err);
      resolve(results.length > 0 ? results[0] : null);
    });
  });
}

/**
 * Ambil role milik user via model_has_roles
 * @param {number} userId
 * @returns {Promise<Array>}
 */
function getUserRoles(userId) {
  return new Promise((resolve, reject) => {
    const sql = `
      SELECT r.id, r.name
      FROM roles r
      INNER JOIN model_has_roles mhr
        ON r.id = mhr.role_id
      WHERE mhr.model_id = ?
        AND mhr.model_type = 'App\\\\Models\\\\User'
    `;
    db.query(sql, [userId], (err, results) => {
      if (err) return reject(err);
      resolve(results);
    });
  });
}

/**
 * Ambil semua permissions milik user via role
 * (model_has_roles → role_has_permissions → permissions)
 * @param {number} userId
 * @returns {Promise<Array>}
 */
function getUserPermissions(userId) {
  return new Promise((resolve, reject) => {
    const sql = `
      SELECT DISTINCT p.id, p.name
      FROM permissions p
      INNER JOIN role_has_permissions rhp
        ON p.id = rhp.permission_id
      INNER JOIN model_has_roles mhr
        ON rhp.role_id = mhr.role_id
      WHERE mhr.model_id = ?
        AND mhr.model_type = 'App\\\\Models\\\\User'
    `;
    db.query(sql, [userId], (err, results) => {
      if (err) return reject(err);
      resolve(results);
    });
  });
}

module.exports = { findByEmail, getUserRoles, getUserPermissions };

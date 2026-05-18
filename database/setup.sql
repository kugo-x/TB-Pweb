-- ============================================================
--  FTI ASET RUANGAN — Database Setup Script
--  Jalankan file ini secara berurutan di MySQL / phpMyAdmin
-- ============================================================


-- ────────────────────────────────────────────────────────────
-- 1. BUAT & PILIH DATABASE
-- ────────────────────────────────────────────────────────────

CREATE DATABASE IF NOT EXISTS fti_aset
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE fti_aset;


-- ────────────────────────────────────────────────────────────
-- 2. TABEL USERS
-- ────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS users (
  id          INT          NOT NULL AUTO_INCREMENT,
  name        VARCHAR(255) NOT NULL,
  email       VARCHAR(255) NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  created_at  DATETIME     DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ────────────────────────────────────────────────────────────
-- 3. TABEL ROLES
-- ────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS roles (
  id          BIGINT       NOT NULL AUTO_INCREMENT,
  name        VARCHAR(125) NOT NULL,
  guard_name  VARCHAR(125) NOT NULL DEFAULT 'web',
  created_at  DATETIME     DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY roles_name_guard_name_unique (name, guard_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ────────────────────────────────────────────────────────────
-- 4. TABEL PERMISSIONS
-- ────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS permissions (
  id          BIGINT       NOT NULL AUTO_INCREMENT,
  name        VARCHAR(125) NOT NULL,
  guard_name  VARCHAR(125) NOT NULL DEFAULT 'web',
  created_at  DATETIME     DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY permissions_name_guard_name_unique (name, guard_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ────────────────────────────────────────────────────────────
-- 5. TABEL MODEL_HAS_ROLES  (relasi user → role)
-- ────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS model_has_roles (
  role_id     BIGINT       NOT NULL,
  model_type  VARCHAR(255) NOT NULL,
  model_id    INT          NOT NULL,
  PRIMARY KEY (role_id, model_id, model_type),
  CONSTRAINT fk_mhr_role
    FOREIGN KEY (role_id) REFERENCES roles(id)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ────────────────────────────────────────────────────────────
-- 6. TABEL ROLE_HAS_PERMISSIONS  (relasi role → permission)
-- ────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS role_has_permissions (
  permission_id  BIGINT NOT NULL,
  role_id        BIGINT NOT NULL,
  PRIMARY KEY (permission_id, role_id),
  CONSTRAINT fk_rhp_permission
    FOREIGN KEY (permission_id) REFERENCES permissions(id)
    ON DELETE CASCADE,
  CONSTRAINT fk_rhp_role
    FOREIGN KEY (role_id) REFERENCES roles(id)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ────────────────────────────────────────────────────────────
-- 7. TABEL MODEL_HAS_PERMISSIONS  (relasi user → permission langsung)
-- ────────────────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS model_has_permissions (
  permission_id  BIGINT       NOT NULL,
  model_type     VARCHAR(255) NOT NULL,
  model_id       INT          NOT NULL,
  PRIMARY KEY (permission_id, model_id, model_type),
  CONSTRAINT fk_mhp_permission
    FOREIGN KEY (permission_id) REFERENCES permissions(id)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 8. DATA AWAL (SEEDING) — Single Admin
-- ============================================================


-- ── 8a. User Admin ──────────────────────────────────────────
-- Password: password  (bcrypt cost 10)

INSERT INTO users (id, name, email, password, created_at, updated_at) VALUES
(1, 'Admin FTI', 'admin@fti.com', '$2b$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NOW(), NOW());


-- ── 8b. Role Admin ──────────────────────────────────────────

INSERT INTO roles (id, name, guard_name, created_at, updated_at) VALUES
(1, 'admin', 'web', NOW(), NOW());


-- ── 8c. Permissions ─────────────────────────────────────────

INSERT INTO permissions (id, name, guard_name, created_at, updated_at) VALUES
-- Gedung
(1,  'gedung.view',   'web', NOW(), NOW()),
(2,  'gedung.create', 'web', NOW(), NOW()),
(3,  'gedung.edit',   'web', NOW(), NOW()),
(4,  'gedung.delete', 'web', NOW(), NOW()),
-- Ruangan
(5,  'ruangan.view',   'web', NOW(), NOW()),
(6,  'ruangan.create', 'web', NOW(), NOW()),
(7,  'ruangan.edit',   'web', NOW(), NOW()),
(8,  'ruangan.delete', 'web', NOW(), NOW()),
-- Aset
(9,  'aset.view',   'web', NOW(), NOW()),
(10, 'aset.create', 'web', NOW(), NOW()),
(11, 'aset.edit',   'web', NOW(), NOW()),
(12, 'aset.delete', 'web', NOW(), NOW()),
-- User Management
(13, 'user.view',   'web', NOW(), NOW()),
(14, 'user.create', 'web', NOW(), NOW()),
(15, 'user.edit',   'web', NOW(), NOW()),
(16, 'user.delete', 'web', NOW(), NOW());


-- ── 8d. Assign Semua Permissions ke Role Admin ──────────────

INSERT INTO role_has_permissions (permission_id, role_id) VALUES
(1, 1),(2, 1),(3, 1),(4, 1),
(5, 1),(6, 1),(7, 1),(8, 1),
(9, 1),(10,1),(11,1),(12,1),
(13,1),(14,1),(15,1),(16,1);


-- ── 8e. Assign Role Admin ke User Admin ─────────────────────

INSERT INTO model_has_roles (role_id, model_type, model_id) VALUES
(1, 'App\\Models\\User', 1);   -- admin@fti.com → role: admin


-- ============================================================
-- 9. VERIFIKASI
-- ============================================================

-- Cek user
-- SELECT id, name, email FROM users;

-- Cek role user
-- SELECT u.name AS user, r.name AS role
-- FROM users u
-- JOIN model_has_roles mhr ON u.id = mhr.model_id AND mhr.model_type = 'App\\Models\\User'
-- JOIN roles r ON mhr.role_id = r.id;

-- Cek permissions user (via role)
-- SELECT u.name AS user, p.name AS permission
-- FROM users u
-- JOIN model_has_roles mhr ON u.id = mhr.model_id AND mhr.model_type = 'App\\Models\\User'
-- JOIN role_has_permissions rhp ON mhr.role_id = rhp.role_id
-- JOIN permissions p ON rhp.permission_id = p.id
-- ORDER BY p.name;

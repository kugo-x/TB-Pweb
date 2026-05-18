const express = require('express');
const session = require('express-session');
const path = require('path');

const authRoutes = require('./routes/authRoutes');
const dashboardRoutes = require('./routes/dashboardRoutes');

const app = express();
const PORT = 3000;

// ─── View Engine ──────────────────────────────────────────────
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

// ─── Middleware ───────────────────────────────────────────────
app.use(express.urlencoded({ extended: true }));
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

app.use(
  session({
    secret: 'fti-aset-ruangan-secret-key-2024',
    resave: false,
    saveUninitialized: false,
    cookie: {
      secure: false,       // true kalau pakai HTTPS
      httpOnly: true,
      maxAge: 1000 * 60 * 60 * 8, // 8 jam
    },
  })
);

// ─── Routes ───────────────────────────────────────────────────
app.use('/', authRoutes);
app.use('/', dashboardRoutes);

// ─── 404 Handler ─────────────────────────────────────────────
app.use((req, res) => {
  res.status(404).send(`
    <div style="font-family:sans-serif;text-align:center;padding:60px">
      <h1 style="color:#6366f1">404</h1>
      <p>Halaman tidak ditemukan.</p>
      <a href="/dashboard" style="color:#6366f1">Kembali ke Dashboard</a>
    </div>
  `);
});

// ─── Start Server ────────────────────────────────────────────
app.listen(PORT, () => {
  console.log(`🚀 Server berjalan di http://localhost:${PORT}`);
});

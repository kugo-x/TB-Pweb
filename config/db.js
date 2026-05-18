const mysql = require('mysql2');

const connection = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: '',
  database: 'fti_aset',
  connectTimeout: 10000,
});

connection.connect((err) => {
  if (err) {
    console.error('❌ Gagal terhubung ke database MySQL!');
    console.error('   Kode Error  :', err.code);
    console.error('   Pesan Error :', err.message);
    console.error('');
    console.error('   ► Pastikan MySQL sudah berjalan (XAMPP/WAMP/MySQL Service)');
    console.error('   ► Pastikan database "fti_aset" sudah dibuat');
    console.error('   ► Pastikan user "root" dengan password kosong tersedia');
    // Tidak process.exit agar error bisa ditangani per-request
    return;
  }
  console.log('✅ Terhubung ke database MySQL — fti_aset');
});

// Handle error koneksi yang terjadi setelah connect (e.g. server drop)
connection.on('error', (err) => {
  console.error('⚠️  Database connection error:', err.code, err.message);
});

module.exports = connection;

CREATE DATABASE IF NOT EXISTS db_transaksi_228;
USE db_transaksi_228;

-- Tabel Login (Sesuai Ketentuan Soal)
CREATE TABLE login (
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    PASSWORD VARCHAR(50) NOT NULL
);

-- Akun Default untuk Login
INSERT INTO login (username, PASSWORD) VALUES ('admin', 'admin123');

-- Tabel Data Transaksi Keuangan (7 Kolom Data + 1 Primary Key = memenuhi syarat minimal 6 kolom + 1 upload file)
CREATE TABLE transaksi_keuangan (
    id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
    kode_transaksi VARCHAR(20) NOT NULL,
    tanggal DATE NOT NULL,
    keterangan VARCHAR(150) NOT NULL,
    jenis_transaksi ENUM('Pemasukan', 'Pengeluaran') NOT NULL,
    nominal INT NOT NULL,
    metode_pembayaran VARCHAR(50) NOT NULL,
    bukti_foto VARCHAR(255) NOT NULL
);

-- Contoh Data Awal
INSERT INTO transaksi_keuangan (kode_transaksi, tanggal, keterangan, jenis_transaksi, nominal, metode_pembayaran, bukti_foto) VALUES
('TRX-001', '2026-12-10', 'Pembayaran Jasa Pembuatan Web', 'Pemasukan', 2500000, 'Transfer BCA', 'default.jpg'),
('TRX-002', '2026-12-12', 'Pembelian Hosting & Domain 1 Tahun', 'Pengeluaran', 450000, 'QRIS', 'default.jpg');
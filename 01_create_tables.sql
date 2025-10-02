-- Skrip untuk membuat semua tabel yang dibutuhkan untuk database penjualan.

-- 1. Tabel Master Pelanggan
-- Menyimpan data referensi untuk setiap pelanggan.
CREATE TABLE m_pelanggan (
    kode VARCHAR(10) PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    level_pelanggan VARCHAR(20) NOT NULL,
    asal_kota VARCHAR(50)
);

-- 2. Tabel Master Produk
-- Menyimpan data referensi untuk setiap produk.
CREATE TABLE m_produk (
    kode VARCHAR(10) PRIMARY KEY,
    nama_produk VARCHAR(100) NOT NULL,
    kategori VARCHAR(50),
    brand VARCHAR(50)
);

-- 3. Tabel Master Harga Jual
-- Menyimpan data harga yang bisa berbeda berdasarkan level pelanggan atau periode.
CREATE TABLE m_harga_jual (
    id SERIAL PRIMARY KEY, -- Menggunakan ID auto-increment sebagai primary key
    kode_produk VARCHAR(10) REFERENCES m_produk(kode), -- Foreign Key ke m_produk
    harga DECIMAL(10, 2) NOT NULL,
    level_pelanggan VARCHAR(20),
    periode_awal DATE,
    periode_akhir DATE
);

-- 4. Tabel Transaksi Penjualan
-- Menyimpan data header untuk setiap transaksi penjualan.
CREATE TABLE trx_penjualan (
    nomor_penjualan VARCHAR(10) PRIMARY KEY,
    tanggal DATE NOT NULL,
    customer VARCHAR(10) REFERENCES m_pelanggan(kode), -- Foreign Key ke m_pelanggan
    nama_kasir VARCHAR(100)
);

-- 5. Tabel Detail Transaksi Penjualan
-- Menyimpan item-item yang dibeli dalam setiap transaksi.
CREATE TABLE trx_detail_penjualan (
    id SERIAL PRIMARY KEY,
    nomor_penjualan VARCHAR(10) REFERENCES trx_penjualan(nomor_penjualan), -- FK ke trx_penjualan
    urut_item INT NOT NULL,
    kode_produk VARCHAR(10) REFERENCES m_produk(kode), -- FK ke m_produk
    qty INT NOT NULL,
    harga DECIMAL(10, 2) NOT NULL,
    diskon DECIMAL(10, 2) DEFAULT 0,
    total_nilai DECIMAL(10, 2) NOT NULL
);
-- Skrip untuk memodifikasi skema dan mengupdate data.

-- Tugas 1: Tambahkan kolom 'status_penjualan' ke tabel transaksi
ALTER TABLE trx_penjualan
ADD COLUMN status_penjualan VARCHAR(10);

-- Tugas 2: Update kolom baru tersebut dengan nilai 'DONE' atau 'CANCEL'
-- Kita set semua menjadi 'DONE' terlebih dahulu sebagai default.
UPDATE trx_penjualan
SET status_penjualan = 'DONE';

-- Kemudian, kita ubah beberapa transaksi spesifik menjadi 'CANCEL' sebagai contoh.
UPDATE trx_penjualan
SET status_penjualan = 'CANCEL'
WHERE nomor_penjualan IN ('TRX004', 'TRX008', 'TRX015', 'TRX019');
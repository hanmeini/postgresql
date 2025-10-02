-- Skrip ini berisi query-query untuk analisis data.

-- Query 1: Menampilkan daftar pelanggan yang TIDAK berbelanja
-- pada rentang tanggal '2024-01-20' sampai '2024-01-25'.
-- Logika: Cari semua pelanggan, lalu gabungkan (LEFT JOIN) dengan transaksi
-- pada rentang tanggal tersebut. Pelanggan yang datanya NULL di sisi transaksi
-- berarti tidak berbelanja.
SELECT
    p.kode,
    p.nama,
    p.asal_kota
FROM
    m_pelanggan p
LEFT JOIN
    trx_penjualan t ON p.kode = t.customer AND t.tanggal BETWEEN '2024-01-20' AND '2024-01-25'
WHERE
    t.nomor_penjualan IS NULL;


-- Query 2: Menampilkan summary quantity penjualan untuk tiap Brand.
-- Logika: Gabungkan (JOIN) detail transaksi dengan master produk untuk mendapatkan
-- informasi brand. Kemudian, kelompokkan (GROUP BY) berdasarkan brand dan
-- jumlahkan (SUM) quantity-nya.
SELECT
    p.brand,
    SUM(td.qty) AS total_qty_terjual
FROM
    trx_detail_penjualan td
JOIN
    m_produk p ON td.kode_produk = p.kode
GROUP BY
    p.brand
ORDER BY
    total_qty_terjual DESC;
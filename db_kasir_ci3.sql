-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 12 Des 2026 pada 06.14
-- Versi server: 10.11.19-MariaDB
-- Versi PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `db_kasir_ci3`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`) VALUES
(1, 'Makanan Ringan'),
(2, 'Minuman Dingin'),
(3, 'Alat Tulis Kantor');

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE `produk` (
  `id_produk` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `kode_produk` varchar(20) NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `harga` decimal(10,2) NOT NULL,
  `stok` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `produk`
--

INSERT INTO `produk` (`id_produk`, `id_kategori`, `kode_produk`, `nama_produk`, `harga`, `stok`) VALUES
(1, 1, 'PRD001', 'Keripik Kentang Balado 60g', 12000.00, 24),
(2, 2, 'PRD002', 'Kopi Susu Gula Aren 250ml', 15000.00, 32),
(3, 3, 'PRD003', 'Pulpen Gel Hitam 0.5mm', 5000.00, 96),
(4, 1, 'PRD004', 'Buku Tulis A5 58 Lembar', 6000.00, 50),
(5, 1, 'PRD005', 'Penghapus Karet Putih', 3000.00, 80),
(6, 1, 'PRD006', 'Penggaris Plastik 30cm', 4500.00, 39),
(7, 2, 'PRD007', 'Air Mineral Botol 600ml', 4000.00, 59),
(8, 2, 'PRD008', 'Roti Cokelat Kemasan', 7500.00, 34),
(9, 3, 'PR009', 'pensil 2B', 6000.00, 50);

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `no_faktur` varchar(30) NOT NULL,
  `tanggal` datetime DEFAULT current_timestamp(),
  `id_produk` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `total_harga` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `no_faktur`, `tanggal`, `id_produk`, `qty`, `total_harga`) VALUES
(1, 'INV-20261211021617', '2026-12-11 08:16:17', 3, 2, 10000.00),
(2, 'INV-20261211082414', '2026-12-11 08:24:14', 2, 1, 15000.00),
(3, 'INV-20261211082437', '2026-12-11 08:24:37', 2, 2, 30000.00),
(8, 'INV-20261211083905-29-1-426', '2026-12-11 08:39:05', 3, 1, 5000.00),
(9, 'INV-20261211083905-29-2-401', '2026-12-11 08:39:05', 2, 2, 30000.00),
(10, 'INV-20261211090417-14-1-321', '2026-12-11 09:04:17', 3, 1, 5000.00),
(11, 'INV-20261211090417-14-2-994', '2026-12-11 09:04:17', 1, 1, 12000.00),
(12, 'INV-20261211133453-23-1-528', '2026-12-11 13:34:53', 7, 1, 4000.00),
(13, 'INV-20261211133513-78-1-468', '2026-12-11 13:35:13', 8, 1, 7500.00),
(14, 'INV-20261211133513-78-2-898', '2026-12-11 13:35:13', 2, 3, 45000.00),
(15, 'INV-20261211145629-13-1-996', '2026-12-11 14:56:29', 6, 1, 4500.00);

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indeks untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD UNIQUE KEY `kode_produk` (`kode_produk`),
  ADD KEY `id_kategori` (`id_kategori`);

--
-- Indeks untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD UNIQUE KEY `no_faktur` (`no_faktur`),
  ADD KEY `id_produk` (`id_produk`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD CONSTRAINT `produk_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

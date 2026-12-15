-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 15, 2026 at 11:20 AM
-- Server version: 9.6.0
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tcnewdd`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_sync_stok` ()   BEGIN
    UPDATE grposap_bai g LEFT JOIN v_pemakaian_lot u ON u.ref_type = 'GRPO' AND u.ref_id = g.id LEFT JOIN (SELECT pt, grpo_no, item_code, batch_no, SUM(qty) q FROM item_transfer GROUP BY pt, grpo_no, item_code, batch_no) t
             ON t.grpo_no = g.no_grpo AND t.item_code = g.item_code AND t.batch_no = g.batch_number AND t.pt = COALESCE(g.pt, 'bai') SET g.total_qty_k0 = COALESCE(u.qty_used, 0) + COALESCE(t.q, 0);
    UPDATE `p5_batch_output` o LEFT JOIN v_pemakaian_lot u ON u.ref_type = 'OUT5' AND u.ref_id = o.id
       SET o.total_qty_k1 = COALESCE(u.qty_used, 0), o.sisa = COALESCE(o.qty,0) - COALESCE(u.qty_used, 0);
    UPDATE `p6_batch_output` o LEFT JOIN v_pemakaian_lot u ON u.ref_type = 'OUT6' AND u.ref_id = o.id
       SET o.total_qty_k1 = COALESCE(u.qty_used, 0), o.sisa = COALESCE(o.qty,0) - COALESCE(u.qty_used, 0);
    UPDATE `p7_batch_output` o LEFT JOIN v_pemakaian_lot u ON u.ref_type = 'OUT7' AND u.ref_id = o.id
       SET o.total_qty_k1 = COALESCE(u.qty_used, 0), o.sisa = COALESCE(o.qty,0) - COALESCE(u.qty_used, 0);
    UPDATE `p8_batch_output` o LEFT JOIN v_pemakaian_lot u ON u.ref_type = 'OUT8' AND u.ref_id = o.id
       SET o.total_qty_k1 = COALESCE(u.qty_used, 0), o.sisa = COALESCE(o.qty,0) - COALESCE(u.qty_used, 0);
    UPDATE `p9_batch_output` o LEFT JOIN v_pemakaian_lot u ON u.ref_type = 'OUT9' AND u.ref_id = o.id
       SET o.total_qty_k1 = COALESCE(u.qty_used, 0), o.sisa = COALESCE(o.qty,0) - COALESCE(u.qty_used, 0);
    UPDATE `p0_batch_output` o LEFT JOIN v_pemakaian_lot u ON u.ref_type = 'OUT10' AND u.ref_id = o.id
       SET o.total_qty_k1 = COALESCE(u.qty_used, 0), o.sisa = COALESCE(o.qty,0) - COALESCE(u.qty_used, 0);
    UPDATE `p5_batch_header` h LEFT JOIN (SELECT no_otomatis, COUNT(*) n, SUM(total_qty_k1) k, SUM(sisa) s, SUM(CASE WHEN noid_code_hasil='CH_2001' THEN sisa ELSE 0 END) c1, SUM(CASE WHEN noid_code_hasil='CH_2002' THEN sisa ELSE 0 END) c2,
          SUM(CASE WHEN noid_code_hasil='CH_3001' THEN sisa ELSE 0 END) c3, SUM(CASE WHEN noid_code_hasil='CH_3002' THEN sisa ELSE 0 END) c4,
          SUM(CASE WHEN noid_code_hasil='CH_3003' THEN sisa ELSE 0 END) c5 FROM `p5_batch_output` GROUP BY no_otomatis) o
       ON o.no_otomatis = h.no_otomatis
       SET h.sisa_ch2001=COALESCE(o.c1,0), h.sisa_ch2002=COALESCE(o.c2,0), h.sisa_ch3001=COALESCE(o.c3,0), h.sisa_ch3002=COALESCE(o.c4,0), h.sisa_ch3003=COALESCE(o.c5,0), h.total_qty_p2 = COALESCE(o.k,0),
           h.sisa = CASE WHEN o.n IS NULL THEN COALESCE(h.total_qty_p1,0) - COALESCE(h.total_qty_k1,0) ELSE COALESCE(o.s,0) END;
    UPDATE `p6_batch_header` h LEFT JOIN (SELECT no_otomatis, COUNT(*) n, SUM(total_qty_k1) k, SUM(sisa) s, SUM(CASE WHEN noid_code_hasil='CH_2001' THEN sisa ELSE 0 END) c1, SUM(CASE WHEN noid_code_hasil='CH_2002' THEN sisa ELSE 0 END) c2,
          SUM(CASE WHEN noid_code_hasil='CH_3001' THEN sisa ELSE 0 END) c3, SUM(CASE WHEN noid_code_hasil='CH_3002' THEN sisa ELSE 0 END) c4,
          SUM(CASE WHEN noid_code_hasil='CH_3003' THEN sisa ELSE 0 END) c5 FROM `p6_batch_output` GROUP BY no_otomatis) o
       ON o.no_otomatis = h.no_otomatis
       SET h.sisa_ch2001=COALESCE(o.c1,0), h.sisa_ch2002=COALESCE(o.c2,0), h.sisa_ch3001=COALESCE(o.c3,0), h.sisa_ch3002=COALESCE(o.c4,0), h.sisa_ch3003=COALESCE(o.c5,0), h.total_qty_p2 = COALESCE(o.k,0),
           h.sisa = CASE WHEN o.n IS NULL THEN COALESCE(h.total_qty_p1,0) - COALESCE(h.total_qty_k1,0) ELSE COALESCE(o.s,0) END;
    UPDATE `p7_batch_header` h LEFT JOIN (SELECT no_otomatis, COUNT(*) n, SUM(total_qty_k1) k, SUM(sisa) s FROM `p7_batch_output` GROUP BY no_otomatis) o
       ON o.no_otomatis = h.no_otomatis
       SET h.total_qty_p2 = COALESCE(o.k,0),
           h.sisa = CASE WHEN o.n IS NULL THEN COALESCE(h.total_qty_p1,0) - COALESCE(h.total_qty_k1,0) ELSE COALESCE(o.s,0) END;
    UPDATE `p8_batch_header` h LEFT JOIN (SELECT no_otomatis, COUNT(*) n, SUM(total_qty_k1) k, SUM(sisa) s, SUM(CASE WHEN noid_code_hasil='CH_2001' THEN sisa ELSE 0 END) c1, SUM(CASE WHEN noid_code_hasil='CH_2002' THEN sisa ELSE 0 END) c2,
          SUM(CASE WHEN noid_code_hasil='CH_3001' THEN sisa ELSE 0 END) c3, SUM(CASE WHEN noid_code_hasil='CH_3002' THEN sisa ELSE 0 END) c4,
          SUM(CASE WHEN noid_code_hasil='CH_3003' THEN sisa ELSE 0 END) c5 FROM `p8_batch_output` GROUP BY no_otomatis) o
       ON o.no_otomatis = h.no_otomatis
       SET h.sisa_ch2001=COALESCE(o.c1,0), h.sisa_ch2002=COALESCE(o.c2,0), h.sisa_ch3001=COALESCE(o.c3,0), h.sisa_ch3002=COALESCE(o.c4,0), h.sisa_ch3003=COALESCE(o.c5,0), h.total_qty_p2 = COALESCE(o.k,0),
           h.sisa = CASE WHEN o.n IS NULL THEN COALESCE(h.total_qty_p1,0) - COALESCE(h.total_qty_k1,0) ELSE COALESCE(o.s,0) END;
    UPDATE `p9_batch_header` h LEFT JOIN (SELECT no_otomatis, COUNT(*) n, SUM(total_qty_k1) k, SUM(sisa) s FROM `p9_batch_output` GROUP BY no_otomatis) o
       ON o.no_otomatis = h.no_otomatis
       SET h.total_qty_p2 = COALESCE(o.k,0),
           h.sisa = CASE WHEN o.n IS NULL THEN COALESCE(h.total_qty_p1,0) - COALESCE(h.total_qty_k1,0) ELSE COALESCE(o.s,0) END;
    UPDATE `p0_batch_header` h LEFT JOIN (SELECT no_otomatis, COUNT(*) n, SUM(total_qty_k1) k, SUM(sisa) s, SUM(CASE WHEN noid_code_hasil='CH_2001' THEN sisa ELSE 0 END) c1, SUM(CASE WHEN noid_code_hasil='CH_2002' THEN sisa ELSE 0 END) c2,
          SUM(CASE WHEN noid_code_hasil='CH_3001' THEN sisa ELSE 0 END) c3, SUM(CASE WHEN noid_code_hasil='CH_3002' THEN sisa ELSE 0 END) c4,
          SUM(CASE WHEN noid_code_hasil='CH_3003' THEN sisa ELSE 0 END) c5 FROM `p0_batch_output` GROUP BY no_otomatis) o
       ON o.no_otomatis = h.no_otomatis
       SET h.sisa_ch2001=COALESCE(o.c1,0), h.sisa_ch2002=COALESCE(o.c2,0), h.sisa_ch3001=COALESCE(o.c3,0), h.sisa_ch3002=COALESCE(o.c4,0), h.sisa_ch3003=COALESCE(o.c5,0), h.total_qty_p2 = COALESCE(o.k,0),
           h.sisa = CASE WHEN o.n IS NULL THEN COALESCE(h.total_qty_p1,0) - COALESCE(h.total_qty_k1,0) ELSE COALESCE(o.s,0) END;
    UPDATE `p5_batch_groupheader` g LEFT JOIN (SELECT `noid_two` AS nid, SUM(total_qty_k1) k, SUM(sisa) s FROM `p5_batch_output` GROUP BY `noid_two`) o ON o.nid = g.`noid_two`
       SET g.total_qty_out = COALESCE(o.k,0), g.total_qty_o = COALESCE(o.k,0), g.sisa = COALESCE(o.s,0);
    UPDATE `p6_batch_groupheader` g LEFT JOIN (SELECT `noid_two` AS nid, SUM(total_qty_k1) k, SUM(sisa) s FROM `p6_batch_output` GROUP BY `noid_two`) o ON o.nid = g.`noid_two`
       SET g.total_qty_out = COALESCE(o.k,0), g.total_qty_o = COALESCE(o.k,0), g.sisa = COALESCE(o.s,0);
    UPDATE `p7_batch_groupheader` g LEFT JOIN (SELECT `noid_four` AS nid, SUM(total_qty_k1) k, SUM(sisa) s FROM `p7_batch_output` GROUP BY `noid_four`) o ON o.nid = g.`noid_four`
       SET g.total_qty_out = COALESCE(o.k,0), g.total_qty_o = COALESCE(o.k,0), g.sisa = COALESCE(o.s,0);
    UPDATE `p8_batch_groupheader` g LEFT JOIN (SELECT `noid_two` AS nid, SUM(total_qty_k1) k, SUM(sisa) s FROM `p8_batch_output` GROUP BY `noid_two`) o ON o.nid = g.`noid_two`
       SET g.total_qty_out = COALESCE(o.k,0), g.total_qty_o = COALESCE(o.k,0), g.sisa = COALESCE(o.s,0);
    UPDATE `p9_batch_groupheader` g LEFT JOIN (SELECT `noid_four` AS nid, SUM(total_qty_k1) k, SUM(sisa) s FROM `p9_batch_output` GROUP BY `noid_four`) o ON o.nid = g.`noid_four`
       SET g.total_qty_out = COALESCE(o.k,0), g.total_qty_o = COALESCE(o.k,0), g.sisa = COALESCE(o.s,0);
    UPDATE `p0_batch_groupheader` g LEFT JOIN (SELECT `noid_two` AS nid, SUM(total_qty_k1) k, SUM(sisa) s FROM `p0_batch_output` GROUP BY `noid_two`) o ON o.nid = g.`noid_two`
       SET g.total_qty_out = COALESCE(o.k,0), g.total_qty_o = COALESCE(o.k,0), g.sisa = COALESCE(o.s,0);
    UPDATE `p5_batch_groupheader` g JOIN (SELECT `noid_two` nn, MAX(proses) p FROM `p5_batch_header` GROUP BY `noid_two`) h ON h.nn = g.`noid_two` SET g.status = h.p;
    UPDATE `p6_batch_groupheader` g JOIN (SELECT `noid_two` nn, MAX(proses) p FROM `p6_batch_header` GROUP BY `noid_two`) h ON h.nn = g.`noid_two` SET g.status = h.p;
    UPDATE `p7_batch_groupheader` g JOIN (SELECT `noid_four` nn, MAX(proses) p FROM `p7_batch_header` GROUP BY `noid_four`) h ON h.nn = g.`noid_four` SET g.status = h.p;
    UPDATE `p8_batch_groupheader` g JOIN (SELECT `noid_two` nn, MAX(proses) p FROM `p8_batch_header` GROUP BY `noid_two`) h ON h.nn = g.`noid_two` SET g.status = h.p;
    UPDATE `p9_batch_groupheader` g JOIN (SELECT `noid_four` nn, MAX(proses) p FROM `p9_batch_header` GROUP BY `noid_four`) h ON h.nn = g.`noid_four` SET g.status = h.p;
    UPDATE `p0_batch_groupheader` g JOIN (SELECT `noid_two` nn, MAX(proses) p FROM `p0_batch_header` GROUP BY `noid_two`) h ON h.nn = g.`noid_two` SET g.status = h.p;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `app_menu`
--

CREATE TABLE `app_menu` (
  `kode` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `grup` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `aksi` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'v' COMMENT 'aksi yang berlaku: v,a,e,d,x',
  `urut` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `app_menu`
--

INSERT INTO `app_menu` (`kode`, `grup`, `label`, `aksi`, `urut`) VALUES
('cari', 'Transaksi', 'Cari / Scan Lot & Map Tracking', 'v', 15),
('cek_data', 'Settings', 'Cek Data & Sinkron Stok', 've', 51),
('m_akses', 'Users', 'Akses Menu User', 've', 42),
('m_bagian', 'Master', 'Bagian Proses (menu transaksi)', 'vaed', 36),
('m_code_hasil', 'Master', 'Code Hasil', 'vaedx', 33),
('m_departemen', 'Master', 'Departemen', 'vaedx', 36),
('m_group_satuan', 'Master', 'Master Group Satuan & Konversi', 'vaedx', 31),
('m_grpo', 'Master', 'GRPO SAP (Bahan Baku)', 'vaedx', 31),
('m_item', 'Master', 'Master Item', 'vaedx', 32),
('m_list_proses', 'Master', 'List Proses', 'vaedx', 34),
('m_operator', 'Master', 'Operator Produksi', 'vaedx', 27),
('m_process_limit', 'Master', 'Process Limit (setting form)', 'vaedx', 35),
('m_satuan', 'Master', 'Master Satuan (Unit)', 'vaedx', 30),
('m_stok_tabel', 'Master', 'Tabel Stok Bahan (buat sendiri)', 'vaed', 37),
('m_stok_wh', 'Master', 'Stock per Warehouse (batch)', 'vx', 22),
('m_users', 'Users', 'Master Users', 'vaedx', 41),
('m_warehouse', 'Master', 'Warehouse (gudang departemen)', 'vaedx', 32),
('print_qr', 'Transaksi', 'Print QR Label', 'vx', 16),
('rpt_inventory', 'Report', 'Report Stock Inventory (warehouse)', 'vx', 63),
('rpt_pakai', 'Report', 'Report Pemakaian Bahan', 'vx', 22),
('rpt_plan', 'IR', 'Report IR (Planning vs Realisasi)', 'vx', 71),
('rpt_relasi', 'Report', 'Report Bahan vs Hasil Jadi Proses (relasi)', 'vx', 23),
('rpt_stok', 'Report', 'Report Saldo Stok Lot', 'vx', 21),
('set_3d', 'Settings', 'Model 3D (tangki, pallet, pipa)', 've', 54),
('set_email', 'Settings', 'Email (SMTP) & Login Email', 've', 53),
('set_kolom', 'Settings', 'Setting Kolom Form & Dashboard', 'vaed', 55),
('set_minus', 'Settings', 'Stok Minus (Lock / Unlock)', 've', 58),
('set_periode', 'Settings', 'Periode Input Transaksi', 've', 57),
('set_pilihan', 'Settings', 'Pilihan Item per Proses', 'vae', 56),
('t_bom', 'Master', 'Bill of Material (BOM)', 'vaedx', 25),
('t_fg_out', 'Master', 'Out Finished Good (GI / DO)', 'vaedx', 26),
('t_plan', 'IR', 'Transaksi IR (Planning & Saldo FG)', 'vaedx', 70),
('t_stok_adj', 'Master', 'Adjustment Stock Warehouse', 'vaedx', 24),
('t_stok_awal', 'Master', 'Stock Awal Warehouse', 'vaedx', 23),
('t_transfer', 'Master', 'Item Transfer SAP', 'vaedx', 21),
('trx1', 'Transaksi', 'Transaksi Bagian 1 (mis. Proses 01-04)', 'vaedxck', 11),
('trx10', 'Transaksi', 'Transaksi Proses Awal Mixing', 'vaedxck', 20),
('trx2', 'Transaksi', 'Transaksi Bagian 2 (mis. Proses 05-07)', 'vaedxck', 12),
('trx3', 'Transaksi', 'Transaksi Bagian 3 (mis. Proses 08)', 'vaedxck', 13),
('trx4', 'Transaksi', 'Transaksi Bagian 4 (mis. Proses 09-12)', 'vaedxck', 14),
('trx5', 'Transaksi', 'Transaksi Group Proses SA 1', 'vaedxck', 15),
('trx6', 'Transaksi', 'Transaksi Group Proses SA 2', 'vaedxck', 16),
('trx7', 'Transaksi', 'Transaksi Group Proses SA 3', 'vaedxck', 17),
('trx8', 'Transaksi', 'Transaksi Group Proses Pack 1', 'vaedxck', 18),
('trx9', 'Transaksi', 'Transaksi Group Proses Pack 2', 'vaedxck', 19),
('upload_log', 'Settings', 'Riwayat Upload Excel', 'v', 52);

-- --------------------------------------------------------

--
-- Table structure for table `app_setting`
--

CREATE TABLE `app_setting` (
  `k` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `v` text COLLATE utf8mb4_unicode_ci,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `app_setting`
--

INSERT INTO `app_setting` (`k`, `v`, `updated_by`, `updated_at`) VALUES
('allow_minus', '1', NULL, '2026-12-15 17:51:19'),
('allow_minus_div', '{\"b003\":{\"wh\":0,\"src\":1}}', NULL, '2026-12-15 18:17:10'),
('allow_minus_div_log', '{\"b003\":\"admin 15\\/12\\/2026 18:17\"}', NULL, '2026-12-15 18:17:10'),
('allow_minus_log', 'Unlock oleh admin 15/12/2026 17:51', NULL, '2026-12-15 17:51:19'),
('lotkomp_dirty', '1', NULL, '2026-12-15 16:10:29'),
('mix_departemen', 'v17.41 b001:8,b001:9', NULL, '2026-12-14 15:07:52'),
('p00_setup', 'v17.36 b001', NULL, '2026-12-13 22:30:06'),
('schema_ver', '16.37', NULL, '2026-12-15 18:16:09'),
('sop_schema', '3', NULL, '2026-12-14 15:07:52'),
('sop_sync_dept', 'b0c7b85db9a0d94be9ff4149894549aa', NULL, '2026-12-14 15:07:52'),
('stokmut_dirty', '1', NULL, '2026-12-15 17:47:08'),
('stokwh_sig', 'ef6f4e9c8ec70efbd823294d808b03b2', NULL, '2026-12-15 18:16:09'),
('views_built', '16.37|17.15|utf8mb4_unicode_ci', NULL, '2026-12-15 18:16:09'),
('viz3d', '{\"tank\":{\"shape\":\"silinder\",\"diameter\":2.1,\"height\":3.4,\"glass\":\"#e0ecff\",\"opacity\":0.18,\"liquid\":{\"5\":\"#4702e8\",\"6\":\"#4d7000\",\"7\":\"#f202c6\",\"8\":\"#8b5cf6\",\"9\":\"#8b5cf6\",\"10\":\"#0ea5e9\"},\"liquid_mode\":\"bagian\"},\"pallet\":{\"type\":\"box\",\"box_color\":\"#c8a274\",\"zak_color\":\"#87b3ee\",\"wood_color\":\"#a16207\",\"unit\":25,\"max_layer\":5},\"pipe\":{\"color\":\"#ffffff\",\"size\":0.04,\"flow\":false,\"flow_color\":\"#f0f6f9\",\"speed\":1,\"label\":false,\"support\":\"#e0f5ff\",\"support_show\":false},\"pipe_low\":{\"color\":\"#f97316\",\"size\":0.12,\"flow\":true,\"flow_color\":\"#fed7aa\",\"speed\":1,\"height\":0.45,\"label\":true,\"support\":\"#64748b\",\"support_show\":true},\"walk\":{\"show\":true,\"color\":\"#658afb\",\"stripe\":\"#bef2f3\",\"width\":2.2,\"zebra\":true,\"pattern\":\"zebra\"},\"proses\":{\"b003\":{\"1\":{\"shape\":\"kerucut\",\"color\":\"#4702e8\"},\"2\":{\"shape\":\"kerucut\",\"color\":\"#4702e8\"},\"3\":{\"shape\":\"kerucut\",\"color\":\"#4702e8\"},\"4\":{\"shape\":\"kerucut\",\"color\":\"#4702e8\"},\"5\":{\"shape\":\"kerucut\",\"color\":\"#4702e8\"},\"6\":{\"shape\":\"kerucut\",\"color\":\"#4702e8\"},\"7\":{\"shape\":\"kerucut\",\"color\":\"#4702e8\"},\"8\":{\"shape\":\"kotak\",\"color\":\"#dcf1fe\"},\"9\":{\"shape\":\"kotak\",\"color\":\"#d8e9f3\"},\"10\":{\"shape\":\"kotak\",\"color\":\"#ff42dc\",\"stack\":\"zak\"},\"11\":{\"shape\":\"kotak\",\"color\":\"#ff42dc\",\"stack\":\"zak\"},\"12\":{\"shape\":\"mesin_bag\",\"color\":\"#ff42dc\",\"stack\":\"zak\"}},\"b001\":[{\"color\":\"#0ea5e9\"},{\"shape\":\"mesin_bag\",\"color\":\"#e88121\"},{\"shape\":\"mesin_box\",\"color\":\"#4b0be0\",\"pipe_off\":true,\"walk\":\"panah\"}]}}', 'admin', '2026-12-14 17:49:26');

-- --------------------------------------------------------

--
-- Table structure for table `bom_detail`
--

CREATE TABLE `bom_detail` (
  `id` int NOT NULL,
  `bom_item_id` int NOT NULL,
  `urut` int NOT NULL DEFAULT '1',
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(18,6) NOT NULL DEFAULT '0.000000' COMMENT 'qty satuan dasar',
  `uom` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'satuan input',
  `qty_uom` decimal(18,6) DEFAULT NULL,
  `satuan` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'satuan dasar',
  `alternatif` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'kode bahan alternatif (qty sama), dipisah koma',
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bom_detail`
--

INSERT INTO `bom_detail` (`id`, `bom_item_id`, `urut`, `item_code`, `item_name`, `qty`, `uom`, `qty_uom`, `satuan`, `alternatif`, `keterangan`) VALUES
(869, 150, 1, '155-A02-0001', 'SCK Nol @ 25 KG', 17.570093, 'KG', 17.570093, 'KG', '155-A01-0002,155-A01-0003,155-A01-0005,155-A01-0006,155-A01-0001', NULL),
(870, 150, 2, '155-B02-0001', 'SA-T Nol @ 25 KG', 1.229907, 'KG', 1.229907, 'KG', NULL, NULL),
(871, 150, 3, 'B31-A05-P008', 'PLASTIK MC 50 MULTILINE ANTI STATIK ( OPP20/PP20 )', 0.010000, 'ROLL', 0.010000, 'ROLL', 'B31-A05-P006', NULL),
(872, 150, 4, 'B31-A03-P001', 'PLASTIK OUTER 340 ( OPP 20 / PP 15 )', 0.020000, 'ROLL', 0.020000, 'ROLL', NULL, NULL),
(873, 150, 5, 'B31-E02-L003', 'LAKBAN PRINTING 3 INCH X 300 YARD', 0.006000, 'ROLL', 0.006000, 'ROLL', NULL, NULL),
(874, 150, 6, 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', 1.000000, 'ROLL', 1.000000, 'ROLL', NULL, NULL),
(875, 151, 1, 'B90-A002', NULL, 19.440000, 'KG', 19.440000, 'KG', NULL, NULL),
(876, 151, 2, 'B31-A05-P005', NULL, 0.000500, 'ROLL', 0.000500, 'ROLL', NULL, NULL),
(877, 152, 1, 'B90-A002', NULL, 17.500000, 'KG', 17.500000, 'KG', NULL, NULL),
(878, 152, 2, 'B31-A05-P009', NULL, 0.000400, 'ROLL', 0.000400, 'ROLL', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bom_header`
--

CREATE TABLE `bom_header` (
  `id` int NOT NULL,
  `pt` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `versi` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'judul / versi BOM',
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_from` date NOT NULL COMMENT 'awal aktif',
  `date_to` date DEFAULT NULL COMMENT 'akhir aktif',
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bom_header`
--

INSERT INTO `bom_header` (`id`, `pt`, `versi`, `keterangan`, `date_from`, `date_to`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(9, 'bai', 'BOM Packing BAI 2026', 'dummy v17.22', '2026-09-01', '2027-02-28', 'Active', 'admin', 'admin', '2026-12-08 08:19:26', '2026-12-15 10:50:21');

-- --------------------------------------------------------

--
-- Table structure for table `bom_item`
--

CREATE TABLE `bom_item` (
  `id` int NOT NULL,
  `bom_id` int NOT NULL,
  `urut` int NOT NULL DEFAULT '1',
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'barang jadi (kode 15…)',
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bruto` decimal(18,6) DEFAULT NULL COMMENT 'std qty / bruto',
  `kemasan` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Kg / Pack / Sachet',
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bom_item`
--

INSERT INTO `bom_item` (`id`, `bom_id`, `urut`, `item_code`, `item_name`, `bruto`, `kemasan`, `keterangan`) VALUES
(150, 9, 1, '155-C01-5001', 'MC 50 Box @ 18.8 KG', 18.800000, 'Box 18.8 Kg', NULL),
(151, 9, 2, '155-C01-1001', 'MC 10 BOX @ 19.44 KG', 19.440000, 'Box 19.44 Kg', NULL),
(152, 9, 3, '155-C01-3001', 'MC 35 Box @ 17.5 KG', 17.500000, 'Box 17.5 Kg', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `code_hasil`
--

CREATE TABLE `code_hasil` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reproses` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1 = boleh jadi bahan reproses',
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departemen`
--

CREATE TABLE `departemen` (
  `id` int NOT NULL,
  `kode` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pt` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bai' COMMENT 'bai / imi (code_pt master_item 1 / 2)',
  `produksi` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1 = punya transaksi batch produksi',
  `urut` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `warehouse_id` int DEFAULT NULL COMMENT 'warehouse stok bahan (Item Transfer SAP) divisi ini'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departemen`
--

INSERT INTO `departemen` (`id`, `kode`, `nama`, `pt`, `produksi`, `urut`, `is_active`, `keterangan`, `created_at`, `updated_at`, `warehouse_id`) VALUES
(6, 'b001', 'Packing BAI', 'bai', 1, 3, 1, '', '2026-11-24 09:22:58', '2026-12-05 23:42:15', 5),
(7, 'b002', 'Cyclamate', 'bai', 1, 2, 1, '', '2026-11-24 09:23:46', '2026-12-08 08:17:21', 6),
(8, 'b003', 'Saccharin', 'bai', 1, 1, 1, '', '2026-11-24 09:24:03', '2026-11-24 09:24:03', 7),
(9, 'b099', 'Inbound', 'bai', 0, 9, 1, '', '2026-11-26 10:05:14', '2026-11-26 10:05:14', 8),
(10, 'a001', 'QC & Lab', 'bai', 0, 10, 1, 'Non Produksi', '2026-12-14 18:08:10', '2026-12-14 18:08:10', 8);

-- --------------------------------------------------------

--
-- Table structure for table `fg_out`
--

CREATE TABLE `fg_out` (
  `id` int NOT NULL,
  `pt` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bai',
  `source` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'GI / DO',
  `posting_date` date NOT NULL,
  `doc_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `line_no` int NOT NULL DEFAULT '1' COMMENT 'RowNo SAP',
  `row_no` int DEFAULT NULL COMMENT 'Row Number SAP',
  `customer_code` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uom` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `batch_no` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qty` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `warehouse` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cabang` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Pusat / Jakarta / Semarang / Surabaya (kosong = ikut Master Warehouse)',
  `acct_code` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fg_out`
--

INSERT INTO `fg_out` (`id`, `pt`, `source`, `posting_date`, `doc_no`, `line_no`, `row_no`, `customer_code`, `customer_name`, `item_code`, `item_name`, `uom`, `batch_no`, `qty`, `warehouse`, `cabang`, `acct_code`, `note`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1996, 'bai', 'DO', '2026-12-07', 'DO-DMY-0001', 1, 1, 'C-JAK01', 'Customer Jakarta', '155-C01-5001', 'MC 50 Box @ 18.8 KG', 'KG', '1LIRUIUR', 84.600000, 'PRMPS01', 'Jakarta', '', 'dummy v17.22', 'seed', 'seed', '2026-12-08 08:21:00', '2026-12-08 08:21:00'),
(1997, 'bai', 'DO', '2026-12-07', 'DO-DMY-0001', 2, 2, 'C-SEM01', 'Customer Semarang', '155-C01-5001', 'MC 50 Box @ 18.8 KG', 'KG', '1LIRUIUR', 84.600000, 'PRMPS01', 'Semarang', '', 'dummy v17.22', 'seed', 'seed', '2026-12-08 08:21:00', '2026-12-08 08:21:00');

-- --------------------------------------------------------

--
-- Table structure for table `form_kolom`
--

CREATE TABLE `form_kolom` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `area` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proses` tinyint NOT NULL DEFAULT '0',
  `kolom` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'nama tampil; kosong = nama bawaan',
  `tampil` tinyint(1) NOT NULL DEFAULT '1',
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `form_kolom`
--

INSERT INTO `form_kolom` (`id`, `departemen`, `area`, `proses`, `kolom`, `label`, `tampil`, `updated_by`, `updated_at`) VALUES
(1, 'b001', 'hasil', 0, 'kejernihan', NULL, 0, 'admin', '2026-12-07 13:58:28'),
(2, 'b001', 'hasil', 0, 'ph', NULL, 0, 'admin', '2026-12-07 13:58:28'),
(3, 'b001', 'hasil', 0, 'kadar_air', NULL, 0, 'admin', '2026-12-07 13:58:28'),
(4, 'b001', 'hasil', 0, 'purity', NULL, 0, 'admin', '2026-12-07 13:58:28'),
(5, 'b001', 'hasil', 0, 'bocor', NULL, 1, 'admin', '2026-12-07 13:58:28'),
(6, 'b001', 'hasil', 0, 'massa', NULL, 1, 'admin', '2026-12-07 13:58:28'),
(7, 'b001', 'hasil', 0, 'std_bawah', NULL, 1, 'admin', '2026-12-07 13:58:28'),
(8, 'b001', 'hasil', 0, 'std_atas', NULL, 1, 'admin', '2026-12-07 13:58:28'),
(9, 'b001', 'hasil', 0, 'operator', NULL, 1, 'admin', '2026-12-07 13:58:28'),
(19, 'b001', 'hasil', 0, 'tangki', 'Mesin', 1, 'admin', '2026-12-07 14:01:27'),
(29, 'b001', 'bahan_r', 0, 'tangki', 'Mesin', 1, 'admin', '2026-12-07 14:01:33'),
(30, 'b001', 'bahan_n', 0, 'tangki', 'Mesin', 1, 'admin', '2026-12-07 14:01:41'),
(31, 'b001', 'header', 0, 'total_qty', 'Total Qty', 1, 'admin', '2026-12-07 14:02:16'),
(32, 'b001', 'header', 0, 'suhu', NULL, 0, 'admin', '2026-12-07 14:02:16'),
(33, 'b001', 'header', 0, 'ph', NULL, 0, 'admin', '2026-12-07 14:02:16'),
(34, 'b001', 'header', 0, 'baume', NULL, 0, 'admin', '2026-12-07 14:02:16'),
(35, 'b001', 'header', 0, 'kejernihan', NULL, 0, 'admin', '2026-12-07 14:02:16'),
(36, 'b001', 'header', 0, 'kadar_air', NULL, 0, 'admin', '2026-12-07 14:02:16'),
(37, 'b001', 'header', 0, 'purity', NULL, 0, 'admin', '2026-12-07 14:02:16'),
(38, 'b001', 'header', 0, 'keterangan', NULL, 0, 'admin', '2026-12-07 14:02:16');

-- --------------------------------------------------------

--
-- Table structure for table `group_satuan`
--

CREATE TABLE `group_satuan` (
  `id` int NOT NULL,
  `pt` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'bai / imi / st',
  `nama_group` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_default_id` int DEFAULT NULL COMMENT 'kosong = group MANUAL (tanpa konversi)',
  `uom_terbesar_id` int DEFAULT NULL COMMENT 'kosong = otomatis nilai terbesar',
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `group_satuan`
--

INSERT INTO `group_satuan` (`id`, `pt`, `nama_group`, `unit_default_id`, `uom_terbesar_id`, `status`, `note`, `created_by`, `created_at`, `updated_at`) VALUES
(20, 'bai', 'B62_KG', 39, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:29', '2026-11-24 10:11:29'),
(21, 'bai', 'Batang', 24, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:29', '2026-11-24 10:11:29'),
(22, 'bai', 'BDusKg_0.9_0.075', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(23, 'bai', 'Botol', 25, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(24, 'bai', 'Box', 26, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(25, 'bai', 'BPckKg_10.8_0.216', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(26, 'bai', 'BPckKg_17.5_0.35', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(27, 'bai', 'BPckKg_18.6_0.3', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(28, 'bai', 'BPckKg_18.8_0.47', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(29, 'bai', 'BPckKg_18_0.4', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(30, 'bai', 'BPckKg_19.44_0.216', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(31, 'bai', 'BPckKg_20_0.4', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(32, 'bai', 'BPckKg_20_0.4_0.04', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(33, 'bai', 'BPckKg_20_0.5', 39, 26, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(34, 'bai', 'BtgMtr_1', 45, 24, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(35, 'bai', 'Buah', 27, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(36, 'bai', 'Bungkus', 28, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(37, 'bai', 'Can', 29, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(38, 'bai', 'Cc', 62, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(39, 'bai', 'DrmKg_50', 39, 30, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(40, 'bai', 'Drum', 30, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(41, 'bai', 'Dus', 31, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(42, 'bai', 'DusKg_5', 39, 31, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(43, 'bai', 'DusPck_10', 46, 31, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(44, 'bai', 'DusPcs_100', 49, 31, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(45, 'bai', 'DusRoll_500', 52, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(46, 'bai', 'DusRoll_960', 52, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(47, 'bai', 'DusSachet_30', 53, 31, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(48, 'bai', 'Ember', 32, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(49, 'bai', 'Fet', 33, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(50, 'bai', 'Galon', 34, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(51, 'bai', 'GlnKg_5', 39, 34, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(52, 'bai', 'Gram', 35, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(53, 'bai', 'Gross', 36, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(54, 'bai', 'GrossPcs_144', 49, 36, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(55, 'bai', 'Jerigen', 37, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(56, 'bai', 'Kaleng', 38, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(57, 'bai', 'Kg', 39, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(58, 'bai', 'KgBtg_32', 24, 39, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(59, 'bai', 'KgLbs_2.2046', 40, 39, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(60, 'bai', 'KgRoll_10.3', 52, 39, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(61, 'bai', 'LbrRoll_1', 52, 41, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(62, 'bai', 'Lbs', 40, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(63, 'bai', 'LbsKg_0.4536', 39, 40, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(64, 'bai', 'LbsRollKg_5_0.454', 39, 40, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(65, 'bai', 'Lembar', 41, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(66, 'bai', 'Liter', 42, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(67, 'bai', 'LsnPcs_12', 49, 43, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(68, 'bai', 'LsnPsg_12', 48, 43, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(69, 'bai', 'LsnPsg_24', 48, 43, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(70, 'bai', 'LtrBtl_1.5', 25, 42, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(71, 'bai', 'Lusin', 43, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(72, 'bai', 'M2', 63, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(73, 'bai', 'M3', 44, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(74, 'bai', 'Meter', 45, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(75, 'bai', 'Pack', 46, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(76, 'bai', 'Pack_c01', 46, 29, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(77, 'bai', 'Pail', 47, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(78, 'bai', 'PailGln_5', 34, 47, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(79, 'bai', 'PailKg_13.5', 39, 47, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(80, 'bai', 'Pasang', 48, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(81, 'bai', 'PckLtr_2', 42, 46, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(82, 'bai', 'PckPcsDus_0.02_0.08', 31, 46, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(83, 'bai', 'PckPcs_100', 49, 46, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(84, 'bai', 'PckPcs_12', 49, 46, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(85, 'bai', 'PckPcs_20', 49, 46, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(86, 'bai', 'PckPsg_100', 48, 46, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(87, 'bai', 'PckRoll_12', 52, 46, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(88, 'bai', 'PDusPcs_10000_1000', 49, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(89, 'bai', 'Pieces', 49, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(90, 'bai', 'PKPck_0.01_3.25', 46, 39, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(91, 'bai', 'PsgPcs_2', 49, 48, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(92, 'bai', 'Rim', 50, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(93, 'bai', 'RimPcs_1000', 49, 50, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(94, 'bai', 'Rit', 51, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(95, 'bai', 'Roll', 52, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(96, 'bai', 'RollLbsKg_0.454_5', 39, 52, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(97, 'bai', 'RollMtr_30', 45, 52, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(98, 'bai', 'Sachet', 53, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(99, 'bai', 'Set', 54, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(100, 'bai', 'SetPcs_6', 49, 54, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(101, 'bai', 'Tabung', 55, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(102, 'bai', 'TLtrKg_0.55_1000', 39, 56, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(103, 'bai', 'TLtrKg_0.67_1000', 39, 56, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(104, 'bai', 'TLtrKg_0.86_1000', 39, 56, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(105, 'bai', 'TLtrKg_1.16_1000', 39, 56, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(106, 'bai', 'Ton', 56, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(107, 'bai', 'TonKg_1000', 39, 56, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(108, 'bai', 'Tube', 57, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(109, 'bai', 'Unit', 58, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(110, 'bai', 'Vel', 59, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(111, 'bai', 'Yard', 60, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(112, 'bai', 'Zak', 61, NULL, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(113, 'bai', 'ZKg_25', 39, 61, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(114, 'bai', 'zkg_50', 39, 61, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(115, 'bai', 'ZPckKg_12_0.5', 39, 61, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(116, 'bai', 'ZPckKg_20_0.5', 39, 61, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(117, 'bai', 'ZPckKg_24_0.48', 39, 61, 'Active', NULL, 'admin', '2026-11-24 10:11:30', '2026-11-24 10:11:30'),
(118, 'bai', 'ZKg_20', 39, 61, 'Active', NULL, 'admin', '2026-11-24 10:12:46', '2026-11-24 10:12:46');

-- --------------------------------------------------------

--
-- Table structure for table `group_satuan_detail`
--

CREATE TABLE `group_satuan_detail` (
  `id` int NOT NULL,
  `group_id` int NOT NULL,
  `satuan_id` int NOT NULL,
  `nilai` decimal(20,6) NOT NULL COMMENT '1 [satuan] = nilai x [unit default]',
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `group_satuan_detail`
--

INSERT INTO `group_satuan_detail` (`id`, `group_id`, `satuan_id`, `nilai`, `status`) VALUES
(27, 20, 39, 1.000000, 'Active'),
(28, 21, 24, 1.000000, 'Active'),
(29, 22, 39, 1.000000, 'Active'),
(30, 22, 31, 0.075000, 'Active'),
(31, 22, 26, 0.900000, 'Active'),
(32, 22, 49, 0.001500, 'Active'),
(33, 23, 25, 1.000000, 'Active'),
(34, 24, 26, 1.000000, 'Active'),
(35, 25, 39, 1.000000, 'Active'),
(36, 25, 46, 216.000000, 'Active'),
(37, 25, 26, 10.800000, 'Active'),
(38, 25, 49, 0.010000, 'Active'),
(39, 26, 39, 1.000000, 'Active'),
(40, 26, 46, 0.350000, 'Active'),
(41, 26, 26, 17.500000, 'Active'),
(42, 26, 49, 0.035000, 'Active'),
(43, 27, 39, 1.000000, 'Active'),
(44, 27, 46, 0.300000, 'Active'),
(45, 27, 26, 18.600000, 'Active'),
(46, 27, 49, 0.030000, 'Active'),
(47, 28, 39, 1.000000, 'Active'),
(48, 28, 46, 0.470000, 'Active'),
(49, 28, 26, 18.800000, 'Active'),
(50, 28, 49, 0.047000, 'Active'),
(51, 29, 39, 1.000000, 'Active'),
(52, 29, 46, 0.400000, 'Active'),
(53, 29, 26, 18.000000, 'Active'),
(54, 29, 49, 0.040000, 'Active'),
(55, 30, 39, 1.000000, 'Active'),
(56, 30, 46, 216.000000, 'Active'),
(57, 30, 49, 0.004500, 'Active'),
(58, 30, 26, 19.440000, 'Active'),
(59, 31, 39, 1.000000, 'Active'),
(60, 31, 46, 0.400000, 'Active'),
(61, 31, 26, 20.000000, 'Active'),
(62, 31, 49, 0.020000, 'Active'),
(63, 32, 39, 1.000000, 'Active'),
(64, 32, 46, 0.400000, 'Active'),
(65, 32, 26, 20.000000, 'Active'),
(66, 32, 49, 0.040000, 'Active'),
(67, 33, 39, 1.000000, 'Active'),
(68, 33, 46, 0.500000, 'Active'),
(69, 33, 26, 20.000000, 'Active'),
(70, 33, 49, 0.025000, 'Active'),
(71, 34, 45, 1.000000, 'Active'),
(72, 34, 24, 1.000000, 'Active'),
(73, 35, 27, 1.000000, 'Active'),
(74, 36, 28, 1.000000, 'Active'),
(75, 37, 29, 1.000000, 'Active'),
(76, 38, 62, 1.000000, 'Active'),
(77, 39, 39, 1.000000, 'Active'),
(78, 39, 30, 50.000000, 'Active'),
(79, 40, 30, 1.000000, 'Active'),
(80, 41, 31, 1.000000, 'Active'),
(81, 42, 39, 1.000000, 'Active'),
(82, 42, 31, 5.000000, 'Active'),
(83, 43, 46, 1.000000, 'Active'),
(84, 43, 31, 10.000000, 'Active'),
(85, 44, 49, 1.000000, 'Active'),
(86, 44, 31, 100.000000, 'Active'),
(87, 45, 52, 1.000000, 'Active'),
(88, 45, 31, 500.000000, 'Active'),
(89, 46, 52, 1.000000, 'Active'),
(90, 46, 31, 960.000000, 'Active'),
(91, 47, 53, 1.000000, 'Active'),
(92, 47, 31, 30.000000, 'Active'),
(93, 48, 32, 1.000000, 'Active'),
(94, 49, 33, 1.000000, 'Active'),
(95, 50, 34, 1.000000, 'Active'),
(96, 51, 39, 1.000000, 'Active'),
(97, 51, 34, 5.000000, 'Active'),
(98, 52, 35, 1.000000, 'Active'),
(99, 53, 36, 1.000000, 'Active'),
(100, 54, 49, 1.000000, 'Active'),
(101, 54, 36, 144.000000, 'Active'),
(102, 55, 37, 1.000000, 'Active'),
(103, 56, 38, 1.000000, 'Active'),
(104, 57, 39, 1.000000, 'Active'),
(105, 58, 24, 1.000000, 'Active'),
(106, 58, 39, 32.000000, 'Active'),
(107, 59, 40, 1.000000, 'Active'),
(108, 59, 39, 2.204600, 'Active'),
(109, 60, 52, 1.000000, 'Active'),
(110, 60, 39, 10.300000, 'Active'),
(111, 61, 52, 1.000000, 'Active'),
(112, 61, 41, 1.000000, 'Active'),
(113, 62, 40, 1.000000, 'Active'),
(114, 63, 39, 1.000000, 'Active'),
(115, 63, 40, 0.453600, 'Active'),
(116, 64, 39, 1.000000, 'Active'),
(117, 64, 52, 5.000000, 'Active'),
(118, 64, 40, 454.000000, 'Active'),
(119, 65, 41, 1.000000, 'Active'),
(120, 66, 42, 1.000000, 'Active'),
(121, 67, 49, 1.000000, 'Active'),
(122, 67, 43, 12.000000, 'Active'),
(123, 68, 48, 1.000000, 'Active'),
(124, 68, 43, 12.000000, 'Active'),
(125, 69, 48, 1.000000, 'Active'),
(126, 69, 43, 24.000000, 'Active'),
(127, 70, 25, 1.000000, 'Active'),
(128, 70, 42, 1.500000, 'Active'),
(129, 71, 43, 1.000000, 'Active'),
(130, 72, 63, 1.000000, 'Active'),
(131, 73, 44, 1.000000, 'Active'),
(132, 74, 45, 1.000000, 'Active'),
(133, 75, 46, 1.000000, 'Active'),
(134, 76, 46, 1.000000, 'Active'),
(135, 76, 29, 1.000000, 'Active'),
(136, 77, 47, 1.000000, 'Active'),
(137, 78, 34, 1.000000, 'Active'),
(138, 78, 47, 5.000000, 'Active'),
(139, 79, 39, 1.000000, 'Active'),
(140, 79, 47, 13.500000, 'Active'),
(141, 80, 48, 1.000000, 'Active'),
(142, 81, 42, 1.000000, 'Active'),
(143, 81, 46, 2.000000, 'Active'),
(144, 82, 31, 1.000000, 'Active'),
(145, 82, 49, 0.016700, 'Active'),
(146, 82, 46, 0.083300, 'Active'),
(147, 83, 49, 1.000000, 'Active'),
(148, 83, 46, 100.000000, 'Active'),
(149, 84, 49, 1.000000, 'Active'),
(150, 84, 46, 12.000000, 'Active'),
(151, 85, 49, 1.000000, 'Active'),
(152, 85, 46, 20.000000, 'Active'),
(153, 86, 48, 1.000000, 'Active'),
(154, 86, 46, 100.000000, 'Active'),
(155, 87, 52, 1.000000, 'Active'),
(156, 87, 46, 12.000000, 'Active'),
(157, 88, 49, 1.000000, 'Active'),
(158, 89, 49, 1.000000, 'Active'),
(159, 90, 46, 1.000000, 'Active'),
(160, 90, 39, 3.257300, 'Active'),
(161, 90, 49, 0.010000, 'Active'),
(162, 91, 49, 1.000000, 'Active'),
(163, 91, 48, 2.000000, 'Active'),
(164, 92, 50, 1.000000, 'Active'),
(165, 93, 49, 1.000000, 'Active'),
(166, 93, 50, 1000.000000, 'Active'),
(167, 94, 51, 1.000000, 'Active'),
(168, 95, 52, 1.000000, 'Active'),
(169, 96, 39, 1.000000, 'Active'),
(170, 96, 40, 0.454000, 'Active'),
(171, 96, 52, 5.000000, 'Active'),
(172, 97, 45, 1.000000, 'Active'),
(173, 97, 52, 30.000000, 'Active'),
(174, 98, 53, 1.000000, 'Active'),
(175, 99, 54, 1.000000, 'Active'),
(176, 100, 49, 1.000000, 'Active'),
(177, 100, 54, 6.000000, 'Active'),
(178, 101, 55, 1.000000, 'Active'),
(179, 102, 39, 1.000000, 'Active'),
(180, 102, 42, 0.549500, 'Active'),
(181, 102, 56, 1000.000000, 'Active'),
(182, 103, 39, 1.000000, 'Active'),
(183, 103, 42, 0.666700, 'Active'),
(184, 103, 56, 1000.000000, 'Active'),
(185, 104, 39, 1.000000, 'Active'),
(186, 104, 42, 0.862100, 'Active'),
(187, 104, 56, 1000.000000, 'Active'),
(188, 105, 39, 1.000000, 'Active'),
(189, 105, 42, 1.162800, 'Active'),
(190, 105, 56, 1000.000000, 'Active'),
(191, 106, 56, 1.000000, 'Active'),
(192, 107, 39, 1.000000, 'Active'),
(193, 107, 56, 1000.000000, 'Active'),
(194, 108, 57, 1.000000, 'Active'),
(195, 109, 58, 1.000000, 'Active'),
(196, 110, 59, 1.000000, 'Active'),
(197, 111, 60, 1.000000, 'Active'),
(198, 112, 61, 1.000000, 'Active'),
(199, 113, 39, 1.000000, 'Active'),
(200, 113, 61, 25.000000, 'Active'),
(201, 114, 39, 1.000000, 'Active'),
(202, 114, 61, 50.000000, 'Active'),
(203, 115, 39, 1.000000, 'Active'),
(204, 115, 46, 0.500000, 'Active'),
(205, 115, 61, 12.000000, 'Active'),
(206, 116, 39, 1.000000, 'Active'),
(207, 116, 46, 0.500000, 'Active'),
(208, 116, 61, 20.000000, 'Active'),
(209, 117, 39, 1.000000, 'Active'),
(210, 117, 46, 0.480000, 'Active'),
(211, 117, 61, 24.000000, 'Active'),
(212, 118, 39, 1.000000, 'Active'),
(213, 118, 61, 20.000000, 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `grposap_bai`
--

CREATE TABLE `grposap_bai` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `pt` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'GRPO' COMMENT 'GRPO / IT',
  `posting_date` date DEFAULT NULL,
  `no_grpo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vendor_code` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vendor_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_code` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grpo_qty` decimal(22,6) DEFAULT NULL,
  `satuan` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `warehouse` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cabang` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Pusat / Jakarta / Semarang / Surabaya (kosong = ikut Master Warehouse)',
  `wh_from` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'source IT: warehouse asal (lokasi GRPO)',
  `wh_to` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'source IT: warehouse tujuan (kode SAP Master Warehouse)',
  `batch_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `batch_qty` decimal(22,6) DEFAULT NULL,
  `exp_date` date DEFAULT NULL,
  `codeqr` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_grpo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty_k0` decimal(22,6) DEFAULT NULL,
  `sisa` decimal(22,6) DEFAULT NULL,
  `adjustment` decimal(20,6) NOT NULL DEFAULT '0.000000' COMMENT '+ tambah sisa / − kurangi sisa (koreksi aktual)',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `price` decimal(20,6) DEFAULT NULL COMMENT 'harga satuan item (per satuan GRPO)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `grposap_bai`
--

INSERT INTO `grposap_bai` (`id`, `departemen`, `pt`, `source`, `posting_date`, `no_grpo`, `status`, `vendor_code`, `vendor_name`, `item_code`, `item_description`, `grpo_qty`, `satuan`, `warehouse`, `cabang`, `wh_from`, `wh_to`, `batch_number`, `batch_qty`, `exp_date`, `codeqr`, `noid_grpo`, `total_qty_k0`, `sisa`, `adjustment`, `created_at`, `updated_at`, `price`) VALUES
(548, 'b003', 'bai', 'GRPO', '2026-10-28', 'GRPO-26-0451', 'Open', 'V-00123', 'PT KIMIA SENTOSA', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 1000.000000, 'KG', 'GRPO', NULL, NULL, NULL, 'GR2610A', 1000.000000, NULL, 'B11-A01-2001/1/Y/16/GR2610A', 'GRPO-26-0451-1', 0.000000, 1000.000000, 0.000000, '2026-11-30 11:28:05', NULL, 45000.000000),
(549, 'b003', 'bai', 'GRPO', '2026-10-29', 'GRPO-26-0458', 'Open', 'V-00123', 'PT KIMIA SENTOSA', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 500.000000, 'KG', 'PINPS01', 'Pusat', NULL, NULL, 'GR2610B', 500.000000, NULL, 'B11-A01-2001/1/Y/16/GR2610B', 'GRPO-26-0458-1', 500.000000, 0.000000, 0.000000, '2026-11-30 11:28:05', '2026-12-15 17:47:08', 48000.000000),
(550, 'b003', 'bai', 'GRPO', '2026-10-28', 'GRPO-26-0452', 'Open', 'V-00207', 'CV KARBON JAYA', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 200.000000, 'KG', 'GRPO', NULL, NULL, NULL, 'GR2610C', 200.000000, NULL, 'B11-A01-A001/1/Y/16/GR2610C', 'GRPO-26-0452-1', 0.000000, 200.000000, 0.000000, '2026-11-30 11:28:05', NULL, 30000.000000),
(551, 'b003', 'bai', 'GRPO', '2026-10-28', 'GRPO-26-0453', 'Open', 'V-00311', 'PT SODA NUSANTARA', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 1000.000000, 'KG', 'GRPO', NULL, NULL, NULL, 'GR2610D', 1000.000000, NULL, 'B11-A02-C001/1/Y/16/GR2610D', 'GRPO-26-0453-1', 0.000000, 1000.000000, 0.000000, '2026-11-30 11:28:05', NULL, 12500.000000),
(552, 'b003', 'bai', 'GRPO', '2026-10-28', 'GRPO-26-0454', 'Open', 'V-00415', 'PT PLASTIK PRIMA', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 500.000000, 'LEMBAR', 'GRPO', NULL, NULL, NULL, 'GR2610E', 500.000000, NULL, 'B31-B01-W009/1/Y/16/GR2610E', 'GRPO-26-0454-1', 0.000000, 500.000000, 0.000000, '2026-11-30 11:28:05', NULL, 3500.000000),
(553, 'b003', 'bai', 'GRPO', '2026-10-28', '260000008', 'Closed', 'HT DAG RM.00025', 'QINGDAO Z&F SUNGOLD INDUSTRY CO., LTD', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 20000.000000, 'KG', 'PINPS01', 'Pusat', NULL, NULL, 'DUMMY2610', 20000.000000, '2027-12-01', 'B11-A01-2001/1/Y/16/DUMMY2610', '260000008GI-1', 20000.000000, 0.000000, 0.000000, '2026-12-03 01:13:38', '2026-12-03 01:18:08', 2500.000000),
(554, 'b003', 'bai', 'GRPO', '0026-10-28', '260000005', 'Closed', 'HT DAG RM.00029', 'SURYA MAHAKAM AGUNG, PT.', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 200.000000, 'KG', 'PINPS01', 'Pusat', NULL, NULL, 'B11-A01-A001/1/Y/16/DUMMY2610', 200.000000, '2027-01-15', 'B11-A01-A001/1/Y/16/DUMMY2610', '260000005-1', 200.000000, 0.000000, 0.000000, '2026-12-03 01:21:56', '2026-12-03 01:21:56', 700.000000),
(555, 'b003', 'bai', 'GRPO', '2026-10-28', '250000006', 'Closed', 'HT DAG RM.00004', 'BINTANG MITRA SEMESTARAYA, PT.', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 2000.000000, 'KG', 'PINPS01', 'Pusat', NULL, NULL, 'DUMMY2610', 2000.000000, '2027-01-10', 'B11-A02-C001/1/Y/16/DUMMY2610', '250000006-1', 2000.000000, 0.000000, 0.000000, '2026-12-03 01:25:36', '2026-12-03 01:25:36', 500.000000),
(556, 'b002', 'bai', 'GRPO', '2026-11-01', 'GRPO-26-1101', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B11-A02-C003', 'CYCLOHEXYLAMINE (CHA)', 40000.000000, 'KG', 'PRMPS02', 'Pusat', NULL, NULL, 'CHA2611A', 40000.000000, NULL, 'B11-A02-C003/1/Y/16/CHA2611A', 'GRPO-26-1101-1', 40000.000000, 0.000000, 0.000000, '2026-12-08 08:17:21', NULL, NULL),
(557, 'b002', 'bai', 'GRPO', '2026-11-01', 'GRPO-26-1102', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B11-A01-S001', 'SULFAMIC ACID (SA)', 40000.000000, 'KG', 'PRMPS02', 'Pusat', NULL, NULL, 'SFA2611A', 40000.000000, NULL, 'B11-A01-S001/1/Y/16/SFA2611A', 'GRPO-26-1102-1', 40000.000000, 0.000000, 0.000000, '2026-12-08 08:17:21', NULL, NULL),
(558, 'b002', 'bai', 'GRPO', '2026-11-01', 'GRPO-26-1103', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B11-A01-C001', 'CAUSTIC SODA FLAKE (NAOH SISIK)', 15000.000000, 'KG', 'PRMPS02', 'Pusat', NULL, NULL, 'NAO2611A', 15000.000000, NULL, 'B11-A01-C001/1/Y/16/NAO2611A', 'GRPO-26-1103-1', 15000.000000, 0.000000, 0.000000, '2026-12-08 08:17:21', NULL, NULL),
(559, 'b002', 'bai', 'GRPO', '2026-11-01', 'GRPO-26-1104', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 500.000000, 'KG', 'PRMPS02', 'Pusat', NULL, NULL, 'AC2611A', 500.000000, NULL, 'B11-A01-A001/1/Y/16/AC2611A', 'GRPO-26-1104-1', 500.000000, 0.000000, 0.000000, '2026-12-08 08:17:21', NULL, NULL),
(560, 'b002', 'bai', 'GRPO', '2026-11-01', 'GRPO-26-1105', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 3000.000000, 'LEMBAR', 'PRMPS02', 'Pusat', NULL, NULL, 'WV2611A', 3000.000000, NULL, 'B31-B01-W009/1/Y/16/WV2611A', 'GRPO-26-1105-1', 3000.000000, 0.000000, 0.000000, '2026-12-08 08:17:21', NULL, NULL),
(561, 'b001', 'bai', 'GRPO', '2026-11-01', 'GRPO-26-1106', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B11-A01-T001', 'TOKUSIL', 500.000000, 'KG', 'PRMPS01', 'Pusat', NULL, NULL, 'TK2611A', 500.000000, NULL, 'B11-A01-T001/1/Y/16/TK2611A', 'GRPO-26-1106-1', 500.000000, 0.000000, 0.000000, '2026-12-08 08:17:21', NULL, NULL),
(562, 'b001', 'bai', 'GRPO', '2026-11-01', 'GRPO-26-1107', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', 200.000000, 'ROLL', 'PRMPS01', 'Pusat', NULL, NULL, 'PL2611A', 200.000000, NULL, 'B31-A05-P002/1/Y/16/PL2611A', 'GRPO-26-1107-1', 200.000000, 0.000000, 0.000000, '2026-12-08 08:17:21', NULL, NULL),
(563, 'b001', 'bai', 'GRPO', '2026-11-01', 'GRPO-26-1108', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', 2000.000000, 'ROLL', 'PRMPS01', 'Pusat', NULL, NULL, 'BX2611A', 2000.000000, NULL, 'B31-C01-B003/1/Y/16/BX2611A', 'GRPO-26-1108-1', 2000.000000, 0.000000, 0.000000, '2026-12-08 08:17:21', NULL, NULL),
(564, 'b001', 'bai', 'GRPO', '2026-12-01', 'GRPO-26-1201', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', 150.000000, 'ROLL', 'PRMPS01', 'Pusat', NULL, NULL, 'PL2612A', 150.000000, NULL, 'B31-A05-P006/1/Y/16/PL2612A', 'GRPO-26-1201-1', 150.000000, 0.000000, 0.000000, '2026-12-08 08:19:26', NULL, NULL),
(565, 'b001', 'bai', 'GRPO', '2026-12-02', 'GRPO-26-1202', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B31-A05-P005', 'PLASTIK MC 10  ANTI STATIK (OPP20 / PP25)', 100.000000, 'ROLL', 'PRMPS01', 'Pusat', NULL, NULL, 'PL2612B', 100.000000, NULL, 'B31-A05-P005/1/Y/16/PL2612B', 'GRPO-26-1202-1', 100.000000, 0.000000, 0.000000, '2026-12-08 08:19:26', NULL, NULL),
(566, 'b001', 'bai', 'GRPO', '2026-12-03', 'GRPO-26-1203', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B31-A01-P002', 'PLASTIK STRETCHFILM 17 MIC X 50 CM X 1.200 M', 80.000000, 'ROLL', 'PRMPS01', 'Pusat', NULL, NULL, 'SF2612A', 80.000000, NULL, 'B31-A01-P002/1/Y/16/SF2612A', 'GRPO-26-1203-1', 80.000000, 0.000000, 0.000000, '2026-12-08 08:19:26', NULL, NULL),
(567, 'b001', 'bai', 'GRPO', '2026-12-04', 'GRPO-26-1204', 'O', 'V-DUMMY', 'PT Pemasok Dummy', 'B31-A01-S001', 'STRAPPING BAND 5 MM', 60.000000, 'ROLL', 'PRMPS01', 'Pusat', NULL, NULL, 'SB2612A', 60.000000, NULL, 'B31-A01-S001/1/Y/16/SB2612A', 'GRPO-26-1204-1', 60.000000, 0.000000, 0.000000, '2026-12-08 08:19:26', NULL, NULL),
(568, 'b003', 'bai', 'GRPO', '2026-10-10', '260000016', 'Open', 'V-00123', 'PT KIMIA SENTOSA', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 1000.000000, 'KG', 'PINPS01', 'Pusat', NULL, NULL, 'DUMMY2611', 1000.000000, NULL, 'B11-A01-2001/1/Y/16/DUMMY2611', '260000016-1', 1000.000000, 0.000000, 0.000000, '2026-12-15 17:13:31', '2026-12-15 17:13:31', 48000.000000);

--
-- Triggers `grposap_bai`
--
DELIMITER $$
CREATE TRIGGER `trg_grposap_bai_bi` BEFORE INSERT ON `grposap_bai` FOR EACH ROW SET NEW.total_qty_k0 = IFNULL(NEW.total_qty_k0, 0), NEW.adjustment = IFNULL(NEW.adjustment, 0),
      NEW.sisa = IFNULL(NEW.grpo_qty, 0) - IFNULL(NEW.total_qty_k0, 0) + IFNULL(NEW.adjustment, 0)
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_grposap_bai_bu` BEFORE UPDATE ON `grposap_bai` FOR EACH ROW SET NEW.sisa = IFNULL(NEW.grpo_qty, 0) - IFNULL(NEW.total_qty_k0, 0) + IFNULL(NEW.adjustment, 0)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `item_category`
--

CREATE TABLE `item_category` (
  `id` int NOT NULL,
  `nama` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `urut` int NOT NULL DEFAULT '100',
  `created_by` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='pilihan Category Master Item';

--
-- Dumping data for table `item_category`
--

INSERT INTO `item_category` (`id`, `nama`, `urut`, `created_by`, `created_at`) VALUES
(1, 'WIP Bahan Baku', 1, NULL, '2026-12-04 14:11:16'),
(2, 'WIP Bahan Kemas', 2, NULL, '2026-12-04 14:11:16'),
(3, 'WIP Bahan Other', 3, NULL, '2026-12-04 14:11:16'),
(4, 'FINISHED GOODS BULK', 100, NULL, '2026-12-04 14:11:16'),
(5, 'FINISHED GOODS PACK', 100, NULL, '2026-12-04 14:11:16'),
(6, 'FINISHED GOODS MIKIZERO', 100, NULL, '2026-12-04 14:11:16'),
(7, 'SOLID RAW MATERIAL', 100, NULL, '2026-12-04 14:11:16'),
(8, 'LIQUID RAW MATERIAL', 100, NULL, '2026-12-04 14:11:16'),
(9, 'SOLID SUPPORTING MATERIAL', 100, NULL, '2026-12-04 14:11:16'),
(10, 'LIQUID SUPPORTING MATERIAL', 100, NULL, '2026-12-04 14:11:16'),
(11, 'PACKAGING MATERIAL - PLASTIC', 100, NULL, '2026-12-04 14:11:16'),
(12, 'PACKAGING MATERIAL - WOVEN', 100, NULL, '2026-12-04 14:11:16'),
(13, 'PACKAGING MATERIAL - BOX', 100, NULL, '2026-12-04 14:11:16'),
(14, 'PACKAGING MATERIAL - ADHESIVE', 100, NULL, '2026-12-04 14:11:16'),
(15, 'PACKAGING MATERIAL - OTHERS', 100, NULL, '2026-12-04 14:11:16'),
(16, 'wip', 100, NULL, '2026-12-04 14:11:16'),
(31, 'WIP Hasil Jadi', 100, 'admin', '2026-12-06 01:56:24');

-- --------------------------------------------------------

--
-- Table structure for table `item_pilihan`
--

CREATE TABLE `item_pilihan` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'bahan / hasil',
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `proses` tinyint NOT NULL DEFAULT '0' COMMENT '0 = semua proses',
  `tampil` tinyint(1) NOT NULL DEFAULT '1',
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_transfer`
--

CREATE TABLE `item_transfer` (
  `id` int NOT NULL,
  `pt` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bai',
  `transfer_no` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `posting_date` date NOT NULL,
  `from_wh` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `to_wh` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cabang` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Pusat / Jakarta / Semarang / Surabaya (kosong = ikut Master Warehouse)',
  `line_no` int NOT NULL DEFAULT '1',
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `batch_no` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(20,6) NOT NULL DEFAULT '0.000000',
  `satuan` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grpo_no` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grpo_date` date DEFAULT NULL,
  `grpo_id` int DEFAULT NULL COMMENT 'baris otomatis dari GRPO (GRPO langsung / IT ke warehouse)',
  `vendor_code` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vendor_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item_transfer`
--

INSERT INTO `item_transfer` (`id`, `pt`, `transfer_no`, `posting_date`, `from_wh`, `to_wh`, `cabang`, `line_no`, `item_code`, `item_description`, `batch_no`, `qty`, `satuan`, `grpo_no`, `grpo_date`, `grpo_id`, `vendor_code`, `vendor_name`, `note`, `created_by`, `created_at`, `updated_at`) VALUES
(3048, 'bai', 'GRPO-260000008', '2026-10-28', 'GRPO', 'PINPS01', 'Pusat', 553, 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 20000.000000, 'KG', '260000008', '2026-10-28', 553, 'HT DAG RM.00025', 'QINGDAO Z&F SUNGOLD INDUSTRY CO., LTD', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-03 11:25:50', '2026-12-08 08:19:26'),
(3049, 'bai', 'GRPO-260000005', '0026-10-28', 'GRPO', 'PINPS01', 'Pusat', 554, 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'B11-A01-A001/1/Y/16/DUMMY2610', 200.000000, 'KG', '260000005', '0026-10-28', 554, 'HT DAG RM.00029', 'SURYA MAHAKAM AGUNG, PT.', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-03 11:25:50', '2026-12-08 08:19:26'),
(3050, 'bai', 'GRPO-250000006', '2026-10-28', 'GRPO', 'PINPS01', 'Pusat', 555, 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 2000.000000, 'KG', '250000006', '2026-10-28', 555, 'HT DAG RM.00004', 'BINTANG MITRA SEMESTARAYA, PT.', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-03 11:25:50', '2026-12-08 08:19:26'),
(3051, 'bai', 'GRPO-GRPO-26-1101', '2026-11-01', 'GRPO', 'PRMPS02', 'Pusat', 556, 'B11-A02-C003', 'CYCLOHEXYLAMINE (CHA)', 'CHA2611A', 40000.000000, 'KG', 'GRPO-26-1101', '2026-11-01', 556, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:17:21', '2026-12-08 08:19:26'),
(3052, 'bai', 'GRPO-GRPO-26-1102', '2026-11-01', 'GRPO', 'PRMPS02', 'Pusat', 557, 'B11-A01-S001', 'SULFAMIC ACID (SA)', 'SFA2611A', 40000.000000, 'KG', 'GRPO-26-1102', '2026-11-01', 557, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:17:21', '2026-12-08 08:19:26'),
(3053, 'bai', 'GRPO-GRPO-26-1103', '2026-11-01', 'GRPO', 'PRMPS02', 'Pusat', 558, 'B11-A01-C001', 'CAUSTIC SODA FLAKE (NAOH SISIK)', 'NAO2611A', 15000.000000, 'KG', 'GRPO-26-1103', '2026-11-01', 558, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:17:21', '2026-12-08 08:19:26'),
(3054, 'bai', 'GRPO-GRPO-26-1104', '2026-11-01', 'GRPO', 'PRMPS02', 'Pusat', 559, 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'AC2611A', 500.000000, 'KG', 'GRPO-26-1104', '2026-11-01', 559, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:17:21', '2026-12-08 08:19:26'),
(3055, 'bai', 'GRPO-GRPO-26-1105', '2026-11-01', 'GRPO', 'PRMPS02', 'Pusat', 560, 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 'WV2611A', 3000.000000, 'LEMBAR', 'GRPO-26-1105', '2026-11-01', 560, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:17:21', '2026-12-08 08:19:26'),
(3056, 'bai', 'GRPO-GRPO-26-1106', '2026-11-01', 'GRPO', 'PRMPS01', 'Pusat', 561, 'B11-A01-T001', 'TOKUSIL', 'TK2611A', 500.000000, 'KG', 'GRPO-26-1106', '2026-11-01', 561, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:17:21', '2026-12-08 08:19:26'),
(3057, 'bai', 'GRPO-GRPO-26-1107', '2026-11-01', 'GRPO', 'PRMPS01', 'Pusat', 562, 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', 'PL2611A', 200.000000, 'ROLL', 'GRPO-26-1107', '2026-11-01', 562, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:17:21', '2026-12-08 08:19:26'),
(3058, 'bai', 'GRPO-GRPO-26-1108', '2026-11-01', 'GRPO', 'PRMPS01', 'Pusat', 563, 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', 'BX2611A', 2000.000000, 'ROLL', 'GRPO-26-1108', '2026-11-01', 563, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:17:21', '2026-12-08 08:19:26'),
(3059, 'bai', 'IT-PK-271126-001', '2026-11-27', 'PRMPS02', 'PRMPS01', 'Pusat', 1, '155-A02-0001', 'SCK Nol @ 25 KG', 'P12-A-061126-01-002-155-A02-0001-001', 1000.000000, 'KG', NULL, NULL, NULL, NULL, NULL, 'dummy kirim barang jadi ke RM Packing', 'seed', '2026-12-08 08:17:30', '2026-12-08 08:19:26'),
(3067, 'bai', 'IT-PK-271126-009', '2026-11-27', 'PRMPS03', 'PRMPS01', 'Pusat', 1, '155-B02-0001', 'SA-T Nol @ 25 KG', 'P12-A-081126-01-001-155-B02-0001-001', 210.000000, 'KG', NULL, NULL, NULL, NULL, NULL, 'dummy kirim barang jadi ke RM Packing', 'seed', '2026-12-08 08:17:31', '2026-12-08 08:19:26'),
(3071, 'bai', 'GRPO-GRPO-26-1201', '2026-12-01', 'GRPO', 'PRMPS01', 'Pusat', 564, 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', 'PL2612A', 150.000000, 'ROLL', 'GRPO-26-1201', '2026-12-01', 564, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(3072, 'bai', 'GRPO-GRPO-26-1202', '2026-12-02', 'GRPO', 'PRMPS01', 'Pusat', 565, 'B31-A05-P005', 'PLASTIK MC 10  ANTI STATIK (OPP20 / PP25)', 'PL2612B', 100.000000, 'ROLL', 'GRPO-26-1202', '2026-12-02', 565, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(3073, 'bai', 'GRPO-GRPO-26-1203', '2026-12-03', 'GRPO', 'PRMPS01', 'Pusat', 566, 'B31-A01-P002', 'PLASTIK STRETCHFILM 17 MIC X 50 CM X 1.200 M', 'SF2612A', 80.000000, 'ROLL', 'GRPO-26-1203', '2026-12-03', 566, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(3074, 'bai', 'GRPO-GRPO-26-1204', '2026-12-04', 'GRPO', 'PRMPS01', 'Pusat', 567, 'B31-A01-S001', 'STRAPPING BAND 5 MM', 'SB2612A', 60.000000, 'ROLL', 'GRPO-26-1204', '2026-12-04', 567, 'V-DUMMY', 'PT Pemasok Dummy', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(3075, 'bai', 'GRPO-260000016', '2026-10-10', 'GRPO', 'PINPS01', NULL, 568, 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2611', 1000.000000, 'KG', '260000016', '2026-10-10', 568, 'V-00123', 'PT KIMIA SENTOSA', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-15 17:13:32', '2026-12-15 17:13:32'),
(3076, 'bai', 'GRPO-GRPO-26-0458', '2026-10-29', 'GRPO', 'PINPS01', NULL, 549, 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'GR2610B', 500.000000, 'KG', 'GRPO-26-0458', '2026-10-29', 549, 'V-00123', 'PT KIMIA SENTOSA', 'otomatis dari GRPO (langsung ke warehouse)', 'GRPO', '2026-12-15 17:47:08', '2026-12-15 17:47:08');

-- --------------------------------------------------------

--
-- Table structure for table `list_proses`
--

CREATE TABLE `list_proses` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_list` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group` int NOT NULL,
  `proses_id` int NOT NULL,
  `description` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `show_n` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'tombol Bahan Baku New',
  `show_r` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'tombol Bahan Baku Reproses',
  `show_h` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'tombol Hasil Jadi',
  `src_n` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'sumber Bahan New (CSV jenis lot)',
  `src_r` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'sumber Bahan Reproses (CSV jenis lot)',
  `bahan_filter` varchar(4000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan_filter_r` varchar(4000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'filter item bahan Reproses (CSV)',
  `nama_departemen` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pt` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `hasil_filter` varchar(4000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'filter item hasil jadi (CSV, AWALAN*)',
  `ambil_dari` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Bahan WIP diambil dari: HJ:nn hasil jadi proses nn, NP:nn nilai proses nn',
  `ambil_dari_r` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Sumber Bahan R: WH stock warehouse, NP:nn lot proses nn'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `list_proses`
--

INSERT INTO `list_proses` (`id`, `departemen`, `noid_list`, `group`, `proses_id`, `description`, `show_n`, `show_r`, `show_h`, `src_n`, `src_r`, `bahan_filter`, `bahan_filter_r`, `nama_departemen`, `pt`, `note`, `status`, `created_at`, `updated_at`, `hasil_filter`, `ambil_dari`, `ambil_dari_r`) VALUES
(13, 'b003', 'SAN001', 1, 1, 'PN1', 1, 0, 0, 'WH', '', '155-A01-0001,155-A01-0002,155-A01-0003,155-A01-0004,155-A01-0005,155-A01-0006,155-A01-0007,155-A02-0001,155-A03-0001,155-A03-0002,155-A03-0003,155-B01-0001,155-B01-0002,155-B01-0003,155-B01-0004,155-B02-0001,155-C01-1001,155-C01-2001,155-C01-3001,155-C01-5001,155-C02-1001,155-C02-2002,155-C02-3001,155-C03-2001,155-C03-4001,155-C04-0001,155-C04-0002,B11-A01-2001,B11-A01-A001,B11-A01-C001,B11-A01-C002,B11-A01-G001,B11-A01-G002,B11-A01-O001,B11-A01-O002,B11-A01-P001,B11-A01-S001,B11-A01-S002,B11-A01-S003,B11-A01-S004,B11-A01-S005,B11-A01-T001,B11-A02-C001,B11-A02-C002,B11-A02-C003,B11-A02-S001,B11-A02-S002,B21-A01-B001,B21-A01-G001,B21-A01-G002,B21-A01-H001,B21-A01-S001,B21-A01-S002,B21-A01-S003,B21-B01-M001,B31-A01-P001,B31-A01-P002,B31-A01-S001,B31-A02-P001,B31-A02-P002,B31-A02-P003,B31-A02-P005,B31-A03-P001,B31-A03-P002,B31-A03-P003,B31-A03-P004,B31-A03-P005,B31-A03-P006,B31-A04-P001,B31-A04-P002,B31-A04-P003,B31-A05-K001,B31-A05-P001,B31-A05-P002,B31-A05-P003,B31-A05-P004,B31-A05-P005,B31-A05-P006,B31-A05-P007,B31-A05-P008,B31-A05-P009,B31-A05-P010,B31-A05-P011,B31-A05-P012,B31-A05-P013,B31-A05-P014,B31-A06-P001,B31-A06-P002,B31-A06-P003,B31-A06-P004,B31-A06-P005,B31-A06-P006,B31-A06-P007,B31-A06-P008,B31-A06-P009,B31-A06-P010,B31-A06-P011,B31-B01-K001,B31-B01-W001,B31-B01-W002,B31-B01-W003,B31-B01-W004,B31-B01-W005,B31-B01-W006,B31-B01-W007,B31-B01-W008,B31-B01-W009,B31-B01-W010,B31-B01-W011,B31-B01-W012,B31-B01-W013,B31-B01-W014,B31-B01-W015,B31-B01-W016,B31-B02-Z001,B31-C01-B001,B31-C01-B002,B31-C01-B003,B31-C01-B004,B31-C01-B005,B31-C01-B006,B31-C01-B007,B31-C01-B008,B31-C01-B009,B31-C01-B010,B31-C01-B011,B31-C01-D001,B31-C03-D001,B31-D01-F001,B31-D01-F002,B31-D01-T001,B31-E02-L001,B31-E02-L002,B31-E02-L003,B31-E02-L004,B31-E02-L005,B31-E03-B001,B31-E03-J001,B31-E03-K001,B31-E03-T001,B31-F01-F001,B31-F03-S001,B31-F04-T001,B31-G01-B001,B31-G01-B002,B31-G01-B003,B31-G01-B004,B31-G01-C001,B31-G01-E001,B31-G01-E002,B31-G01-E003,B31-G01-G001,B31-G01-H001,B31-G01-I001,B31-G01-K001,B31-G01-P001,B31-G01-R001,B31-G01-R002,B31-G01-R003,B31-G01-R004,B31-G01-T001,B31-G01-Y001,B31-G01-Y002,B31-G01-Y003,B31-H01-K001,B31-H01-P001,B90-A001,B90-A002,B90-A003,B91-A001,B91-A002,B91-B001,B91-B002,B91-B003', '155-A01-0001,155-A01-0002,155-A01-0003,155-A01-0004,155-A01-0005,155-A01-0006,155-A01-0007,155-A02-0001,155-A03-0001,155-A03-0002,155-A03-0003,155-B01-0001,155-B01-0002,155-B01-0003,155-B01-0004,155-B02-0001,155-C01-1001,155-C01-2001,155-C01-3001,155-C01-5001,155-C02-1001,155-C02-2002,155-C02-3001,155-C03-2001,155-C03-4001,155-C04-0001,155-C04-0002,B11-A01-2001,B11-A01-A001,B11-A01-C001,B11-A01-C002,B11-A01-G001,B11-A01-G002,B11-A01-O001,B11-A01-O002,B11-A01-P001,B11-A01-S001,B11-A01-S002,B11-A01-S003,B11-A01-S004,B11-A01-S005,B11-A01-T001,B11-A02-C001,B11-A02-C002,B11-A02-C003,B11-A02-S001,B11-A02-S002,B21-A01-B001,B21-A01-G001,B21-A01-G002,B21-A01-H001,B21-A01-S001,B21-A01-S002,B21-A01-S003,B21-B01-M001,B31-A01-P001,B31-A01-P002,B31-A01-S001,B31-A02-P001,B31-A02-P002,B31-A02-P003,B31-A02-P005,B31-A03-P001,B31-A03-P002,B31-A03-P003,B31-A03-P004,B31-A03-P005,B31-A03-P006,B31-A04-P001,B31-A04-P002,B31-A04-P003,B31-A05-K001,B31-A05-P001,B31-A05-P002,B31-A05-P003,B31-A05-P004,B31-A05-P005,B31-A05-P006,B31-A05-P007,B31-A05-P008,B31-A05-P009,B31-A05-P010,B31-A05-P011,B31-A05-P012,B31-A05-P013,B31-A05-P014,B31-A06-P001,B31-A06-P002,B31-A06-P003,B31-A06-P004,B31-A06-P005,B31-A06-P006,B31-A06-P007,B31-A06-P008,B31-A06-P009,B31-A06-P010,B31-A06-P011,B31-B01-K001,B31-B01-W001,B31-B01-W002,B31-B01-W003,B31-B01-W004,B31-B01-W005,B31-B01-W006,B31-B01-W007,B31-B01-W008,B31-B01-W009,B31-B01-W010,B31-B01-W011,B31-B01-W012,B31-B01-W013,B31-B01-W014,B31-B01-W015,B31-B01-W016,B31-B02-Z001,B31-C01-B001,B31-C01-B002,B31-C01-B003,B31-C01-B004,B31-C01-B005,B31-C01-B006,B31-C01-B007,B31-C01-B008,B31-C01-B009,B31-C01-B010,B31-C01-B011,B31-C01-D001,B31-C03-D001,B31-D01-F001,B31-D01-F002,B31-D01-T001,B31-E02-L001,B31-E02-L002,B31-E02-L003,B31-E02-L004,B31-E02-L005,B31-E03-B001,B31-E03-J001,B31-E03-K001,B31-E03-T001,B31-F01-F001,B31-F03-S001,B31-F04-T001,B31-G01-B001,B31-G01-B002,B31-G01-B003,B31-G01-B004,B31-G01-C001,B31-G01-E001,B31-G01-E002,B31-G01-E003,B31-G01-G001,B31-G01-H001,B31-G01-I001,B31-G01-K001,B31-G01-P001,B31-G01-R001,B31-G01-R002,B31-G01-R003,B31-G01-R004,B31-G01-T001,B31-G01-Y001,B31-G01-Y002,B31-G01-Y003,B31-H01-K001,B31-H01-P001,B90-A001,B90-A002,B90-A003,B91-A001,B91-A002,B91-B001,B91-B002,B91-B003', 'saccharin', 'bai', '', NULL, '2026-11-24 15:39:07', '2026-11-25 10:45:36', '', NULL, NULL),
(14, 'b003', 'SAN002', 1, 2, 'TK Carbon', 1, 0, 0, '', '', 'B11*,B21*', '', 'saccharin', 'bai', '', NULL, '2026-11-24 15:41:09', '2026-12-15 14:09:10', '', 'WH', ''),
(15, 'b003', 'SAN003', 1, 3, 'TK Filter Press', 0, 0, 0, '', '', '', '', 'saccharin', 'bai', '', NULL, '2026-11-25 10:13:54', '2026-11-25 10:13:54', NULL, NULL, NULL),
(16, 'b003', 'SAN004', 1, 4, 'TK Penampung', 0, 0, 0, '', '', '', '', 'saccharin', 'bai', '', NULL, '2026-11-25 10:14:25', '2026-11-25 10:14:39', NULL, NULL, NULL),
(17, 'b003', 'SAN005', 1, 5, 'TK Vacum', 0, 1, 0, '', 'WH,OUT7', '', 'B91-A001,B91-A002', 'saccharin', 'bai', '', NULL, '2026-11-25 10:15:54', '2026-12-02 16:30:19', '', NULL, NULL),
(18, 'b003', 'SAN006', 1, 6, 'TK Crystal', 0, 0, 0, '', '', '', '', 'saccharin', 'bai', '', NULL, '2026-11-25 10:16:25', '2026-11-25 10:16:25', NULL, NULL, NULL),
(19, 'b003', 'SAN007', 1, 7, 'CF', 0, 0, 1, '', '', '', '', 'saccharin', 'bai', '', NULL, '2026-11-25 10:17:11', '2026-11-25 10:52:18', 'B91-A001*,B91-A002*', NULL, NULL),
(20, 'b003', 'SAN008', 1, 8, 'Ayakan Bibit', 1, 1, 1, 'WH', 'WH', 'B91*,B31*', 'B91*', 'saccharin', 'bai', '', NULL, '2026-11-25 10:28:38', '2026-11-25 14:19:57', 'B91-B002*,B91-B001*,B91-B003*', NULL, NULL),
(21, 'b003', 'SAN009', 1, 9, 'FBD', 1, 1, 0, '', '', '', 'B31*', 'saccharin', 'bai', '', NULL, '2026-11-25 10:30:52', '2026-12-15 15:24:09', '', '', ''),
(22, 'b003', 'SAN010', 1, 10, 'Ayakan 4', 0, 0, 0, '', '', '', '', 'packing', 'bai', '', NULL, '2026-11-25 10:31:33', '2026-11-25 10:31:47', NULL, NULL, NULL),
(23, 'b003', 'B003_011', 1, 11, 'Area Pack', 1, 1, 0, 'WH', '', 'B31*', '155*,B31*', 'saccharin', 'bai', '', NULL, '2026-11-25 10:32:41', '2026-12-15 15:24:50', '', '', 'WH'),
(24, 'b003', 'SAN012', 1, 12, 'QC-Finnish Goods', 0, 0, 1, '', '', '', '', 'saccharin', 'bai', '', NULL, '2026-11-25 10:33:31', '2026-11-25 10:37:59', '155-B01*,155-B02*', NULL, NULL),
(26, 'b001', 'PA001', 1, 1, 'FILLING', 1, 1, 1, 'WH', 'WH', 'B90*,W155*', '155*,B90-KA05-P001,B90-KA05-P002,B90-KA05-P005,B90-KA05-P006,W155*', 'packing bai', 'bai', '', NULL, '2026-12-03 10:28:58', '2026-12-06 05:34:30', 'W1A01*,W1A04*', 'WH', 'WH'),
(27, 'b001', 'PA002', 1, 2, 'Packaging Box', 1, 1, 1, 'WH', 'WH', 'B90*,W155*,B31*', 'W155*,B90*,155*', 'packing bai', 'bai', '', NULL, '2026-12-03 10:29:58', '2026-12-14 17:28:10', '155-A03*,155-B02*,1A01*,1A02*,1A03*,1A04*,1B01*,1B02*,1B03*,1C01*,1C02*,1D01*,1D02*', 'WH', 'WH'),
(28, 'b002', 'CYN001', 1, 1, 'PN1', 1, 0, 0, 'WH', '', 'B11-A02-C003,B11-A01-S001,B11-A01-C001,B11-A01-A001', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, NULL),
(29, 'b002', 'CYN002', 1, 2, 'TK Carbon', 0, 0, 0, '', '', '', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, NULL),
(30, 'b002', 'CYN003', 1, 3, 'TK Filter Press', 0, 0, 0, '', '', '', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, NULL),
(31, 'b002', 'CYN004', 1, 4, 'TK Penampung', 0, 0, 0, '', '', '', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, NULL),
(32, 'b002', 'CYN005', 1, 5, 'TK Vacum', 0, 1, 0, '', 'WH,OUT7', '', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, NULL),
(33, 'b002', 'CYN006', 1, 6, 'TK Crystal', 0, 0, 0, '', '', '', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', 'B92-A001*,B92-A002*', NULL, NULL),
(34, 'b002', 'CYN007', 1, 7, 'CF', 0, 0, 1, '', '', '', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', 'B92-A001*,B92-A002*', NULL, NULL),
(35, 'b002', 'CYN008', 1, 8, 'Ayakan Bibit', 1, 1, 1, 'WH', 'WH', 'B92*,B31*', 'B92*', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', 'B92-B001*,B92-B002*,B92-B003*', NULL, NULL),
(36, 'b002', 'CYN009', 1, 9, 'FBD', 1, 0, 0, '', '', '', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, NULL),
(37, 'b002', 'CYN010', 1, 10, 'Ayakan 4', 0, 0, 0, '', '', '', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, NULL),
(38, 'b002', 'CYN011', 1, 11, 'Area Pack', 1, 0, 0, 'WH', '', 'B31*', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, NULL),
(39, 'b002', 'CYN012', 1, 12, 'QC-Finnish Goods', 0, 0, 1, '', '', '', '', 'cyclamate', 'bai', NULL, NULL, '2026-12-08 08:17:21', '2026-12-08 08:17:21', '155-A01*,155-A02*', NULL, NULL),
(40, 'b001', 'PA000', 1, 0, 'MIXING', 1, 0, 1, 'WH', 'WH', '155-A02-0001,155-B02-0001,B11-A01-T001', '155-A02-0001,155-B02-0001,B11-A01-T001', 'packing bai', 'bai', 'Proses Awal P00 Mixing (otomatis v17.36)', NULL, '2026-12-13 22:30:06', '2026-12-13 22:30:06', 'B90-A001,B90-A002,B90-A003', 'WH', 'WH');

-- --------------------------------------------------------

--
-- Table structure for table `login_token`
--

CREATE TABLE `login_token` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `purpose` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'login' COMMENT 'login / verify',
  `code_hash` char(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'HMAC kode 6 digit',
  `token_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'SHA-256 token link',
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint NOT NULL DEFAULT '0',
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `ip` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lot_komposisi`
--

CREATE TABLE `lot_komposisi` (
  `id` int NOT NULL,
  `lot_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'OUTn|id (hasil proses) / WH|id (Stock Warehouse)',
  `asal_key` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'lot hasil proses asal (OUTn|id) — baris cermin Stock Warehouse',
  `lot_code` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'kode lot / batch',
  `lot_item` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'item lot',
  `lot_qty` decimal(20,6) NOT NULL DEFAULT '0.000000' COMMENT 'qty lot',
  `src` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'TREASURE' COMMENT 'TREASURE / STOCK_AWAL / ADJUST / FG',
  `departemen` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_no` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'No Proses / No Dokumen asal',
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'bahan baku asal',
  `frac` decimal(24,12) NOT NULL DEFAULT '0.000000000000' COMMENT 'qty bahan per 1 qty lot',
  `qty` decimal(20,6) NOT NULL DEFAULT '0.000000' COMMENT 'qty bahan untuk seluruh lot',
  `pct` decimal(9,4) NOT NULL DEFAULT '0.0000' COMMENT '% dari total bahan lot',
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='komposisi bahan baku asal per lot (reproses / saldo WIP)';

--
-- Dumping data for table `lot_komposisi`
--

INSERT INTO `lot_komposisi` (`id`, `lot_key`, `asal_key`, `lot_code`, `lot_item`, `lot_qty`, `src`, `departemen`, `doc_no`, `item_code`, `frac`, `qty`, `pct`, `updated_at`) VALUES
(25069, 'OUT5|6', 'OUT5|6', 'B91-A001/1/N/16/P07C-01-041126-001', 'B91-A001', 650.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A01-2001', 0.925925925926, 601.851852, 71.5564, '2026-12-15 15:46:31'),
(25070, 'OUT5|6', 'OUT5|6', 'B91-A001/1/N/16/P07C-01-041126-001', 'B91-A001', 650.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A01-A001', 0.013888888889, 9.027778, 1.0733, '2026-12-15 15:46:31'),
(25071, 'OUT5|6', 'OUT5|6', 'B91-A001/1/N/16/P07C-01-041126-001', 'B91-A001', 650.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A02-C001', 0.354166666667, 230.208333, 27.3703, '2026-12-15 15:46:31'),
(25072, 'OUT5|7', 'OUT5|7', 'B91-A002/1/N/16/P07C-01-041126-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A01-2001', 0.925925925926, 398.148148, 71.5564, '2026-12-15 15:46:31'),
(25073, 'OUT5|7', 'OUT5|7', 'B91-A002/1/N/16/P07C-01-041126-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A01-A001', 0.013888888889, 5.972222, 1.0733, '2026-12-15 15:46:31'),
(25074, 'OUT5|7', 'OUT5|7', 'B91-A002/1/N/16/P07C-01-041126-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A02-C001', 0.354166666667, 152.291667, 27.3703, '2026-12-15 15:46:31'),
(25075, 'OUT5|37', 'OUT5|37', 'B92-A001/1/N/16/P07A-01-021126-002', 'B92-A001', 850.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A02-C003', 0.400000000000, 340.000000, 40.0000, '2026-12-15 15:46:31'),
(25076, 'OUT5|37', 'OUT5|37', 'B92-A001/1/N/16/P07A-01-021126-002', 'B92-A001', 850.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-S001', 0.446153846154, 379.230769, 44.6154, '2026-12-15 15:46:31'),
(25077, 'OUT5|37', 'OUT5|37', 'B92-A001/1/N/16/P07A-01-021126-002', 'B92-A001', 850.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-C001', 0.146153846154, 124.230769, 14.6154, '2026-12-15 15:46:31'),
(25078, 'OUT5|37', 'OUT5|37', 'B92-A001/1/N/16/P07A-01-021126-002', 'B92-A001', 850.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-A001', 0.007692307692, 6.538462, 0.7692, '2026-12-15 15:46:31'),
(25079, 'OUT5|38', 'OUT5|38', 'B92-A002/1/N/16/P07A-01-021126-002', 'B92-A002', 450.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A02-C003', 0.400000000000, 180.000000, 40.0000, '2026-12-15 15:46:31'),
(25080, 'OUT5|38', 'OUT5|38', 'B92-A002/1/N/16/P07A-01-021126-002', 'B92-A002', 450.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-S001', 0.446153846154, 200.769231, 44.6154, '2026-12-15 15:46:31'),
(25081, 'OUT5|38', 'OUT5|38', 'B92-A002/1/N/16/P07A-01-021126-002', 'B92-A002', 450.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-C001', 0.146153846154, 65.769231, 14.6154, '2026-12-15 15:46:31'),
(25082, 'OUT5|38', 'OUT5|38', 'B92-A002/1/N/16/P07A-01-021126-002', 'B92-A002', 450.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-A001', 0.007692307692, 3.461538, 0.7692, '2026-12-15 15:46:31'),
(25083, 'OUT5|77', 'OUT5|77', 'B91-A001/1/N/16/P07A-01-151226-001', 'B91-A001', 875.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A01-2001', 0.915254237288, 800.847458, 73.3945, '2026-12-15 15:46:31'),
(25084, 'OUT5|77', 'OUT5|77', 'B91-A001/1/N/16/P07A-01-151226-001', 'B91-A001', 875.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A02-C001', 0.324152542373, 283.633475, 25.9939, '2026-12-15 15:46:31'),
(25085, 'OUT5|77', 'OUT5|77', 'B91-A001/1/N/16/P07A-01-151226-001', 'B91-A001', 875.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A01-A001', 0.007627118644, 6.673729, 0.6116, '2026-12-15 15:46:31'),
(25086, 'OUT5|78', 'OUT5|78', 'B91-A002/1/N/16/P07A-01-151226-001', 'B91-A002', 305.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A01-2001', 0.915254237288, 279.152542, 73.3945, '2026-12-15 15:46:31'),
(25087, 'OUT5|78', 'OUT5|78', 'B91-A002/1/N/16/P07A-01-151226-001', 'B91-A002', 305.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A02-C001', 0.324152542373, 98.866525, 25.9939, '2026-12-15 15:46:31'),
(25088, 'OUT5|78', 'OUT5|78', 'B91-A002/1/N/16/P07A-01-151226-001', 'B91-A002', 305.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A01-A001', 0.007627118644, 2.326271, 0.6116, '2026-12-15 15:46:31'),
(25089, 'OUT5|79', 'OUT5|79', 'B91-A001/1/N/16/P07A-01-161226-001', 'B91-A001', 750.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A01-2001', 0.847457627119, 635.593220, 71.8649, '2026-12-15 15:46:31'),
(25090, 'OUT5|79', 'OUT5|79', 'B91-A001/1/N/16/P07A-01-161226-001', 'B91-A001', 750.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A02-C001', 0.324152542373, 243.114407, 27.4883, '2026-12-15 15:46:31'),
(25091, 'OUT5|79', 'OUT5|79', 'B91-A001/1/N/16/P07A-01-161226-001', 'B91-A001', 750.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A01-A001', 0.007627118644, 5.720339, 0.6468, '2026-12-15 15:46:31'),
(25092, 'OUT5|80', 'OUT5|80', 'B91-A002/1/N/16/P07A-01-161226-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A01-2001', 0.847457627119, 364.406780, 71.8649, '2026-12-15 15:46:31'),
(25093, 'OUT5|80', 'OUT5|80', 'B91-A002/1/N/16/P07A-01-161226-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A02-C001', 0.324152542373, 139.385593, 27.4883, '2026-12-15 15:46:31'),
(25094, 'OUT5|80', 'OUT5|80', 'B91-A002/1/N/16/P07A-01-161226-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A01-A001', 0.007627118644, 3.279661, 0.6468, '2026-12-15 15:46:31'),
(25095, 'OUT5|81', 'OUT5|81', 'B91-A001/1/N/16/P07A-01-171226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P07-A-171226-01-001', 'B11-A01-2001', 0.905832582767, 1041.707470, 72.1489, '2026-12-15 15:46:31'),
(25096, 'OUT5|81', 'OUT5|81', 'B91-A001/1/N/16/P07A-01-171226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P07-A-171226-01-001', 'B11-A01-A001', 0.010067960370, 11.578154, 0.8019, '2026-12-15 15:46:31'),
(25097, 'OUT5|81', 'OUT5|81', 'B91-A001/1/N/16/P07A-01-171226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P07-A-171226-01-001', 'B11-A02-C001', 0.339603291575, 390.543785, 27.0492, '2026-12-15 15:46:31'),
(25098, 'OUT6|68', 'OUT6|68', 'B91-B001/1/N/16/P08A-01-061126-001', 'B91-B001', 650.000000, 'TREASURE', 'b003', 'P08-A-061126-01-001', 'B11-A01-2001', 0.925925925926, 601.851852, 71.5564, '2026-12-15 15:46:31'),
(25099, 'OUT6|68', 'OUT6|68', 'B91-B001/1/N/16/P08A-01-061126-001', 'B91-B001', 650.000000, 'TREASURE', 'b003', 'P08-A-061126-01-001', 'B11-A01-A001', 0.013888888889, 9.027778, 1.0733, '2026-12-15 15:46:31'),
(25100, 'OUT6|68', 'OUT6|68', 'B91-B001/1/N/16/P08A-01-061126-001', 'B91-B001', 650.000000, 'TREASURE', 'b003', 'P08-A-061126-01-001', 'B11-A02-C001', 0.354166666667, 230.208333, 27.3703, '2026-12-15 15:46:31'),
(25101, 'OUT6|28', 'OUT6|28', 'B92-B001/1/N/16/P08A-01-041126-002', 'B92-B001', 1105.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A02-C003', 0.400000000000, 442.000000, 40.0000, '2026-12-15 15:46:31'),
(25102, 'OUT6|28', 'OUT6|28', 'B92-B001/1/N/16/P08A-01-041126-002', 'B92-B001', 1105.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-S001', 0.446153846154, 493.000000, 44.6154, '2026-12-15 15:46:31'),
(25103, 'OUT6|28', 'OUT6|28', 'B92-B001/1/N/16/P08A-01-041126-002', 'B92-B001', 1105.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-C001', 0.146153846154, 161.500000, 14.6154, '2026-12-15 15:46:31'),
(25104, 'OUT6|28', 'OUT6|28', 'B92-B001/1/N/16/P08A-01-041126-002', 'B92-B001', 1105.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-A001', 0.007692307692, 8.500000, 0.7692, '2026-12-15 15:46:31'),
(25105, 'OUT6|29', 'OUT6|29', 'B92-B003/1/N/16/P08A-01-041126-002', 'B92-B003', 195.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A02-C003', 0.400000000000, 78.000000, 40.0000, '2026-12-15 15:46:31'),
(25106, 'OUT6|29', 'OUT6|29', 'B92-B003/1/N/16/P08A-01-041126-002', 'B92-B003', 195.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-S001', 0.446153846154, 87.000000, 44.6154, '2026-12-15 15:46:31'),
(25107, 'OUT6|29', 'OUT6|29', 'B92-B003/1/N/16/P08A-01-041126-002', 'B92-B003', 195.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-C001', 0.146153846154, 28.500000, 14.6154, '2026-12-15 15:46:31'),
(25108, 'OUT6|29', 'OUT6|29', 'B92-B003/1/N/16/P08A-01-041126-002', 'B92-B003', 195.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-A001', 0.007692307692, 1.500000, 0.7692, '2026-12-15 15:46:31'),
(25109, 'OUT6|69', 'OUT6|69', 'B91-A001/1/N/16/P08A-01-181226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P08-A-181226-01-001', 'B11-A01-2001', 0.905832582767, 1041.707470, 72.1489, '2026-12-15 15:46:31'),
(25110, 'OUT6|69', 'OUT6|69', 'B91-A001/1/N/16/P08A-01-181226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P08-A-181226-01-001', 'B11-A01-A001', 0.010067960370, 11.578154, 0.8019, '2026-12-15 15:46:31'),
(25111, 'OUT6|69', 'OUT6|69', 'B91-A001/1/N/16/P08A-01-181226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P08-A-181226-01-001', 'B11-A02-C001', 0.339603291575, 390.543785, 27.0492, '2026-12-15 15:46:31'),
(25112, 'OUT7|3', 'OUT7|3', 'P12-A-081126-01-001-155-B02-0001-001', '155-B02-0001', 650.000000, 'FG', 'b003', 'P12-A-081126-01-001', '155-B02-0001', 1.000000000000, 650.000000, 100.0000, '2026-12-15 15:46:31'),
(25113, 'OUT7|20', 'OUT7|20', 'P12-A-061126-01-002-155-A02-0001-001', '155-A02-0001', 1300.000000, 'FG', 'b002', 'P12-A-061126-01-002', '155-A02-0001', 1.000000000000, 1300.000000, 100.0000, '2026-12-15 15:46:31'),
(25114, 'OUT7|40', 'OUT7|40', 'P12-A-161226-01-001-155-B01-0003-001', '155-B01-0003', 875.000000, 'FG', 'b003', 'P12-A-161226-01-001', '155-B01-0003', 1.000000000000, 875.000000, 100.0000, '2026-12-15 15:46:31'),
(25115, 'OUT7|41', 'OUT7|41', 'P12-A-151226-01-001-155-B01-0002-001', '155-B01-0002', 750.000000, 'FG', 'b003', 'P12-A-151226-01-001', '155-B01-0002', 1.000000000000, 750.000000, 100.0000, '2026-12-15 15:46:31'),
(25116, 'OUT7|42', 'OUT7|42', 'P12-A-181226-01-001-155-B01-0003-001', '155-B01-0003', 1150.000000, 'FG', 'b003', 'P12-A-181226-01-001', '155-B01-0003', 1.000000000000, 1150.000000, 100.0000, '2026-12-15 15:46:31'),
(25117, 'OUT7|43', 'OUT7|43', 'P12-A-181226-01-002-155-B01-0003-001', '155-B01-0003', 100.000000, 'FG', 'b003', 'P12-A-181226-01-002', '155-B01-0003', 1.000000000000, 100.000000, 100.0000, '2026-12-15 15:46:31'),
(25118, 'OUT8|3', 'OUT8|3', 'W1A04/1/N/3/P01A-01-061226-001', 'W1A04', 856.000000, 'TREASURE', 'b001', 'P01-A-061226-01-001', '155-A02-0001', 0.934579439252, 800.000000, 93.4519, '2026-12-15 15:46:31'),
(25119, 'OUT8|3', 'OUT8|3', 'W1A04/1/N/3/P01A-01-061226-001', 'W1A04', 856.000000, 'TREASURE', 'b001', 'P01-A-061226-01-001', '155-B02-0001', 0.065420560748, 56.000000, 6.5416, '2026-12-15 15:46:31'),
(25120, 'OUT8|3', 'OUT8|3', 'W1A04/1/N/3/P01A-01-061226-001', 'W1A04', 856.000000, 'TREASURE', 'b001', 'P01-A-061226-01-001', 'B31-A05-P006', 0.000046728972, 0.040000, 0.0047, '2026-12-15 15:46:31'),
(25121, 'OUT8|3', 'OUT8|3', 'W1A04/1/N/3/P01A-01-061226-001', 'W1A04', 856.000000, 'TREASURE', 'b001', 'P01-A-061226-01-001', 'B31-A03-P001', 0.000017523364, 0.015000, 0.0018, '2026-12-15 15:46:31'),
(25122, 'OUT8|24', 'OUT8|24', 'W1A04/1/N/3/P01A-01-131226-001', 'W1A04', 94.000000, 'TREASURE', 'b001', 'P01-A-131226-01-001', '155-A02-0001', 0.934579439252, 87.850467, 93.4579, '2026-12-15 15:46:31'),
(25123, 'OUT8|24', 'OUT8|24', 'W1A04/1/N/3/P01A-01-131226-001', 'W1A04', 94.000000, 'TREASURE', 'b001', 'P01-A-131226-01-001', '155-B02-0001', 0.065420560748, 6.149533, 6.5421, '2026-12-15 15:46:31'),
(25124, 'OUT9|1', 'OUT9|1', 'P02-A-061226-01-001-1A04-001', '1A04', 846.000000, 'FG', 'b001', 'P02-A-061226-01-001', '1A04', 1.000000000000, 846.000000, 100.0000, '2026-12-15 15:46:31'),
(25125, 'OUT9|24', 'OUT9|24', 'P02-A-141226-01-001-1A04-001', '1A04', 94.000000, 'FG', 'b001', 'P02-A-141226-01-001', '1A04', 1.000000000000, 94.000000, 100.0000, '2026-12-15 15:46:31'),
(25126, 'OUT10|1', 'OUT10|1', 'B90-A002/1/N/16/P00A-01-131226-001', 'B90-A002', 107.000000, 'TREASURE', 'b001', 'P00-A-131226-01-001', '155-A02-0001', 0.934579439252, 100.000000, 93.4579, '2026-12-15 15:46:31'),
(25127, 'OUT10|1', 'OUT10|1', 'B90-A002/1/N/16/P00A-01-131226-001', 'B90-A002', 107.000000, 'TREASURE', 'b001', 'P00-A-131226-01-001', '155-B02-0001', 0.065420560748, 7.000000, 6.5421, '2026-12-15 15:46:31'),
(25128, 'WH|973', NULL, 'SALDO-TP', 'B91-A001', 300.000000, 'STOCK_AWAL', '', 'SAW-011126', 'B11-A01-2001', 0.833333333333, 250.000000, 80.6452, '2026-12-15 15:46:31'),
(25129, 'WH|973', NULL, 'SALDO-TP', 'B91-A001', 300.000000, 'STOCK_AWAL', '', 'SAW-011126', 'B11-A02-C001', 0.200000000000, 60.000000, 19.3548, '2026-12-15 15:46:31'),
(25130, 'WH|974', NULL, 'SALDO-LQ', 'B91-A002', 500.000000, 'STOCK_AWAL', '', 'SAW-011126', 'B11-A01-2001', 0.800000000000, 400.000000, 80.0000, '2026-12-15 15:46:31'),
(25131, 'WH|974', NULL, 'SALDO-LQ', 'B91-A002', 500.000000, 'STOCK_AWAL', '', 'SAW-011126', 'B11-A01-A001', 0.200000000000, 100.000000, 20.0000, '2026-12-15 15:46:31'),
(25132, 'WH|997', 'OUT5|6', 'P07C-01-041126-001', 'B91-A001', 650.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A01-2001', 0.925925925926, 601.851852, 71.5564, '2026-12-15 15:46:31'),
(25133, 'WH|997', 'OUT5|6', 'P07C-01-041126-001', 'B91-A001', 650.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A01-A001', 0.013888888889, 9.027778, 1.0733, '2026-12-15 15:46:31'),
(25134, 'WH|997', 'OUT5|6', 'P07C-01-041126-001', 'B91-A001', 650.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A02-C001', 0.354166666667, 230.208333, 27.3703, '2026-12-15 15:46:31'),
(25135, 'WH|998', 'OUT5|7', 'P07C-01-041126-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A01-2001', 0.925925925926, 398.148148, 71.5564, '2026-12-15 15:46:31'),
(25136, 'WH|998', 'OUT5|7', 'P07C-01-041126-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A01-A001', 0.013888888889, 5.972222, 1.0733, '2026-12-15 15:46:31'),
(25137, 'WH|998', 'OUT5|7', 'P07C-01-041126-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-C-041126-01-001', 'B11-A02-C001', 0.354166666667, 152.291667, 27.3703, '2026-12-15 15:46:31'),
(25138, 'WH|1377', NULL, '1LISUIUR', 'B90-A002', 400.000000, 'STOCK_AWAL', '', 'SAW-031226', '155-B02-0001', 0.065420560000, 26.168224, 6.5421, '2026-12-15 15:46:31'),
(25139, 'WH|1377', NULL, '1LISUIUR', 'B90-A002', 400.000000, 'STOCK_AWAL', '', 'SAW-031226', '155-A02-0001', 0.934579440000, 373.831776, 93.4579, '2026-12-15 15:46:31'),
(25140, 'WH|1826', NULL, 'P01A-061226-001', 'B90-A002', 0.000000, 'ADJUST', '', '', '155-A02-0001', 0.934579439252, 0.000000, 93.4579, '2026-12-15 15:46:31'),
(25141, 'WH|1826', NULL, 'P01A-061226-001', 'B90-A002', 0.000000, 'ADJUST', '', '', '155-B02-0001', 0.065420560748, 0.000000, 6.5421, '2026-12-15 15:46:31'),
(25142, 'WH|1916', 'OUT7|3', 'P12-A-081126-01-001-155-B02-0001-001', '155-B02-0001', 650.000000, 'FG', 'b003', 'P12-A-081126-01-001', '155-B02-0001', 1.000000000000, 650.000000, 100.0000, '2026-12-15 15:46:31'),
(25143, 'WH|1972', 'OUT8|3', 'P01A-01-061226-001', 'W1A04', 856.000000, 'TREASURE', 'b001', 'P01-A-061226-01-001', '155-A02-0001', 0.934579439252, 800.000000, 93.4519, '2026-12-15 15:46:31'),
(25144, 'WH|1972', 'OUT8|3', 'P01A-01-061226-001', 'W1A04', 856.000000, 'TREASURE', 'b001', 'P01-A-061226-01-001', '155-B02-0001', 0.065420560748, 56.000000, 6.5416, '2026-12-15 15:46:31'),
(25145, 'WH|1972', 'OUT8|3', 'P01A-01-061226-001', 'W1A04', 856.000000, 'TREASURE', 'b001', 'P01-A-061226-01-001', 'B31-A05-P006', 0.000046728972, 0.040000, 0.0047, '2026-12-15 15:46:31'),
(25146, 'WH|1972', 'OUT8|3', 'P01A-01-061226-001', 'W1A04', 856.000000, 'TREASURE', 'b001', 'P01-A-061226-01-001', 'B31-A03-P001', 0.000017523364, 0.015000, 0.0018, '2026-12-15 15:46:31'),
(25147, 'WH|2008', 'OUT9|1', 'P02-A-061226-01-001-1A04-001', '1A04', 846.000000, 'FG', 'b001', 'P02-A-061226-01-001', '1A04', 1.000000000000, 846.000000, 100.0000, '2026-12-15 15:46:31'),
(25148, 'WH|2058', 'OUT5|37', 'P07A-01-021126-002', 'B92-A001', 850.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A02-C003', 0.400000000000, 340.000000, 40.0000, '2026-12-15 15:46:31'),
(25149, 'WH|2058', 'OUT5|37', 'P07A-01-021126-002', 'B92-A001', 850.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-S001', 0.446153846154, 379.230769, 44.6154, '2026-12-15 15:46:31'),
(25150, 'WH|2058', 'OUT5|37', 'P07A-01-021126-002', 'B92-A001', 850.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-C001', 0.146153846154, 124.230769, 14.6154, '2026-12-15 15:46:31'),
(25151, 'WH|2058', 'OUT5|37', 'P07A-01-021126-002', 'B92-A001', 850.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-A001', 0.007692307692, 6.538462, 0.7692, '2026-12-15 15:46:31'),
(25152, 'WH|2059', 'OUT5|38', 'P07A-01-021126-002', 'B92-A002', 450.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A02-C003', 0.400000000000, 180.000000, 40.0000, '2026-12-15 15:46:31'),
(25153, 'WH|2059', 'OUT5|38', 'P07A-01-021126-002', 'B92-A002', 450.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-S001', 0.446153846154, 200.769231, 44.6154, '2026-12-15 15:46:31'),
(25154, 'WH|2059', 'OUT5|38', 'P07A-01-021126-002', 'B92-A002', 450.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-C001', 0.146153846154, 65.769231, 14.6154, '2026-12-15 15:46:31'),
(25155, 'WH|2059', 'OUT5|38', 'P07A-01-021126-002', 'B92-A002', 450.000000, 'TREASURE', 'b002', 'P07-A-021126-01-002', 'B11-A01-A001', 0.007692307692, 3.461538, 0.7692, '2026-12-15 15:46:31'),
(25156, 'WH|2280', 'OUT6|28', 'P08A-01-041126-002', 'B92-B001', 1105.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A02-C003', 0.400000000000, 442.000000, 40.0000, '2026-12-15 15:46:31'),
(25157, 'WH|2280', 'OUT6|28', 'P08A-01-041126-002', 'B92-B001', 1105.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-S001', 0.446153846154, 493.000000, 44.6154, '2026-12-15 15:46:31'),
(25158, 'WH|2280', 'OUT6|28', 'P08A-01-041126-002', 'B92-B001', 1105.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-C001', 0.146153846154, 161.500000, 14.6154, '2026-12-15 15:46:31'),
(25159, 'WH|2280', 'OUT6|28', 'P08A-01-041126-002', 'B92-B001', 1105.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-A001', 0.007692307692, 8.500000, 0.7692, '2026-12-15 15:46:31'),
(25160, 'WH|2281', 'OUT6|29', 'P08A-01-041126-002', 'B92-B003', 195.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A02-C003', 0.400000000000, 78.000000, 40.0000, '2026-12-15 15:46:31'),
(25161, 'WH|2281', 'OUT6|29', 'P08A-01-041126-002', 'B92-B003', 195.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-S001', 0.446153846154, 87.000000, 44.6154, '2026-12-15 15:46:31'),
(25162, 'WH|2281', 'OUT6|29', 'P08A-01-041126-002', 'B92-B003', 195.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-C001', 0.146153846154, 28.500000, 14.6154, '2026-12-15 15:46:31'),
(25163, 'WH|2281', 'OUT6|29', 'P08A-01-041126-002', 'B92-B003', 195.000000, 'TREASURE', 'b002', 'P08-A-041126-01-002', 'B11-A01-A001', 0.007692307692, 1.500000, 0.7692, '2026-12-15 15:46:31'),
(25164, 'WH|2522', 'OUT7|20', 'P12-A-061126-01-002-155-A02-0001-001', '155-A02-0001', 1300.000000, 'FG', 'b002', 'P12-A-061126-01-002', '155-A02-0001', 1.000000000000, 1300.000000, 100.0000, '2026-12-15 15:46:31'),
(25165, 'WH|3980', 'OUT10|1', 'P00A-01-131226-001', 'B90-A002', 107.000000, 'TREASURE', 'b001', 'P00-A-131226-01-001', '155-A02-0001', 0.934579439252, 100.000000, 93.4579, '2026-12-15 15:46:31'),
(25166, 'WH|3980', 'OUT10|1', 'P00A-01-131226-001', 'B90-A002', 107.000000, 'TREASURE', 'b001', 'P00-A-131226-01-001', '155-B02-0001', 0.065420560748, 7.000000, 6.5421, '2026-12-15 15:46:31'),
(25167, 'WH|3990', 'OUT8|24', 'P01A-01-131226-001', 'W1A04', 94.000000, 'TREASURE', 'b001', 'P01-A-131226-01-001', '155-A02-0001', 0.934579439252, 87.850467, 93.4579, '2026-12-15 15:46:31'),
(25168, 'WH|3990', 'OUT8|24', 'P01A-01-131226-001', 'W1A04', 94.000000, 'TREASURE', 'b001', 'P01-A-131226-01-001', '155-B02-0001', 0.065420560748, 6.149533, 6.5421, '2026-12-15 15:46:31'),
(25169, 'WH|4087', 'OUT9|24', 'P02-A-141226-01-001-1A04-001', '1A04', 94.000000, 'FG', 'b001', 'P02-A-141226-01-001', '1A04', 1.000000000000, 94.000000, 100.0000, '2026-12-15 15:46:31'),
(25170, 'WH|4351', 'OUT6|68', 'P08A-01-061126-001', 'B91-B001', 650.000000, 'TREASURE', 'b003', 'P08-A-061126-01-001', 'B11-A01-2001', 0.925925925926, 601.851852, 71.5564, '2026-12-15 15:46:31'),
(25171, 'WH|4351', 'OUT6|68', 'P08A-01-061126-001', 'B91-B001', 650.000000, 'TREASURE', 'b003', 'P08-A-061126-01-001', 'B11-A01-A001', 0.013888888889, 9.027778, 1.0733, '2026-12-15 15:46:31'),
(25172, 'WH|4351', 'OUT6|68', 'P08A-01-061126-001', 'B91-B001', 650.000000, 'TREASURE', 'b003', 'P08-A-061126-01-001', 'B11-A02-C001', 0.354166666667, 230.208333, 27.3703, '2026-12-15 15:46:31'),
(25173, 'WH|4423', 'OUT5|77', 'P07A-01-151226-001', 'B91-A001', 875.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A01-2001', 0.915254237288, 800.847458, 73.3945, '2026-12-15 15:46:31'),
(25174, 'WH|4423', 'OUT5|77', 'P07A-01-151226-001', 'B91-A001', 875.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A02-C001', 0.324152542373, 283.633475, 25.9939, '2026-12-15 15:46:31'),
(25175, 'WH|4423', 'OUT5|77', 'P07A-01-151226-001', 'B91-A001', 875.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A01-A001', 0.007627118644, 6.673729, 0.6116, '2026-12-15 15:46:31'),
(25176, 'WH|4424', 'OUT5|78', 'P07A-01-151226-001', 'B91-A002', 305.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A01-2001', 0.915254237288, 279.152542, 73.3945, '2026-12-15 15:46:31'),
(25177, 'WH|4424', 'OUT5|78', 'P07A-01-151226-001', 'B91-A002', 305.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A02-C001', 0.324152542373, 98.866525, 25.9939, '2026-12-15 15:46:31'),
(25178, 'WH|4424', 'OUT5|78', 'P07A-01-151226-001', 'B91-A002', 305.000000, 'TREASURE', 'b003', 'P07-A-151226-01-001', 'B11-A01-A001', 0.007627118644, 2.326271, 0.6116, '2026-12-15 15:46:31'),
(25179, 'WH|4441', 'OUT7|40', 'P12-A-161226-01-001-155-B01-0003-001', '155-B01-0003', 875.000000, 'FG', 'b003', 'P12-A-161226-01-001', '155-B01-0003', 1.000000000000, 875.000000, 100.0000, '2026-12-15 15:46:31'),
(25180, 'WH|4497', 'OUT5|79', 'P07A-01-161226-001', 'B91-A001', 750.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A01-2001', 0.847457627119, 635.593220, 71.8649, '2026-12-15 15:46:31'),
(25181, 'WH|4497', 'OUT5|79', 'P07A-01-161226-001', 'B91-A001', 750.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A02-C001', 0.324152542373, 243.114407, 27.4883, '2026-12-15 15:46:31'),
(25182, 'WH|4497', 'OUT5|79', 'P07A-01-161226-001', 'B91-A001', 750.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A01-A001', 0.007627118644, 5.720339, 0.6468, '2026-12-15 15:46:31'),
(25183, 'WH|4498', 'OUT5|80', 'P07A-01-161226-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A01-2001', 0.847457627119, 364.406780, 71.8649, '2026-12-15 15:46:31'),
(25184, 'WH|4498', 'OUT5|80', 'P07A-01-161226-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A02-C001', 0.324152542373, 139.385593, 27.4883, '2026-12-15 15:46:31'),
(25185, 'WH|4498', 'OUT5|80', 'P07A-01-161226-001', 'B91-A002', 430.000000, 'TREASURE', 'b003', 'P07-A-161226-01-001', 'B11-A01-A001', 0.007627118644, 3.279661, 0.6468, '2026-12-15 15:46:31'),
(25186, 'WH|4515', 'OUT7|41', 'P12-A-151226-01-001-155-B01-0002-001', '155-B01-0002', 750.000000, 'FG', 'b003', 'P12-A-151226-01-001', '155-B01-0002', 1.000000000000, 750.000000, 100.0000, '2026-12-15 15:46:31'),
(25187, 'WH|4523', 'OUT5|81', 'P07A-01-171226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P07-A-171226-01-001', 'B11-A01-2001', 0.905832582767, 1041.707470, 72.1489, '2026-12-15 15:46:31'),
(25188, 'WH|4523', 'OUT5|81', 'P07A-01-171226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P07-A-171226-01-001', 'B11-A01-A001', 0.010067960370, 11.578154, 0.8019, '2026-12-15 15:46:31'),
(25189, 'WH|4523', 'OUT5|81', 'P07A-01-171226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P07-A-171226-01-001', 'B11-A02-C001', 0.339603291575, 390.543785, 27.0492, '2026-12-15 15:46:31'),
(25190, 'WH|4549', 'OUT6|69', 'P08A-01-181226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P08-A-181226-01-001', 'B11-A01-2001', 0.905832582767, 1041.707470, 72.1489, '2026-12-15 15:46:31'),
(25191, 'WH|4549', 'OUT6|69', 'P08A-01-181226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P08-A-181226-01-001', 'B11-A01-A001', 0.010067960370, 11.578154, 0.8019, '2026-12-15 15:46:31'),
(25192, 'WH|4549', 'OUT6|69', 'P08A-01-181226-001', 'B91-A001', 1150.000000, 'TREASURE', 'b003', 'P08-A-181226-01-001', 'B11-A02-C001', 0.339603291575, 390.543785, 27.0492, '2026-12-15 15:46:31'),
(25193, 'WH|4587', 'OUT7|42', 'P12-A-181226-01-001-155-B01-0003-001', '155-B01-0003', 1150.000000, 'FG', 'b003', 'P12-A-181226-01-001', '155-B01-0003', 1.000000000000, 1150.000000, 100.0000, '2026-12-15 15:46:31'),
(25194, 'WH|4647', 'OUT7|43', 'P12-A-181226-01-002-155-B01-0003-001', '155-B01-0003', 100.000000, 'FG', 'b003', 'P12-A-181226-01-002', '155-B01-0003', 1.000000000000, 100.000000, 100.0000, '2026-12-15 15:46:31');

-- --------------------------------------------------------

--
-- Table structure for table `master_item`
--

CREATE TABLE `master_item` (
  `id` int UNSIGNED NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `code_bar1` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code_bar2` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_no` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_satuan_id` int DEFAULT NULL,
  `qty` decimal(18,6) DEFAULT NULL,
  `price` decimal(18,6) DEFAULT NULL,
  `warehouse` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'warehouse tempat item dipakai (kode Master Warehouse, dipisah koma; kosong = semua)',
  `bin_location` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pic` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'user / PIC',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `code_pt` tinyint UNSIGNED NOT NULL,
  `nama_pt` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `reproses` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'item WIP boleh dipakai sebagai bahan R',
  `komposisi` text COLLATE utf8mb4_unicode_ci COMMENT 'item WIP: [{code, pct}] item induk & %% komposisi',
  `komp_qty` decimal(18,6) DEFAULT NULL COMMENT 'standar komposisi: per qty hasil jadi',
  `komp_unit` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'standar komposisi: satuan hasil jadi',
  `komp_report` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Report RM Vs BOM: Saldo/Sisa WIP pakai %% komposisi Master Item'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `master_item`
--

INSERT INTO `master_item` (`id`, `departemen`, `code_bar1`, `code_bar2`, `item_no`, `item_description`, `category`, `group_satuan_id`, `qty`, `price`, `warehouse`, `bin_location`, `location`, `pic`, `note`, `status`, `code_pt`, `nama_pt`, `created_at`, `updated_at`, `reproses`, `komposisi`, `komp_qty`, `komp_unit`, `komp_report`) VALUES
(140, 'b003', '155-A01-0001', '155-A01-0001/1/N/38/', '155-A01-0001', 'SCK @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01,BAI-PRMPS02', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-04 02:59:50', 0, NULL, NULL, NULL, 0),
(141, 'b003', '155-A01-0002', '155-A01-0002/1/N/38/', '155-A01-0002', 'SCK NF13 @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(142, 'b003', '155-A01-0003', '155-A01-0003/1/N/38/', '155-A01-0003', 'SCK-FORISA @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(143, 'b003', '155-A01-0004', '155-A01-0004/1/N/38/', '155-A01-0004', 'SCK-GUMINDO @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(144, 'b003', '155-A01-0005', '155-A01-0005/1/N/38/', '155-A01-0005', 'SCK-ND @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(145, 'b003', '155-A01-0006', '155-A01-0006/1/N/38/', '155-A01-0006', 'SCK-SWAC @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(146, 'b003', '155-A01-0007', '155-A01-0007/1/N/38/', '155-A01-0007', 'SCK-T @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(147, 'b003', '155-A02-0001', '155-A02-0001/1/N/38/', '155-A02-0001', 'SCK Nol @ 25 KG', 'FINISHED GOODS BULK', 113, 650.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(148, 'b003', '155-A03-0001', '155-A03-0001/1/N/38/', '155-A03-0001', 'SCG @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(149, 'b003', '155-A03-0002', '155-A03-0002/1/N/38/', '155-A03-0002', 'SCB @25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(150, 'b003', '155-A03-0003', '155-A03-0003/1/N/38/', '155-A03-0003', 'SCT @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(151, 'b003', '155-B01-0001', '155-B01-0001/1/N/7/', '155-B01-0001', 'SA-B @ 50 KG', 'FINISHED GOODS BULK', 39, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(152, 'b003', '155-B01-0002', '155-B01-0002/1/N/38/', '155-B01-0002', 'SA-T @ 25 KG', 'FINISHED GOODS BULK', 113, 750.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(153, 'b003', '155-B01-0003', '155-B01-0003/1/N/38/', '155-B01-0003', 'SA-T SG @ 25 KG', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(154, 'b003', '155-B01-0004', '155-B01-0004/1/N/38/', '155-B01-0004', 'SA-B @ 25 Kg', 'FINISHED GOODS BULK', 113, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(155, 'b003', '155-B02-0001', '155-B02-0001/1/N/38/', '155-B02-0001', 'SA-T Nol @ 25 KG', 'FINISHED GOODS BULK', 113, 1377.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(156, 'b003', '1A01', '1A01/1/N/3/', '155-C01-1001', 'MC 10 BOX @ 19.44 KG', 'FINISHED GOODS PACK', 30, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 05:10:16', 0, NULL, NULL, NULL, 0),
(157, 'b003', '1A02', '1A02/1/N/3/', '155-C01-2001', 'MC 25 BOX @ 20 KG', 'FINISHED GOODS PACK', 31, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 05:13:01', 0, NULL, NULL, NULL, 0),
(158, 'b003', '1A03', '1A03/1/N/3/', '155-C01-3001', 'MC 35 Box @ 17.5 KG', 'FINISHED GOODS PACK', 26, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 06:21:15', 0, NULL, NULL, NULL, 0),
(159, 'b003', '1A04', '1A04/1/N/3/', '155-C01-5001', 'MC 50 Box @ 18.8 KG', 'FINISHED GOODS PACK', 28, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 06:23:43', 0, NULL, NULL, NULL, 0),
(160, 'b003', '1B01', '1B01/1/N/3/', '155-C02-1001', 'CC 10 Box @ 10.8 KG', 'FINISHED GOODS PACK', 25, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 06:23:59', 0, NULL, NULL, NULL, 0),
(161, 'b003', '1B02', '1B02/1/N/3/', '155-C02-2002', 'CC 50 Box @ 20 KG', 'FINISHED GOODS PACK', 32, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 06:24:20', 0, NULL, NULL, NULL, 0),
(162, 'b003', '1B03', '1B03/1/N/3/', '155-C02-3001', 'CC 30 BOX @ 18.6 KG', 'FINISHED GOODS PACK', 27, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 06:24:40', 0, NULL, NULL, NULL, 0),
(163, 'b003', '1C01', '1C01/1/N/3/', '155-C03-2001', 'ES 25 Box @ 20 KG', 'FINISHED GOODS PACK', 33, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 06:24:59', 0, NULL, NULL, NULL, 0),
(164, 'b003', '1C02', '1C02/1/N/3/', '155-C03-4001', 'ES 40/HJ Box @ 18 KG', 'FINISHED GOODS PACK', 29, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 06:21:36', 0, NULL, NULL, NULL, 0),
(165, 'b003', '1D01', '1D01/1/N/3/', '155-C04-0001', 'MIKIZERO Box @ 0.9 KG', 'FINISHED GOODS MIKIZERO', 22, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 06:21:57', 0, NULL, NULL, NULL, 0),
(166, 'b003', '1D02', '1D02/1/N/3/', '155-C04-0002', 'MIKIZERO STEVIA Box @ 0.9 KG', 'FINISHED GOODS MIKIZERO', 22, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 06:22:16', 0, NULL, NULL, NULL, 0),
(167, 'b003', 'B11-A01-2001', 'B11-A01-2001/1/N/16/', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'SOLID RAW MATERIAL', 107, 44020.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(168, 'b003', 'B11-A01-A001', 'B11-A01-A001/1/N/16/', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'SOLID RAW MATERIAL', 107, 1618.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(169, 'b003', 'B11-A01-C001', 'B11-A01-C001/1/N/16/', 'B11-A01-C001', 'CAUSTIC SODA FLAKE (NAOH SISIK)', 'SOLID RAW MATERIAL', 107, 14810.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(170, 'b003', 'B11-A01-C002', 'B11-A01-C002/1/N/16/', 'B11-A01-C002', 'CHROMIC ACID (CRO3)', 'SOLID RAW MATERIAL', 107, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(171, 'b003', 'B11-A01-G001', 'B11-A01-G001/1/N/16/', 'B11-A01-G001', 'GLIKOSIDA STEVIOL TYPE RM 95%', 'SOLID RAW MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(172, 'b003', 'B11-A01-G002', 'B11-A01-G002/1/N/16/', 'B11-A01-G002', 'GLIKOSIDA STEVIOL TYPE RA 97%', 'SOLID RAW MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(173, 'b003', 'B11-A01-O001', 'B11-A01-O001/1/N/16/', 'B11-A01-O001', 'O-TOLUENE SULPHONAMIDE (OTSA)', 'SOLID RAW MATERIAL', 107, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(174, 'b003', 'B11-A01-O002', 'B11-A01-O002/1/N/16/', 'B11-A01-O002', 'O-TOLUENE SULPHONAMIDE (OTSA) MESH 100', 'SOLID RAW MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(175, 'b003', 'B11-A01-P001', 'B11-A01-P001/1/N/16/', 'B11-A01-P001', 'POTASIUM PERMANGANAT (KMN 04)', 'SOLID RAW MATERIAL', 107, 26.720000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(176, 'b003', 'B11-A01-S001', 'B11-A01-S001/1/N/16/', 'B11-A01-S001', 'SULFAMIC ACID (SA)', 'SOLID RAW MATERIAL', 107, 39420.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(177, 'b003', 'B11-A01-S002', 'B11-A01-S002/1/N/16/', 'B11-A01-S002', 'SULFAMIC ACID (SA) SLK', 'SOLID RAW MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(178, 'b003', 'B11-A01-S003', 'B11-A01-S003/1/N/16/', 'B11-A01-S003', 'SULFAMIC ACID (SA) L32', 'SOLID RAW MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(179, 'b003', 'B11-A01-S004', 'B11-A01-S004/1/N/16/', 'B11-A01-S004', 'SUCRALOSE', 'SOLID RAW MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(180, 'b003', 'B11-A01-S005', 'B11-A01-S005/1/N/16/', 'B11-A01-S005', 'SORBITOL (POWDER)', 'SOLID RAW MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(181, 'b003', 'B11-A01-T001', 'B11-A01-T001/1/N/16/', 'B11-A01-T001', 'TOKUSIL', 'SOLID RAW MATERIAL', 57, 500.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(182, 'b003', 'B11-A02-C001', 'B11-A02-C001/1/N/16/', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'LIQUID RAW MATERIAL', 103, 9852.500000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(183, 'b003', 'B11-A02-C002', 'B11-A02-C002/1/N/16/', 'B11-A02-C002', 'CHLORIDE ACID (HCL)', 'LIQUID RAW MATERIAL', 104, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(184, 'b003', 'B11-A02-C003', 'B11-A02-C003/1/N/16/', 'B11-A02-C003', 'CYCLOHEXYLAMINE (CHA)', 'LIQUID RAW MATERIAL', 105, 39480.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(185, 'b003', 'B11-A02-S001', 'B11-A02-S001/1/N/16/', 'B11-A02-S001', 'SULPHURIC ACID (H2SO4)', 'LIQUID RAW MATERIAL', 102, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(186, 'b003', 'B11-A02-S002', 'B11-A02-S002/1/N/16/', 'B11-A02-S002', 'SULPHURIC ACID (H2SO4) KADAR 20%', 'LIQUID RAW MATERIAL', 102, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(187, 'b003', 'B21-A01-B001', 'B21-A01-B001/1/N/16/', 'B21-A01-B001', 'BARIUM HYDROXIDE OCTAHYDRATE', 'SOLID SUPPORTING MATERIAL', 107, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(188, 'b003', 'B21-A01-G001', 'B21-A01-G001/1/N/16/', 'B21-A01-G001', 'GULA PASIR', 'SOLID SUPPORTING MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(189, 'b003', 'B21-A01-G002', 'B21-A01-G002/1/N/16/', 'B21-A01-G002', 'GARAM KROSOK', 'SOLID SUPPORTING MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(190, 'b003', 'B21-A01-H001', 'B21-A01-H001/1/N/16/', 'B21-A01-H001', 'HYFLO/CELATOM', 'SOLID SUPPORTING MATERIAL', 57, 8.300000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(191, 'b003', 'B21-A01-S001', 'B21-A01-S001/1/N/16/', 'B21-A01-S001', 'SODIUM METABISULFITE (NA2S2O5)', 'SOLID SUPPORTING MATERIAL', 57, 18.720000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(192, 'b003', 'B21-A01-S002', 'B21-A01-S002/1/N/16/', 'B21-A01-S002', 'SODIUM BIKARBONAT', 'SOLID SUPPORTING MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(193, 'b003', 'B21-A01-S003', 'B21-A01-S003/1/N/16/', 'B21-A01-S003', 'SYKOL 100', 'SOLID SUPPORTING MATERIAL', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(194, 'b003', 'B21-B01-M001', 'B21-B01-M001/1/N/19/', 'B21-B01-M001', 'MINYAK GORENG', 'LIQUID SUPPORTING MATERIAL', 81, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(195, 'b003', 'B31-A01-P001', 'B31-A01-P001/1/N/16/', 'B31-A01-P001', 'PLASTIK STRETCHFILM 17 MIC X 50 CM X 1.200 M (Non Aktif)', 'PACKAGING MATERIAL - PLASTIC', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(196, 'b003', 'B31-A01-P002', 'B31-A01-P002/1/N/29/', 'B31-A01-P002', 'PLASTIK STRETCHFILM 17 MIC X 50 CM X 1.200 M', 'PACKAGING MATERIAL - PLASTIC', 95, 80.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-08 01:20:12', 0, NULL, NULL, NULL, 0),
(197, 'b003', 'B31-A01-S001', 'B31-A01-S001/1/N/29/', 'B31-A01-S001', 'STRAPPING BAND 5 MM', 'PACKAGING MATERIAL - PLASTIC', 95, 60.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-08 01:20:12', 0, NULL, NULL, NULL, 0),
(198, 'b003', 'B31-A02-P001', 'B31-A02-P001/1/N/16/', 'B31-A02-P001', 'PLASTIK HDPE 003 1/2 X 65 X 100CM', 'PACKAGING MATERIAL - PLASTIC', 57, 0.000000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(199, 'b003', 'B31-A02-P002', 'B31-A02-P002/1/N/16/', 'B31-A02-P002', 'PLASTIK HDPE 003 1/2 X 55 X 90', 'PACKAGING MATERIAL - PLASTIC', 57, 27.522000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(200, 'b003', 'B31-A02-P003', 'B31-A02-P003/1/N/16/', 'B31-A02-P003', 'PLASTIK HDPE 004 X 63 X 110', 'PACKAGING MATERIAL - PLASTIC', 57, 4.460000, 0.000000, 'BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(201, 'b003', 'B31-A02-P005', 'B31-A02-P005/1/N/23/', 'B31-A02-P005', 'PLASTIK PP KLIP 12X20', 'PACKAGING MATERIAL - PLASTIC', 90, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(202, 'b003', 'B31-A03-P001', 'B31-A03-P001/1/N/29/', 'B31-A03-P001', 'PLASTIK OUTER 340 ( OPP 20 / PP 15 )', 'PACKAGING MATERIAL - PLASTIC', 95, 99.985000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(203, 'b003', 'B31-A03-P002', 'B31-A03-P002/1/N/29/', 'B31-A03-P002', 'PLASTIK OUTER 365 ( OPP 20 / PP 15 )', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(204, 'b003', 'B31-A03-P003', 'B31-A03-P003/1/N/29/', 'B31-A03-P003', 'PLASTIK OUTER 380 ( OPP 20 / PP 15 )', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(205, 'b003', 'B31-A03-P004', 'B31-A03-P004/1/N/29/', 'B31-A03-P004', 'PLASTIK OUTER 305 ( OPP 20 / PP 15 )', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(206, 'b003', 'B31-A03-P005', 'B31-A03-P005/1/N/29/', 'B31-A03-P005', 'PLASTIK OUTER 305 MM (CPP30)', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(207, 'b003', 'B31-A03-P006', 'B31-A03-P006/1/N/29/', 'B31-A03-P006', 'PLASTIK OUTER 400 MM ( OPP 20 / PP 15 )', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(208, 'b003', 'B31-A04-P001', 'B31-A04-P001/1/N/16/', 'B31-A04-P001', 'PLASTIK PP 003X10.4CM', 'PACKAGING MATERIAL - PLASTIC', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(209, 'b003', 'B31-A04-P002', 'B31-A04-P002/1/N/16/', 'B31-A04-P002', 'PLASTIK PP 007 X 55 X 90', 'PACKAGING MATERIAL - PLASTIC', 57, 27.100000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(210, 'b003', 'B31-A04-P003', 'B31-A04-P003/1/N/16/', 'B31-A04-P003', 'PLASTIK PP LEMBARAN 006 X 8 CM', 'PACKAGING MATERIAL - PLASTIC', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(211, 'b003', 'B31-A05-K001', 'B31-A05-K001/1/N/29/', 'B31-A05-K001', 'KERTAS MIKIZERO STEVIA (MG40/PE20)', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(212, 'b003', 'B31-A05-P001', 'B31-A05-P001/1/N/29/', 'B31-A05-P001', 'PLASTIK CC 50 ANTISTATIK (OPP 20 / PP 20)', 'PACKAGING MATERIAL - PLASTIC', 60, 10.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-04 06:38:52', 0, NULL, NULL, NULL, 0),
(213, 'b003', 'B31-A05-P002', 'B31-A05-P002/1/N/29/', 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', 'PACKAGING MATERIAL - PLASTIC', 95, 210.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(214, 'b003', 'B31-A05-P003', 'B31-A05-P003/1/N/29/', 'B31-A05-P003', 'PLASTIK ES 25 ANTI STATIK (OPP20/PP20)', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(215, 'b003', 'B31-A05-P004', 'B31-A05-P004/1/N/29/', 'B31-A05-P004', 'PLASTIK ES 40/HJ ANTI STATIK (OPP20/PP20)', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(216, 'b003', 'B31-A05-P005', 'B31-A05-P005/1/N/29/', 'B31-A05-P005', 'PLASTIK MC 10  ANTI STATIK (OPP20 / PP25)', 'PACKAGING MATERIAL - PLASTIC', 95, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-08 01:20:12', 0, NULL, NULL, NULL, 0),
(217, 'b003', 'B31-A05-P006', 'B31-A05-P006/1/N/29/', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', 'PACKAGING MATERIAL - PLASTIC', 95, 159.940000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(218, 'b003', 'B31-A05-P007', 'B31-A05-P007/1/N/29/', 'B31-A05-P007', 'PLASTIK MC 10 MULTILINE ( OPP20 / PP25 )', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(219, 'b003', 'B31-A05-P008', 'B31-A05-P008/1/N/29/', 'B31-A05-P008', 'PLASTIK MC 50 MULTILINE ANTI STATIK ( OPP20/PP20 )', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(220, 'b003', 'B31-A05-P009', 'B31-A05-P009/1/N/29/', 'B31-A05-P009', 'PLASTIK MC 35 ANTI STATIK (OPP20/PP20)', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(221, 'b003', 'B31-A05-P010', 'B31-A05-P010/1/N/29/', 'B31-A05-P010', 'PLASTIK MC 25 MULTILINE ANTI STATIK (OPP20 / PP35) REV.', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(222, 'b003', 'B31-A05-P011', 'B31-A05-P011/1/N/29/', 'B31-A05-P011', 'PLASTIK CC 30 ANTI STATIK (OPP20 / PP20)', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(223, 'b003', 'B31-A05-P012', 'B31-A05-P012/1/N/29/', 'B31-A05-P012', 'PLASTIK MC 25 MULTILINE ANTI STATIK (OPP20 / PP35) REV.2', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(224, 'b003', 'B31-A05-P013', 'B31-A05-P013/1/N/29/', 'B31-A05-P013', 'PLASTIK MC 35 MULTILINE ANTI STATIK (OPP20/PP20)', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(225, 'b003', 'B31-A05-P014', 'B31-A05-P014/1/N/29/', 'B31-A05-P014', 'PLASTIK CC 30 ANTI STATIK BIRU (OPP20 / PP20)', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(226, 'b003', 'B31-A06-P001', 'B31-A06-P001/1/N/18/', 'B31-A06-P001', 'PLASTIK PVC SA-B @ 50KG', 'PACKAGING MATERIAL - PLASTIC', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(227, 'b003', 'B31-A06-P002', 'B31-A06-P002/1/N/18/', 'B31-A06-P002', 'PLASTIK PVC SA-T SG @ 25KG', 'PACKAGING MATERIAL - PLASTIC', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(228, 'b003', 'B31-A06-P003', 'B31-A06-P003/1/N/18/', 'B31-A06-P003', 'PLASTIK PVC SCK @ 25KG', 'PACKAGING MATERIAL - PLASTIC', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(229, 'b003', 'B31-A06-P004', 'B31-A06-P004/1/N/18/', 'B31-A06-P004', 'PLASTIK PVC SCK SG @ 25KG', 'PACKAGING MATERIAL - PLASTIC', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(230, 'b003', 'B31-A06-P005', 'B31-A06-P005/1/N/18/', 'B31-A06-P005', 'PLASTIK PVC SCK NF13 @ 25KG', 'PACKAGING MATERIAL - PLASTIC', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(231, 'b003', 'B31-A06-P006', 'B31-A06-P006/1/N/18/', 'B31-A06-P006', 'PLASTIK PVC SCT @ 25KG', 'PACKAGING MATERIAL - PLASTIC', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(232, 'b003', 'B31-A06-P007', 'B31-A06-P007/1/N/18/', 'B31-A06-P007', 'PLASTIK PVC SCB @ 25KG', 'PACKAGING MATERIAL - PLASTIC', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(233, 'b003', 'B31-A06-P008', 'B31-A06-P008/1/N/18/', 'B31-A06-P008', 'PLASTIK PVC SCG @ 25KG', 'PACKAGING MATERIAL - PLASTIC', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(234, 'b003', 'B31-A06-P009', 'B31-A06-P009/1/N/26/', 'B31-A06-P009', 'PLASTIK PVC SA-B @ 25 KG', 'PACKAGING MATERIAL - PLASTIC', 89, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(235, 'b003', 'B31-A06-P010', 'B31-A06-P010/1/N/18/', 'B31-A06-P010', 'PLASTIK PVC SA-T @ 25KG', 'PACKAGING MATERIAL - PLASTIC', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:49', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(236, 'b003', 'B31-A06-P011', 'B31-A06-P011/1/N/29/', 'B31-A06-P011', 'PLASTIK MC 35 MULTILINE ANTI STATIK (OPP20/PP20)', 'PACKAGING MATERIAL - PLASTIC', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(237, 'b003', 'B31-B01-K001', 'B31-B01-K001/1/N/18/', 'B31-B01-K001', 'KRAFT LAMINASI WOVEN 45 X 85', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(238, 'b003', 'B31-B01-W001', 'B31-B01-W001/1/N/18/', 'B31-B01-W001', 'WOVEN BAG PP 50X85 CM', 'PACKAGING MATERIAL - WOVEN', 65, 200.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(239, 'b003', 'B31-B01-W002', 'B31-B01-W002/1/N/18/', 'B31-B01-W002', 'WOVEN BAG PP 60X100 CM', 'PACKAGING MATERIAL - WOVEN', 65, 1000.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(240, 'b003', 'B31-B01-W003', 'B31-B01-W003/1/N/18/', 'B31-B01-W003', 'WOVEN BAG 50 X 85 ( LAMINASI )', 'PACKAGING MATERIAL - WOVEN', 65, 169.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(241, 'b003', 'B31-B01-W004', 'B31-B01-W004/1/N/18/', 'B31-B01-W004', 'WOVEN BAG LAMINASI 56 X 85', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(242, 'b003', 'B31-B01-W005', 'B31-B01-W005/1/N/18/', 'B31-B01-W005', 'WOVEN BAG PP 50x85 CM SCB', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(243, 'b003', 'B31-B01-W006', 'B31-B01-W006/1/N/18/', 'B31-B01-W006', 'WOVEN BAG PP 50x85 CM SCK GUMINDO', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(244, 'b003', 'B31-B01-W007', 'B31-B01-W007/1/N/18/', 'B31-B01-W007', 'WOVEN BAG PP 50x85 CM SCT', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(245, 'b003', 'B31-B01-W008', 'B31-B01-W008/1/N/18/', 'B31-B01-W008', 'WOVEN BAG PP 50x85 CM SCK PERWAKILAN', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(246, 'b003', 'B31-B01-W009', 'B31-B01-W009/1/N/18/', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 'PACKAGING MATERIAL - WOVEN', 65, 4560.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(247, 'b003', 'B31-B01-W010', 'B31-B01-W010/1/N/18/', 'B31-B01-W010', 'WOVEN BAG PP 50x85 CM SA-B', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(248, 'b003', 'B31-B01-W011', 'B31-B01-W011/1/N/18/', 'B31-B01-W011', 'WOVEN BAG PP 50x85 CM SCK NF13', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(249, 'b003', 'B31-B01-W012', 'B31-B01-W012/1/N/18/', 'B31-B01-W012', 'WOVEN BAG PP 50x85 CM SCK FORISA', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(250, 'b003', 'B31-B01-W013', 'B31-B01-W013/1/N/18/', 'B31-B01-W013', 'WOVEN BAG PP 50x85 CM SCK PAKISTAN', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(251, 'b003', 'B31-B01-W014', 'B31-B01-W014/1/N/18/', 'B31-B01-W014', 'WOVEN BAG PP 50x85 CM SCG', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(252, 'b003', 'B31-B01-W015', 'B31-B01-W015/1/N/18/', 'B31-B01-W015', 'WOVEN BAG PP 50x85 CM SCK T MARIMAS', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(253, 'b003', 'B31-B01-W016', 'B31-B01-W016/1/N/18/', 'B31-B01-W016', 'WOVEN BAG PP 56x85 CM SA-T LAMINASI', 'PACKAGING MATERIAL - WOVEN', 65, 220.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(254, 'b003', 'B31-B02-Z001', 'B31-B02-Z001/1/N/18/', 'B31-B02-Z001', 'ZAK 50 X 85', 'PACKAGING MATERIAL - WOVEN', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(255, 'b003', 'B31-C01-B001', 'B31-C01-B001/1/N/18/', 'B31-C01-B001', 'BOX CC 50 (430 X 380 X 330) PLUS SEKAT', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(256, 'b003', 'B31-C01-B002', 'B31-C01-B002/1/N/18/', 'B31-C01-B002', 'BOX MC 25 (410X380X315) PLUS SEKAT', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(257, 'b003', 'B31-C01-B003', 'B31-C01-B003/1/N/29/', 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', 'PACKAGING MATERIAL - BOX', 61, 2100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(258, 'b003', 'B31-C01-B004', 'B31-C01-B004/1/N/18/', 'B31-C01-B004', 'BOX MC 10 (450 X 370 X 335) PLUS SEKAT', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(259, 'b003', 'B31-C01-B005', 'B31-C01-B005/1/N/18/', 'B31-C01-B005', 'BOX ES 25 DAN 40 (410X380X315) PLUS SEKAT', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(260, 'b003', 'B31-C01-B006', 'B31-C01-B006/1/N/18/', 'B31-C01-B006', 'BOX MIKIZERO (350 X 230 X 180)', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(261, 'b003', 'B31-C01-B007', 'B31-C01-B007/1/N/18/', 'B31-C01-B007', 'BOX MIKIZERO STEVIA (350 X 230 X 180)', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(262, 'b003', 'B31-C01-B008', 'B31-C01-B008/1/N/18/', 'B31-C01-B008', 'BOX ES 25 DAN 40 (420X385X315) PLUS SEKAT', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(263, 'b003', 'B31-C01-B009', 'B31-C01-B009/1/N/18/', 'B31-C01-B009', 'BOX MC 10 (520 X 380 X 350) PLUS SEKAT', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(264, 'b003', 'B31-C01-B010', 'B31-C01-B010/1/N/18/', 'B31-C01-B010', 'BOX ES 25 DAN 40 (420X385X345) PLUS SEKAT', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(265, 'b003', 'B31-C01-B011', 'B31-C01-B011/1/N/18/', 'B31-C01-B011', 'BOX MC 50 ( 410 X 295 X 335 ) PLUS SEKAT', 'PACKAGING MATERIAL - BOX', 65, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 01:12:37', 0, NULL, NULL, NULL, 0),
(266, 'b003', 'B31-C01-D001', 'B31-C01-D001/1/N/18/', 'B31-C01-D001', 'DUS MIKIZERO STEVIA (110 X 55 X 170)', 'PACKAGING MATERIAL - BOX', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(267, 'b003', 'B31-C03-D001', 'B31-C03-D001/1/N/18/', 'B31-C03-D001', 'DUS MIKIZERO (IVORY 110 X 55 X 170)', 'PACKAGING MATERIAL - BOX', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(268, 'b003', 'B31-D01-F001', 'B31-D01-F001/1/N/26/', 'B31-D01-F001', 'FIBER DRUM', 'PACKAGING MATERIAL - BOX', 89, 11.000000, 0.000000, 'BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(269, 'b003', 'B31-D01-F002', 'B31-D01-F002/1/N/26/', 'B31-D01-F002', 'FIBER DRUM DIAMETER 355 MM TINGGI 380 MM', 'PACKAGING MATERIAL - BOX', 89, 0.000000, 0.000000, 'BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(270, 'b003', 'B31-D01-T001', 'B31-D01-T001/1/N/26/', 'B31-D01-T001', 'TUTUP FIBER DRUM', 'PACKAGING MATERIAL - BOX', 89, 0.000000, 0.000000, 'BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(271, 'b003', 'B31-E02-L001', 'B31-E02-L001/1/N/29/', 'B31-E02-L001', 'LAKBAN BENING 2 INCH X 100 YARD', 'PACKAGING MATERIAL - ADHESIVE', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(272, 'b003', 'B31-E02-L002', 'B31-E02-L002/1/N/29/', 'B31-E02-L002', 'LAKBAN BENING 2 INCH X 500 YARD', 'PACKAGING MATERIAL - ADHESIVE', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(273, 'b003', 'B31-E02-L003', 'B31-E02-L003/1/N/29/', 'B31-E02-L003', 'LAKBAN PRINTING 3 INCH X 300 YARD', 'PACKAGING MATERIAL - ADHESIVE', 95, 100.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(274, 'b003', 'B31-E02-L004', 'B31-E02-L004/1/N/29/', 'B31-E02-L004', 'ISOLASI NACHI', 'PACKAGING MATERIAL - ADHESIVE', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(275, 'b003', 'B31-E02-L005', 'B31-E02-L005/1/N/16/', 'B31-E02-L005', 'LEM HOT MELT GLUE 911', 'PACKAGING MATERIAL - ADHESIVE', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(276, 'b003', 'B31-E03-B001', 'B31-E03-B001/1/N/29/', 'B31-E03-B001', 'BENANG NYLON', 'PACKAGING MATERIAL - ADHESIVE', 95, 4.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(277, 'b003', 'B31-E03-J001', 'B31-E03-J001/1/N/18/', 'B31-E03-J001', 'JEPITAN MC 10 M', 'PACKAGING MATERIAL - ADHESIVE', 65, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(278, 'b003', 'B31-E03-K001', 'B31-E03-K001/1/N/26/', 'B31-E03-K001', 'KABEL TIES 20 CM', 'PACKAGING MATERIAL - ADHESIVE', 83, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(279, 'b003', 'B31-E03-T001', 'B31-E03-T001/1/N/29/', 'B31-E03-T001', 'TALI RAFIA', 'PACKAGING MATERIAL - ADHESIVE', 95, 1.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(280, 'b003', 'B31-F01-F001', 'B31-F01-F001/1/N/26/', 'B31-F01-F001', 'FLYER KEMASAN', 'PACKAGING MATERIAL - OTHERS', 89, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PRMPS02,BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(281, 'b003', 'B31-F03-S001', 'B31-F03-S001/1/N/26/', 'B31-F03-S001', 'STICKER SA-B', 'PACKAGING MATERIAL - ADHESIVE', 93, 0.000000, 0.000000, 'BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(282, 'b003', 'B31-F04-T001', 'B31-F04-T001/1/N/26/', 'B31-F04-T001', 'TAFETA LABEL 6 CM x 200 M', 'PACKAGING MATERIAL - OTHERS', 89, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(283, 'b003', 'B31-G01-B001', 'B31-G01-B001/1/N/16/', 'B31-G01-B001', 'BLACK EPI 891', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(284, 'b003', 'B31-G01-B002', 'B31-G01-B002/1/N/16/', 'B31-G01-B002', 'BLACK HD 85', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(285, 'b003', 'B31-G01-B003', 'B31-G01-B003/1/N/16/', 'B31-G01-B003', 'BLUE HD 56', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(286, 'b003', 'B31-G01-B004', 'B31-G01-B004/1/N/16/', 'B31-G01-B004', 'BROWN EPI 871', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(287, 'b003', 'B31-G01-C001', 'B31-G01-C001/1/N/16/', 'B31-G01-C001', 'CROMIC ACID (CRO3 EL)', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(288, 'b003', 'B31-G01-E001', 'B31-G01-E001/1/N/19/', 'B31-G01-E001', 'EA (ETHYL ACETATE)', 'PACKAGING MATERIAL - OTHERS', 66, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(289, 'b003', 'B31-G01-E002', 'B31-G01-E002/1/N/16/', 'B31-G01-E002', 'EPI 800 MEDIUM', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(290, 'b003', 'B31-G01-E003', 'B31-G01-E003/1/N/16/', 'B31-G01-E003', 'EPI SCREEN INK WATER BASED (EXTENDER)', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(291, 'b003', 'B31-G01-G001', 'B31-G01-G001/1/N/16/', 'B31-G01-G001', 'GREEN EPI 875', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(292, 'b003', 'B31-G01-H001', 'B31-G01-H001/1/N/26/', 'B31-G01-H001', 'HITLER', 'PACKAGING MATERIAL - OTHERS', 89, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(293, 'b003', 'B31-G01-I001', 'B31-G01-I001/1/N/19/', 'B31-G01-I001', 'IPA', 'PACKAGING MATERIAL - OTHERS', 66, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(294, 'b003', 'B31-G01-K001', 'B31-G01-K001/1/N/27/', 'B31-G01-K001', 'KERTAS HVS F4 70 GR UNTUK ES40', 'PACKAGING MATERIAL - OTHERS', 92, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(295, 'b003', 'B31-G01-P001', 'B31-G01-P001/1/N/16/', 'B31-G01-P001', 'PIGMEN BLACK', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(296, 'b003', 'B31-G01-R001', 'B31-G01-R001/1/N/16/', 'B31-G01-R001', 'RED HD SMAC', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(297, 'b003', 'B31-G01-R002', 'B31-G01-R002/1/N/16/', 'B31-G01-R002', 'RED', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(298, 'b003', 'B31-G01-R003', 'B31-G01-R003/1/N/16/', 'B31-G01-R003', 'RED TOYO SS 8003', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(299, 'b003', 'B31-G01-R004', 'B31-G01-R004/1/N/29/', 'B31-G01-R004', 'RIBBON 6 CM x 300 M (THERMAL)', 'PACKAGING MATERIAL - OTHERS', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(300, 'b003', 'B31-G01-T001', 'B31-G01-T001/1/N/19/', 'B31-G01-T001', 'TH 203 CAMPUR', 'PACKAGING MATERIAL - OTHERS', 66, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(301, 'b003', 'B31-G01-Y001', 'B31-G01-Y001/1/N/16/', 'B31-G01-Y001', 'YELLOW', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(302, 'b003', 'B31-G01-Y002', 'B31-G01-Y002/1/N/16/', 'B31-G01-Y002', 'YELLOW EPI RICH GOLD 1205', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(303, 'b003', 'B31-G01-Y003', 'B31-G01-Y003/1/N/16/', 'B31-G01-Y003', 'YELLOW MEDIUM EPI 826', 'PACKAGING MATERIAL - OTHERS', 57, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(304, 'b003', 'B31-H01-K001', 'B31-H01-K001/1/N/29/', 'B31-H01-K001', 'KERTAS MIKIZERO (MG40/PE20)', 'PACKAGING MATERIAL - OTHERS', 95, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(305, 'b003', 'B31-H01-P001', 'B31-H01-P001/1/N/26/', 'B31-H01-P001', 'PALLET KAYU ISPM 15 (1070X1070X140 MM)', 'PACKAGING MATERIAL - OTHERS', 89, 0.000000, 0.000000, 'BAI-PRMPS01,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:14:50', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(306, 'b003', 'B90-A001', 'B90-A001/1/N/16/', 'B90-A001', 'SC 5 %', 'WIP Bahan Baku', 118, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:23:08', '2026-12-04 06:34:34', 0, '[{\"code\":\"155-A02-0001\",\"pct\":100},{\"code\":\"155-B02-0001\",\"pct\":5}]', NULL, NULL, 0);
INSERT INTO `master_item` (`id`, `departemen`, `code_bar1`, `code_bar2`, `item_no`, `item_description`, `category`, `group_satuan_id`, `qty`, `price`, `warehouse`, `bin_location`, `location`, `pic`, `note`, `status`, `code_pt`, `nama_pt`, `created_at`, `updated_at`, `reproses`, `komposisi`, `komp_qty`, `komp_unit`, `komp_report`) VALUES
(307, 'b003', 'B90-A002', 'B90-A002/1/N/16/', 'B90-A002', 'SC 7 %', 'WIP Bahan Baku', 118, 413.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:25:00', '2026-12-15 01:12:37', 0, '[{\"code\":\"155-A02-0001\",\"pct\":100},{\"code\":\"155-B02-0001\",\"pct\":7},{\"code\":\"B11-A01-T001\",\"pct\":1}]', NULL, NULL, 0),
(308, 'b003', 'B90-A003', 'B90-A003/1/N/16/', 'B90-A003', 'SC 10 %', 'WIP Bahan Baku', 118, 0.000000, 0.000000, 'BAI-PINPS01,BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:26:48', '2026-12-04 06:35:02', 0, '[{\"code\":\"155-A02-0001\",\"pct\":100},{\"code\":\"155-B02-0001\",\"pct\":10}]', NULL, NULL, 0),
(309, 'b003', 'B91-A001', 'B91-A001/1/N/16/', 'B91-A001', 'TEPUNG', 'wip', 57, 1700.000000, 0.000000, 'BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:31:02', '2026-12-15 10:42:40', 0, NULL, NULL, NULL, 0),
(310, 'b003', 'B91-A002', 'B91-A002/1/N/16/', 'B91-A002', 'LIQUID', 'wip', 57, 1415.000000, 0.000000, 'BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:31:53', '2026-12-15 10:42:40', 1, NULL, NULL, NULL, 0),
(311, 'b003', 'B91-B001', 'B91-B001/1/N/16/', 'B91-B001', 'TEPUNG', 'wip', 57, 0.000000, 0.000000, 'BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:33:56', '2026-12-03 04:40:07', 0, NULL, NULL, NULL, 0),
(312, 'b003', 'B91-B002', 'B91-B002/1/N/16/', 'B91-B002', 'B NOL', 'wip', 57, 0.000000, 0.000000, 'BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:36:37', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(313, 'b003', 'B91-B003', 'B91-B003/1/N/16/', 'B91-B003', 'BIBIT', 'wip', 57, 0.000000, 0.000000, 'BAI-PRMPS03,BAI-PINPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-11-24 03:37:18', '2026-12-03 04:40:07', 1, NULL, NULL, NULL, 0),
(317, 'b003', 'W1A04', 'W1A04/1/N/3/', 'W155-C01-5001', 'MC 50 Box @ 18.8 KG', 'WIP Hasil Jadi', 28, 0.000000, NULL, 'BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-12-05 19:40:42', '2026-12-05 19:40:44', 0, '[{\"code\":\"B90-A002\",\"pct\":100,\"qty\":18.8,\"unit\":\"KG\"},{\"code\":\"B90-KA05-P002\",\"pct\":0.053191,\"qty\":0.01,\"unit\":\"ROLL\"}]', 1.000000, 'BOX', 0),
(318, 'b003', 'W1A01', 'W1A01/1/N/3/', 'W155-C01-1001', 'MC 10 BOX @ 19.44 KG', 'WIP Hasil Jadi', 30, 0.000000, NULL, 'BAI-PRMPS01', NULL, NULL, '', '', 'Active', 1, 'bai', '2026-12-05 19:47:06', '2026-12-05 19:59:17', 0, '[{\"code\":\"B31-A06-P011\",\"pct\":0.514403,\"qty\":0.1,\"unit\":\"ROLL\"},{\"code\":\"B90-A002\",\"pct\":100,\"qty\":19.44,\"unit\":\"KG\"}]', 1.000000, 'BOX', 0),
(320, 'b002', 'B92-A001', 'B92-A001/1/N/16/', 'B92-A001', 'CYC LIQUID', 'wip', 57, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', 1, 'bai', '2026-12-08 01:17:21', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(321, 'b002', 'B92-A002', 'B92-A002/1/N/16/', 'B92-A002', 'CYC MOTHER LIQUOR', 'wip', 57, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', 1, 'bai', '2026-12-08 01:17:21', '2026-12-14 08:09:40', 1, NULL, NULL, NULL, 0),
(322, 'b002', 'B92-B001', 'B92-B001/1/N/16/', 'B92-B001', 'CYC KRISTAL', 'wip', 57, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', 1, 'bai', '2026-12-08 01:17:21', '2026-12-14 08:09:40', 0, NULL, NULL, NULL, 0),
(323, 'b002', 'B92-B002', 'B92-B002/1/N/16/', 'B92-B002', 'CYC KRISTAL NOL', 'wip', 57, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', 1, 'bai', '2026-12-08 01:17:21', '2026-12-08 01:20:12', 0, NULL, NULL, NULL, 0),
(324, 'b002', 'B92-B003', 'B92-B003/1/N/16/', 'B92-B003', 'CYC FINES', 'wip', 57, 0.000000, NULL, NULL, NULL, NULL, NULL, NULL, 'Active', 1, 'bai', '2026-12-08 01:17:21', '2026-12-14 08:09:40', 1, NULL, NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `operator_produksi`
--

CREATE TABLE `operator_produksi` (
  `id` int NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'kosong = semua divisi',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='master operator produksi (pilihan kolom Operator hasil jadi)';

--
-- Dumping data for table `operator_produksi`
--

INSERT INTO `operator_produksi` (`id`, `nama`, `departemen`, `is_active`, `keterangan`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Andi Saputra', 'b001', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(2, 'Budi Hartono', 'b001', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(3, 'Citra Lestari', 'b001', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(4, 'Dewi Anggraini', 'b001', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(5, 'Eko Prasetyo', 'b002', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(6, 'Fajar Nugroho', 'b002', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(7, 'Gita Permata', 'b002', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(8, 'Hadi Wijaya', 'b003', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(9, 'Indah Sari', 'b003', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26'),
(10, 'Joko Susilo', 'b003', 1, 'dummy v17.22', 'seed', '2026-12-08 08:19:26', '2026-12-08 08:19:26');

-- --------------------------------------------------------

--
-- Table structure for table `p0_batch_groupheader`
--

CREATE TABLE `p0_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '5',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_out` decimal(14,6) DEFAULT '0.000000',
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p0_batch_groupheader`
--

INSERT INTO `p0_batch_groupheader` (`id`, `departemen`, `noid_two`, `date`, `note`, `note2`, `status`, `qty`, `sisa`, `total_qty_out`, `total_qty_o`, `close`, `closed_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'b001', 'PA000_131226_0001', '2026-12-13', 'DEMO v17.36 â€” Proses Awal P00 Mixing (boleh dihapus: hapus P02, P01, lalu P00)', NULL, 0, 0.000000, 13.000000, 94.000000, 94.000000, NULL, NULL, 'admin', 'admin', '2026-12-13 22:30:31', '2026-12-14 17:12:53');

-- --------------------------------------------------------

--
-- Table structure for table `p0_batch_header`
--

CREATE TABLE `p0_batch_header` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p0_batch_header`
--

INSERT INTO `p0_batch_header` (`id`, `noid_two`, `date`, `no_otomatis`, `shift`, `cuisine`, `suhu`, `ph`, `baume`, `jam_mulai`, `jam_selesai`, `keterangan`, `total_qty_p1`, `total_qty_p2`, `total_qty_k1`, `sisa_ch2001`, `sisa_ch2002`, `sisa_ch3001`, `sisa_ch3002`, `sisa_ch3003`, `sum_sisa_ch`, `sisa`, `proses`, `created_at`, `updated_at`) VALUES
(1, 'PA000_131226_0001', '2026-12-13', 'P00-A-131226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 107.000000, 94.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 13.000000, 0, '2026-12-13 22:30:31', '2026-12-14 17:12:53');

--
-- Triggers `p0_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p0_batch_header_bi` BEFORE INSERT ON `p0_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p0_batch_header_bu` BEFORE UPDATE ON `p0_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p0_batch_output`
--

CREATE TABLE `p0_batch_output` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(12,6) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(20,6) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(12,6) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(12,6) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)',
  `komp_bahan` text COLLATE utf8mb4_unicode_ci COMMENT 'komposisi bahan+batch hasil jadi: [{t,i,q}]'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p0_batch_output`
--

INSERT INTO `p0_batch_output` (`id`, `noid_two`, `noid_code_hasil`, `no_otomatis`, `hasil_jadi`, `tangki`, `qty`, `keterangan`, `total_qty_k1`, `sisa`, `status`, `date`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `qc_ok`, `qc_by`, `qc_at`, `bocor`, `massa`, `std_bawah`, `std_atas`, `operator`, `mix_key`, `komp_bahan`) VALUES
(1, 'PA000_131226_0001', 'B90-A002', 'P00-A-131226-01-001', 'B90-A002/1/N/16/P00A-01-131226-001', '', 107.000000, '', 94.000000, 13.000000, '0', '2026-12-13', '2026-12-13 22:30:31', '2026-12-14 17:12:53', 'KG', 107.000000, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mmxn09og81', NULL);

--
-- Triggers `p0_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p0_batch_output_bi` BEFORE INSERT ON `p0_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p0_batch_output_bu` BEFORE UPDATE ON `p0_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p0_batch_proses`
--

CREATE TABLE `p0_batch_proses` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_one` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p0_batch_proses`
--

INSERT INTO `p0_batch_proses` (`id`, `noid_two`, `no_otomatis`, `noid_one`, `bahan`, `ref_type`, `ref_id`, `tangki`, `qty`, `keterangan`, `source`, `total_qty`, `status`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `mix_key`) VALUES
(1, 'PA000_131226_0001', 'P00-A-131226-01-001', 'BAI-PRMPS01', '155-A02-0001/1/Y/16/1LISUIUR', 'WH', 1355, '', 100.000000, '', '', 100.000000, '0', '2026-12-13 22:30:31', '2026-12-14 17:12:53', 'KG', 100.000000, 'PRODUKSI', 'mmxn09og81'),
(2, 'PA000_131226_0001', 'P00-A-131226-01-001', 'BAI-PRMPS01', '155-B02-0001/1/Y/16/P12-A-081126-01-001-155-B02-0001-001', 'WH', 2998, '', 7.000000, '', '', 7.000000, '0', '2026-12-13 22:30:31', '2026-12-14 17:12:53', 'KG', 7.000000, 'PRODUKSI', 'mmxn09og81');

-- --------------------------------------------------------

--
-- Table structure for table `p1_batch_groupheader`
--

CREATE TABLE `p1_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `date` date DEFAULT NULL,
  `noid_one` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `p1_batch_groupheader`
--
DELIMITER $$
CREATE TRIGGER `trg_p1_batch_groupheader_bi` BEFORE INSERT ON `p1_batch_groupheader` FOR EACH ROW BEGIN

    
    IF IFNULL(NEW.total_qty_p2,0) = 0 THEN
        SET NEW.sisa = IFNULL(NEW.qty,0);
    ELSE
        SET NEW.sisa = IFNULL(NEW.qty,0) - IFNULL(NEW.total_qty_p2,0);
    END IF;   

END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p1_batch_groupheader_bu` BEFORE UPDATE ON `p1_batch_groupheader` FOR EACH ROW BEGIN

    
    IF IFNULL(NEW.total_qty_p2,0) = 0 THEN
        SET NEW.sisa = IFNULL(NEW.qty,0);
    ELSE
        SET NEW.sisa = IFNULL(NEW.qty,0) - IFNULL(NEW.total_qty_p2,0);
    END IF;

END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p1_batch_header`
--

CREATE TABLE `p1_batch_header` (
  `id` int NOT NULL,
  `noid_one` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `sisa2` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `code_adonan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) DEFAULT '0',
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `p1_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p1_batch_header_bi` BEFORE INSERT ON `p1_batch_header` FOR EACH ROW BEGIN

    
    IF (IFNULL(NEW.total_qty_k1,0) + IFNULL(NEW.total_qty_p2,0)) = 0 THEN
        SET NEW.sisa = IFNULL(NEW.total_qty_p1,0);
    ELSE
        SET NEW.sisa = IFNULL(NEW.total_qty_p1,0)
                      - (IFNULL(NEW.total_qty_k1,0) + IFNULL(NEW.total_qty_p2,0));
    END IF;

    
    IF (IFNULL(NEW.total_qty_p2,0) + IFNULL(NEW.total_qty_k1,0)) = 0 THEN
        SET NEW.sisa2 = IFNULL(NEW.total_qty_p1,0);
    ELSE
        SET NEW.sisa2 = IFNULL(NEW.total_qty_p1,0)
                       - (IFNULL(NEW.total_qty_p2,0) + IFNULL(NEW.total_qty_k1,0));
    END IF;
    
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);

END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p1_batch_header_bu` BEFORE UPDATE ON `p1_batch_header` FOR EACH ROW BEGIN

    
    IF (IFNULL(NEW.total_qty_k1,0)+IFNULL(NEW.total_qty_p2,0)) = 0 THEN
        SET NEW.sisa = IFNULL(NEW.total_qty_p1,0);
    ELSE
        SET NEW.sisa = IFNULL(NEW.total_qty_p1,0) - (IFNULL(NEW.total_qty_k1,0)+IFNULL(NEW.total_qty_p2,0));
    END IF;

    
    IF (IFNULL(NEW.total_qty_p2,0)+IFNULL(NEW.total_qty_k1,0)) = 0 THEN
        SET NEW.sisa2 = IFNULL(NEW.total_qty_p1,0);
    ELSE
        SET NEW.sisa2 = IFNULL(NEW.total_qty_p1,0) - (IFNULL(NEW.total_qty_p2,0)+IFNULL(NEW.total_qty_k1,0));
    END IF;
    
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);

END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p1_batch_output`
--

CREATE TABLE `p1_batch_output` (
  `id` int NOT NULL,
  `noid_one` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT '0.000000',
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(9,3) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(18,4) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(9,3) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(9,3) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `p1_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p1_batch_output_bi` BEFORE INSERT ON `p1_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p1_batch_output_bu` BEFORE UPDATE ON `p1_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p1_batch_proses`
--

CREATE TABLE `p1_batch_proses` (
  `id` int NOT NULL,
  `noid_one` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_grpo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `p2_batch_groupheader`
--

CREATE TABLE `p2_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '5',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_out` decimal(14,6) DEFAULT '0.000000',
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `p2_batch_header`
--

CREATE TABLE `p2_batch_header` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `p2_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p2_batch_header_bi` BEFORE INSERT ON `p2_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p2_batch_header_bu` BEFORE UPDATE ON `p2_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p2_batch_output`
--

CREATE TABLE `p2_batch_output` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(9,3) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(18,4) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(9,3) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(9,3) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `p2_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p2_batch_output_bi` BEFORE INSERT ON `p2_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p2_batch_output_bu` BEFORE UPDATE ON `p2_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p2_batch_proses`
--

CREATE TABLE `p2_batch_proses` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_one` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `p3_batch_groupheader`
--

CREATE TABLE `p3_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_three` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '8',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_out` decimal(14,6) DEFAULT '0.000000',
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `p3_batch_header`
--

CREATE TABLE `p3_batch_header` (
  `id` int NOT NULL,
  `noid_three` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `p3_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p3_batch_header_bi` BEFORE INSERT ON `p3_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p3_batch_header_bu` BEFORE UPDATE ON `p3_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p3_batch_output`
--

CREATE TABLE `p3_batch_output` (
  `id` int NOT NULL,
  `noid_three` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(9,3) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(18,4) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(9,3) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(9,3) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `p3_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p3_batch_output_bi` BEFORE INSERT ON `p3_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p3_batch_output_bu` BEFORE UPDATE ON `p3_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p3_batch_proses`
--

CREATE TABLE `p3_batch_proses` (
  `id` int NOT NULL,
  `noid_three` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `p4_batch_groupheader`
--

CREATE TABLE `p4_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '9',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_out` decimal(14,6) DEFAULT '0.000000',
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `p4_batch_header`
--

CREATE TABLE `p4_batch_header` (
  `id` int NOT NULL,
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `kejernihan` decimal(14,6) DEFAULT NULL,
  `kadar_air` decimal(14,6) DEFAULT NULL,
  `purity` decimal(14,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `p4_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p4_batch_header_bi` BEFORE INSERT ON `p4_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p4_batch_header_bu` BEFORE UPDATE ON `p4_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p4_batch_output`
--

CREATE TABLE `p4_batch_output` (
  `id` int NOT NULL,
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qrcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT '0.000000',
  `kejernihan` decimal(14,6) DEFAULT '0.000000',
  `ph` decimal(14,6) DEFAULT '0.000000',
  `kadar_air` decimal(14,6) DEFAULT '0.000000',
  `purity` decimal(14,6) DEFAULT '0.000000',
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(9,3) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(18,4) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(9,3) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(9,3) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `p4_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p4_batch_output_bi` BEFORE INSERT ON `p4_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p4_batch_output_bu` BEFORE UPDATE ON `p4_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p4_batch_proses`
--

CREATE TABLE `p4_batch_proses` (
  `id` int NOT NULL,
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_three` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `p5_batch_groupheader`
--

CREATE TABLE `p5_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '5',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_out` decimal(14,6) DEFAULT '0.000000',
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p5_batch_groupheader`
--

INSERT INTO `p5_batch_groupheader` (`id`, `departemen`, `noid_two`, `date`, `note`, `note2`, `status`, `qty`, `sisa`, `total_qty_out`, `total_qty_o`, `close`, `closed_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(4, 'b003', 'SA0107N_041126_0001', '2026-11-04', 'dummy SA 1 #3 (close)', NULL, 7, 1080.000000, 0.000000, 1080.000000, 1080.000000, NULL, NULL, 'admin', 'admin', '2026-11-29 17:50:36', '2026-12-15 15:06:14'),
(24, 'b002', 'CY0107N_021126_0001', '2026-11-02', 'dummy CY 1 #1', NULL, 7, 1300.000000, 0.000000, 1300.000000, 1300.000000, NULL, NULL, 'admin', 'admin', '2026-12-08 08:17:21', '2026-12-08 08:17:24'),
(44, 'b003', 'SA0107N_151226_0001', '2026-12-15', '', NULL, 7, 1080.000000, 0.000000, 1180.000000, 1180.000000, NULL, NULL, 'admin', 'admin', '2026-12-15 14:04:28', '2026-12-15 15:06:14'),
(45, 'b003', 'SA0107N_151226_0002', '2026-12-15', '', NULL, 7, 1080.000000, 0.000000, 1180.000000, 1180.000000, NULL, NULL, 'admin', 'admin', '2026-12-15 14:43:38', '2026-12-15 15:06:14'),
(46, 'b003', 'SA0107N_151226_0003', '2026-12-15', '', NULL, 7, 1080.000000, 0.000000, 1150.000000, 1150.000000, NULL, NULL, 'admin', 'admin', '2026-12-15 15:06:14', '2026-12-15 15:09:41'),
(47, 'b003', 'SA0107N_151226_0004', '2026-12-15', '', NULL, 7, 1080.000000, 1180.000000, 0.000000, 0.000000, NULL, NULL, 'admin', 'admin', '2026-12-15 16:10:28', '2026-12-15 16:10:29');

-- --------------------------------------------------------

--
-- Table structure for table `p5_batch_header`
--

CREATE TABLE `p5_batch_header` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p5_batch_header`
--

INSERT INTO `p5_batch_header` (`id`, `noid_two`, `date`, `no_otomatis`, `shift`, `cuisine`, `suhu`, `ph`, `baume`, `jam_mulai`, `jam_selesai`, `keterangan`, `total_qty_p1`, `total_qty_p2`, `total_qty_k1`, `sisa_ch2001`, `sisa_ch2002`, `sisa_ch3001`, `sisa_ch3002`, `sisa_ch3003`, `sum_sisa_ch`, `sisa`, `proses`, `created_at`, `updated_at`) VALUES
(22, 'SA0107N_041126_0001', '2026-11-04', 'P01-C-041126-01-001', 'C', '1', 41.000000, 7.000000, 0.000000, NULL, NULL, '', 1080.000000, 0.000000, 1080.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1, '2026-11-29 17:50:36', '2026-11-29 17:50:36'),
(23, 'SA0107N_041126_0001', '2026-11-04', 'P02-C-041126-01-001', 'C', '1', 42.000000, 7.000000, 0.000000, NULL, NULL, '', 1080.000000, 0.000000, 1080.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2, '2026-11-29 17:50:36', '2026-11-29 17:50:36'),
(24, 'SA0107N_041126_0001', '2026-11-04', 'P03-C-041126-01-001', 'C', '1', 43.000000, 7.000000, 0.000000, NULL, NULL, '', 1080.000000, 0.000000, 1080.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 3, '2026-11-29 17:50:36', '2026-11-29 17:50:36'),
(25, 'SA0107N_041126_0001', '2026-11-04', 'P04-C-041126-01-001', 'C', '1', 44.000000, 7.000000, 0.000000, NULL, NULL, '', 1080.000000, 0.000000, 1080.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 4, '2026-11-29 17:50:36', '2026-11-29 17:50:36'),
(26, 'SA0107N_041126_0001', '2026-11-04', 'P05-C-041126-01-001', 'C', '1', 45.000000, 7.000000, 0.000000, NULL, NULL, '', 1080.000000, 0.000000, 1080.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 5, '2026-11-29 17:50:36', '2026-11-29 17:50:36'),
(27, 'SA0107N_041126_0001', '2026-11-04', 'P06-C-041126-01-001', 'C', '1', 46.000000, 7.000000, 0.000000, NULL, NULL, '', 1080.000000, 0.000000, 1080.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 6, '2026-11-29 17:50:36', '2026-11-29 17:50:36'),
(28, 'SA0107N_041126_0001', '2026-11-04', 'P07-C-041126-01-001', 'C', '1', 47.000000, 7.000000, 0.000000, NULL, NULL, '', 1080.000000, 1080.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 7, '2026-11-29 17:50:36', '2026-12-15 15:06:14'),
(143, 'CY0107N_021126_0001', '2026-11-02', 'P01-A-021126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1, '2026-12-08 08:17:21', '2026-12-08 08:17:21'),
(144, 'CY0107N_021126_0001', '2026-11-02', 'P02-A-021126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2, '2026-12-08 08:17:21', '2026-12-08 08:17:21'),
(145, 'CY0107N_021126_0001', '2026-11-02', 'P03-A-021126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 3, '2026-12-08 08:17:21', '2026-12-08 08:17:21'),
(146, 'CY0107N_021126_0001', '2026-11-02', 'P04-A-021126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 4, '2026-12-08 08:17:21', '2026-12-08 08:17:21'),
(147, 'CY0107N_021126_0001', '2026-11-02', 'P05-A-021126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 5, '2026-12-08 08:17:21', '2026-12-08 08:17:21'),
(148, 'CY0107N_021126_0001', '2026-11-02', 'P06-A-021126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 6, '2026-12-08 08:17:21', '2026-12-08 08:17:21'),
(149, 'CY0107N_021126_0001', '2026-11-02', 'P07-A-021126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 7, '2026-12-08 08:17:21', '2026-12-08 08:17:24'),
(283, 'SA0107N_151226_0001', '2026-12-15', 'P01-A-151226-01-001', 'A', '1', 0.000000, 7.400000, 0.000000, '06:00:00', '07:00:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1, '2026-12-15 14:04:28', '2026-12-15 14:16:15'),
(284, 'SA0107N_151226_0001', '2026-12-15', 'P02-A-151226-01-001', 'A', '1', 0.000000, 7.400000, 0.000000, '07:00:00', '08:00:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2, '2026-12-15 14:16:15', '2026-12-15 14:16:15'),
(285, 'SA0107N_151226_0001', '2026-12-15', 'P03-A-151226-01-001', 'A', '1', 0.000000, 7.400000, 0.000000, '09:00:00', '09:30:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 3, '2026-12-15 14:16:15', '2026-12-15 14:16:15'),
(286, 'SA0107N_151226_0001', '2026-12-15', 'P04-A-151226-01-001', 'A', '1', 0.000000, 7.400000, 0.000000, '09:30:00', '10:30:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 4, '2026-12-15 14:16:15', '2026-12-15 14:16:15'),
(287, 'SA0107N_151226_0001', '2026-12-15', 'P05-A-151226-01-001', 'A', '1', 51.000000, 7.000000, 36.000000, '09:30:00', '10:30:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 5, '2026-12-15 14:16:15', '2026-12-15 14:16:15'),
(288, 'SA0107N_151226_0001', '2026-12-15', 'P06-A-151226-01-001', 'A', '1', 51.000000, 7.000000, 36.000000, '13:00:00', '14:30:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 6, '2026-12-15 14:16:15', '2026-12-15 14:16:15'),
(289, 'SA0107N_151226_0001', '2026-12-15', 'P07-A-151226-01-001', 'A', '1', 51.000000, 7.000000, 36.000000, '13:00:00', '14:30:00', '', 1180.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 7, '2026-12-15 14:16:15', '2026-12-15 15:06:14'),
(290, 'SA0107N_151226_0002', '2026-12-16', 'P01-A-161226-01-001', 'A', '1', 50.000000, 7.400000, 20.000000, '06:00:00', '07:30:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1, '2026-12-15 14:43:38', '2026-12-15 14:51:24'),
(291, 'SA0107N_151226_0002', '2026-12-16', 'P02-A-161226-01-001', 'A', '1', 50.000000, 7.400000, 20.000000, '07:30:00', '08:30:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2, '2026-12-15 14:51:24', '2026-12-15 14:51:24'),
(292, 'SA0107N_151226_0002', '2026-12-16', 'P03-A-161226-01-001', 'A', '1', 50.000000, 7.400000, 20.000000, '08:30:00', '09:30:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 3, '2026-12-15 14:51:24', '2026-12-15 14:51:24'),
(293, 'SA0107N_151226_0002', '2026-12-16', 'P04-A-161226-01-001', 'A', '1', 50.000000, 7.400000, 20.000000, '09:30:00', '12:30:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 4, '2026-12-15 14:51:24', '2026-12-15 14:51:24'),
(294, 'SA0107N_151226_0002', '2026-12-16', 'P05-A-161226-01-001', 'A', '1', 50.000000, 7.400000, 36.000000, '12:30:00', '14:40:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 5, '2026-12-15 14:51:24', '2026-12-15 14:51:24'),
(295, 'SA0107N_151226_0002', '2026-12-16', 'P06-A-161226-01-001', 'A', '1', 50.000000, 7.400000, 36.000000, '14:40:00', '16:00:00', '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 6, '2026-12-15 14:51:24', '2026-12-15 14:51:24'),
(296, 'SA0107N_151226_0002', '2026-12-16', 'P07-A-161226-01-001', 'A', '1', 50.000000, 7.400000, 36.000000, '14:40:00', '16:00:00', '', 1180.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 7, '2026-12-15 14:51:24', '2026-12-15 15:06:14'),
(297, 'SA0107N_151226_0003', '2026-12-17', 'P05-A-171226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, '08:00:00', '09:00:00', '', 1150.000000, 0.000000, 1150.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 5, '2026-12-15 15:06:14', '2026-12-15 15:06:14'),
(298, 'SA0107N_151226_0003', '2026-12-17', 'P06-A-171226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, '09:00:00', '11:00:00', '', 1150.000000, 0.000000, 1150.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 6, '2026-12-15 15:06:14', '2026-12-15 15:06:14'),
(299, 'SA0107N_151226_0003', '2026-12-17', 'P07-A-171226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, '11:00:00', '12:00:00', '', 1150.000000, 1150.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 7, '2026-12-15 15:06:14', '2026-12-15 15:09:41'),
(300, 'SA0107N_151226_0004', '2026-12-15', 'P01-A-151226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1, '2026-12-15 16:10:28', '2026-12-15 16:10:28'),
(301, 'SA0107N_151226_0004', '2026-12-15', 'P02-A-151226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2, '2026-12-15 16:10:29', '2026-12-15 16:10:29'),
(302, 'SA0107N_151226_0004', '2026-12-15', 'P03-A-151226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 3, '2026-12-15 16:10:29', '2026-12-15 16:10:29'),
(303, 'SA0107N_151226_0004', '2026-12-15', 'P04-A-151226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 4, '2026-12-15 16:10:29', '2026-12-15 16:10:29'),
(304, 'SA0107N_151226_0004', '2026-12-15', 'P05-A-151226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 5, '2026-12-15 16:10:29', '2026-12-15 16:10:29'),
(305, 'SA0107N_151226_0004', '2026-12-15', 'P06-A-151226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1180.000000, 0.000000, 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 6, '2026-12-15 16:10:29', '2026-12-15 16:10:29'),
(306, 'SA0107N_151226_0004', '2026-12-15', 'P07-A-151226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1180.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1180.000000, 7, '2026-12-15 16:10:29', '2026-12-15 16:10:29');

--
-- Triggers `p5_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p5_batch_header_bi` BEFORE INSERT ON `p5_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p5_batch_header_bu` BEFORE UPDATE ON `p5_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p5_batch_output`
--

CREATE TABLE `p5_batch_output` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI' COMMENT 'jenis pemakaian: PRODUKSI / REPACK / SAMPLE / OTHER',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(12,6) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(20,6) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(12,6) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(12,6) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)',
  `komp_bahan` text COLLATE utf8mb4_unicode_ci COMMENT 'komposisi bahan+batch hasil jadi: [{t,i,q}]'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p5_batch_output`
--

INSERT INTO `p5_batch_output` (`id`, `noid_two`, `noid_code_hasil`, `no_otomatis`, `hasil_jadi`, `tangki`, `qty`, `keterangan`, `total_qty_k1`, `sisa`, `status`, `date`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `qc_ok`, `qc_by`, `qc_at`, `bocor`, `massa`, `std_bawah`, `std_atas`, `operator`, `mix_key`, `komp_bahan`) VALUES
(6, 'SA0107N_041126_0001', 'B91-A001', 'P07-C-041126-01-001', 'B91-A001/1/N/16/P07C-01-041126-001', '', 650.000000, '', 650.000000, 0.000000, '7', '2026-11-04', '2026-11-29 17:50:36', '2026-11-29 17:50:37', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'SA0107N_041126_0001', 'B91-A002', 'P07-C-041126-01-001', 'B91-A002/1/N/16/P07C-01-041126-001', '', 430.000000, '', 430.000000, 0.000000, '7', '2026-11-04', '2026-11-29 17:50:36', '2026-12-15 15:06:14', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(37, 'CY0107N_021126_0001', 'B92-A001', 'P07-A-021126-01-002', 'B92-A001/1/N/16/P07A-01-021126-002', '', 850.000000, '', 850.000000, 0.000000, '7', '2026-11-02', '2026-12-08 08:17:21', '2026-12-08 08:17:24', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(38, 'CY0107N_021126_0001', 'B92-A002', 'P07-A-021126-01-002', 'B92-A002/1/N/16/P07A-01-021126-002', '', 450.000000, '', 450.000000, 0.000000, '7', '2026-11-02', '2026-12-08 08:17:21', '2026-12-08 08:17:24', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(77, 'SA0107N_151226_0001', 'B91-A001', 'P07-A-151226-01-001', 'B91-A001/1/N/16/P07A-01-151226-001', 'C2', 875.000000, '', 875.000000, 0.000000, '7', '2026-12-15', '2026-12-15 14:16:15', '2026-12-15 14:35:07', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(78, 'SA0107N_151226_0001', 'B91-A002', 'P07-A-151226-01-001', 'B91-A002/1/N/16/P07A-01-151226-001', 'C3', 305.000000, '', 305.000000, 0.000000, '7', '2026-12-15', '2026-12-15 14:16:15', '2026-12-15 15:06:14', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(79, 'SA0107N_151226_0002', 'B91-A001', 'P07-A-161226-01-001', 'B91-A001/1/N/16/P07A-01-161226-001', 'F2', 750.000000, '', 750.000000, 0.000000, '7', '2026-12-16', '2026-12-15 14:51:24', '2026-12-15 15:00:22', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(80, 'SA0107N_151226_0002', 'B91-A002', 'P07-A-161226-01-001', 'B91-A002/1/N/16/P07A-01-161226-001', 'F3', 430.000000, '', 430.000000, 0.000000, '7', '2026-12-16', '2026-12-15 14:51:24', '2026-12-15 15:06:14', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(81, 'SA0107N_151226_0003', 'B91-A001', 'P07-A-171226-01-001', 'B91-A001/1/N/16/P07A-01-171226-001', 'W1', 1150.000000, '', 1150.000000, 0.000000, '7', '2026-12-17', '2026-12-15 15:06:14', '2026-12-15 15:09:41', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(82, 'SA0107N_151226_0004', 'B91-A001', 'P07-A-151226-01-002', 'B91-A001/1/N/16/P07A-01-151226-002', '', 1000.000000, '', 0.000000, 1000.000000, '7', '2026-12-15', '2026-12-15 16:10:29', '2026-12-15 16:10:29', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(83, 'SA0107N_151226_0004', 'B91-A002', 'P07-A-151226-01-002', 'B91-A002/1/N/16/P07A-01-151226-002', '', 180.000000, '', 0.000000, 180.000000, '7', '2026-12-15', '2026-12-15 16:10:29', '2026-12-15 16:10:29', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Triggers `p5_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p5_batch_output_bi` BEFORE INSERT ON `p5_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p5_batch_output_bu` BEFORE UPDATE ON `p5_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p5_batch_proses`
--

CREATE TABLE `p5_batch_proses` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_one` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI' COMMENT 'jenis pemakaian: PRODUKSI / REPACK / SAMPLE / OTHER',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p5_batch_proses`
--

INSERT INTO `p5_batch_proses` (`id`, `noid_two`, `no_otomatis`, `noid_one`, `bahan`, `ref_type`, `ref_id`, `tangki`, `qty`, `keterangan`, `source`, `total_qty`, `status`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `mix_key`) VALUES
(9, 'SA0107N_041126_0001', 'P01-C-041126-01-001', 'BAI-PRMPS03', 'B11-A01-2001/1/Y/16/DUMMY2610', 'WH', 956, '', 1000.000000, '', '', 1000.000000, '1', '2026-11-29 17:50:36', '2026-11-29 17:50:36', NULL, NULL, 'PRODUKSI', NULL),
(10, 'SA0107N_041126_0001', 'P01-C-041126-01-001', 'BAI-PRMPS03', 'B11-A01-A001/1/Y/16/DUMMY2610', 'WH', 958, '', 15.000000, '', '', 15.000000, '1', '2026-11-29 17:50:36', '2026-11-29 17:50:36', NULL, NULL, 'PRODUKSI', NULL),
(11, 'SA0107N_041126_0001', 'P01-C-041126-01-001', 'BAI-PRMPS03', 'B11-A02-C001/1/Y/16/DUMMY2610', 'WH', 960, '', 382.500000, '', '', 382.500000, '1', '2026-11-29 17:50:36', '2026-11-29 17:50:36', NULL, NULL, 'PRODUKSI', NULL),
(68, 'CY0107N_021126_0001', 'P01-A-021126-01-002', 'BAI-PRMPS02', 'B11-A02-C003/1/Y/16/CHA2611A', 'WH', 2039, '', 520.000000, '', '', 520.000000, '1', '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, 'PRODUKSI', NULL),
(69, 'CY0107N_021126_0001', 'P01-A-021126-01-002', 'BAI-PRMPS02', 'B11-A01-S001/1/Y/16/SFA2611A', 'WH', 2038, '', 580.000000, '', '', 580.000000, '1', '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, 'PRODUKSI', NULL),
(70, 'CY0107N_021126_0001', 'P01-A-021126-01-002', 'BAI-PRMPS02', 'B11-A01-C001/1/Y/16/NAO2611A', 'WH', 2037, '', 190.000000, '', '', 190.000000, '1', '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, 'PRODUKSI', NULL),
(71, 'CY0107N_021126_0001', 'P01-A-021126-01-002', 'BAI-PRMPS02', 'B11-A01-A001/1/Y/16/AC2611A', 'WH', 2036, '', 10.000000, '', '', 10.000000, '1', '2026-12-08 08:17:21', '2026-12-08 08:17:21', NULL, NULL, 'PRODUKSI', NULL),
(148, 'SA0107N_151226_0001', 'P01-A-151226-01-001', 'BAI-PRMPS03', 'B11-A01-2001/1/Y/16/DUMMY2610', 'WH', 956, 'C', 1080.000000, '', '', 1080.000000, '1', '2026-12-15 14:04:28', '2026-12-15 14:16:15', 'KG', 1080.000000, 'PRODUKSI', NULL),
(149, 'SA0107N_151226_0001', 'P01-A-151226-01-001', 'BAI-PRMPS03', 'B11-A02-C001/1/Y/16/DUMMY2610', 'WH', 960, 'C', 382.500000, '', '', 382.500000, '1', '2026-12-15 14:04:28', '2026-12-15 14:16:15', 'KG', 382.500000, 'PRODUKSI', NULL),
(150, 'SA0107N_151226_0001', 'P02-A-151226-01-001', 'BAI-PRMPS03', 'B11-A01-A001/1/Y/16/19092026', 'WH', 957, 'C', 9.000000, '', '', 9.000000, '2', '2026-12-15 14:16:15', '2026-12-15 14:16:15', 'KG', 9.000000, 'PRODUKSI', NULL),
(151, 'SA0107N_151226_0002', 'P01-A-161226-01-001', 'BAI-PRMPS03', 'B11-A01-2001/1/Y/16/20260821', 'WH', 955, 'A8', 1000.000000, '', '', 1000.000000, '1', '2026-12-15 14:43:38', '2026-12-15 14:43:38', 'KG', 1000.000000, 'PRODUKSI', NULL),
(152, 'SA0107N_151226_0002', 'P01-A-161226-01-001', 'BAI-PRMPS03', 'B11-A02-C001/1/Y/16/DUMMY2610', 'WH', 960, 'A8', 382.500000, '', '', 382.500000, '1', '2026-12-15 14:43:39', '2026-12-15 14:51:24', 'KG', 382.500000, 'PRODUKSI', NULL),
(153, 'SA0107N_151226_0002', 'P02-A-161226-01-001', 'BAI-PRMPS03', 'B11-A01-A001/1/Y/16/19092026', 'WH', 957, 'A8', 9.000000, '', '', 9.000000, '2', '2026-12-15 14:51:24', '2026-12-15 14:51:24', 'KG', 9.000000, 'PRODUKSI', NULL),
(154, 'SA0107N_151226_0003', 'P05-A-171226-01-001', 'P07-C-041126-01-001', 'B91-A002/1/N/16/P07C-01-041126-001', 'OUT5', 7, 'A1', 430.000000, '', 'R', 430.000000, '5', '2026-12-15 15:06:14', '2026-12-15 15:06:14', NULL, NULL, 'WIP', NULL),
(155, 'SA0107N_151226_0003', 'P05-A-171226-01-001', 'P07-A-151226-01-001', 'B91-A002/1/N/16/P07A-01-151226-001', 'OUT5', 78, 'A1', 305.000000, '', 'R', 305.000000, '5', '2026-12-15 15:06:14', '2026-12-15 15:06:14', NULL, NULL, 'WIP', NULL),
(156, 'SA0107N_151226_0003', 'P05-A-171226-01-001', 'P07-A-161226-01-001', 'B91-A002/1/N/16/P07A-01-161226-001', 'OUT5', 80, 'A1', 430.000000, '', 'R', 430.000000, '5', '2026-12-15 15:06:14', '2026-12-15 15:06:14', NULL, NULL, 'WIP', NULL),
(157, 'SA0107N_151226_0004', 'P01-A-151226-01-002', 'BAI-PRMPS03', 'B11-A01-2001/1/Y/16/DUMMY2610', 'WH', 956, 'A1', 1000.000000, '', '', 1000.000000, '1', '2026-12-15 16:10:28', '2026-12-15 16:10:28', 'KG', 1000.000000, 'PRODUKSI', NULL),
(158, 'SA0107N_151226_0004', 'P01-A-151226-01-002', 'BAI-PRMPS03', 'B11-A02-C001/1/Y/16/DUMMY2610', 'WH', 960, 'A1', 382.500000, '', '', 382.500000, '1', '2026-12-15 16:10:29', '2026-12-15 16:10:29', 'KG', 382.500000, 'PRODUKSI', NULL),
(159, 'SA0107N_151226_0004', 'P02-A-151226-01-002', 'BAI-PRMPS03', 'B11-A01-A001/1/Y/16/19092026', 'WH', 957, '', 9.000000, '', '', 9.000000, '2', '2026-12-15 16:10:29', '2026-12-15 16:10:29', 'KG', 9.000000, 'PRODUKSI', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `p6_batch_groupheader`
--

CREATE TABLE `p6_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '5',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_out` decimal(14,6) DEFAULT '0.000000',
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p6_batch_groupheader`
--

INSERT INTO `p6_batch_groupheader` (`id`, `departemen`, `noid_two`, `date`, `note`, `note2`, `status`, `qty`, `sisa`, `total_qty_out`, `total_qty_o`, `close`, `closed_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(3, 'b003', 'SA08N_061126_0001', '2026-11-06', 'dummy SA 2 #3 (close)', NULL, 8, 800.000000, 0.000000, 650.000000, 650.000000, NULL, NULL, 'admin', 'admin', '2026-11-29 17:50:37', '2026-12-15 13:56:48'),
(21, 'b002', 'CY08N_041126_0001', '2026-11-04', 'dummy CY 2 #1', NULL, 8, 1200.000000, 0.000000, 1300.000000, 1300.000000, NULL, NULL, 'admin', 'admin', '2026-12-08 08:17:24', '2026-12-08 08:17:27'),
(41, 'b003', 'SA08N_151226_0001', '2026-12-15', '', NULL, 8, 800.000000, 0.000000, 1150.000000, 1150.000000, NULL, NULL, 'admin', 'admin', '2026-12-15 15:09:41', '2026-12-15 15:12:15');

-- --------------------------------------------------------

--
-- Table structure for table `p6_batch_header`
--

CREATE TABLE `p6_batch_header` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p6_batch_header`
--

INSERT INTO `p6_batch_header` (`id`, `noid_two`, `date`, `no_otomatis`, `shift`, `cuisine`, `suhu`, `ph`, `baume`, `jam_mulai`, `jam_selesai`, `keterangan`, `total_qty_p1`, `total_qty_p2`, `total_qty_k1`, `sisa_ch2001`, `sisa_ch2002`, `sisa_ch3001`, `sisa_ch3002`, `sisa_ch3003`, `sum_sisa_ch`, `sisa`, `proses`, `created_at`, `updated_at`) VALUES
(3, 'SA08N_061126_0001', '2026-11-06', 'P08-A-061126-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 650.000000, 650.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 8, '2026-11-29 17:50:37', '2026-12-15 13:56:48'),
(21, 'CY08N_041126_0001', '2026-11-04', 'P08-A-041126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 8, '2026-12-08 08:17:24', '2026-12-08 08:17:27'),
(41, 'SA08N_151226_0001', '2026-12-18', 'P08-A-181226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, '12:00:00', '13:00:00', '', 1150.000000, 1150.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 8, '2026-12-15 15:09:41', '2026-12-15 15:12:57');

--
-- Triggers `p6_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p6_batch_header_bi` BEFORE INSERT ON `p6_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p6_batch_header_bu` BEFORE UPDATE ON `p6_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p6_batch_output`
--

CREATE TABLE `p6_batch_output` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI' COMMENT 'jenis pemakaian: PRODUKSI / REPACK / SAMPLE / OTHER',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(12,6) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(20,6) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(12,6) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(12,6) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)',
  `komp_bahan` text COLLATE utf8mb4_unicode_ci COMMENT 'komposisi bahan+batch hasil jadi: [{t,i,q}]'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p6_batch_output`
--

INSERT INTO `p6_batch_output` (`id`, `noid_two`, `noid_code_hasil`, `no_otomatis`, `hasil_jadi`, `tangki`, `qty`, `keterangan`, `total_qty_k1`, `sisa`, `status`, `date`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `qc_ok`, `qc_by`, `qc_at`, `bocor`, `massa`, `std_bawah`, `std_atas`, `operator`, `mix_key`, `komp_bahan`) VALUES
(28, 'CY08N_041126_0001', 'B92-B001', 'P08-A-041126-01-002', 'B92-B001/1/N/16/P08A-01-041126-002', '', 1105.000000, '', 1105.000000, 0.000000, '8', '2026-11-04', '2026-12-08 08:17:24', '2026-12-08 08:17:27', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(29, 'CY08N_041126_0001', 'B92-B003', 'P08-A-041126-01-002', 'B92-B003/1/N/16/P08A-01-041126-002', '', 195.000000, '', 195.000000, 0.000000, '8', '2026-11-04', '2026-12-08 08:17:24', '2026-12-08 08:17:27', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(68, 'SA08N_061126_0001', 'B91-B001', 'P08-A-061126-01-001', 'B91-B001/1/N/16/P08A-01-061126-001', 'C3', 650.000000, '', 650.000000, 0.000000, '8', '2026-11-06', '2026-12-15 13:55:17', '2026-12-15 13:56:07', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(69, 'SA08N_151226_0001', 'B91-A001', 'P08-A-181226-01-001', 'B91-A001/1/N/16/P08A-01-181226-001', 'A8', 1150.000000, '', 1150.000000, 0.000000, '8', '2026-12-15', '2026-12-15 15:09:41', '2026-12-15 15:12:15', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Triggers `p6_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p6_batch_output_bi` BEFORE INSERT ON `p6_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p6_batch_output_bu` BEFORE UPDATE ON `p6_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p6_batch_proses`
--

CREATE TABLE `p6_batch_proses` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_one` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI' COMMENT 'jenis pemakaian: PRODUKSI / REPACK / SAMPLE / OTHER',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p6_batch_proses`
--

INSERT INTO `p6_batch_proses` (`id`, `noid_two`, `no_otomatis`, `noid_one`, `bahan`, `ref_type`, `ref_id`, `tangki`, `qty`, `keterangan`, `source`, `total_qty`, `status`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `mix_key`) VALUES
(5, 'SA08N_061126_0001', 'P08-A-061126-01-001', 'P07-C-041126-01-001', 'B91-A001/1/N/16/P07C-01-041126-001', 'OUT5', 6, '', 650.000000, '', '', 650.000000, '8', '2026-11-29 17:50:37', '2026-11-29 17:50:37', NULL, NULL, 'PRODUKSI', NULL),
(35, 'CY08N_041126_0001', 'P08-A-041126-01-002', 'P07-A-021126-01-002', 'B92-A001/1/N/16/P07A-01-021126-002', 'OUT5', 37, '', 850.000000, '', '', 850.000000, '8', '2026-12-08 08:17:24', '2026-12-08 08:17:24', NULL, NULL, 'PRODUKSI', NULL),
(36, 'CY08N_041126_0001', 'P08-A-041126-01-002', 'P07-A-021126-01-002', 'B92-A002/1/N/16/P07A-01-021126-002', 'OUT5', 38, '', 450.000000, '', 'R', 450.000000, '8', '2026-12-08 08:17:24', '2026-12-08 08:17:24', NULL, NULL, 'PRODUKSI', NULL),
(65, 'SA08N_151226_0001', 'P08-A-181226-01-001', 'P07-A-171226-01-001', 'B91-A001/1/N/16/P07A-01-171226-001', 'OUT5', 81, 'A8', 1150.000000, '', '', 1150.000000, '8', '2026-12-15 15:09:41', '2026-12-15 15:09:41', NULL, NULL, 'WIP', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `p7_batch_groupheader`
--

CREATE TABLE `p7_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '9',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_out` decimal(14,6) DEFAULT '0.000000',
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p7_batch_groupheader`
--

INSERT INTO `p7_batch_groupheader` (`id`, `departemen`, `noid_four`, `date`, `note`, `note2`, `status`, `qty`, `sisa`, `total_qty_out`, `total_qty_o`, `created_at`, `updated_at`, `close`, `closed_at`, `created_by`, `updated_by`) VALUES
(3, 'b003', 'SA0912N_081126_0001', '2026-11-08', 'dummy SA 3 #3 (selesai)', NULL, 12, 1080.000000, 650.000000, 0.000000, 0.000000, '2026-11-29 17:50:38', '2026-12-15 13:56:07', 'Y', '2026-12-14 18:31:33', 'admin', 'admin'),
(22, 'b002', 'CY0912N_061126_0001', '2026-11-06', 'dummy CY 3 #1', NULL, 12, 1200.000000, 1300.000000, 0.000000, 0.000000, '2026-12-08 08:17:27', '2026-12-08 08:17:27', 'Y', '2026-12-08 08:17:27', 'admin', 'admin'),
(42, 'b003', 'SA0912N_151226_0001', '2026-12-15', '', NULL, 12, 1080.000000, 875.000000, 0.000000, 0.000000, '2026-12-15 14:34:33', '2026-12-15 14:37:47', 'Y', '2026-12-15 14:37:47', 'admin', 'admin'),
(43, 'b003', 'SA0912N_151226_0002', '2026-12-15', '', NULL, 12, 1080.000000, 750.000000, 0.000000, 0.000000, '2026-12-15 15:00:22', '2026-12-15 15:17:31', 'Y', '2026-12-15 15:17:31', 'admin', 'admin'),
(44, 'b003', 'SA0912N_151226_0003', '2026-12-15', '', NULL, 12, 1080.000000, 1150.000000, 0.000000, 0.000000, '2026-12-15 15:12:14', '2026-12-15 15:17:28', 'Y', '2026-12-15 15:17:28', 'admin', 'admin'),
(45, 'b003', 'SA0912N_151226_0004', '2026-12-15', '', NULL, 12, 1080.000000, 100.000000, 0.000000, 0.000000, '2026-12-15 15:27:28', '2026-12-15 15:28:31', 'Y', '2026-12-15 15:28:31', 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `p7_batch_header`
--

CREATE TABLE `p7_batch_header` (
  `id` int NOT NULL,
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `kejernihan` decimal(14,6) DEFAULT NULL,
  `kadar_air` decimal(14,6) DEFAULT NULL,
  `purity` decimal(14,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p7_batch_header`
--

INSERT INTO `p7_batch_header` (`id`, `noid_four`, `date`, `no_otomatis`, `shift`, `cuisine`, `suhu`, `ph`, `baume`, `kejernihan`, `kadar_air`, `purity`, `jam_mulai`, `jam_selesai`, `keterangan`, `total_qty_p1`, `total_qty_p2`, `total_qty_k1`, `sisa_ch2001`, `sisa_ch2002`, `sisa_ch3001`, `sisa_ch3002`, `sisa_ch3003`, `sum_sisa_ch`, `sisa`, `proses`, `created_at`, `updated_at`) VALUES
(9, 'SA0912N_081126_0001', '2026-11-08', 'P09-A-081126-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 650.000000, 0.000000, 650.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 9, '2026-11-29 17:50:38', '2026-12-15 13:56:06'),
(10, 'SA0912N_081126_0001', '2026-11-08', 'P10-A-081126-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 650.000000, 0.000000, 650.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 10, '2026-11-29 17:50:38', '2026-12-15 13:56:06'),
(11, 'SA0912N_081126_0001', '2026-11-08', 'P11-A-081126-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 650.000000, 0.000000, 650.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 11, '2026-11-29 17:50:38', '2026-12-15 13:56:06'),
(12, 'SA0912N_081126_0001', '2026-11-08', 'P12-A-081126-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 650.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 650.000000, 12, '2026-11-29 17:50:38', '2026-12-15 13:56:07'),
(79, 'CY0912N_061126_0001', '2026-11-06', 'P09-A-061126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 9, '2026-12-08 08:17:27', '2026-12-08 08:17:27'),
(80, 'CY0912N_061126_0001', '2026-11-06', 'P10-A-061126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 10, '2026-12-08 08:17:27', '2026-12-08 08:17:27'),
(81, 'CY0912N_061126_0001', '2026-11-06', 'P11-A-061126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 11, '2026-12-08 08:17:27', '2026-12-08 08:17:27'),
(82, 'CY0912N_061126_0001', '2026-11-06', 'P12-A-061126-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1300.000000, 12, '2026-12-08 08:17:27', '2026-12-08 08:17:27'),
(159, 'SA0912N_151226_0001', '2026-12-15', 'P09-A-151226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '14:30:00', '15:00:00', '', 875.000000, 0.000000, 875.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 9, '2026-12-15 14:34:33', '2026-12-15 14:34:33'),
(160, 'SA0912N_151226_0001', '2026-12-15', 'P10-B-151226-01-001', 'B', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '15:00:00', '16:00:00', '', 875.000000, 0.000000, 875.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 10, '2026-12-15 14:34:33', '2026-12-15 14:34:33'),
(161, 'SA0912N_151226_0001', '2026-12-15', 'P11-B-151226-01-001', 'B', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '15:00:00', '16:00:00', '', 875.000000, 0.000000, 875.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 11, '2026-12-15 14:34:33', '2026-12-15 14:34:33'),
(162, 'SA0912N_151226_0001', '2026-12-16', 'P12-A-161226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 875.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 875.000000, 12, '2026-12-15 14:34:34', '2026-12-15 14:34:34'),
(163, 'SA0912N_151226_0002', '2026-12-15', 'P09-A-151226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '16:30:00', '17:50:00', '', 750.000000, 0.000000, 750.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 9, '2026-12-15 15:00:22', '2026-12-15 15:00:22'),
(164, 'SA0912N_151226_0002', '2026-12-15', 'P10-A-151226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '17:50:00', '19:00:00', '', 750.000000, 0.000000, 750.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 10, '2026-12-15 15:00:22', '2026-12-15 15:00:22'),
(165, 'SA0912N_151226_0002', '2026-12-15', 'P11-A-151226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '20:00:00', '22:00:00', '', 750.000000, 0.000000, 750.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 11, '2026-12-15 15:00:22', '2026-12-15 15:00:22'),
(166, 'SA0912N_151226_0002', '2026-12-15', 'P12-A-151226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '07:00:00', '09:00:00', '', 750.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 750.000000, 12, '2026-12-15 15:00:22', '2026-12-15 15:00:22'),
(167, 'SA0912N_151226_0003', '2026-12-18', 'P09-A-181226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '13:00:00', '15:00:00', '', 1150.000000, 0.000000, 1150.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 9, '2026-12-15 15:12:14', '2026-12-15 15:16:01'),
(168, 'SA0912N_151226_0003', '2026-12-18', 'P10-A-181226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '15:00:00', '17:00:00', '', 1150.000000, 0.000000, 1150.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 10, '2026-12-15 15:16:01', '2026-12-15 15:16:01'),
(169, 'SA0912N_151226_0003', '2026-12-18', 'P11-A-181226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '17:00:00', '18:00:00', '', 1150.000000, 0.000000, 1150.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 11, '2026-12-15 15:16:01', '2026-12-15 15:16:01'),
(170, 'SA0912N_151226_0003', '2026-12-18', 'P12-A-181226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '08:00:00', '09:00:00', '', 1150.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1150.000000, 12, '2026-12-15 15:16:01', '2026-12-15 15:16:01'),
(171, 'SA0912N_151226_0004', '2026-12-18', 'P11-A-181226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '07:00:00', '08:00:00', '', 100.000000, 0.000000, 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 11, '2026-12-15 15:27:28', '2026-12-15 15:27:28'),
(172, 'SA0912N_151226_0004', '2026-12-18', 'P12-A-181226-01-002', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '08:00:00', '09:00:00', '', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 12, '2026-12-15 15:27:28', '2026-12-15 15:27:28');

--
-- Triggers `p7_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p7_batch_header_bi` BEFORE INSERT ON `p7_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p7_batch_header_bu` BEFORE UPDATE ON `p7_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p7_batch_output`
--

CREATE TABLE `p7_batch_output` (
  `id` int NOT NULL,
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qrcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT '0.000000',
  `kejernihan` decimal(14,6) DEFAULT '0.000000',
  `ph` decimal(14,6) DEFAULT '0.000000',
  `kadar_air` decimal(14,6) DEFAULT '0.000000',
  `purity` decimal(14,6) DEFAULT '0.000000',
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI' COMMENT 'jenis pemakaian: PRODUKSI / REPACK / SAMPLE / OTHER',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(12,6) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(20,6) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(12,6) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(12,6) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)',
  `komp_bahan` text COLLATE utf8mb4_unicode_ci COMMENT 'komposisi bahan+batch hasil jadi: [{t,i,q}]'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p7_batch_output`
--

INSERT INTO `p7_batch_output` (`id`, `noid_four`, `noid_code_hasil`, `no_otomatis`, `hasil_jadi`, `qrcode`, `tangki`, `qty`, `kejernihan`, `ph`, `kadar_air`, `purity`, `keterangan`, `total_qty_k1`, `sisa`, `status`, `date`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `qc_ok`, `qc_by`, `qc_at`, `bocor`, `massa`, `std_bawah`, `std_atas`, `operator`, `mix_key`, `komp_bahan`) VALUES
(3, 'SA0912N_081126_0001', '155-B02-0001', 'P12-A-081126-01-001', 'P12-A-081126-01-001-155-B02-0001-001', '155-B02-0001/1/N/38/1KIAUIUR', '', 650.000000, 98.500000, 6.800000, 0.120000, 99.600000, '', 0.000000, 650.000000, '12', '2026-11-08', '2026-11-29 17:50:38', '2026-12-15 13:56:07', 'KG', 650.000000, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(20, 'CY0912N_061126_0001', '155-A02-0001', 'P12-A-061126-01-002', 'P12-A-061126-01-002-155-A02-0001-001', '155-A02-0001/1/N/38/1KIRUIUR', '', 1300.000000, 0.000000, 0.000000, 0.000000, 0.000000, '', 0.000000, 1300.000000, '12', '2026-11-06', '2026-12-08 08:17:27', '2026-12-08 08:17:27', NULL, NULL, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(40, 'SA0912N_151226_0001', '155-B01-0003', 'P12-A-161226-01-001', 'P12-A-161226-01-001-155-B01-0003-001', '155-B01-0003/1/N/38/1LSRUIUR', '', 875.000000, 99.100000, 6.770000, 12.000000, 100.620000, '', 0.000000, 875.000000, '12', '2026-12-16', '2026-12-15 14:34:34', '2026-12-15 14:36:55', 'KG', 875.000000, 'PRODUKSI', 1, 'qc01', '2026-12-15 14:36:55', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(41, 'SA0912N_151226_0002', '155-B01-0002', 'P12-A-151226-01-001', 'P12-A-151226-01-001-155-B01-0002-001', '155-B01-0002/1/N/38/1LSEUIUR', 'A', 750.000000, 99.100000, 6.900000, 12.990000, 100.040000, '', 0.000000, 750.000000, '12', '2026-12-15', '2026-12-15 15:00:22', '2026-12-15 15:16:46', 'KG', 750.000000, 'PRODUKSI', 1, 'qc01', '2026-12-15 15:16:46', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(42, 'SA0912N_151226_0003', '155-B01-0003', 'P12-A-181226-01-001', 'P12-A-181226-01-001-155-B01-0003-001', '155-B01-0003/1/N/38/1LSAUIUR', '', 1150.000000, 99.300000, 7.020000, 13.210000, 100.560000, '', 0.000000, 1150.000000, '12', '2026-12-18', '2026-12-15 15:16:01', '2026-12-15 15:17:11', 'KG', 1150.000000, 'PRODUKSI', 1, 'qc01', '2026-12-15 15:17:11', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(43, 'SA0912N_151226_0004', '155-B01-0003', 'P12-A-181226-01-002', 'P12-A-181226-01-002-155-B01-0003-001', '155-B01-0003/1/N/38/1LSAUIUR', 'C1', 100.000000, 99.100000, 6.900000, 12.990000, 100.040000, '', 0.000000, 100.000000, '12', '2026-12-18', '2026-12-15 15:27:28', '2026-12-15 15:28:12', 'KG', 100.000000, 'REPACK', 1, 'qc01', '2026-12-15 15:28:12', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Triggers `p7_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p7_batch_output_bi` BEFORE INSERT ON `p7_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p7_batch_output_bu` BEFORE UPDATE ON `p7_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p7_batch_proses`
--

CREATE TABLE `p7_batch_proses` (
  `id` int NOT NULL,
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_three` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI' COMMENT 'jenis pemakaian: PRODUKSI / REPACK / SAMPLE / OTHER',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p7_batch_proses`
--

INSERT INTO `p7_batch_proses` (`id`, `noid_four`, `no_otomatis`, `noid_three`, `bahan`, `ref_type`, `ref_id`, `tangki`, `qty`, `keterangan`, `source`, `total_qty`, `status`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `mix_key`) VALUES
(6, 'SA0912N_081126_0001', 'P11-A-081126-01-001', 'BAI-PRMPS03', 'B31-B01-W009/1/Y/16/', 'WH', 968, '', 41.000000, '', '', 41.000000, '11', '2026-11-29 17:50:38', '2026-11-29 17:50:38', NULL, NULL, 'PRODUKSI', NULL),
(42, 'CY0912N_061126_0001', 'P09-A-061126-01-002', 'P08-A-041126-01-002', 'B92-B001/1/N/16/P08A-01-041126-002', 'OUT6', 28, '', 1105.000000, '', '', 1105.000000, '9', '2026-12-08 08:17:27', '2026-12-08 08:17:27', NULL, NULL, 'PRODUKSI', NULL),
(43, 'CY0912N_061126_0001', 'P09-A-061126-01-002', 'P08-A-041126-01-002', 'B92-B003/1/N/16/P08A-01-041126-002', 'OUT6', 29, '', 195.000000, '', '', 195.000000, '9', '2026-12-08 08:17:27', '2026-12-08 08:17:27', NULL, NULL, 'PRODUKSI', NULL),
(44, 'CY0912N_061126_0001', 'P09-A-061126-01-002', 'BAI-PRMPS02', 'B31-B01-W009/1/Y/16/WV2611A', 'WH', 2040, '', 52.000000, '', '', 52.000000, '9', '2026-12-08 08:17:27', '2026-12-08 08:17:27', NULL, NULL, 'PRODUKSI', NULL),
(92, 'SA0912N_081126_0001', 'P09-A-081126-01-001', 'P08-A-061126-01-001', 'B91-B001/1/N/16/P08A-01-061126-001', 'OUT6', 68, '', 650.000000, '', '', 650.000000, '9', '2026-12-15 13:56:06', '2026-12-15 13:56:06', NULL, NULL, 'WIP', NULL),
(93, 'SA0912N_151226_0001', 'P09-A-151226-01-001', 'P07-A-151226-01-001', 'B91-A001/1/N/16/P07A-01-151226-001', 'OUT5', 77, 'F1', 875.000000, '', '', 875.000000, '9', '2026-12-15 14:34:33', '2026-12-15 14:34:33', NULL, NULL, 'WIP', NULL),
(94, 'SA0912N_151226_0001', 'P11-B-151226-01-001', 'BAI-PRMPS03', 'B31-B01-W009/1/Y/16/', 'WH', 968, 'Pack', 35.000000, '', '', 35.000000, '11', '2026-12-15 14:34:34', '2026-12-15 14:34:34', NULL, NULL, 'PRODUKSI', NULL),
(95, 'SA0912N_151226_0001', 'P11-B-151226-01-001', 'BAI-PRMPS03', 'B31-A02-P002/1/Y/16/', 'WH', 963, 'Pack', 0.500000, '', '', 0.500000, '11', '2026-12-15 14:34:34', '2026-12-15 14:34:34', NULL, NULL, 'PRODUKSI', NULL),
(96, 'SA0912N_151226_0002', 'P09-A-151226-01-002', 'P07-A-161226-01-001', 'B91-A001/1/N/16/P07A-01-161226-001', 'OUT5', 79, 'R2', 750.000000, '', '', 750.000000, '9', '2026-12-15 15:00:22', '2026-12-15 15:00:22', NULL, NULL, 'WIP', NULL),
(97, 'SA0912N_151226_0002', 'P11-A-151226-01-001', 'BAI-PRMPS03', 'B31-A02-P002/1/Y/16/', 'WH', 963, 'Area Pack', 0.250000, '', '', 0.250000, '11', '2026-12-15 15:00:22', '2026-12-15 15:00:22', NULL, NULL, 'PRODUKSI', NULL),
(98, 'SA0912N_151226_0002', 'P11-A-151226-01-001', 'BAI-PRMPS03', 'B31-B01-W003/1/Y/16/', 'WH', 967, 'Area Pack', 30.000000, '', '', 30.000000, '11', '2026-12-15 15:00:22', '2026-12-15 15:00:22', NULL, NULL, 'PRODUKSI', NULL),
(99, 'SA0912N_151226_0003', 'P09-A-181226-01-001', 'P08-A-181226-01-001', 'B91-A001/1/N/16/P08A-01-181226-001', 'OUT6', 69, 'F9', 1150.000000, '', '', 1150.000000, '9', '2026-12-15 15:12:14', '2026-12-15 15:12:14', NULL, NULL, 'WIP', NULL),
(100, 'SA0912N_151226_0003', 'P11-A-181226-01-001', 'BAI-PRMPS03', 'B31-B01-W003/1/Y/16/', 'WH', 967, '', 46.000000, '', '', 46.000000, '11', '2026-12-15 15:16:01', '2026-12-15 15:16:01', NULL, NULL, 'PRODUKSI', NULL),
(101, 'SA0912N_151226_0003', 'P11-A-181226-01-001', 'BAI-PRMPS03', 'B31-A04-P002/1/Y/16/', 'WH', 965, '', 0.600000, '', '', 0.600000, '11', '2026-12-15 15:16:01', '2026-12-15 15:16:01', NULL, NULL, 'PRODUKSI', NULL),
(102, 'SA0912N_151226_0004', 'P11-A-181226-01-002', 'BAI-PRMPS03', 'B31-B01-W003/1/Y/16/', 'WH', 967, '', 4.000000, '', 'R', 4.000000, '11', '2026-12-15 15:27:28', '2026-12-15 15:27:51', NULL, NULL, 'REPACK', NULL),
(103, 'SA0912N_151226_0004', 'P11-A-181226-01-002', 'BAI-PRMPS03', '155-B02-0001/1/Y/16/1LISUIUR', 'WH', 4628, '', 100.000000, '', 'R', 100.000000, '11', '2026-12-15 15:27:28', '2026-12-15 15:27:51', 'KG', 100.000000, 'REPACK', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `p8_batch_groupheader`
--

CREATE TABLE `p8_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '5',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_out` decimal(14,6) DEFAULT '0.000000',
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p8_batch_groupheader`
--

INSERT INTO `p8_batch_groupheader` (`id`, `departemen`, `noid_two`, `date`, `note`, `note2`, `status`, `qty`, `sisa`, `total_qty_out`, `total_qty_o`, `close`, `closed_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'b001', 'PA001_061226_0001', '2026-12-06', '', NULL, 1, 0.000000, 10.000000, 846.000000, 846.000000, NULL, NULL, 'admin', 'admin', '2026-12-06 03:44:20', '2026-12-06 08:25:20'),
(22, 'b001', 'PA001_131226_0001', '2026-12-13', 'DEMO v17.36 â€” bahan SC 7 % hasil P00 (Proses WIP)', NULL, 1, 0.000000, 0.000000, 94.000000, 94.000000, NULL, NULL, 'admin', 'admin', '2026-12-13 22:30:43', '2026-12-14 16:39:20');

-- --------------------------------------------------------

--
-- Table structure for table `p8_batch_header`
--

CREATE TABLE `p8_batch_header` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p8_batch_header`
--

INSERT INTO `p8_batch_header` (`id`, `noid_two`, `date`, `no_otomatis`, `shift`, `cuisine`, `suhu`, `ph`, `baume`, `jam_mulai`, `jam_selesai`, `keterangan`, `total_qty_p1`, `total_qty_p2`, `total_qty_k1`, `sisa_ch2001`, `sisa_ch2002`, `sisa_ch3001`, `sisa_ch3002`, `sisa_ch3003`, `sum_sisa_ch`, `sisa`, `proses`, `created_at`, `updated_at`) VALUES
(1, 'PA001_061226_0001', '2026-12-06', 'P01-A-061226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 856.000000, 846.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 10.000000, 1, '2026-12-06 03:44:20', '2026-12-15 08:37:38'),
(22, 'PA001_131226_0001', '2026-12-13', 'P01-A-131226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, NULL, NULL, '', 94.000000, 94.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1, '2026-12-13 22:30:43', '2026-12-14 16:39:20');

--
-- Triggers `p8_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p8_batch_header_bi` BEFORE INSERT ON `p8_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p8_batch_header_bu` BEFORE UPDATE ON `p8_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p8_batch_output`
--

CREATE TABLE `p8_batch_output` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(12,6) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(20,6) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(12,6) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(12,6) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)',
  `komp_bahan` text COLLATE utf8mb4_unicode_ci COMMENT 'komposisi bahan+batch hasil jadi: [{t,i,q}]'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p8_batch_output`
--

INSERT INTO `p8_batch_output` (`id`, `noid_two`, `noid_code_hasil`, `no_otomatis`, `hasil_jadi`, `tangki`, `qty`, `keterangan`, `total_qty_k1`, `sisa`, `status`, `date`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `qc_ok`, `qc_by`, `qc_at`, `bocor`, `massa`, `std_bawah`, `std_atas`, `operator`, `mix_key`, `komp_bahan`) VALUES
(3, 'PA001_061226_0001', 'W1A04', 'P01-A-061226-01-001', 'W1A04/1/N/3/P01A-01-061226-001', '', 856.000000, '', 846.000000, 10.000000, '1', '2026-12-06', '2026-12-06 08:20:42', '2026-12-15 08:37:38', 'KG', 856.000000, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mmxo16b3p1', NULL),
(24, 'PA001_131226_0001', 'W1A04', 'P01-A-131226-01-001', 'W1A04/1/N/3/P01A-01-131226-001', '', 94.000000, '', 94.000000, 0.000000, '1', '2026-12-13', '2026-12-13 22:30:43', '2026-12-14 16:39:20', 'KG', 94.000000, 'PRODUKSI', 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Triggers `p8_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p8_batch_output_bi` BEFORE INSERT ON `p8_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p8_batch_output_bu` BEFORE UPDATE ON `p8_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p8_batch_proses`
--

CREATE TABLE `p8_batch_proses` (
  `id` int NOT NULL,
  `noid_two` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_one` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p8_batch_proses`
--

INSERT INTO `p8_batch_proses` (`id`, `noid_two`, `no_otomatis`, `noid_one`, `bahan`, `ref_type`, `ref_id`, `tangki`, `qty`, `keterangan`, `source`, `total_qty`, `status`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `mix_key`) VALUES
(44, 'PA001_131226_0001', 'P01-A-131226-01-001', 'P00-A-131226-01-001', 'B90-A002/1/N/16/P00A-01-131226-001', 'OUT10', 1, '', 94.000000, '', '', 94.000000, '1', '2026-12-13 22:30:43', '2026-12-13 22:30:43', 'KG', 94.000000, 'WIP', NULL),
(45, 'PA001_061226_0001', 'P01-A-061226-01-001', 'BAI-PRMPS01', 'B90-A002/1/N/16/P01A-061226-001', 'WH', 1826, 'B', 856.000000, '', '', 856.000000, '1', '2026-12-15 08:37:38', '2026-12-15 08:37:43', 'KG', 856.000000, 'WIP', 'mmxo16b3p1'),
(46, 'PA001_061226_0001', 'P01-A-061226-01-001', 'BAI-PRMPS01', 'B31-A05-P006/1/Y/16/', 'WH', 1706, 'B', 0.040000, '', '', 0.040000, '1', '2026-12-15 12:04:47', '2026-12-15 12:04:47', NULL, NULL, 'PRODUKSI', 'mmxo16b3p1'),
(47, 'PA001_061226_0001', 'P01-A-061226-01-001', 'BAI-PRMPS01', 'B31-A03-P001/1/Y/16/', 'WH', 4297, 'B', 0.015000, '', '', 0.015000, '1', '2026-12-15 12:04:47', '2026-12-15 12:04:47', NULL, NULL, 'PRODUKSI', 'mmxo16b3p1');

-- --------------------------------------------------------

--
-- Table structure for table `p9_batch_groupheader`
--

CREATE TABLE `p9_batch_groupheader` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `note2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '9',
  `qty` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `total_qty_out` decimal(14,6) DEFAULT '0.000000',
  `total_qty_o` decimal(14,6) DEFAULT '0.000000',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `close` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p9_batch_groupheader`
--

INSERT INTO `p9_batch_groupheader` (`id`, `departemen`, `noid_four`, `date`, `note`, `note2`, `status`, `qty`, `sisa`, `total_qty_out`, `total_qty_o`, `created_at`, `updated_at`, `close`, `closed_at`, `created_by`, `updated_by`) VALUES
(1, 'b001', 'PACK_061226_0001', '2026-12-06', '', NULL, 2, 0.000000, 846.000000, 0.000000, 0.000000, '2026-12-06 08:25:19', '2026-12-06 08:30:09', 'Y', '2026-12-06 08:30:09', 'admin', 'admin'),
(23, 'b001', 'PACK_141226_0001', '2026-12-14', '', NULL, 2, 0.000000, 94.000000, 0.000000, 0.000000, '2026-12-14 16:39:19', '2026-12-14 16:39:29', 'Y', '2026-12-14 16:39:29', 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `p9_batch_header`
--

CREATE TABLE `p9_batch_header` (
  `id` int NOT NULL,
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuisine` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `suhu` decimal(12,6) DEFAULT '0.000000',
  `ph` decimal(9,6) DEFAULT NULL,
  `baume` decimal(9,6) DEFAULT NULL,
  `kejernihan` decimal(14,6) DEFAULT NULL,
  `kadar_air` decimal(14,6) DEFAULT NULL,
  `purity` decimal(14,6) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_p1` decimal(14,6) DEFAULT '0.000000',
  `total_qty_p2` decimal(14,6) DEFAULT '0.000000',
  `total_qty_k1` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch2002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3001` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3002` decimal(14,6) DEFAULT '0.000000',
  `sisa_ch3003` decimal(14,6) DEFAULT '0.000000',
  `sum_sisa_ch` decimal(14,6) DEFAULT '0.000000',
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `proses` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p9_batch_header`
--

INSERT INTO `p9_batch_header` (`id`, `noid_four`, `date`, `no_otomatis`, `shift`, `cuisine`, `suhu`, `ph`, `baume`, `kejernihan`, `kadar_air`, `purity`, `jam_mulai`, `jam_selesai`, `keterangan`, `total_qty_p1`, `total_qty_p2`, `total_qty_k1`, `sisa_ch2001`, `sisa_ch2002`, `sisa_ch3001`, `sisa_ch3002`, `sisa_ch3003`, `sum_sisa_ch`, `sisa`, `proses`, `created_at`, `updated_at`) VALUES
(1, 'PACK_061226_0001', '2026-12-06', 'P02-A-061226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 846.000000, 2, '2026-12-06 08:25:19', '2026-12-06 08:25:20'),
(23, 'PACK_141226_0001', '2026-12-14', 'P02-A-141226-01-001', 'A', '1', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, NULL, NULL, '', 94.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 94.000000, 2, '2026-12-14 16:39:19', '2026-12-14 16:39:20');

--
-- Triggers `p9_batch_header`
--
DELIMITER $$
CREATE TRIGGER `trg_p9_batch_header_bi` BEFORE INSERT ON `p9_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p9_batch_header_bu` BEFORE UPDATE ON `p9_batch_header` FOR EACH ROW BEGIN
    SET NEW.sum_sisa_ch =
          IFNULL(NEW.sisa_ch2001,0)
        + IFNULL(NEW.sisa_ch2002,0)
        + IFNULL(NEW.sisa_ch3001,0)
        + IFNULL(NEW.sisa_ch3002,0)
        + IFNULL(NEW.sisa_ch3003,0);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p9_batch_output`
--

CREATE TABLE `p9_batch_output` (
  `id` int NOT NULL,
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `noid_code_hasil` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hasil_jadi` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qrcode` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT '0.000000',
  `kejernihan` decimal(14,6) DEFAULT '0.000000',
  `ph` decimal(14,6) DEFAULT '0.000000',
  `kadar_air` decimal(14,6) DEFAULT '0.000000',
  `purity` decimal(14,6) DEFAULT '0.000000',
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `total_qty_k1` decimal(14,6) DEFAULT NULL,
  `sisa` decimal(14,6) DEFAULT '0.000000',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `qc_ok` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'sudah dicek tim QC',
  `qc_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qc_at` datetime DEFAULT NULL,
  `bocor` decimal(12,6) DEFAULT NULL COMMENT 'bocor (%)',
  `massa` decimal(20,6) DEFAULT NULL COMMENT 'massa',
  `std_bawah` decimal(12,6) DEFAULT NULL COMMENT 'di bawah standar (%)',
  `std_atas` decimal(12,6) DEFAULT NULL COMMENT 'di atas standar (%)',
  `operator` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'operator (nama, dipisah koma)',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)',
  `komp_bahan` text COLLATE utf8mb4_unicode_ci COMMENT 'komposisi bahan+batch hasil jadi: [{t,i,q}]'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p9_batch_output`
--

INSERT INTO `p9_batch_output` (`id`, `noid_four`, `noid_code_hasil`, `no_otomatis`, `hasil_jadi`, `qrcode`, `tangki`, `qty`, `kejernihan`, `ph`, `kadar_air`, `purity`, `keterangan`, `total_qty_k1`, `sisa`, `status`, `date`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `qc_ok`, `qc_by`, `qc_at`, `bocor`, `massa`, `std_bawah`, `std_atas`, `operator`, `mix_key`, `komp_bahan`) VALUES
(1, 'PACK_061226_0001', '1A04', 'P02-A-061226-01-001', 'P02-A-061226-01-001-1A04-001', '1A04/1/N/3/1LIRUIUR', '', 846.000000, 0.000000, 0.000000, 0.000000, 0.000000, '', 0.000000, 846.000000, '2', '2026-12-06', '2026-12-06 08:25:20', '2026-12-08 08:19:26', 'BOX', 45.000000, 'PRODUKSI', 1, 'admin', '2026-12-06 08:25:20', 0.200000, 18.800000, NULL, NULL, 'Andi Saputra', NULL, NULL),
(24, 'PACK_141226_0001', '1A04', 'P02-A-141226-01-001', 'P02-A-141226-01-001-1A04-001', '1A04/1/N/3/1LSBUIUR', 'W', 94.000000, 0.000000, 0.000000, 0.000000, 0.000000, '', 0.000000, 94.000000, '2', '2026-12-14', '2026-12-14 16:39:20', '2026-12-14 16:39:20', 'BOX', 5.000000, 'PRODUKSI', 1, 'admin', '2026-12-14 16:39:20', 0.000000, 94.000000, NULL, NULL, 'Andi Saputra, Budi Hartono', 'mmxn2wwu51', NULL);

--
-- Triggers `p9_batch_output`
--
DELIMITER $$
CREATE TRIGGER `trg_p9_batch_output_bi` BEFORE INSERT ON `p9_batch_output` FOR EACH ROW BEGIN
    SET NEW.sisa =
        IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_p9_batch_output_bu` BEFORE UPDATE ON `p9_batch_output` FOR EACH ROW BEGIN
    IF NOT (NEW.qty <=> OLD.qty)
       OR NOT (NEW.total_qty_k1 <=> OLD.total_qty_k1) THEN

        SET NEW.sisa =
            IFNULL(NEW.qty, 0) - IFNULL(NEW.total_qty_k1, 0);

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `p9_batch_proses`
--

CREATE TABLE `p9_batch_proses` (
  `id` int NOT NULL,
  `noid_four` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_otomatis` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noid_three` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bahan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ref_type` varchar(8) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'GRPO / HDR1 / OUT1..OUT4',
  `ref_id` int DEFAULT NULL COMMENT 'id baris lot sumber',
  `tangki` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` decimal(14,6) DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `source` varchar(18) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` decimal(14,6) DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_uom` decimal(20,6) DEFAULT NULL,
  `pemakaian` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PRODUKSI',
  `mix_key` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'pasangan bahan - hasil jadi (mode Mixing)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `p9_batch_proses`
--

INSERT INTO `p9_batch_proses` (`id`, `noid_four`, `no_otomatis`, `noid_three`, `bahan`, `ref_type`, `ref_id`, `tangki`, `qty`, `keterangan`, `source`, `total_qty`, `status`, `created_at`, `updated_at`, `uom`, `qty_uom`, `pemakaian`, `mix_key`) VALUES
(1, 'PACK_061226_0001', 'P02-A-061226-01-001', 'P01-A-061226-01-001', 'W1A04/1/N/3/P01A-01-061226-001', 'OUT8', 3, '', 846.000000, '', '', 846.000000, '2', '2026-12-06 08:25:20', '2026-12-06 08:25:20', 'KG', 846.000000, 'PRODUKSI', NULL),
(46, 'PACK_141226_0001', 'P02-A-141226-01-001', 'P01-A-131226-01-001', 'W1A04/1/N/3/P01A-01-131226-001', 'OUT8', 24, '', 94.000000, '', '', 94.000000, '2', '2026-12-14 16:39:19', '2026-12-14 16:39:19', 'KG', 94.000000, 'WIP', 'mmxn2wwu51'),
(47, 'PACK_141226_0001', 'P02-A-141226-01-001', 'BAI-PRMPS01', 'B31-A05-P006/1/Y/16/PL2612A', 'WH', 3601, '', 0.020000, '', '', 0.020000, '2', '2026-12-14 17:51:51', '2026-12-14 17:51:51', NULL, NULL, 'PRODUKSI', 'mmxn2wwu51');

-- --------------------------------------------------------

--
-- Table structure for table `plan_detail`
--

CREATE TABLE `plan_detail` (
  `id` int NOT NULL,
  `plan_id` int NOT NULL,
  `urut` int NOT NULL DEFAULT '0',
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uom` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'satuan input',
  `f` decimal(24,10) NOT NULL DEFAULT '1.0000000000' COMMENT '1 uom = f satuan dasar',
  `satuan` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'satuan dasar (default group satuan)',
  `stok_pusat` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `stok_jakarta` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `stok_semarang` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `stok_surabaya` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `stok_total` decimal(18,6) NOT NULL DEFAULT '0.000000' COMMENT 'jumlah 4 cabang (satuan input)',
  `plan_produksi` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `plan_tambah` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `plan_total` decimal(18,6) NOT NULL DEFAULT '0.000000' COMMENT 'produksi + tambahan (satuan input)',
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Open' COMMENT 'Open / Close',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='v17.22 Summary Saldo & Planning — baris item per cabang';

--
-- Dumping data for table `plan_detail`
--

INSERT INTO `plan_detail` (`id`, `plan_id`, `urut`, `item_code`, `item_name`, `uom`, `f`, `satuan`, `stok_pusat`, `stok_jakarta`, `stok_semarang`, `stok_surabaya`, `stok_total`, `plan_produksi`, `plan_tambah`, `plan_total`, `status`, `note`) VALUES
(121, 1, 1, '155-B01-0001', 'SA-B @ 50 KG', 'KG', 1.0000000000, 'KG', 1553.000000, 1553.000000, 1553.000000, 1553.000000, 6212.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(122, 1, 2, '155-B01-0002', 'SA-T @ 25 KG', 'KG', 1.0000000000, 'KG', 10350.000000, 10350.000000, 10350.000000, 10350.000000, 41400.000000, 2000.000000, 0.000000, 2000.000000, 'Close', 'planning terpenuhi'),
(123, 1, 3, '155-B01-0003', 'SA-T SG @ 25 KG', 'KG', 1.0000000000, 'KG', 11903.000000, 11903.000000, 11903.000000, 11903.000000, 47612.000000, 2000.000000, 0.000000, 2000.000000, 'Open', NULL),
(124, 1, 4, '155-B01-0004', 'SA-B @ 25 Kg', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(125, 1, 5, '155-B02-0001', 'SA-T Nol @ 25 KG', 'KG', 1.0000000000, 'KG', 108.000000, 108.000000, 108.000000, 108.000000, 432.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(126, 1, 6, '155-A01-0001', 'SCK @ 25 KG', 'KG', 1.0000000000, 'KG', 9.000000, 9.000000, 9.000000, 9.000000, 36.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(127, 1, 7, '155-A01-0002', 'SCK NF13 @ 25 KG', 'KG', 1.0000000000, 'KG', 12758.000000, 12758.000000, 12758.000000, 12758.000000, 51032.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(128, 1, 8, '155-A01-0003', 'SCK-FORISA @ 25 KG', 'KG', 1.0000000000, 'KG', 3123.000000, 3123.000000, 3123.000000, 3123.000000, 12492.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(129, 1, 9, '155-A01-0004', 'SCK-GUMINDO @ 25 KG', 'KG', 1.0000000000, 'KG', 15237.000000, 15237.000000, 15237.000000, 15237.000000, 60948.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(130, 1, 10, '155-A01-0007', 'SCK-T @ 25 KG', 'KG', 1.0000000000, 'KG', 1562.000000, 1562.000000, 1562.000000, 1562.000000, 6248.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(131, 1, 11, '155-A02-0001', 'SCK Nol @ 25 KG', 'KG', 1.0000000000, 'KG', 1143.000000, 1143.000000, 1143.000000, 1143.000000, 4572.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(132, 1, 12, '155-A03-0001', 'SCG @ 25 KG', 'KG', 1.0000000000, 'KG', 675.000000, 675.000000, 675.000000, 675.000000, 2700.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(133, 1, 13, '155-A03-0002', 'SCB @25 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(134, 1, 14, '155-A03-0003', 'SCT @ 25 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(135, 1, 15, '155-C01-1001', 'MC 10 BOX @ 19.44 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, 'Open', NULL),
(136, 1, 16, '155-C01-2001', 'MC 25 BOX @ 20 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, 'Open', NULL),
(137, 1, 17, '155-C01-3001', 'MC 35 Box @ 17.5 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, 'Open', NULL),
(138, 1, 18, '155-C01-5001', 'MC 50 Box @ 18.8 KG', 'KG', 1.0000000000, 'KG', 846.000000, 423.000000, 423.000000, 423.000000, 2115.000000, 5000.000000, 640.000000, 5640.000000, 'Open', NULL),
(139, 1, 19, '155-C02-2002', 'CC 50 Box @ 20 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, 'Close', 'planning terpenuhi'),
(140, 1, 20, '155-C02-1001', 'CC 10 Box @ 10.8 KG', 'KG', 1.0000000000, 'KG', 194.000000, 97.000000, 97.000000, 97.000000, 485.000000, 500.000000, 0.000000, 500.000000, 'Open', NULL),
(141, 2, 1, '155-B01-0001', 'SA-B @ 50 KG', 'KG', 1.0000000000, 'KG', 1725.000000, 1725.000000, 1725.000000, 1725.000000, 6900.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(142, 2, 2, '155-B01-0002', 'SA-T @ 25 KG', 'KG', 1.0000000000, 'KG', 11500.000000, 11500.000000, 11500.000000, 11500.000000, 46000.000000, 2000.000000, 0.000000, 2000.000000, 'Close', 'planning terpenuhi'),
(143, 2, 3, '155-B01-0003', 'SA-T SG @ 25 KG', 'KG', 1.0000000000, 'KG', 13225.000000, 13225.000000, 13225.000000, 13225.000000, 52900.000000, 2000.000000, 0.000000, 2000.000000, 'Open', NULL),
(144, 2, 4, '155-B01-0004', 'SA-B @ 25 Kg', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(145, 2, 5, '155-B02-0001', 'SA-T Nol @ 25 KG', 'KG', 1.0000000000, 'KG', 120.000000, 120.000000, 120.000000, 120.000000, 480.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(146, 2, 6, '155-A01-0001', 'SCK @ 25 KG', 'KG', 1.0000000000, 'KG', 10.000000, 10.000000, 10.000000, 10.000000, 40.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(147, 2, 7, '155-A01-0002', 'SCK NF13 @ 25 KG', 'KG', 1.0000000000, 'KG', 14175.000000, 14175.000000, 14175.000000, 14175.000000, 56700.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(148, 2, 8, '155-A01-0003', 'SCK-FORISA @ 25 KG', 'KG', 1.0000000000, 'KG', 3470.000000, 3470.000000, 3470.000000, 3470.000000, 13880.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(149, 2, 9, '155-A01-0004', 'SCK-GUMINDO @ 25 KG', 'KG', 1.0000000000, 'KG', 16930.000000, 16930.000000, 16930.000000, 16930.000000, 67720.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(150, 2, 10, '155-A01-0007', 'SCK-T @ 25 KG', 'KG', 1.0000000000, 'KG', 1735.000000, 1735.000000, 1735.000000, 1735.000000, 6940.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(151, 2, 11, '155-A02-0001', 'SCK Nol @ 25 KG', 'KG', 1.0000000000, 'KG', 1270.000000, 1270.000000, 1270.000000, 1270.000000, 5080.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(152, 2, 12, '155-A03-0001', 'SCG @ 25 KG', 'KG', 1.0000000000, 'KG', 750.000000, 750.000000, 750.000000, 750.000000, 3000.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(153, 2, 13, '155-A03-0002', 'SCB @25 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(154, 2, 14, '155-A03-0003', 'SCT @ 25 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 2000.000000, 300.000000, 2300.000000, 'Open', NULL),
(155, 2, 15, '155-C01-1001', 'MC 10 BOX @ 19.44 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, 'Open', NULL),
(156, 2, 16, '155-C01-2001', 'MC 25 BOX @ 20 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, 'Open', NULL),
(157, 2, 17, '155-C01-3001', 'MC 35 Box @ 17.5 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, 'Open', NULL),
(158, 2, 18, '155-C01-5001', 'MC 50 Box @ 18.8 KG', 'KG', 1.0000000000, 'KG', 940.000000, 470.000000, 470.000000, 470.000000, 2350.000000, 5000.000000, 640.000000, 5640.000000, 'Open', NULL),
(159, 2, 19, '155-C02-2002', 'CC 50 Box @ 20 KG', 'KG', 1.0000000000, 'KG', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, 'Close', 'planning terpenuhi'),
(160, 2, 20, '155-C02-1001', 'CC 10 Box @ 10.8 KG', 'KG', 1.0000000000, 'KG', 216.000000, 108.000000, 108.000000, 108.000000, 540.000000, 500.000000, 0.000000, 500.000000, 'Open', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `plan_header`
--

CREATE TABLE `plan_header` (
  `id` int NOT NULL,
  `doc_no` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `judul` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pt` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bai',
  `date_from` date NOT NULL,
  `date_to` date DEFAULT NULL,
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_by` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='v17.22 Summary Saldo & Planning — header (aktif dari / sampai)';

--
-- Dumping data for table `plan_header`
--

INSERT INTO `plan_header` (`id`, `doc_no`, `judul`, `pt`, `date_from`, `date_to`, `status`, `note`, `created_by`, `created_at`, `updated_by`, `updated_at`) VALUES
(1, 'PLN-2611-001', 'Planning Produksi November 2026', 'bai', '2026-11-01', '2026-11-30', 'Active', 'dummy v17.22 — stock per cabang & planning per item', 'admin', '2026-12-08 08:19:26', 'admin', '2026-12-08 08:21:00'),
(2, 'PLN-2612-001', 'Planning Produksi December 2026', 'bai', '2026-12-01', '2026-12-31', 'Active', 'dummy v17.22 — stock per cabang & planning per item', 'admin', '2026-12-08 08:19:26', 'admin', '2026-12-08 08:21:00');

-- --------------------------------------------------------

--
-- Table structure for table `process_limit`
--

CREATE TABLE `process_limit` (
  `id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sa',
  `group` int NOT NULL,
  `folder` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rings_min` int NOT NULL,
  `rings_max` int NOT NULL,
  `label` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'judul bagian, kosong = Proses 01-04',
  `prefix` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'awalan No Form, mis. SA0104',
  `default_qty` decimal(14,6) NOT NULL DEFAULT '0.000000' COMMENT 'qty awal tangki dokumen',
  `code_group` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_filter` varchar(4000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grpo_filter` varchar(4000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `count_process` int NOT NULL,
  `note` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `hdr_lot` tinyint DEFAULT NULL COMMENT 'NULL ikut bagian, 1 proses akhir jadi lot HP Akhir Bag, 0 tidak',
  `src_new` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'sumber Bahan New default divisi (CSV)',
  `src_rep` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'sumber Bahan Reproses default divisi (CSV)',
  `grpo_filter_r` varchar(4000) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'filter item bahan Reproses (CSV, AWALAN*)',
  `ambil_dari` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Bahan WIP diambil dari: HJ:nn hasil jadi proses nn, NP:nn nilai proses nn',
  `ambil_dari_r` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Sumber Bahan R: WH stock warehouse, NP:nn lot proses nn',
  `qty_max_pct` decimal(12,6) DEFAULT NULL COMMENT 'batas Total Qty Tangki: maks. total qty bahan + n % (kosong = 10)',
  `komp_hasil` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Komposisi hasil jadi: bahan dipilih per proses, dibagi ke tiap hasil di proses akhir'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `process_limit`
--

INSERT INTO `process_limit` (`id`, `departemen`, `group`, `folder`, `rings_min`, `rings_max`, `label`, `prefix`, `default_qty`, `code_group`, `item_filter`, `grpo_filter`, `is_active`, `count_process`, `note`, `created_at`, `updated_at`, `hdr_lot`, `src_new`, `src_rep`, `grpo_filter_r`, `ambil_dari`, `ambil_dari_r`, `qty_max_pct`, `komp_hasil`) VALUES
(5, 'b003', 5, 'admin', 1, 7, 'Proses SA 01 ~ 07', 'SA0107N', 1080.000000, '', 'B11-A01*,B11-A02*,B21-A01*,B21-B01*,B31-A01*,B31-A02*,B91-A001*,B91-A002*', 'B91-A001,B91-A002', 1, 7, 'dibuat dari Bagian Proses', '2026-11-24 14:44:13', '2026-11-25 10:54:31', 0, 'WH', 'WH,OUT5', 'B91-A001,B91-A002', NULL, NULL, 10.000000, 0),
(6, 'b003', 6, 'admin', 8, 8, 'Proses SA 08', 'SA08N', 800.000000, '', 'B91-A001*,B91-A002*,155-A01-0001,155-A01-0002,155-A01-0003,155-A01-0004,155-A01-0005,155-A01-0006,155-A01-0007,155-A02-0001,155-A03-0001,155-A03-0002,155-A03-0003,155-B01-0001,155-B01-0002,155-B01-0003,155-B01-0004,155-B02-0001,1A01,1A02,1A03,1A04,1B01,1B02,1B03,1C01,1C02,1D01,1D02,B11-A01-2001,B11-A01-A001,B11-A01-C001,B11-A01-C002,B11-A01-G001,B11-A01-G002,B11-A01-O001,B11-A01-O002,B11-A01-P001,B11-A01-S001,B11-A01-S002,B11-A01-S003,B11-A01-S004,B11-A01-S005,B11-A01-T001,B11-A02-C001,B11-A02-C002,B11-A02-C003,B11-A02-S001,B11-A02-S002,B21-A01-B001,B21-A01-G001,B21-A01-G002,B21-A01-H001,B21-A01-S001,B21-A01-S002,B21-A01-S003,B21-B01-M001,B31-A01-P001,B31-A01-P002,B31-A01-S001,B31-A02-P001,B31-A02-P002,B31-A02-P003,B31-A02-P005,B31-A03-P001,B31-A03-P002,B31-A03-P003,B31-A03-P004,B31-A03-P005,B31-A03-P006,B31-A04-P001,B31-A04-P002,B31-A04-P003,B31-A05-K001,B31-A05-P001,B31-A05-P002,B31-A05-P003,B31-A05-P004,B31-A05-P005,B31-A05-P006,B31-A05-P007,B31-A05-P008,B31-A05-P009,B31-A05-P010,B31-A05-P011,B31-A05-P012,B31-A05-P013,B31-A05-P014,B31-A06-P001,B31-A06-P002,B31-A06-P003,B31-A06-P004,B31-A06-P005,B31-A06-P006,B31-A06-P007,B31-A06-P008,B31-A06-P009,B31-A06-P010,B31-A06-P011,B31-B01-K001,B31-B01-W001,B31-B01-W002,B31-B01-W003,B31-B01-W004,B31-B01-W005,B31-B01-W006,B31-B01-W007,B31-B01-W008,B31-B01-W009,B31-B01-W010,B31-B01-W011,B31-B01-W012,B31-B01-W013,B31-B01-W014,B31-B01-W015,B31-B01-W016,B31-B02-Z001,B31-C01-B001,B31-C01-B002,B31-C01-B003,B31-C01-B004,B31-C01-B005,B31-C01-B006,B31-C01-B007,B31-C01-B008,B31-C01-B009,B31-C01-B010,B31-C01-B011,B31-C01-D001,B31-C03-D001,B31-D01-F001,B31-D01-F002,B31-D01-T001,B31-E02-L001,B31-E02-L002,B31-E02-L003,B31-E02-L004,B31-E02-L005,B31-E03-B001,B31-E03-J001,B31-E03-K001,B31-E03-T001,B31-F01-F001,B31-F03-S001,B31-F04-T001,B31-G01-B001,B31-G01-B002,B31-G01-B003,B31-G01-B004,B31-G01-C001,B31-G01-E001,B31-G01-E002,B31-G01-E003,B31-G01-G001,B31-G01-H001,B31-G01-I001,B31-G01-K001,B31-G01-P001,B31-G01-R001,B31-G01-R002,B31-G01-R003,B31-G01-R004,B31-G01-T001,B31-G01-Y001,B31-G01-Y002,B31-G01-Y003,B31-H01-K001,B31-H01-P001,B90-A001,B90-A002,B90-A003,B91-B001,B91-B002,B91-B003', 'B11*,155*,B21-A01-B001,B21-A01-G001,B21-A01-G002,B21-A01-H001,B21-A01-S001,B21-A01-S002,B21-A01-S003,B21-B01-M001,B31-A01-P001,B31-A01-P002,B31-A01-S001,B31-A02-P001,B31-A02-P002,B31-A02-P003,B31-A02-P005,B31-A03-P001,B31-A03-P002,B31-A03-P003,B31-A03-P004,B31-A03-P005,B31-A03-P006,B31-A04-P001,B31-A04-P002,B31-A04-P003,B31-A05-K001,B31-A05-P001,B31-A05-P002,B31-A05-P003,B31-A05-P004,B31-A05-P005,B31-A05-P006,B31-A05-P007,B31-A05-P008,B31-A05-P009,B31-A05-P010,B31-A05-P011,B31-A05-P012,B31-A05-P013,B31-A05-P014,B31-A06-P001,B31-A06-P002,B31-A06-P003,B31-A06-P004,B31-A06-P005,B31-A06-P006,B31-A06-P007,B31-A06-P008,B31-A06-P009,B31-A06-P010,B31-A06-P011,B31-B01-K001,B31-B01-W001,B31-B01-W002,B31-B01-W003,B31-B01-W004,B31-B01-W005,B31-B01-W006,B31-B01-W007,B31-B01-W008,B31-B01-W009,B31-B01-W010,B31-B01-W011,B31-B01-W012,B31-B01-W013,B31-B01-W014,B31-B01-W015,B31-B01-W016,B31-B02-Z001,B31-C01-B001,B31-C01-B002,B31-C01-B003,B31-C01-B004,B31-C01-B005,B31-C01-B006,B31-C01-B007,B31-C01-B008,B31-C01-B009,B31-C01-B010,B31-C01-B011,B31-C01-D001,B31-C03-D001,B31-D01-F001,B31-D01-F002,B31-D01-T001,B31-E02-L001,B31-E02-L002,B31-E02-L003,B31-E02-L004,B31-E02-L005,B31-E03-B001,B31-E03-J001,B31-E03-K001,B31-E03-T001,B31-F01-F001,B31-F03-S001,B31-F04-T001,B31-G01-B001,B31-G01-B002,B31-G01-B003,B31-G01-B004,B31-G01-C001,B31-G01-E001,B31-G01-E002,B31-G01-E003,B31-G01-G001,B31-G01-H001,B31-G01-I001,B31-G01-K001,B31-G01-P001,B31-G01-R001,B31-G01-R002,B31-G01-R003,B31-G01-R004,B31-G01-T001,B31-G01-Y001,B31-G01-Y002,B31-G01-Y003,B31-H01-K001,B31-H01-P001,B90-A001,B90-A002,B90-A003,B91-A001,B91-A002,B91-B001,B91-B002,B91-B003', 1, 1, 'dibuat dari Bagian Proses', '2026-11-24 15:32:16', '2026-11-25 13:11:49', 0, 'WH', 'WH', '155-A01-0001,155-A01-0002,155-A01-0003,155-A01-0004,155-A01-0005,155-A01-0006,155-A01-0007,155-A02-0001,155-A03-0001,155-A03-0002,155-A03-0003,155-B01-0001,155-B01-0002,155-B01-0003,155-B01-0004,155-B02-0001,155-C01-1001,155-C01-2001,155-C01-3001,155-C01-5001,155-C02-1001,155-C02-2002,155-C02-3001,155-C03-2001,155-C03-4001,155-C04-0001,155-C04-0002,B11-A01-2001,B11-A01-A001,B11-A01-C001,B11-A01-C002,B11-A01-G001,B11-A01-G002,B11-A01-O001,B11-A01-O002,B11-A01-P001,B11-A01-S001,B11-A01-S002,B11-A01-S003,B11-A01-S004,B11-A01-S005,B11-A01-T001,B11-A02-C001,B11-A02-C002,B11-A02-C003,B11-A02-S001,B11-A02-S002,B21-A01-B001,B21-A01-G001,B21-A01-G002,B21-A01-H001,B21-A01-S001,B21-A01-S002,B21-A01-S003,B21-B01-M001,B31-A01-P001,B31-A01-P002,B31-A01-S001,B31-A02-P001,B31-A02-P002,B31-A02-P003,B31-A02-P005,B31-A03-P001,B31-A03-P002,B31-A03-P003,B31-A03-P004,B31-A03-P005,B31-A03-P006,B31-A04-P001,B31-A04-P002,B31-A04-P003,B31-A05-K001,B31-A05-P001,B31-A05-P002,B31-A05-P003,B31-A05-P004,B31-A05-P005,B31-A05-P006,B31-A05-P007,B31-A05-P008,B31-A05-P009,B31-A05-P010,B31-A05-P011,B31-A05-P012,B31-A05-P013,B31-A05-P014,B31-A06-P001,B31-A06-P002,B31-A06-P003,B31-A06-P004,B31-A06-P005,B31-A06-P006,B31-A06-P007,B31-A06-P008,B31-A06-P009,B31-A06-P010,B31-A06-P011,B31-B01-K001,B31-B01-W001,B31-B01-W002,B31-B01-W003,B31-B01-W004,B31-B01-W005,B31-B01-W006,B31-B01-W007,B31-B01-W008,B31-B01-W009,B31-B01-W010,B31-B01-W011,B31-B01-W012,B31-B01-W013,B31-B01-W014,B31-B01-W015,B31-B01-W016,B31-B02-Z001,B31-C01-B001,B31-C01-B002,B31-C01-B003,B31-C01-B004,B31-C01-B005,B31-C01-B006,B31-C01-B007,B31-C01-B008,B31-C01-B009,B31-C01-B010,B31-C01-B011,B31-C01-D001,B31-C03-D001,B31-D01-F001,B31-D01-F002,B31-D01-T001,B31-E02-L001,B31-E02-L002,B31-E02-L003,B31-E02-L004,B31-E02-L005,B31-E03-B001,B31-E03-J001,B31-E03-K001,B31-E03-T001,B31-F01-F001,B31-F03-S001,B31-F04-T001,B31-G01-B001,B31-G01-B002,B31-G01-B003,B31-G01-B004,B31-G01-C001,B31-G01-E001,B31-G01-E002,B31-G01-E003,B31-G01-G001,B31-G01-H001,B31-G01-I001,B31-G01-K001,B31-G01-P001,B31-G01-R001,B31-G01-R002,B31-G01-R003,B31-G01-R004,B31-G01-T001,B31-G01-Y001,B31-G01-Y002,B31-G01-Y003,B31-H01-K001,B31-H01-P001,B90-A001,B90-A002,B90-A003,B91-A001,B91-A002,B91-B001,B91-B002,B91-B003', NULL, NULL, 10.000000, 0),
(7, 'b003', 7, 'admin', 9, 12, 'Proses SA 09 ~ 12', 'SA0912N', 1080.000000, NULL, '', '', 1, 4, 'dibuat dari Bagian Proses', '2026-11-25 10:40:25', '2026-11-25 10:42:08', 0, '', '', NULL, NULL, NULL, 10.000000, 0),
(11, 'b001', 8, 'admin', 1, 1, 'Proses Pack 1', 'PA001', 0.000000, NULL, 'W1A01*,W1A04*', 'B90*,155*,W155*,B31*', 1, 1, 'dibuat dari Bagian Proses', '2026-12-06 03:33:08', '2026-12-15 12:03:25', 0, '', '', 'W155*,B90*', 'WH', '', 10.000000, 0),
(12, 'b001', 9, 'admin', 2, 2, 'Proses Pack 2', 'PACK', 0.000000, NULL, '155-A03*,155-B02*,1A01*,1A02*,1A03*,1A04*,1B01*,1B02*,1B03*,1C01*,1C02*,1D01*,1D02*,B31-C01*,B31-B01*', 'W155*,B31*', 1, 1, 'dibuat dari Bagian Proses', '2026-12-06 03:33:52', '2026-12-14 17:51:05', NULL, 'WH', 'WH', 'W155*,155*', 'WH', '', 10.000000, 0),
(13, 'b002', 5, 'admin', 1, 7, 'Proses CY 01 ~ 07', 'CY0107N', 1300.000000, '', 'B92-A001*,B92-A002*', 'B11-A02-C003,B11-A01-S001,B11-A01-C001,B11-A01-A001', 1, 7, 'dummy Cyclamate (sama dengan Saccharin)', '2026-12-08 08:17:21', '2026-12-08 08:17:21', 0, 'WH', 'WH,OUT5', 'B92-A001,B92-A002', NULL, NULL, 10.000000, 0),
(14, 'b002', 6, 'admin', 8, 8, 'Proses CY 08', 'CY08N', 1200.000000, '', 'B92-B001*,B92-B002*,B92-B003*', 'B92*,B31*', 1, 1, 'dummy Cyclamate (sama dengan Saccharin)', '2026-12-08 08:17:21', '2026-12-08 08:17:21', 0, 'WH', 'WH', 'B92*', NULL, NULL, 10.000000, 0),
(15, 'b002', 7, 'admin', 9, 12, 'Proses CY 09 ~ 12', 'CY0912N', 1200.000000, '', '155-A01*,155-A02*', 'B92*,B31-B01*', 1, 4, 'dummy Cyclamate (sama dengan Saccharin)', '2026-12-08 08:17:21', '2026-12-08 08:17:21', 0, 'WH', 'WH', 'B92*', NULL, NULL, 10.000000, 0),
(16, 'b001', 10, 'admin', 0, 0, 'Proses 00 Mixing', 'PA000', 0.000000, NULL, 'B90-A001,B90-A002,B90-A003', '155-A02-0001,155-B02-0001,B11-A01-T001', 1, 1, 'Proses Awal P00 (Mixing) — dibuat otomatis v17.36', '2026-12-13 22:30:06', '2026-12-13 22:30:06', NULL, 'WH', 'WH', '155-A02-0001,155-B02-0001,B11-A01-T001', 'WH', 'WH', 10.000000, 0);

-- --------------------------------------------------------

--
-- Table structure for table `qrcode_fix_log`
--

CREATE TABLE `qrcode_fix_log` (
  `id` int NOT NULL,
  `output_id` int NOT NULL,
  `hasil_jadi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qrcode_lama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qrcode_baru` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `satuan`
--

CREATE TABLE `satuan` (
  `id` int NOT NULL,
  `nama_unit` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_sap_ba` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'kode unit SAP PT BAI (segmen ke-4 label)',
  `no_sap_imi` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'kode unit SAP PT IMI',
  `no_sap_st` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'kode unit SAP PT ST',
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `satuan`
--

INSERT INTO `satuan` (`id`, `nama_unit`, `no_sap_ba`, `no_sap_imi`, `no_sap_st`, `status`, `note`, `created_by`, `created_at`, `updated_at`) VALUES
(23, 'MANUAL', '-1', '-1', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(24, 'BATANG', '1', '1', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(25, 'BOTOL', '2', '12', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(26, 'BOX', '3', '16', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(27, 'BUAH', '4', '23', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(28, 'BUNGKUS', '5', '24', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(29, 'CAN', '6', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(30, 'DRUM', '7', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(31, 'DUS', '8', '17', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(32, 'EMBER', '9', '18', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(33, 'FET', '10', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(34, 'GALON', '11', '19', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(35, 'GRAM', '12', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(36, 'GROSS', '13', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(37, 'JERIGEN', '14', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(38, 'KALENG', '15', '20', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(39, 'KG', '16', '21', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(40, 'LBS', '17', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(41, 'LEMBAR', '18', '22', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(42, 'LITER', '19', '2', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(43, 'LUSIN', '20', '3', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(44, 'M3', '21', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(45, 'METER', '22', '4', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(46, 'PACK', '23', '5', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(47, 'PAIL', '24', '6', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(48, 'PASANG', '25', '25', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(49, 'PIECES', '26', '7', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(50, 'RIM', '27', '8', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(51, 'RIT', '28', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(52, 'ROLL', '29', '9', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(53, 'SACHET', '30', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(54, 'SET', '31', '10', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(55, 'TABUNG', '32', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(56, 'TON', '33', '11', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(57, 'TUBE', '34', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(58, 'UNIT', '35', '13', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(59, 'VEL', '36', '14', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(60, 'YARD', '37', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(61, 'ZAK', '38', '15', NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(62, 'CC', '39', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08'),
(63, 'M2', '40', NULL, NULL, 'Active', '', 'admin', '2026-11-24 09:27:08', '2026-11-24 09:27:08');

-- --------------------------------------------------------

--
-- Table structure for table `sop_aktivitas`
--

CREATE TABLE `sop_aktivitas` (
  `id` int NOT NULL,
  `id_jenis_kegiatan` int DEFAULT NULL,
  `nama_aktivitas` text COLLATE utf8mb4_unicode_ci,
  `urutan` int DEFAULT NULL,
  `is_foto_mandatory` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sop_bagian`
--

CREATE TABLE `sop_bagian` (
  `id` int NOT NULL,
  `id_dept` int DEFAULT NULL,
  `nama_bagian` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sop_departemen`
--

CREATE TABLE `sop_departemen` (
  `id` int NOT NULL,
  `id_perusahaan` int DEFAULT NULL,
  `nama_dept` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kode_departemen` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'departemen.kode Traceability'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sop_departemen`
--

INSERT INTO `sop_departemen` (`id`, `id_perusahaan`, `nama_dept`, `kode_departemen`) VALUES
(1, 1, 'Saccharin', 'b003'),
(2, 1, 'Cyclamate', 'b002'),
(3, 1, 'Packing BAI', 'b001'),
(4, 1, 'Inbound', 'b099');

-- --------------------------------------------------------

--
-- Table structure for table `sop_jenis_kegiatan`
--

CREATE TABLE `sop_jenis_kegiatan` (
  `id` int NOT NULL,
  `nama_kegiatan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_dept` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sop_laporan`
--

CREATE TABLE `sop_laporan` (
  `id` int NOT NULL,
  `id_user` int DEFAULT NULL,
  `id_sub_bagian` int DEFAULT NULL,
  `id_jenis_kegiatan` int DEFAULT NULL,
  `shift` enum('Pagi','Siang','Malam') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tgl_input` date DEFAULT NULL,
  `jam_input` time DEFAULT NULL,
  `keterangan_footer` text COLLATE utf8mb4_unicode_ci,
  `status_approval` enum('Pending','Disetujui','Disetujui dengan Catatan','Ditolak') COLLATE utf8mb4_unicode_ci DEFAULT 'Pending',
  `catatan_spv` text COLLATE utf8mb4_unicode_ci COMMENT 'wajib bila Ditolak / Disetujui dengan Catatan',
  `id_spv_approver` int DEFAULT NULL,
  `tgl_approval` datetime DEFAULT NULL COMMENT 'waktu diperiksa (SLA)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sop_laporan_detail`
--

CREATE TABLE `sop_laporan_detail` (
  `id` int NOT NULL,
  `id_laporan_ik` int DEFAULT NULL,
  `id_aktivitas` int DEFAULT NULL,
  `is_selesai` tinyint(1) DEFAULT '0',
  `foto_bukti` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'nama file di k3/uploads/laporan/'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sop_perusahaan`
--

CREATE TABLE `sop_perusahaan` (
  `id` int NOT NULL,
  `nama_perusahaan` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kode_pt` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'PT di Master Departemen Traceability'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sop_perusahaan`
--

INSERT INTO `sop_perusahaan` (`id`, `nama_perusahaan`, `kode_pt`) VALUES
(1, 'PT BAI', 'bai');

-- --------------------------------------------------------

--
-- Table structure for table `sop_sub_bagian`
--

CREATE TABLE `sop_sub_bagian` (
  `id` int NOT NULL,
  `id_bagian` int DEFAULT NULL,
  `nama_sub_bagian` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sop_user`
--

CREATE TABLE `sop_user` (
  `user_id` int NOT NULL,
  `nik` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('User','SPV','Admin','Management') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'User',
  `id_spv` int DEFAULT NULL COMMENT 'users.id atasan langsung',
  `id_dept` int DEFAULT NULL,
  `no_hp` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT '1',
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sop_user_dept`
--

CREATE TABLE `sop_user_dept` (
  `user_id` int NOT NULL,
  `id_dept` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stage_def`
--

CREATE TABLE `stage_def` (
  `no` tinyint NOT NULL,
  `nama` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'nama bagian (judul default bila Process Limit tanpa label)',
  `warna` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#6366f1',
  `tbl_gh` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tbl_hd` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tbl_pr` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tbl_out` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `col_noid` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'kolom No Form',
  `col_ref` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'kolom referensi lama di tabel bahan',
  `out_kind` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'code' COMMENT 'code = Code Hasil • item = barang jadi (Master Item + QR + kualitas)',
  `quality` tinyint(1) NOT NULL DEFAULT '0',
  `hdr_lot` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1 = proses akhir bagian ini bisa dipakai sebagai bahan (lot HDRn)',
  `src_new` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'sumber bahan New default (CSV jenis lot)',
  `src_rep` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'sumber bahan Reproses default (CSV jenis lot)',
  `bawaan` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `mode` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'mix = Proses Mixing (hasil WIP, bahan lewat modal komposisi)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stage_def`
--

INSERT INTO `stage_def` (`no`, `nama`, `warna`, `tbl_gh`, `tbl_hd`, `tbl_pr`, `tbl_out`, `col_noid`, `col_ref`, `out_kind`, `quality`, `hdr_lot`, `src_new`, `src_rep`, `bawaan`, `is_active`, `created_by`, `created_at`, `mode`) VALUES
(5, 'Group Proses SA 1', '#4702e8', 'p5_batch_groupheader', 'p5_batch_header', 'p5_batch_proses', 'p5_batch_output', 'noid_two', 'noid_one', 'code', 0, 0, 'WH', 'WH', 0, 1, 'admin', '2026-11-24 14:44:13', NULL),
(6, 'Group Proses SA 2', '#4d7000', 'p6_batch_groupheader', 'p6_batch_header', 'p6_batch_proses', 'p6_batch_output', 'noid_two', 'noid_one', 'code', 0, 0, 'WH', 'WH', 0, 1, 'admin', '2026-11-24 15:32:16', NULL),
(7, 'Group Proses SA 3', '#ff42dc', 'p7_batch_groupheader', 'p7_batch_header', 'p7_batch_proses', 'p7_batch_output', 'noid_four', 'noid_three', 'item', 1, 0, 'WH', 'WH', 0, 1, 'admin', '2026-11-25 10:40:25', NULL),
(8, 'Group Proses Pack 1', '#8b5cf6', 'p8_batch_groupheader', 'p8_batch_header', 'p8_batch_proses', 'p8_batch_output', 'noid_two', 'noid_one', 'code', 0, 0, 'WH', 'WH', 0, 1, 'admin', '2026-12-06 03:33:08', 'mix'),
(9, 'Group Proses Pack 2', '#8b5cf6', 'p9_batch_groupheader', 'p9_batch_header', 'p9_batch_proses', 'p9_batch_output', 'noid_four', 'noid_three', 'item', 1, 0, 'WH,OUT8', 'WH,OUT8', 0, 1, 'admin', '2026-12-06 03:33:52', 'mix'),
(10, 'Proses Awal Mixing', '#0ea5e9', 'p0_batch_groupheader', 'p0_batch_header', 'p0_batch_proses', 'p0_batch_output', 'noid_two', 'noid_one', 'code', 0, 0, 'WH', 'WH', 0, 1, 'system', '2026-12-13 22:30:06', 'mix');

-- --------------------------------------------------------

--
-- Table structure for table `stok_adjust`
--

CREATE TABLE `stok_adjust` (
  `id` int NOT NULL,
  `warehouse` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cabang` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Pusat / Jakarta / Semarang / Surabaya (kosong = ikut Master Warehouse)',
  `pt` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal` date NOT NULL,
  `jenis` char(1) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '+ tambah / - kurang',
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `batch_no` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qty` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `satuan` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alasan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `uom` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'satuan input',
  `qty_uom` decimal(18,6) DEFAULT NULL COMMENT 'qty dalam satuan input',
  `doc_no` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grp` smallint NOT NULL DEFAULT '1',
  `peran` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bahan',
  `jenis_adj` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'OTHERS',
  `proses` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'proses baris: PRODUKSI / REPACK / REPROSES / SAMPLE / IT / AFVAL / OTHERS',
  `note_doc` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grp_no` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shift` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stok_adjust`
--

INSERT INTO `stok_adjust` (`id`, `warehouse`, `cabang`, `pt`, `tanggal`, `jenis`, `item_code`, `item_description`, `batch_no`, `qty`, `satuan`, `alasan`, `created_by`, `updated_by`, `created_at`, `updated_at`, `uom`, `qty_uom`, `doc_no`, `grp`, `peran`, `jenis_adj`, `proses`, `note_doc`, `departemen`, `grp_no`, `shift`) VALUES
(57, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-06', '-', '155-A02-0001', 'SCK Nol @ 25 KG', '1LISUIUR', 800.000000, 'KG', 'Bahan Mixing 2 061226', 'admin', NULL, '2026-12-06 07:56:34', NULL, NULL, NULL, 'ADJ-061226-001', 1, 'bahan', 'WIP', 'PRODUKSI', 'Bahan Mixing 2 061226', 'b001', 'ADJD-061226-001', NULL),
(58, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-06', '-', '155-B02-0001', 'SA-T Nol @ 25 KG', '1LISUIUR', 56.000000, 'KG', 'Bahan Mixing 2 061226', 'admin', NULL, '2026-12-06 07:56:34', NULL, NULL, NULL, 'ADJ-061226-001', 1, 'bahan', 'WIP', 'PRODUKSI', 'Bahan Mixing 2 061226', 'b001', 'ADJD-061226-001', NULL),
(59, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-06', '+', 'B90-A002', 'SC 7 %', 'P01A-061226-001', 856.000000, 'KG', 'Bahan Mixing 2 061226', 'admin', NULL, '2026-12-06 07:56:34', NULL, NULL, NULL, 'ADJ-061226-001', 1, 'hasil', 'WIP', 'PRODUKSI', 'Bahan Mixing 2 061226', 'b001', 'ADJD-061226-001', 'A'),
(60, 'BAI-PRMPS02', 'Pusat', 'bai', '2026-11-27', '-', '155-A02-0001', 'SCK Nol @ 25 KG', 'P12-A-061126-01-002-155-A02-0001-001', 1000.000000, 'KG', 'Kirim 155-A02-0001 ke RM Packing (Item Transfer)', 'admin', NULL, '2026-12-08 08:17:30', NULL, NULL, NULL, 'ADJ-271126-001', 1, 'bahan', 'IT', 'IT', 'Kirim 155-A02-0001 ke RM Packing (Item Transfer)', 'b002', 'ADJD-271126-001', NULL),
(68, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-27', '-', '155-B02-0001', 'SA-T Nol @ 25 KG', 'P12-A-081126-01-001-155-B02-0001-001', 210.000000, 'KG', 'Kirim 155-B02-0001 ke RM Packing (Item Transfer)', 'admin', NULL, '2026-12-08 08:17:31', NULL, NULL, NULL, 'ADJ-271126-009', 1, 'bahan', 'IT', 'IT', 'Kirim 155-B02-0001 ke RM Packing (Item Transfer)', 'b003', 'ADJD-271126-009', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `stok_awal`
--

CREATE TABLE `stok_awal` (
  `id` int NOT NULL,
  `warehouse` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'kode warehouse PT-KODESAP',
  `cabang` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Pusat / Jakarta / Semarang / Surabaya (kosong = ikut Master Warehouse)',
  `pt` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal` date NOT NULL,
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `batch_no` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qty` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `satuan` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT NULL,
  `uom` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'satuan input',
  `qty_uom` decimal(18,6) DEFAULT NULL COMMENT 'qty dalam satuan input',
  `doc_no` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note_doc` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `komposisi` text COLLATE utf8mb4_unicode_ci COMMENT 'komposisi bahan item WIP: JSON [{code, pct}] (kosong = komposisi Master Item)',
  `price` decimal(18,4) DEFAULT NULL COMMENT 'harga per satuan dasar (nilai saldo / MAP)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stok_awal`
--

INSERT INTO `stok_awal` (`id`, `warehouse`, `cabang`, `pt`, `tanggal`, `item_code`, `item_description`, `batch_no`, `qty`, `satuan`, `keterangan`, `created_by`, `updated_by`, `created_at`, `updated_at`, `uom`, `qty_uom`, `doc_no`, `note_doc`, `komposisi`, `price`) VALUES
(195, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', '155-A02-0001', 'SCK Nol @ 25 KG', '1LISUIUR', 1250.000000, 'KG', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, 'ZAK', 50.000000, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(196, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', '155-B02-0001', 'SA-T Nol @ 25 KG', '1LISUIUR', 500.000000, 'KG', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, 'ZAK', 20.000000, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(197, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B90-A002', 'SC 7 %', '1LISUIUR', 400.000000, 'KG', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, 'ZAK', 20.000000, 'SAW-031226', 'Saldo Awal RM Packing', '[{\"code\":\"155-B02-0001\",\"qty\":26.168224},{\"code\":\"155-A02-0001\",\"qty\":373.831776}]', NULL),
(198, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-A05-P001', 'PLASTIK CC 50 ANTISTATIK (OPP 20 / PP 20)', '', 10.000000, 'ROLL', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(199, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', '', 10.000000, 'ROLL', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(200, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', '', 10.000000, 'ROLL', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(201, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-B01-W001', 'WOVEN BAG PP 50X85 CM', '', 200.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(202, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B001', 'BOX CC 50 (430 X 380 X 330) PLUS SEKAT', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(203, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B002', 'BOX MC 25 (410X380X315) PLUS SEKAT', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(204, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', '', 100.000000, 'ROLL', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, 'LEMBAR', 100.000000, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(205, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B004', 'BOX MC 10 (450 X 370 X 335) PLUS SEKAT', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(206, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B005', 'BOX ES 25 DAN 40 (410X380X315) PLUS SEKAT', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(207, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B006', 'BOX MIKIZERO (350 X 230 X 180)', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(208, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B007', 'BOX MIKIZERO STEVIA (350 X 230 X 180)', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(209, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B008', 'BOX ES 25 DAN 40 (420X385X315) PLUS SEKAT', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(210, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B009', 'BOX MC 10 (520 X 380 X 350) PLUS SEKAT', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(211, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B010', 'BOX ES 25 DAN 40 (420X385X345) PLUS SEKAT', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(212, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-C01-B011', 'BOX MC 50 ( 410 X 295 X 335 ) PLUS SEKAT', '', 100.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(213, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-E02-L003', 'LAKBAN PRINTING 3 INCH X 300 YARD', '', 100.000000, 'ROLL', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(214, 'BAI-PRMPS01', 'Pusat', 'bai', '2026-12-03', 'B31-A03-P001', 'PLASTIK OUTER 340 ( OPP 20 / PP 15 )', '', 100.000000, 'ROLL', NULL, 'admin', NULL, '2026-12-15 12:00:56', NULL, NULL, NULL, 'SAW-031226', 'Saldo Awal RM Packing', NULL, NULL),
(215, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', '20260821', 3600.000000, 'KG', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 80.0000),
(216, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B11-A01-A001', 'ACTIVE CARBON (AC)', '19092026', 361.000000, 'KG', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 30.0000),
(217, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B11-A01-P001', 'POTASIUM PERMANGANAT (KMN 04)', 'PTSM01012020', 26.720000, 'KG', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 45.0000),
(218, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B21-A01-H001', 'HYFLO/CELATOM', '2K24B25', 8.300000, 'KG', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 25.0000),
(219, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B21-A01-S001', 'SODIUM METABISULFITE (NA2S2O5)', 'SODI01012020', 18.720000, 'KG', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 25.0000),
(220, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-A02-P002', 'PLASTIK HDPE 003 1/2 X 55 X 90', '', 28.272000, 'KG', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 28.0000),
(221, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-A02-P003', 'PLASTIK HDPE 004 X 63 X 110', '', 4.460000, 'KG', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 28.0000),
(222, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-A04-P002', 'PLASTIK PP 007 X 55 X 90', '', 27.100000, 'KG', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 28.0000),
(223, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-B01-W002', 'WOVEN BAG PP 60X100 CM', '', 1000.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 4.5000),
(224, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-B01-W003', 'WOVEN BAG 50 X 85 ( LAMINASI )', '', 199.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 4.5000),
(225, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', '', 1188.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 4.5000),
(226, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-B01-W016', 'WOVEN BAG PP 56x85 CM SA-T LAMINASI', '', 220.000000, 'LEMBAR', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 4.5000),
(227, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-D01-F001', 'FIBER DRUM', '', 11.000000, 'PIECES', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 15.0000),
(228, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-E03-B001', 'BENANG NYLON', '', 4.000000, 'ROLL', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 15.0000),
(229, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B31-E03-T001', 'TALI RAFIA', '', 1.000000, 'ROLL', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 15.0000),
(230, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 21000.000000, 'KG', 'stok dummy transaksi', 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 85.0000),
(231, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'DUMMY2610', 400.000000, 'KG', 'stok dummy transaksi', 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 30.0000),
(232, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 8000.000000, 'KG', 'stok dummy transaksi', 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, 12.0000),
(233, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B91-A002', 'LIQUID', 'SALDO-LQ', 500.000000, 'KG', 'saldo WIP Liquid (komposisi %)', 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', '[{\"code\":\"B11-A01-2001\",\"pct\":80,\"qty\":400},{\"code\":\"B11-A01-A001\",\"pct\":20,\"qty\":100}]', NULL),
(234, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', 'B91-A001', 'TEPUNG', 'SALDO-TP', 300.000000, 'KG', 'saldo WIP Tepung (komposisi qty)', 'admin', NULL, '2026-12-15 15:20:14', NULL, NULL, NULL, 'SAW-011126', 'Saldo Awal RM Saccharin', '[{\"code\":\"B11-A01-2001\",\"qty\":250},{\"code\":\"B11-A02-C001\",\"qty\":60}]', NULL),
(235, 'BAI-PRMPS03', 'Pusat', 'bai', '2026-11-01', '155-B02-0001', 'SA-T Nol @ 25 KG', '1LISUIUR', 500.000000, 'KG', NULL, 'admin', NULL, '2026-12-15 15:20:14', NULL, 'ZAK', 20.000000, 'SAW-011126', 'Saldo Awal RM Saccharin', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `stok_mutasi`
--

CREATE TABLE `stok_mutasi` (
  `id` int NOT NULL,
  `pt` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bai',
  `warehouse` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'kode Master Warehouse / GRPO (stok GRPO SAP belum ditransfer)',
  `tanggal` date DEFAULT NULL,
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `batch_no` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `satuan` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kolom` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'awal / m_grpo / m_it / m_wip / m_oth / k_itg / k_wip / k_pro / k_smp / k_it / k_oth',
  `qty` decimal(20,6) NOT NULL DEFAULT '0.000000' COMMENT 'bertanda: + masuk / − keluar',
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='tampungan mutasi stok per item / batch / warehouse';

--
-- Dumping data for table `stok_mutasi`
--

INSERT INTO `stok_mutasi` (`id`, `pt`, `warehouse`, `tanggal`, `item_code`, `item_description`, `batch_no`, `satuan`, `kolom`, `qty`, `keterangan`, `link`) VALUES
(23225, 'bai', 'BAI-PRMPS01', '2026-12-03', '155-A02-0001', 'SCK Nol @ 25 KG', '1LISUIUR', 'KG', 'awal', 1250.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23226, 'bai', 'BAI-PRMPS01', '2026-12-03', '155-B02-0001', 'SA-T Nol @ 25 KG', '1LISUIUR', 'KG', 'awal', 500.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23227, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B90-A002', 'SC 7 %', '1LISUIUR', 'KG', 'awal', 400.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23228, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-A05-P001', 'PLASTIK CC 50 ANTISTATIK (OPP 20 / PP 20)', '', 'ROLL', 'awal', 10.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23229, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', '', 'ROLL', 'awal', 10.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23230, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', '', 'ROLL', 'awal', 10.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23231, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-B01-W001', 'WOVEN BAG PP 50X85 CM', '', 'LEMBAR', 'awal', 200.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23232, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B001', 'BOX CC 50 (430 X 380 X 330) PLUS SEKAT', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23233, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B002', 'BOX MC 25 (410X380X315) PLUS SEKAT', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23234, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', '', 'ROLL', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23235, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B004', 'BOX MC 10 (450 X 370 X 335) PLUS SEKAT', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23236, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B005', 'BOX ES 25 DAN 40 (410X380X315) PLUS SEKAT', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23237, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B006', 'BOX MIKIZERO (350 X 230 X 180)', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23238, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B007', 'BOX MIKIZERO STEVIA (350 X 230 X 180)', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23239, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B008', 'BOX ES 25 DAN 40 (420X385X315) PLUS SEKAT', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23240, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B009', 'BOX MC 10 (520 X 380 X 350) PLUS SEKAT', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23241, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B010', 'BOX ES 25 DAN 40 (420X385X345) PLUS SEKAT', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23242, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-C01-B011', 'BOX MC 50 ( 410 X 295 X 335 ) PLUS SEKAT', '', 'LEMBAR', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23243, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-E02-L003', 'LAKBAN PRINTING 3 INCH X 300 YARD', '', 'ROLL', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23244, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-A03-P001', 'PLASTIK OUTER 340 ( OPP 20 / PP 15 )', '', 'ROLL', 'awal', 100.000000, 'Stock Awal SAW-031226', '../master/stok_awal_doc.php?doc=SAW-031226'),
(23245, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', '20260821', 'KG', 'awal', 3600.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23246, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B11-A01-A001', 'ACTIVE CARBON (AC)', '19092026', 'KG', 'awal', 361.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23247, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B11-A01-P001', 'POTASIUM PERMANGANAT (KMN 04)', 'PTSM01012020', 'KG', 'awal', 26.720000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23248, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B21-A01-H001', 'HYFLO/CELATOM', '2K24B25', 'KG', 'awal', 8.300000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23249, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B21-A01-S001', 'SODIUM METABISULFITE (NA2S2O5)', 'SODI01012020', 'KG', 'awal', 18.720000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23250, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-A02-P002', 'PLASTIK HDPE 003 1/2 X 55 X 90', '', 'KG', 'awal', 28.272000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23251, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-A02-P003', 'PLASTIK HDPE 004 X 63 X 110', '', 'KG', 'awal', 4.460000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23252, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-A04-P002', 'PLASTIK PP 007 X 55 X 90', '', 'KG', 'awal', 27.100000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23253, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-B01-W002', 'WOVEN BAG PP 60X100 CM', '', 'LEMBAR', 'awal', 1000.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23254, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-B01-W003', 'WOVEN BAG 50 X 85 ( LAMINASI )', '', 'LEMBAR', 'awal', 199.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23255, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', '', 'LEMBAR', 'awal', 1188.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23256, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-B01-W016', 'WOVEN BAG PP 56x85 CM SA-T LAMINASI', '', 'LEMBAR', 'awal', 220.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23257, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-D01-F001', 'FIBER DRUM', '', 'PIECES', 'awal', 11.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23258, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-E03-B001', 'BENANG NYLON', '', 'ROLL', 'awal', 4.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23259, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B31-E03-T001', 'TALI RAFIA', '', 'ROLL', 'awal', 1.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23260, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 'KG', 'awal', 21000.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23261, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'DUMMY2610', 'KG', 'awal', 400.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23262, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'awal', 8000.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23263, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B91-A002', 'LIQUID', 'SALDO-LQ', 'KG', 'awal', 500.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23264, 'bai', 'BAI-PRMPS03', '2026-11-01', 'B91-A001', 'TEPUNG', 'SALDO-TP', 'KG', 'awal', 300.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23265, 'bai', 'BAI-PRMPS03', '2026-11-01', '155-B02-0001', 'SA-T Nol @ 25 KG', '1LISUIUR', 'KG', 'awal', 500.000000, 'Stock Awal SAW-011126', '../master/stok_awal_doc.php?doc=SAW-011126'),
(23266, 'bai', 'GRPO', '2026-10-28', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'GR2610A', 'KG', 'm_grpo', 1000.000000, 'GRPO GRPO-26-0451', NULL),
(23267, 'bai', 'GRPO', '2026-10-29', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'GR2610B', 'KG', 'm_grpo', 500.000000, 'GRPO GRPO-26-0458', NULL),
(23268, 'bai', 'GRPO', '2026-10-28', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'GR2610C', 'KG', 'm_grpo', 200.000000, 'GRPO GRPO-26-0452', NULL),
(23269, 'bai', 'GRPO', '2026-10-28', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'GR2610D', 'KG', 'm_grpo', 1000.000000, 'GRPO GRPO-26-0453', NULL),
(23270, 'bai', 'GRPO', '2026-10-28', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 'GR2610E', 'LEMBAR', 'm_grpo', 500.000000, 'GRPO GRPO-26-0454', NULL),
(23271, 'bai', 'GRPO', '2026-10-28', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 'KG', 'm_grpo', 20000.000000, 'GRPO 260000008', NULL),
(23272, 'bai', 'GRPO', '0026-10-28', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'B11-A01-A001/1/Y/16/DUMMY2610', 'KG', 'm_grpo', 200.000000, 'GRPO 260000005', NULL),
(23273, 'bai', 'GRPO', '2026-10-28', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'm_grpo', 2000.000000, 'GRPO 250000006', NULL),
(23274, 'bai', 'GRPO', '2026-11-01', 'B11-A02-C003', 'CYCLOHEXYLAMINE (CHA)', 'CHA2611A', 'KG', 'm_grpo', 40000.000000, 'GRPO GRPO-26-1101', NULL),
(23275, 'bai', 'GRPO', '2026-11-01', 'B11-A01-S001', 'SULFAMIC ACID (SA)', 'SFA2611A', 'KG', 'm_grpo', 40000.000000, 'GRPO GRPO-26-1102', NULL),
(23276, 'bai', 'GRPO', '2026-11-01', 'B11-A01-C001', 'CAUSTIC SODA FLAKE (NAOH SISIK)', 'NAO2611A', 'KG', 'm_grpo', 15000.000000, 'GRPO GRPO-26-1103', NULL),
(23277, 'bai', 'GRPO', '2026-11-01', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'AC2611A', 'KG', 'm_grpo', 500.000000, 'GRPO GRPO-26-1104', NULL),
(23278, 'bai', 'GRPO', '2026-11-01', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 'WV2611A', 'LEMBAR', 'm_grpo', 3000.000000, 'GRPO GRPO-26-1105', NULL),
(23279, 'bai', 'GRPO', '2026-11-01', 'B11-A01-T001', 'TOKUSIL', 'TK2611A', 'KG', 'm_grpo', 500.000000, 'GRPO GRPO-26-1106', NULL),
(23280, 'bai', 'GRPO', '2026-11-01', 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', 'PL2611A', 'ROLL', 'm_grpo', 200.000000, 'GRPO GRPO-26-1107', NULL),
(23281, 'bai', 'GRPO', '2026-11-01', 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', 'BX2611A', 'ROLL', 'm_grpo', 2000.000000, 'GRPO GRPO-26-1108', NULL),
(23282, 'bai', 'GRPO', '2026-12-01', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', 'PL2612A', 'ROLL', 'm_grpo', 150.000000, 'GRPO GRPO-26-1201', NULL),
(23283, 'bai', 'GRPO', '2026-12-02', 'B31-A05-P005', 'PLASTIK MC 10  ANTI STATIK (OPP20 / PP25)', 'PL2612B', 'ROLL', 'm_grpo', 100.000000, 'GRPO GRPO-26-1202', NULL),
(23284, 'bai', 'GRPO', '2026-12-03', 'B31-A01-P002', 'PLASTIK STRETCHFILM 17 MIC X 50 CM X 1.200 M', 'SF2612A', 'ROLL', 'm_grpo', 80.000000, 'GRPO GRPO-26-1203', NULL),
(23285, 'bai', 'GRPO', '2026-12-04', 'B31-A01-S001', 'STRAPPING BAND 5 MM', 'SB2612A', 'ROLL', 'm_grpo', 60.000000, 'GRPO GRPO-26-1204', NULL),
(23286, 'bai', 'GRPO', '2026-10-10', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2611', 'KG', 'm_grpo', 1000.000000, 'GRPO 260000016', NULL),
(23287, 'bai', 'BAI-PINPS01', '2026-10-28', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 'KG', 'm_it', 20000.000000, 'GRPO 260000008 (langsung) → PINPS01', '../master/grpo.php'),
(23288, 'bai', 'GRPO', '2026-10-28', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 'KG', 'k_trf', -20000.000000, 'GRPO 260000008 (langsung) → PINPS01 (keluar GRPO)', NULL),
(23289, 'bai', 'BAI-PINPS01', '0026-10-28', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'B11-A01-A001/1/Y/16/DUMMY2610', 'KG', 'm_it', 200.000000, 'GRPO 260000005 (langsung) → PINPS01', '../master/grpo.php'),
(23290, 'bai', 'GRPO', '0026-10-28', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'B11-A01-A001/1/Y/16/DUMMY2610', 'KG', 'k_trf', -200.000000, 'GRPO 260000005 (langsung) → PINPS01 (keluar GRPO)', NULL),
(23291, 'bai', 'BAI-PINPS01', '2026-10-28', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'm_it', 2000.000000, 'GRPO 250000006 (langsung) → PINPS01', '../master/grpo.php'),
(23292, 'bai', 'GRPO', '2026-10-28', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'k_trf', -2000.000000, 'GRPO 250000006 (langsung) → PINPS01 (keluar GRPO)', NULL),
(23293, 'bai', 'BAI-PRMPS02', '2026-11-01', 'B11-A02-C003', 'CYCLOHEXYLAMINE (CHA)', 'CHA2611A', 'KG', 'm_it', 40000.000000, 'GRPO GRPO-26-1101 (langsung) → PRMPS02', '../master/grpo.php'),
(23294, 'bai', 'GRPO', '2026-11-01', 'B11-A02-C003', 'CYCLOHEXYLAMINE (CHA)', 'CHA2611A', 'KG', 'k_trf', -40000.000000, 'GRPO GRPO-26-1101 (langsung) → PRMPS02 (keluar GRPO)', NULL),
(23295, 'bai', 'BAI-PRMPS02', '2026-11-01', 'B11-A01-S001', 'SULFAMIC ACID (SA)', 'SFA2611A', 'KG', 'm_it', 40000.000000, 'GRPO GRPO-26-1102 (langsung) → PRMPS02', '../master/grpo.php'),
(23296, 'bai', 'GRPO', '2026-11-01', 'B11-A01-S001', 'SULFAMIC ACID (SA)', 'SFA2611A', 'KG', 'k_trf', -40000.000000, 'GRPO GRPO-26-1102 (langsung) → PRMPS02 (keluar GRPO)', NULL),
(23297, 'bai', 'BAI-PRMPS02', '2026-11-01', 'B11-A01-C001', 'CAUSTIC SODA FLAKE (NAOH SISIK)', 'NAO2611A', 'KG', 'm_it', 15000.000000, 'GRPO GRPO-26-1103 (langsung) → PRMPS02', '../master/grpo.php'),
(23298, 'bai', 'GRPO', '2026-11-01', 'B11-A01-C001', 'CAUSTIC SODA FLAKE (NAOH SISIK)', 'NAO2611A', 'KG', 'k_trf', -15000.000000, 'GRPO GRPO-26-1103 (langsung) → PRMPS02 (keluar GRPO)', NULL),
(23299, 'bai', 'BAI-PRMPS02', '2026-11-01', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'AC2611A', 'KG', 'm_it', 500.000000, 'GRPO GRPO-26-1104 (langsung) → PRMPS02', '../master/grpo.php'),
(23300, 'bai', 'GRPO', '2026-11-01', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'AC2611A', 'KG', 'k_trf', -500.000000, 'GRPO GRPO-26-1104 (langsung) → PRMPS02 (keluar GRPO)', NULL),
(23301, 'bai', 'BAI-PRMPS02', '2026-11-01', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 'WV2611A', 'LEMBAR', 'm_it', 3000.000000, 'GRPO GRPO-26-1105 (langsung) → PRMPS02', '../master/grpo.php'),
(23302, 'bai', 'GRPO', '2026-11-01', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 'WV2611A', 'LEMBAR', 'k_trf', -3000.000000, 'GRPO GRPO-26-1105 (langsung) → PRMPS02 (keluar GRPO)', NULL),
(23303, 'bai', 'BAI-PRMPS01', '2026-11-01', 'B11-A01-T001', 'TOKUSIL', 'TK2611A', 'KG', 'm_it', 500.000000, 'GRPO GRPO-26-1106 (langsung) → PRMPS01', '../master/grpo.php'),
(23304, 'bai', 'GRPO', '2026-11-01', 'B11-A01-T001', 'TOKUSIL', 'TK2611A', 'KG', 'k_trf', -500.000000, 'GRPO GRPO-26-1106 (langsung) → PRMPS01 (keluar GRPO)', NULL),
(23305, 'bai', 'BAI-PRMPS01', '2026-11-01', 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', 'PL2611A', 'ROLL', 'm_it', 200.000000, 'GRPO GRPO-26-1107 (langsung) → PRMPS01', '../master/grpo.php'),
(23306, 'bai', 'GRPO', '2026-11-01', 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', 'PL2611A', 'ROLL', 'k_trf', -200.000000, 'GRPO GRPO-26-1107 (langsung) → PRMPS01 (keluar GRPO)', NULL),
(23307, 'bai', 'BAI-PRMPS01', '2026-11-01', 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', 'BX2611A', 'ROLL', 'm_it', 2000.000000, 'GRPO GRPO-26-1108 (langsung) → PRMPS01', '../master/grpo.php'),
(23308, 'bai', 'GRPO', '2026-11-01', 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', 'BX2611A', 'ROLL', 'k_trf', -2000.000000, 'GRPO GRPO-26-1108 (langsung) → PRMPS01 (keluar GRPO)', NULL),
(23309, 'bai', 'BAI-PRMPS01', '2026-11-27', '155-A02-0001', 'SCK Nol @ 25 KG', 'P12-A-061126-01-002-155-A02-0001-001', 'KG', 'm_it', 1000.000000, 'Item Transfer IT-PK-271126-001 PRMPS02 → PRMPS01', '../master/item_transfer.php'),
(23310, 'bai', 'GRPO', '2026-11-27', '155-A02-0001', 'SCK Nol @ 25 KG', 'P12-A-061126-01-002-155-A02-0001-001', 'KG', 'k_trf', -1000.000000, 'Item Transfer IT-PK-271126-001 PRMPS02 → PRMPS01 (keluar GRPO)', NULL),
(23311, 'bai', 'BAI-PRMPS01', '2026-11-27', '155-B02-0001', 'SA-T Nol @ 25 KG', 'P12-A-081126-01-001-155-B02-0001-001', 'KG', 'm_it', 210.000000, 'Item Transfer IT-PK-271126-009 PRMPS03 → PRMPS01', '../master/item_transfer.php'),
(23312, 'bai', 'GRPO', '2026-11-27', '155-B02-0001', 'SA-T Nol @ 25 KG', 'P12-A-081126-01-001-155-B02-0001-001', 'KG', 'k_trf', -210.000000, 'Item Transfer IT-PK-271126-009 PRMPS03 → PRMPS01 (keluar GRPO)', NULL),
(23313, 'bai', 'BAI-PRMPS01', '2026-12-01', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', 'PL2612A', 'ROLL', 'm_it', 150.000000, 'GRPO GRPO-26-1201 (langsung) → PRMPS01', '../master/grpo.php'),
(23314, 'bai', 'GRPO', '2026-12-01', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', 'PL2612A', 'ROLL', 'k_trf', -150.000000, 'GRPO GRPO-26-1201 (langsung) → PRMPS01 (keluar GRPO)', NULL),
(23315, 'bai', 'BAI-PRMPS01', '2026-12-02', 'B31-A05-P005', 'PLASTIK MC 10  ANTI STATIK (OPP20 / PP25)', 'PL2612B', 'ROLL', 'm_it', 100.000000, 'GRPO GRPO-26-1202 (langsung) → PRMPS01', '../master/grpo.php'),
(23316, 'bai', 'GRPO', '2026-12-02', 'B31-A05-P005', 'PLASTIK MC 10  ANTI STATIK (OPP20 / PP25)', 'PL2612B', 'ROLL', 'k_trf', -100.000000, 'GRPO GRPO-26-1202 (langsung) → PRMPS01 (keluar GRPO)', NULL),
(23317, 'bai', 'BAI-PRMPS01', '2026-12-03', 'B31-A01-P002', 'PLASTIK STRETCHFILM 17 MIC X 50 CM X 1.200 M', 'SF2612A', 'ROLL', 'm_it', 80.000000, 'GRPO GRPO-26-1203 (langsung) → PRMPS01', '../master/grpo.php'),
(23318, 'bai', 'GRPO', '2026-12-03', 'B31-A01-P002', 'PLASTIK STRETCHFILM 17 MIC X 50 CM X 1.200 M', 'SF2612A', 'ROLL', 'k_trf', -80.000000, 'GRPO GRPO-26-1203 (langsung) → PRMPS01 (keluar GRPO)', NULL),
(23319, 'bai', 'BAI-PRMPS01', '2026-12-04', 'B31-A01-S001', 'STRAPPING BAND 5 MM', 'SB2612A', 'ROLL', 'm_it', 60.000000, 'GRPO GRPO-26-1204 (langsung) → PRMPS01', '../master/grpo.php'),
(23320, 'bai', 'GRPO', '2026-12-04', 'B31-A01-S001', 'STRAPPING BAND 5 MM', 'SB2612A', 'ROLL', 'k_trf', -60.000000, 'GRPO GRPO-26-1204 (langsung) → PRMPS01 (keluar GRPO)', NULL),
(23321, 'bai', 'BAI-PINPS01', '2026-10-10', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2611', 'KG', 'm_it', 1000.000000, 'GRPO 260000016 (langsung) → PINPS01', '../master/grpo.php'),
(23322, 'bai', 'GRPO', '2026-10-10', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2611', 'KG', 'k_trf', -1000.000000, 'GRPO 260000016 (langsung) → PINPS01 (keluar GRPO)', NULL),
(23323, 'bai', 'BAI-PRMPS01', '2026-12-06', '155-A02-0001', 'SCK Nol @ 25 KG', '1LISUIUR', 'KG', 'k_wip', -800.000000, 'Adjustment ADJ-061226-001 (−) WIP — Bahan Mixing 2 061226', '../master/adjust_doc.php?doc=ADJ-061226-001'),
(23324, 'bai', 'BAI-PRMPS01', '2026-12-06', '155-B02-0001', 'SA-T Nol @ 25 KG', '1LISUIUR', 'KG', 'k_wip', -56.000000, 'Adjustment ADJ-061226-001 (−) WIP — Bahan Mixing 2 061226', '../master/adjust_doc.php?doc=ADJ-061226-001'),
(23325, 'bai', 'BAI-PRMPS01', '2026-12-06', 'B90-A002', 'SC 7 %', 'P01A-061226-001', 'KG', 'm_wip', 856.000000, 'Adjustment ADJ-061226-001 hasil WIP — Bahan Mixing 2 061226', '../master/adjust_doc.php?doc=ADJ-061226-001'),
(23326, 'bai', 'BAI-PRMPS02', '2026-11-27', '155-A02-0001', 'SCK Nol @ 25 KG', 'P12-A-061126-01-002-155-A02-0001-001', 'KG', 'k_it', -1000.000000, 'Adjustment ADJ-271126-001 (−) IT — Kirim 155-A02-0001 ke RM Packing (Item Transfer)', '../master/adjust_doc.php?doc=ADJ-271126-001'),
(23327, 'bai', 'BAI-PRMPS03', '2026-11-27', '155-B02-0001', 'SA-T Nol @ 25 KG', 'P12-A-081126-01-001-155-B02-0001-001', 'KG', 'k_it', -210.000000, 'Adjustment ADJ-271126-009 (−) IT — Kirim 155-B02-0001 ke RM Packing (Item Transfer)', '../master/adjust_doc.php?doc=ADJ-271126-009'),
(23328, 'bai', 'BAI-PRMPS03', '2026-11-04', 'B91-A001', 'TEPUNG', 'P07C-01-041126-001', 'KG', 'm_wip', 650.000000, 'Hasil proses P07-C-041126-01-001', 'form.php?stage=5&id=4&div=b003'),
(23329, 'bai', 'BAI-PRMPS03', '2026-11-04', 'B91-A002', 'LIQUID', 'P07C-01-041126-001', 'KG', 'm_wip', 430.000000, 'Hasil proses P07-C-041126-01-001', 'form.php?stage=5&id=4&div=b003'),
(23330, 'bai', 'BAI-PRMPS02', '2026-11-02', 'B92-A001', 'CYC LIQUID', 'P07A-01-021126-002', 'KG', 'm_wip', 850.000000, 'Hasil proses P07-A-021126-01-002', 'form.php?stage=5&id=24&div=b002'),
(23331, 'bai', 'BAI-PRMPS02', '2026-11-02', 'B92-A002', 'CYC MOTHER LIQUOR', 'P07A-01-021126-002', 'KG', 'm_wip', 450.000000, 'Hasil proses P07-A-021126-01-002', 'form.php?stage=5&id=24&div=b002'),
(23332, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B91-A001', 'TEPUNG', 'P07A-01-151226-001', 'KG', 'm_wip', 875.000000, 'Hasil proses P07-A-151226-01-001', 'form.php?stage=5&id=44&div=b003'),
(23333, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B91-A002', 'LIQUID', 'P07A-01-151226-001', 'KG', 'm_wip', 305.000000, 'Hasil proses P07-A-151226-01-001', 'form.php?stage=5&id=44&div=b003'),
(23334, 'bai', 'BAI-PRMPS03', '2026-12-16', 'B91-A001', 'TEPUNG', 'P07A-01-161226-001', 'KG', 'm_wip', 750.000000, 'Hasil proses P07-A-161226-01-001', 'form.php?stage=5&id=45&div=b003'),
(23335, 'bai', 'BAI-PRMPS03', '2026-12-16', 'B91-A002', 'LIQUID', 'P07A-01-161226-001', 'KG', 'm_wip', 430.000000, 'Hasil proses P07-A-161226-01-001', 'form.php?stage=5&id=45&div=b003'),
(23336, 'bai', 'BAI-PRMPS03', '2026-12-17', 'B91-A001', 'TEPUNG', 'P07A-01-171226-001', 'KG', 'm_wip', 1150.000000, 'Hasil proses P07-A-171226-01-001', 'form.php?stage=5&id=46&div=b003'),
(23337, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B91-A001', 'TEPUNG', 'P07A-01-151226-002', 'KG', 'm_wip', 1000.000000, 'Hasil proses P07-A-151226-01-002', 'form.php?stage=5&id=47&div=b003'),
(23338, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B91-A002', 'LIQUID', 'P07A-01-151226-002', 'KG', 'm_wip', 180.000000, 'Hasil proses P07-A-151226-01-002', 'form.php?stage=5&id=47&div=b003'),
(23339, 'bai', 'BAI-PRMPS02', '2026-11-04', 'B92-B001', 'CYC KRISTAL', 'P08A-01-041126-002', 'KG', 'm_wip', 1105.000000, 'Hasil proses P08-A-041126-01-002', 'form.php?stage=6&id=21&div=b002'),
(23340, 'bai', 'BAI-PRMPS02', '2026-11-04', 'B92-B003', 'CYC FINES', 'P08A-01-041126-002', 'KG', 'm_wip', 195.000000, 'Hasil proses P08-A-041126-01-002', 'form.php?stage=6&id=21&div=b002'),
(23341, 'bai', 'BAI-PRMPS03', '2026-11-06', 'B91-B001', 'TEPUNG', 'P08A-01-061126-001', 'KG', 'm_wip', 650.000000, 'Hasil proses P08-A-061126-01-001', 'form.php?stage=6&id=3&div=b003'),
(23342, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B91-A001', 'TEPUNG', 'P08A-01-181226-001', 'KG', 'm_wip', 1150.000000, 'Hasil proses P08-A-181226-01-001', 'form.php?stage=6&id=41&div=b003'),
(23343, 'bai', 'BAI-PRMPS03', '2026-11-08', '155-B02-0001', 'SA-T Nol @ 25 KG', 'P12-A-081126-01-001-155-B02-0001-001', 'KG', 'm_wip', 650.000000, 'Hasil proses P12-A-081126-01-001', 'form.php?stage=7&id=3&div=b003'),
(23344, 'bai', 'BAI-PRMPS02', '2026-11-06', '155-A02-0001', 'SCK Nol @ 25 KG', 'P12-A-061126-01-002-155-A02-0001-001', 'KG', 'm_wip', 1300.000000, 'Hasil proses P12-A-061126-01-002', 'form.php?stage=7&id=22&div=b002'),
(23345, 'bai', 'BAI-PRMPS03', '2026-12-16', '155-B01-0003', 'SA-T SG @ 25 KG', 'P12-A-161226-01-001-155-B01-0003-001', 'KG', 'm_wip', 875.000000, 'Hasil proses P12-A-161226-01-001', 'form.php?stage=7&id=42&div=b003'),
(23346, 'bai', 'BAI-PRMPS03', '2026-12-15', '155-B01-0002', 'SA-T @ 25 KG', 'P12-A-151226-01-001-155-B01-0002-001', 'KG', 'm_wip', 750.000000, 'Hasil proses P12-A-151226-01-001', 'form.php?stage=7&id=43&div=b003'),
(23347, 'bai', 'BAI-PRMPS03', '2026-12-18', '155-B01-0003', 'SA-T SG @ 25 KG', 'P12-A-181226-01-001-155-B01-0003-001', 'KG', 'm_wip', 1150.000000, 'Hasil proses P12-A-181226-01-001', 'form.php?stage=7&id=44&div=b003'),
(23348, 'bai', 'BAI-PRMPS03', '2026-12-18', '155-B01-0003', 'SA-T SG @ 25 KG', 'P12-A-181226-01-002-155-B01-0003-001', 'KG', 'm_wip', 100.000000, 'Hasil proses P12-A-181226-01-002', 'form.php?stage=7&id=45&div=b003'),
(23349, 'bai', 'BAI-PRMPS01', '2026-12-06', 'W1A04', 'MC 50 Box @ 18.8 KG', 'P01A-01-061226-001', 'KG', 'm_wip', 856.000000, 'Hasil proses P01-A-061226-01-001', 'form.php?stage=8&id=1&div=b001'),
(23350, 'bai', 'BAI-PRMPS01', '2026-12-13', 'W1A04', 'MC 50 Box @ 18.8 KG', 'P01A-01-131226-001', 'KG', 'm_wip', 94.000000, 'Hasil proses P01-A-131226-01-001', 'form.php?stage=8&id=22&div=b001'),
(23351, 'bai', 'BAI-PRMPS01', '2026-12-06', '1A04', 'MC 50 Box @ 18.8 KG', 'P02-A-061226-01-001-1A04-001', 'KG', 'm_wip', 846.000000, 'Hasil proses P02-A-061226-01-001', 'form.php?stage=9&id=1&div=b001'),
(23352, 'bai', 'BAI-PRMPS01', '2026-12-14', '1A04', 'MC 50 Box @ 18.8 KG', 'P02-A-141226-01-001-1A04-001', 'KG', 'm_wip', 94.000000, 'Hasil proses P02-A-141226-01-001', 'form.php?stage=9&id=23&div=b001'),
(23353, 'bai', 'BAI-PRMPS01', '2026-12-13', 'B90-A002', 'SC 7 %', 'P00A-01-131226-001', 'KG', 'm_wip', 107.000000, 'Hasil proses P00-A-131226-01-001', 'form.php?stage=10&id=1&div=b001'),
(23354, 'bai', 'BAI-PRMPS03', '2026-11-04', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 'KG', 'k_pro', -1000.000000, 'Dipakai proses P01-C-041126-01-001', 'form.php?stage=5&id=4&div=b003'),
(23355, 'bai', 'BAI-PRMPS03', '2026-11-04', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'DUMMY2610', 'KG', 'k_pro', -15.000000, 'Dipakai proses P01-C-041126-01-001', 'form.php?stage=5&id=4&div=b003'),
(23356, 'bai', 'BAI-PRMPS03', '2026-11-04', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'k_pro', -382.500000, 'Dipakai proses P01-C-041126-01-001', 'form.php?stage=5&id=4&div=b003'),
(23357, 'bai', 'BAI-PRMPS02', '2026-11-02', 'B11-A02-C003', 'CYCLOHEXYLAMINE (CHA)', 'CHA2611A', 'KG', 'k_pro', -520.000000, 'Dipakai proses P01-A-021126-01-002', 'form.php?stage=5&id=24&div=b002'),
(23358, 'bai', 'BAI-PRMPS02', '2026-11-02', 'B11-A01-S001', 'SULFAMIC ACID (SA)', 'SFA2611A', 'KG', 'k_pro', -580.000000, 'Dipakai proses P01-A-021126-01-002', 'form.php?stage=5&id=24&div=b002'),
(23359, 'bai', 'BAI-PRMPS02', '2026-11-02', 'B11-A01-C001', 'CAUSTIC SODA FLAKE (NAOH SISIK)', 'NAO2611A', 'KG', 'k_pro', -190.000000, 'Dipakai proses P01-A-021126-01-002', 'form.php?stage=5&id=24&div=b002'),
(23360, 'bai', 'BAI-PRMPS02', '2026-11-02', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'AC2611A', 'KG', 'k_pro', -10.000000, 'Dipakai proses P01-A-021126-01-002', 'form.php?stage=5&id=24&div=b002'),
(23361, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 'KG', 'k_pro', -1080.000000, 'Dipakai proses P01-A-151226-01-001', 'form.php?stage=5&id=44&div=b003'),
(23362, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'k_pro', -382.500000, 'Dipakai proses P01-A-151226-01-001', 'form.php?stage=5&id=44&div=b003'),
(23363, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B11-A01-A001', 'ACTIVE CARBON (AC)', '19092026', 'KG', 'k_pro', -9.000000, 'Dipakai proses P02-A-151226-01-001', 'form.php?stage=5&id=44&div=b003'),
(23364, 'bai', 'BAI-PRMPS03', '2026-12-16', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', '20260821', 'KG', 'k_pro', -1000.000000, 'Dipakai proses P01-A-161226-01-001', 'form.php?stage=5&id=45&div=b003'),
(23365, 'bai', 'BAI-PRMPS03', '2026-12-16', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'k_pro', -382.500000, 'Dipakai proses P01-A-161226-01-001', 'form.php?stage=5&id=45&div=b003'),
(23366, 'bai', 'BAI-PRMPS03', '2026-12-16', 'B11-A01-A001', 'ACTIVE CARBON (AC)', '19092026', 'KG', 'k_pro', -9.000000, 'Dipakai proses P02-A-161226-01-001', 'form.php?stage=5&id=45&div=b003'),
(23367, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 'KG', 'k_pro', -1000.000000, 'Dipakai proses P01-A-151226-01-002', 'form.php?stage=5&id=47&div=b003'),
(23368, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'k_pro', -382.500000, 'Dipakai proses P01-A-151226-01-002', 'form.php?stage=5&id=47&div=b003'),
(23369, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B11-A01-A001', 'ACTIVE CARBON (AC)', '19092026', 'KG', 'k_pro', -9.000000, 'Dipakai proses P02-A-151226-01-002', 'form.php?stage=5&id=47&div=b003'),
(23370, 'bai', 'BAI-PRMPS03', '2026-12-17', 'B91-A002', 'LIQUID', 'P07C-01-041126-001', 'KG', 'k_wip', -430.000000, 'Dipakai proses P05-A-171226-01-001 (WIP)', 'form.php?stage=5&id=46&div=b003'),
(23371, 'bai', 'BAI-PRMPS03', '2026-12-17', 'B91-A002', 'LIQUID', 'P07A-01-151226-001', 'KG', 'k_wip', -305.000000, 'Dipakai proses P05-A-171226-01-001 (WIP)', 'form.php?stage=5&id=46&div=b003'),
(23372, 'bai', 'BAI-PRMPS03', '2026-12-17', 'B91-A002', 'LIQUID', 'P07A-01-161226-001', 'KG', 'k_wip', -430.000000, 'Dipakai proses P05-A-171226-01-001 (WIP)', 'form.php?stage=5&id=46&div=b003'),
(23373, 'bai', 'BAI-PRMPS03', '2026-11-06', 'B91-A001', 'TEPUNG', 'P07C-01-041126-001', 'KG', 'k_pro', -650.000000, 'Dipakai proses P08-A-061126-01-001', 'form.php?stage=6&id=3&div=b003'),
(23374, 'bai', 'BAI-PRMPS02', '2026-11-04', 'B92-A001', 'CYC LIQUID', 'P07A-01-021126-002', 'KG', 'k_pro', -850.000000, 'Dipakai proses P08-A-041126-01-002', 'form.php?stage=6&id=21&div=b002'),
(23375, 'bai', 'BAI-PRMPS02', '2026-11-04', 'B92-A002', 'CYC MOTHER LIQUOR', 'P07A-01-021126-002', 'KG', 'k_pro', -450.000000, 'Dipakai proses P08-A-041126-01-002', 'form.php?stage=6&id=21&div=b002'),
(23376, 'bai', 'BAI-PRMPS03', '2026-12-18', 'B91-A001', 'TEPUNG', 'P07A-01-171226-001', 'KG', 'k_wip', -1150.000000, 'Dipakai proses P08-A-181226-01-001 (WIP)', 'form.php?stage=6&id=41&div=b003'),
(23377, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B31-A02-P002', 'PLASTIK HDPE 003 1/2 X 55 X 90', '', 'KG', 'k_pro', -0.500000, 'Dipakai proses P11-B-151226-01-001', 'form.php?stage=7&id=42&div=b003'),
(23378, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B31-A02-P002', 'PLASTIK HDPE 003 1/2 X 55 X 90', '', 'KG', 'k_pro', -0.250000, 'Dipakai proses P11-A-151226-01-001', 'form.php?stage=7&id=43&div=b003'),
(23379, 'bai', 'BAI-PRMPS03', '2026-12-18', 'B31-A04-P002', 'PLASTIK PP 007 X 55 X 90', '', 'KG', 'k_pro', -0.600000, 'Dipakai proses P11-A-181226-01-001', 'form.php?stage=7&id=44&div=b003'),
(23380, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B31-B01-W003', 'WOVEN BAG 50 X 85 ( LAMINASI )', '', 'LEMBAR', 'k_pro', -30.000000, 'Dipakai proses P11-A-151226-01-001', 'form.php?stage=7&id=43&div=b003'),
(23381, 'bai', 'BAI-PRMPS03', '2026-12-18', 'B31-B01-W003', 'WOVEN BAG 50 X 85 ( LAMINASI )', '', 'LEMBAR', 'k_pro', -46.000000, 'Dipakai proses P11-A-181226-01-001', 'form.php?stage=7&id=44&div=b003'),
(23382, 'bai', 'BAI-PRMPS03', '2026-12-18', 'B31-B01-W003', 'WOVEN BAG 50 X 85 ( LAMINASI )', '', 'LEMBAR', 'k_oth', -4.000000, 'Dipakai proses P11-A-181226-01-002 (REPACK)', 'form.php?stage=7&id=45&div=b003'),
(23383, 'bai', 'BAI-PRMPS03', '2026-11-08', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', '', 'LEMBAR', 'k_pro', -41.000000, 'Dipakai proses P11-A-081126-01-001', 'form.php?stage=7&id=3&div=b003'),
(23384, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', '', 'LEMBAR', 'k_pro', -35.000000, 'Dipakai proses P11-B-151226-01-001', 'form.php?stage=7&id=42&div=b003'),
(23385, 'bai', 'BAI-PRMPS02', '2026-11-06', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 'WV2611A', 'LEMBAR', 'k_pro', -52.000000, 'Dipakai proses P09-A-061126-01-002', 'form.php?stage=7&id=22&div=b002'),
(23386, 'bai', 'BAI-PRMPS03', '2026-12-18', '155-B02-0001', 'SA-T Nol @ 25 KG', '1LISUIUR', 'KG', 'k_oth', -100.000000, 'Dipakai proses P11-A-181226-01-002 (REPACK)', 'form.php?stage=7&id=45&div=b003'),
(23387, 'bai', 'BAI-PRMPS02', '2026-11-06', 'B92-B001', 'CYC KRISTAL', 'P08A-01-041126-002', 'KG', 'k_pro', -1105.000000, 'Dipakai proses P09-A-061126-01-002', 'form.php?stage=7&id=22&div=b002'),
(23388, 'bai', 'BAI-PRMPS02', '2026-11-06', 'B92-B003', 'CYC FINES', 'P08A-01-041126-002', 'KG', 'k_pro', -195.000000, 'Dipakai proses P09-A-061126-01-002', 'form.php?stage=7&id=22&div=b002'),
(23389, 'bai', 'BAI-PRMPS03', '2026-11-08', 'B91-B001', 'TEPUNG', 'P08A-01-061126-001', 'KG', 'k_wip', -650.000000, 'Dipakai proses P09-A-081126-01-001 (WIP)', 'form.php?stage=7&id=3&div=b003'),
(23390, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B91-A001', 'TEPUNG', 'P07A-01-151226-001', 'KG', 'k_wip', -875.000000, 'Dipakai proses P09-A-151226-01-001 (WIP)', 'form.php?stage=7&id=42&div=b003'),
(23391, 'bai', 'BAI-PRMPS03', '2026-12-15', 'B91-A001', 'TEPUNG', 'P07A-01-161226-001', 'KG', 'k_wip', -750.000000, 'Dipakai proses P09-A-151226-01-002 (WIP)', 'form.php?stage=7&id=43&div=b003'),
(23392, 'bai', 'BAI-PRMPS03', '2026-12-18', 'B91-A001', 'TEPUNG', 'P08A-01-181226-001', 'KG', 'k_wip', -1150.000000, 'Dipakai proses P09-A-181226-01-001 (WIP)', 'form.php?stage=7&id=44&div=b003'),
(23393, 'bai', 'BAI-PRMPS01', '2026-12-06', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', '', 'ROLL', 'k_pro', -0.040000, 'Dipakai proses P01-A-061226-01-001', 'form.php?stage=8&id=1&div=b001'),
(23394, 'bai', 'BAI-PRMPS01', '2026-12-06', 'B90-A002', 'SC 7 %', 'P01A-061226-001', 'KG', 'k_wip', -856.000000, 'Dipakai proses P01-A-061226-01-001 (WIP)', 'form.php?stage=8&id=1&div=b001'),
(23395, 'bai', 'BAI-PRMPS01', '2026-12-06', 'B31-A03-P001', 'PLASTIK OUTER 340 ( OPP 20 / PP 15 )', '', 'ROLL', 'k_pro', -0.015000, 'Dipakai proses P01-A-061226-01-001', 'form.php?stage=8&id=1&div=b001'),
(23396, 'bai', 'BAI-PRMPS01', '2026-12-13', 'B90-A002', 'SC 7 %', 'P00A-01-131226-001', 'KG', 'k_wip', -94.000000, 'Dipakai proses P01-A-131226-01-001 (WIP)', 'form.php?stage=8&id=22&div=b001'),
(23397, 'bai', 'BAI-PRMPS01', '2026-12-14', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', 'PL2612A', 'ROLL', 'k_pro', -0.020000, 'Dipakai proses P02-A-141226-01-001', 'form.php?stage=9&id=23&div=b001'),
(23398, 'bai', 'BAI-PRMPS01', '2026-12-06', 'W1A04', 'MC 50 Box @ 18.8 KG', 'P01A-01-061226-001', 'KG', 'k_pro', -846.000000, 'Dipakai proses P02-A-061226-01-001', 'form.php?stage=9&id=1&div=b001'),
(23399, 'bai', 'BAI-PRMPS01', '2026-12-14', 'W1A04', 'MC 50 Box @ 18.8 KG', 'P01A-01-131226-001', 'KG', 'k_wip', -94.000000, 'Dipakai proses P02-A-141226-01-001 (WIP)', 'form.php?stage=9&id=23&div=b001'),
(23400, 'bai', 'BAI-PRMPS01', '2026-12-13', '155-A02-0001', 'SCK Nol @ 25 KG', '1LISUIUR', 'KG', 'k_pro', -100.000000, 'Dipakai proses P00-A-131226-01-001', 'form.php?stage=10&id=1&div=b001'),
(23401, 'bai', 'BAI-PRMPS01', '2026-12-13', '155-B02-0001', 'SA-T Nol @ 25 KG', 'P12-A-081126-01-001-155-B02-0001-001', 'KG', 'k_pro', -7.000000, 'Dipakai proses P00-A-131226-01-001', 'form.php?stage=10&id=1&div=b001');

-- --------------------------------------------------------

--
-- Table structure for table `stok_tabel`
--

CREATE TABLE `stok_tabel` (
  `id` int NOT NULL,
  `kode` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tbl` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kolom` text COLLATE utf8mb4_unicode_ci COMMENT 'kolom tambahan (JSON [{name,label,type}])',
  `boleh_reproses` tinyint(1) NOT NULL DEFAULT '1',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stok_wh`
--

CREATE TABLE `stok_wh` (
  `id` int NOT NULL,
  `pt` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `warehouse` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'kode PT-KODESAP',
  `wh_sap` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `batch_no` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `satuan` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `codeqr` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty_awal` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `qty_trf` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `qty_adj_in` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `qty_adj_out` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `qty_used` decimal(18,6) NOT NULL DEFAULT '0.000000' COMMENT 'pemakaian proses (lot WH + lot Item Transfer lama)',
  `sisa_wh` decimal(18,6) NOT NULL DEFAULT '0.000000' COMMENT 'sisa per batch per warehouse',
  `sisa_grpo` decimal(18,6) NOT NULL DEFAULT '0.000000',
  `sisa_all` decimal(18,6) NOT NULL DEFAULT '0.000000' COMMENT 'sisa GRPO + sisa semua warehouse per batch',
  `updated_at` datetime DEFAULT NULL,
  `qty_hasil` decimal(18,6) NOT NULL DEFAULT '0.000000' COMMENT 'masuk dari hasil jadi proses',
  `out_type` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'lot hasil proses sumber (OUTn)',
  `out_id` int DEFAULT NULL,
  `minus_src` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'lot dibuat dari kode Inbound / warehouse lain (stok minus belum Item Transfer)',
  `minus_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stok_wh`
--

INSERT INTO `stok_wh` (`id`, `pt`, `warehouse`, `wh_sap`, `item_code`, `item_description`, `batch_no`, `satuan`, `codeqr`, `qty_awal`, `qty_trf`, `qty_adj_in`, `qty_adj_out`, `qty_used`, `sisa_wh`, `sisa_grpo`, `sisa_all`, `updated_at`, `qty_hasil`, `out_type`, `out_id`, `minus_src`, `minus_at`) VALUES
(955, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', '20260821', 'KG', 'B11-A01-2001/1/Y/16/20260821', 3600.000000, 0.000000, 0.000000, 0.000000, 1000.000000, 2600.000000, 0.000000, 2600.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(956, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 'KG', 'B11-A01-2001/1/Y/16/DUMMY2610', 21000.000000, 0.000000, 0.000000, 0.000000, 3080.000000, 17920.000000, 0.000000, 37920.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(957, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B11-A01-A001', 'ACTIVE CARBON (AC)', '19092026', 'KG', 'B11-A01-A001/1/Y/16/19092026', 361.000000, 0.000000, 0.000000, 0.000000, 27.000000, 334.000000, 0.000000, 334.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(958, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'DUMMY2610', 'KG', 'B11-A01-A001/1/Y/16/DUMMY2610', 400.000000, 0.000000, 0.000000, 0.000000, 15.000000, 385.000000, 0.000000, 385.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(959, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B11-A01-P001', 'POTASIUM PERMANGANAT (KMN 04)', 'PTSM01012020', 'KG', 'B11-A01-P001/1/Y/16/PTSM01012020', 26.720000, 0.000000, 0.000000, 0.000000, 0.000000, 26.720000, 0.000000, 26.720000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(960, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'B11-A02-C001/1/Y/16/DUMMY2610', 8000.000000, 0.000000, 0.000000, 0.000000, 1530.000000, 6470.000000, 0.000000, 8470.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(961, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B21-A01-H001', 'HYFLO/CELATOM', '2K24B25', 'KG', 'B21-A01-H001/1/Y/16/2K24B25', 8.300000, 0.000000, 0.000000, 0.000000, 0.000000, 8.300000, 0.000000, 8.300000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(962, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B21-A01-S001', 'SODIUM METABISULFITE (NA2S2O5)', 'SODI01012020', 'KG', 'B21-A01-S001/1/Y/16/SODI01012020', 18.720000, 0.000000, 0.000000, 0.000000, 0.000000, 18.720000, 0.000000, 18.720000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(963, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-A02-P002', 'PLASTIK HDPE 003 1/2 X 55 X 90', '', 'KG', 'B31-A02-P002/1/Y/16/', 28.272000, 0.000000, 0.000000, 0.000000, 0.750000, 27.522000, 0.000000, 27.522000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(964, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-A02-P003', 'PLASTIK HDPE 004 X 63 X 110', '', 'KG', 'B31-A02-P003/1/Y/16/', 4.460000, 0.000000, 0.000000, 0.000000, 0.000000, 4.460000, 0.000000, 4.460000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(965, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-A04-P002', 'PLASTIK PP 007 X 55 X 90', '', 'KG', 'B31-A04-P002/1/Y/16/', 27.100000, 0.000000, 0.000000, 0.000000, 0.600000, 26.500000, 0.000000, 26.500000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(966, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-B01-W002', 'WOVEN BAG PP 60X100 CM', '', 'LEMBAR', 'B31-B01-W002/1/Y/16/', 1000.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1000.000000, 0.000000, 1000.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(967, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-B01-W003', 'WOVEN BAG 50 X 85 ( LAMINASI )', '', 'LEMBAR', 'B31-B01-W003/1/Y/16/', 199.000000, 0.000000, 0.000000, 0.000000, 80.000000, 119.000000, 0.000000, 119.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(968, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', '', 'LEMBAR', 'B31-B01-W009/1/Y/16/', 1188.000000, 0.000000, 0.000000, 0.000000, 76.000000, 1112.000000, 0.000000, 1112.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(969, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-B01-W016', 'WOVEN BAG PP 56x85 CM SA-T LAMINASI', '', 'LEMBAR', 'B31-B01-W016/1/Y/16/', 220.000000, 0.000000, 0.000000, 0.000000, 0.000000, 220.000000, 0.000000, 220.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(970, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-D01-F001', 'FIBER DRUM', '', 'PIECES', 'B31-D01-F001/1/Y/16/', 11.000000, 0.000000, 0.000000, 0.000000, 0.000000, 11.000000, 0.000000, 11.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(971, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-E03-B001', 'BENANG NYLON', '', 'ROLL', 'B31-E03-B001/1/Y/16/', 4.000000, 0.000000, 0.000000, 0.000000, 0.000000, 4.000000, 0.000000, 4.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(972, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B31-E03-T001', 'TALI RAFIA', '', 'ROLL', 'B31-E03-T001/1/Y/16/', 1.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1.000000, 0.000000, 1.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(973, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A001', 'TEPUNG', 'SALDO-TP', 'KG', 'B91-A001/1/N/16/SALDO-TP', 300.000000, 0.000000, 0.000000, 0.000000, 0.000000, 300.000000, 0.000000, 300.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(974, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A002', 'LIQUID', 'SALDO-LQ', 'KG', 'B91-A002/1/N/16/SALDO-LQ', 500.000000, 0.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(997, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A001', 'TEPUNG', 'P07C-01-041126-001', 'KG', 'B91-A001/1/N/16/P07C-01-041126-001', 0.000000, 0.000000, 0.000000, 0.000000, 650.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 650.000000, 'OUT5', 6, NULL, NULL),
(998, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A002', 'LIQUID', 'P07C-01-041126-001', 'KG', 'B91-A002/1/N/16/P07C-01-041126-001', 0.000000, 0.000000, 0.000000, 0.000000, 430.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 430.000000, 'OUT5', 7, NULL, NULL),
(1300, 'bai', 'BAI-PINPS01', 'PINPS01', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2610', 'KG', 'B11-A01-2001/1/Y/16/DUMMY2610', 0.000000, 20000.000000, 0.000000, 0.000000, 0.000000, 20000.000000, 0.000000, 37920.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1301, 'bai', 'BAI-PINPS01', 'PINPS01', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'B11-A01-A001/1/Y/16/DUMMY2610', 'KG', 'B11-A01-A001/1/Y/16/DUMMY2610', 0.000000, 200.000000, 0.000000, 0.000000, 0.000000, 200.000000, 0.000000, 200.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1302, 'bai', 'BAI-PINPS01', 'PINPS01', 'B11-A02-C001', 'CAUSTIC SODA LIQUID (NAOH CAIR)', 'DUMMY2610', 'KG', 'B11-A02-C001/1/Y/16/DUMMY2610', 0.000000, 2000.000000, 0.000000, 0.000000, 0.000000, 2000.000000, 0.000000, 8470.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1355, 'bai', 'BAI-PRMPS01', 'PRMPS01', '155-A02-0001', 'SCK Nol @ 25 KG', '1LISUIUR', 'KG', '155-A02-0001/1/Y/16/1LISUIUR', 1250.000000, 0.000000, 0.000000, 800.000000, 100.000000, 350.000000, 0.000000, 350.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1356, 'bai', 'BAI-PRMPS01', 'PRMPS01', '155-B02-0001', 'SA-T Nol @ 25 KG', '1LISUIUR', 'KG', '155-B02-0001/1/Y/16/1LISUIUR', 500.000000, 0.000000, 0.000000, 56.000000, 0.000000, 444.000000, 0.000000, 844.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1377, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B90-A002', 'SC 7 %', '1LISUIUR', 'KG', 'B90-A002/1/N/16/1LISUIUR', 400.000000, 0.000000, 0.000000, 0.000000, 0.000000, 400.000000, 0.000000, 400.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1653, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-A05-P001', 'PLASTIK CC 50 ANTISTATIK (OPP 20 / PP 20)', '', 'ROLL', 'B31-A05-P001/1/Y/16/', 10.000000, 0.000000, 0.000000, 0.000000, 0.000000, 10.000000, 0.000000, 10.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1705, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', '', 'ROLL', 'B31-A05-P002/1/Y/16/', 10.000000, 0.000000, 0.000000, 0.000000, 0.000000, 10.000000, 0.000000, 10.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1706, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', '', 'ROLL', 'B31-A05-P006/1/Y/16/', 10.000000, 0.000000, 0.000000, 0.000000, 0.040000, 9.960000, 0.000000, 9.960000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1826, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B90-A002', 'SC 7 %', 'P01A-061226-001', 'KG', 'B90-A002/1/N/16/P01A-061226-001', 0.000000, 0.000000, 856.000000, 0.000000, 856.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(1916, 'bai', 'BAI-PRMPS03', 'PRMPS03', '155-B02-0001', 'SA-T Nol @ 25 KG', 'P12-A-081126-01-001-155-B02-0001-001', 'KG', '155-B02-0001/1/Y/16/P12-A-081126-01-001-155-B02-0001-001', 0.000000, 0.000000, 0.000000, 210.000000, 0.000000, 440.000000, 0.000000, 643.000000, '2026-12-15 18:16:09', 650.000000, 'OUT7', 3, NULL, NULL),
(1972, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'W1A04', 'MC 50 Box @ 18.8 KG', 'P01A-01-061226-001', 'KG', 'W1A04/1/N/3/P01A-01-061226-001', 0.000000, 0.000000, 0.000000, 0.000000, 846.000000, 10.000000, 0.000000, 10.000000, '2026-12-15 18:16:09', 856.000000, 'OUT8', 3, NULL, NULL),
(2008, 'bai', 'BAI-PRMPS01', 'PRMPS01', '1A04', 'MC 50 Box @ 18.8 KG', 'P02-A-061226-01-001-1A04-001', 'KG', '1A04/1/Y/16/P02-A-061226-01-001-1A04-001', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 846.000000, 0.000000, 846.000000, '2026-12-15 18:16:09', 846.000000, 'OUT9', 1, NULL, NULL),
(2033, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B11-A01-T001', 'TOKUSIL', 'TK2611A', 'KG', 'B11-A01-T001/1/Y/16/TK2611A', 0.000000, 500.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(2034, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-A05-P002', 'PLASTIK CC 50 MULTILINE ANTI STATIK (OPP20/PP20)', 'PL2611A', 'ROLL', 'B31-A05-P002/1/Y/16/PL2611A', 0.000000, 200.000000, 0.000000, 0.000000, 0.000000, 200.000000, 0.000000, 200.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(2035, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', 'BX2611A', 'ROLL', 'B31-C01-B003/1/Y/16/BX2611A', 0.000000, 2000.000000, 0.000000, 0.000000, 0.000000, 2000.000000, 0.000000, 2000.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(2036, 'bai', 'BAI-PRMPS02', 'PRMPS02', 'B11-A01-A001', 'ACTIVE CARBON (AC)', 'AC2611A', 'KG', 'B11-A01-A001/1/Y/16/AC2611A', 0.000000, 500.000000, 0.000000, 0.000000, 10.000000, 490.000000, 0.000000, 490.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(2037, 'bai', 'BAI-PRMPS02', 'PRMPS02', 'B11-A01-C001', 'CAUSTIC SODA FLAKE (NAOH SISIK)', 'NAO2611A', 'KG', 'B11-A01-C001/1/Y/16/NAO2611A', 0.000000, 15000.000000, 0.000000, 0.000000, 190.000000, 14810.000000, 0.000000, 14810.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(2038, 'bai', 'BAI-PRMPS02', 'PRMPS02', 'B11-A01-S001', 'SULFAMIC ACID (SA)', 'SFA2611A', 'KG', 'B11-A01-S001/1/Y/16/SFA2611A', 0.000000, 40000.000000, 0.000000, 0.000000, 580.000000, 39420.000000, 0.000000, 39420.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(2039, 'bai', 'BAI-PRMPS02', 'PRMPS02', 'B11-A02-C003', 'CYCLOHEXYLAMINE (CHA)', 'CHA2611A', 'KG', 'B11-A02-C003/1/Y/16/CHA2611A', 0.000000, 40000.000000, 0.000000, 0.000000, 520.000000, 39480.000000, 0.000000, 39480.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(2040, 'bai', 'BAI-PRMPS02', 'PRMPS02', 'B31-B01-W009', 'WOVEN BAG PP 50x85 CM SA-T', 'WV2611A', 'LEMBAR', 'B31-B01-W009/1/Y/16/WV2611A', 0.000000, 3000.000000, 0.000000, 0.000000, 52.000000, 2948.000000, 0.000000, 2948.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(2058, 'bai', 'BAI-PRMPS02', 'PRMPS02', 'B92-A001', 'CYC LIQUID', 'P07A-01-021126-002', 'KG', 'B92-A001/1/N/16/P07A-01-021126-002', 0.000000, 0.000000, 0.000000, 0.000000, 850.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 850.000000, 'OUT5', 37, NULL, NULL),
(2059, 'bai', 'BAI-PRMPS02', 'PRMPS02', 'B92-A002', 'CYC MOTHER LIQUOR', 'P07A-01-021126-002', 'KG', 'B92-A002/1/N/16/P07A-01-021126-002', 0.000000, 0.000000, 0.000000, 0.000000, 450.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 450.000000, 'OUT5', 38, NULL, NULL),
(2280, 'bai', 'BAI-PRMPS02', 'PRMPS02', 'B92-B001', 'CYC KRISTAL', 'P08A-01-041126-002', 'KG', 'B92-B001/1/N/16/P08A-01-041126-002', 0.000000, 0.000000, 0.000000, 0.000000, 1105.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 1105.000000, 'OUT6', 28, NULL, NULL),
(2281, 'bai', 'BAI-PRMPS02', 'PRMPS02', 'B92-B003', 'CYC FINES', 'P08A-01-041126-002', 'KG', 'B92-B003/1/N/16/P08A-01-041126-002', 0.000000, 0.000000, 0.000000, 0.000000, 195.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 195.000000, 'OUT6', 29, NULL, NULL),
(2522, 'bai', 'BAI-PRMPS02', 'PRMPS02', '155-A02-0001', 'SCK Nol @ 25 KG', 'P12-A-061126-01-002-155-A02-0001-001', 'KG', '155-A02-0001/1/Y/16/P12-A-061126-01-002-155-A02-0001-001', 0.000000, 0.000000, 0.000000, 1000.000000, 0.000000, 300.000000, 0.000000, 1300.000000, '2026-12-15 18:16:09', 1300.000000, 'OUT7', 20, NULL, NULL),
(2990, 'bai', 'BAI-PRMPS01', 'PRMPS01', '155-A02-0001', 'SCK Nol @ 25 KG', 'P12-A-061126-01-002-155-A02-0001-001', 'KG', '155-A02-0001/1/Y/16/P12-A-061126-01-002-155-A02-0001-001', 0.000000, 1000.000000, 0.000000, 0.000000, 0.000000, 1000.000000, 0.000000, 1300.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(2998, 'bai', 'BAI-PRMPS01', 'PRMPS01', '155-B02-0001', 'SA-T Nol @ 25 KG', 'P12-A-081126-01-001-155-B02-0001-001', 'KG', '155-B02-0001/1/Y/16/P12-A-081126-01-001-155-B02-0001-001', 0.000000, 210.000000, 0.000000, 0.000000, 7.000000, 203.000000, 0.000000, 643.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(3598, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-A01-P002', 'PLASTIK STRETCHFILM 17 MIC X 50 CM X 1.200 M', 'SF2612A', 'ROLL', 'B31-A01-P002/1/Y/16/SF2612A', 0.000000, 80.000000, 0.000000, 0.000000, 0.000000, 80.000000, 0.000000, 80.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(3599, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-A01-S001', 'STRAPPING BAND 5 MM', 'SB2612A', 'ROLL', 'B31-A01-S001/1/Y/16/SB2612A', 0.000000, 60.000000, 0.000000, 0.000000, 0.000000, 60.000000, 0.000000, 60.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(3600, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-A05-P005', 'PLASTIK MC 10  ANTI STATIK (OPP20 / PP25)', 'PL2612B', 'ROLL', 'B31-A05-P005/1/Y/16/PL2612B', 0.000000, 100.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(3601, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-A05-P006', 'PLASTIK MC 50 ANTI STATIK ( OPP20 / PP20 )', 'PL2612A', 'ROLL', 'B31-A05-P006/1/Y/16/PL2612A', 0.000000, 150.000000, 0.000000, 0.000000, 0.020000, 149.980000, 0.000000, 149.980000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(3760, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-B01-W001', 'WOVEN BAG PP 50X85 CM', '', 'LEMBAR', 'B31-B01-W001/1/Y/16/', 200.000000, 0.000000, 0.000000, 0.000000, 0.000000, 200.000000, 0.000000, 200.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(3980, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B90-A002', 'SC 7 %', 'P00A-01-131226-001', 'KG', 'B90-A002/1/N/16/P00A-01-131226-001', 0.000000, 0.000000, 0.000000, 0.000000, 94.000000, 13.000000, 0.000000, 13.000000, '2026-12-15 18:16:09', 107.000000, 'OUT10', 1, NULL, NULL),
(3990, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'W1A04', 'MC 50 Box @ 18.8 KG', 'P01A-01-131226-001', 'KG', 'W1A04/1/N/3/P01A-01-131226-001', 0.000000, 0.000000, 0.000000, 0.000000, 94.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 94.000000, 'OUT8', 24, NULL, NULL),
(4087, 'bai', 'BAI-PRMPS01', 'PRMPS01', '1A04', 'MC 50 Box @ 18.8 KG', 'P02-A-141226-01-001-1A04-001', 'KG', '1A04/1/Y/16/P02-A-141226-01-001-1A04-001', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 94.000000, 0.000000, 94.000000, '2026-12-15 18:16:09', 94.000000, 'OUT9', 24, NULL, NULL),
(4102, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B001', 'BOX CC 50 (430 X 380 X 330) PLUS SEKAT', '', 'LEMBAR', 'B31-C01-B001/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4103, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B002', 'BOX MC 25 (410X380X315) PLUS SEKAT', '', 'LEMBAR', 'B31-C01-B002/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4104, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B003', 'BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT', '', 'ROLL', 'B31-C01-B003/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4105, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B004', 'BOX MC 10 (450 X 370 X 335) PLUS SEKAT', '', 'LEMBAR', 'B31-C01-B004/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4106, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B005', 'BOX ES 25 DAN 40 (410X380X315) PLUS SEKAT', '', 'LEMBAR', 'B31-C01-B005/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4107, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B006', 'BOX MIKIZERO (350 X 230 X 180)', '', 'LEMBAR', 'B31-C01-B006/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4108, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B007', 'BOX MIKIZERO STEVIA (350 X 230 X 180)', '', 'LEMBAR', 'B31-C01-B007/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4109, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B008', 'BOX ES 25 DAN 40 (420X385X315) PLUS SEKAT', '', 'LEMBAR', 'B31-C01-B008/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4110, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B009', 'BOX MC 10 (520 X 380 X 350) PLUS SEKAT', '', 'LEMBAR', 'B31-C01-B009/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4111, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B010', 'BOX ES 25 DAN 40 (420X385X345) PLUS SEKAT', '', 'LEMBAR', 'B31-C01-B010/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4112, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-C01-B011', 'BOX MC 50 ( 410 X 295 X 335 ) PLUS SEKAT', '', 'LEMBAR', 'B31-C01-B011/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4296, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-E02-L003', 'LAKBAN PRINTING 3 INCH X 300 YARD', '', 'ROLL', 'B31-E02-L003/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4297, 'bai', 'BAI-PRMPS01', 'PRMPS01', 'B31-A03-P001', 'PLASTIK OUTER 340 ( OPP 20 / PP 15 )', '', 'ROLL', 'B31-A03-P001/1/Y/16/', 100.000000, 0.000000, 0.000000, 0.000000, 0.015000, 99.985000, 0.000000, 99.985000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4351, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-B001', 'TEPUNG', 'P08A-01-061126-001', 'KG', 'B91-B001/1/N/16/P08A-01-061126-001', 0.000000, 0.000000, 0.000000, 0.000000, 650.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 650.000000, 'OUT6', 68, NULL, NULL),
(4423, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A001', 'TEPUNG', 'P07A-01-151226-001', 'KG', 'B91-A001/1/N/16/P07A-01-151226-001', 0.000000, 0.000000, 0.000000, 0.000000, 875.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 875.000000, 'OUT5', 77, NULL, NULL),
(4424, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A002', 'LIQUID', 'P07A-01-151226-001', 'KG', 'B91-A002/1/N/16/P07A-01-151226-001', 0.000000, 0.000000, 0.000000, 0.000000, 305.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 305.000000, 'OUT5', 78, NULL, NULL),
(4441, 'bai', 'BAI-PRMPS03', 'PRMPS03', '155-B01-0003', 'SA-T SG @ 25 KG', 'P12-A-161226-01-001-155-B01-0003-001', 'KG', '155-B01-0003/1/Y/16/P12-A-161226-01-001-155-B01-0003-001', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 875.000000, 0.000000, 875.000000, '2026-12-15 18:16:09', 875.000000, 'OUT7', 40, NULL, NULL),
(4497, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A001', 'TEPUNG', 'P07A-01-161226-001', 'KG', 'B91-A001/1/N/16/P07A-01-161226-001', 0.000000, 0.000000, 0.000000, 0.000000, 750.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 750.000000, 'OUT5', 79, NULL, NULL),
(4498, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A002', 'LIQUID', 'P07A-01-161226-001', 'KG', 'B91-A002/1/N/16/P07A-01-161226-001', 0.000000, 0.000000, 0.000000, 0.000000, 430.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 430.000000, 'OUT5', 80, NULL, NULL),
(4515, 'bai', 'BAI-PRMPS03', 'PRMPS03', '155-B01-0002', 'SA-T @ 25 KG', 'P12-A-151226-01-001-155-B01-0002-001', 'KG', '155-B01-0002/1/Y/16/P12-A-151226-01-001-155-B01-0002-001', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 750.000000, 0.000000, 750.000000, '2026-12-15 18:16:09', 750.000000, 'OUT7', 41, NULL, NULL),
(4523, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A001', 'TEPUNG', 'P07A-01-171226-001', 'KG', 'B91-A001/1/N/16/P07A-01-171226-001', 0.000000, 0.000000, 0.000000, 0.000000, 1150.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 1150.000000, 'OUT5', 81, NULL, NULL),
(4549, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A001', 'TEPUNG', 'P08A-01-181226-001', 'KG', 'B91-A001/1/N/16/P08A-01-181226-001', 0.000000, 0.000000, 0.000000, 0.000000, 1150.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:16:09', 1150.000000, 'OUT6', 69, NULL, NULL),
(4587, 'bai', 'BAI-PRMPS03', 'PRMPS03', '155-B01-0003', 'SA-T SG @ 25 KG', 'P12-A-181226-01-001-155-B01-0003-001', 'KG', '155-B01-0003/1/Y/16/P12-A-181226-01-001-155-B01-0003-001', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1150.000000, 0.000000, 1150.000000, '2026-12-15 18:16:09', 1150.000000, 'OUT7', 42, NULL, NULL),
(4628, 'bai', 'BAI-PRMPS03', 'PRMPS03', '155-B02-0001', 'SA-T Nol @ 25 KG', '1LISUIUR', 'KG', '155-B02-0001/1/Y/16/1LISUIUR', 500.000000, 0.000000, 0.000000, 0.000000, 100.000000, 400.000000, 0.000000, 844.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4647, 'bai', 'BAI-PRMPS03', 'PRMPS03', '155-B01-0003', 'SA-T SG @ 25 KG', 'P12-A-181226-01-002-155-B01-0003-001', 'KG', '155-B01-0003/1/Y/16/P12-A-181226-01-002-155-B01-0003-001', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 100.000000, 0.000000, 100.000000, '2026-12-15 18:16:09', 100.000000, 'OUT7', 43, NULL, NULL),
(4691, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A001', 'TEPUNG', 'P07A-01-151226-002', 'KG', 'B91-A001/1/N/16/P07A-01-151226-002', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 1000.000000, 0.000000, 1000.000000, '2026-12-15 18:16:09', 1000.000000, 'OUT5', 82, NULL, NULL),
(4692, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B91-A002', 'LIQUID', 'P07A-01-151226-002', 'KG', 'B91-A002/1/N/16/P07A-01-151226-002', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 180.000000, 0.000000, 180.000000, '2026-12-15 18:16:09', 180.000000, 'OUT5', 83, NULL, NULL),
(4701, 'bai', 'BAI-PINPS01', 'PINPS01', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2611', 'KG', 'B11-A01-2001/1/Y/16/DUMMY2611', 0.000000, 1000.000000, 0.000000, 0.000000, 0.000000, 1000.000000, 0.000000, 1000.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4761, 'bai', 'BAI-PINPS01', 'PINPS01', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'GR2610B', 'KG', 'B11-A01-2001/1/Y/16/GR2610B', 0.000000, 500.000000, 0.000000, 0.000000, 0.000000, 500.000000, 0.000000, 500.000000, '2026-12-15 18:16:09', 0.000000, NULL, NULL, NULL, NULL),
(4785, 'bai', 'BAI-PRMPS03', 'PRMPS03', 'B11-A01-2001', '2 CARBOMETHOXY BS (CBS / IS)', 'DUMMY2611', 'KG', 'B11-A01-2001/1/Y/16/DUMMY2611', 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, 0.000000, '2026-12-15 18:18:02', 0.000000, NULL, NULL, 'GRPO Saccharin • B11-A01-2001/1/Y/16/DUMMY2611 • admin 15/12/2026 18:18', '2026-12-15 18:18:02');

-- --------------------------------------------------------

--
-- Table structure for table `trx_draft`
--

CREATE TABLE `trx_draft` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stage` tinyint NOT NULL COMMENT 'bagian proses 1-4',
  `doc_id` int DEFAULT NULL COMMENT 'id groupheader bila draft perubahan dokumen; NULL = dokumen baru',
  `client_id` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'id unik sesi form di browser',
  `judul` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` longtext COLLATE utf8mb4_unicode_ci COMMENT 'isi form (JSON)',
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft' COMMENT 'draft / error / synced',
  `pesan` text COLLATE utf8mb4_unicode_ci COMMENT 'pesan gagal simpan terakhir',
  `result_id` int DEFAULT NULL COMMENT 'id dokumen hasil simpan',
  `result_noid` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `saved_at` datetime DEFAULT NULL COMMENT 'waktu terakhir diedit di perangkat',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trx_draft`
--

INSERT INTO `trx_draft` (`id`, `user_id`, `departemen`, `stage`, `doc_id`, `client_id`, `judul`, `data`, `status`, `pesan`, `result_id`, `result_noid`, `saved_at`, `created_at`, `updated_at`) VALUES
(427, 2, 'b001', 8, 22, '3974b3ea-d90b-4ab3-8802-bb15d2f4e4da', 'PA001_131226_0001 — Batch Production 01 — Packing BAI • 2026-12-13', '{\"_sess\":\"8e7802a2372f2af2\",\"date\":\"2026-12-13\",\"note\":\"DEMO v17.36 â€” bahan SC 7 % hasil P00 (Proses WIP)\",\"start\":\"1\",\"proses\":[{\"id\":\"22\",\"proses\":1,\"no_otomatis\":\"P01-A-131226-01-001\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-13\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"\",\"jam_selesai\":\"\",\"keterangan\":\"\",\"total_qty_p1\":94,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":true,\"bahan\":[{\"ref_type\":\"OUT10\",\"ref_id\":1,\"lot_code\":\"B90-A002\\/1\\/N\\/16\\/P00A-01-131226-001\",\"ref_doc\":\"\",\"item_code\":\"B90-A002\",\"item_name\":\"SC 7 %\",\"avail\":108,\"satuan\":\"KG\",\"uoms\":[{\"u\":\"KG\",\"f\":1},{\"u\":\"ZAK\",\"f\":20}],\"id\":\"44\",\"kind\":\"N\",\"tangki\":\"\",\"pemakaian\":\"WIP\",\"qty\":94,\"uom\":\"KG\",\"qty_uom\":94,\"keterangan\":\"\",\"mk\":\"mmxn0bd811\"}],\"hasil\":[{\"id\":24,\"hasil_jadi\":\"W1A04\\/1\\/N\\/3\\/P01A-01-131226-001\",\"noid_code_hasil\":\"W1A04\",\"qrcode\":\"\",\"used\":\"0.000000\",\"orig_date\":\"2026-12-13\",\"mk\":\"mmxn0bd811\",\"code\":\"\",\"date\":\"2026-12-13\",\"tangki\":\"\",\"pemakaian\":\"PRODUKSI\",\"qty\":94,\"uom\":\"KG\",\"qty_uom\":94,\"keterangan\":\"\",\"bocor\":\"\",\"massa\":\"\",\"std_bawah\":\"\",\"std_atas\":\"\",\"operator\":\"\"}]}]}', 'draft', NULL, NULL, NULL, '2026-12-14 16:37:50', '2026-12-14 16:34:43', '2026-12-14 16:37:50'),
(428, 2, 'b001', 10, 1, 'd6061555-822d-4f6c-b85b-e33650c2995d', 'PA000_131226_0001 — Batch Production 00 — Packing BAI • 2026-12-13', NULL, 'synced', NULL, 1, 'PA000_131226_0001', '2026-12-14 17:12:50', '2026-12-14 16:35:14', '2026-12-14 17:12:53'),
(431, 2, 'b001', 9, NULL, '09813bf8-a2bd-4878-9f44-09e10e3f86fe', 'Baru — Batch Production Proses Pack 2 — Packing BAI • 2026-12-14', NULL, 'synced', NULL, 23, 'PACK_141226_0001', '2026-12-14 16:39:07', '2026-12-14 16:37:23', '2026-12-14 16:39:20'),
(454, 2, 'b001', 9, 23, '272ca4b9-c3b9-408e-8eb9-bcb245fba8f6', 'PACK_141226_0001', NULL, 'synced', NULL, 23, 'PACK_141226_0001', '2026-12-14 17:51:51', '2026-12-14 17:51:51', '2026-12-14 17:51:51'),
(455, 10, 'b003', 7, 3, '3f843b8e-e401-4394-9b0c-b2320d045dc0', 'SA0912N_081126_0001', NULL, 'synced', NULL, 3, 'SA0912N_081126_0001', '2026-12-14 18:31:08', '2026-12-14 18:31:08', '2026-12-14 18:31:08'),
(456, 2, 'b003', 7, 3, '974295dd-9394-4543-863b-a6bd76c1c1b2', 'SA0912N_081126_0001', NULL, 'synced', NULL, 3, 'SA0912N_081126_0001', '2026-12-14 18:31:37', '2026-12-14 18:31:37', '2026-12-14 18:31:37'),
(457, 2, 'b001', 8, 1, '2deb06f3-2545-4a2c-8187-fa9518c85e77', 'PA001_061226_0001', NULL, 'synced', NULL, 1, 'PA001_061226_0001', '2026-12-15 08:36:25', '2026-12-15 08:36:25', '2026-12-15 08:36:25'),
(458, 2, 'b001', 8, 1, '10b9f831-3914-4661-b90d-3b94c71c0825', 'PA001_061226_0001 — Batch Production 01 — Packing BAI • 2026-12-06', NULL, 'synced', NULL, 1, 'PA001_061226_0001', '2026-12-15 08:37:34', '2026-12-15 08:36:29', '2026-12-15 08:37:39'),
(466, 2, 'b001', 8, 1, 'bbb55c50-1f35-4c0d-8d13-dda07ef13462', 'PA001_061226_0001', NULL, 'synced', NULL, 1, 'PA001_061226_0001', '2026-12-15 08:37:43', '2026-12-15 08:37:43', '2026-12-15 08:37:43'),
(467, 2, 'b001', 9, 1, '367a01df-0158-49cc-b3d2-07001a830eaf', 'PACK_061226_0001 — Batch Production 02 — Packing BAI • 2026-12-06', '{\"_sess\":\"9e41c08cbdba0b24\",\"_base\":\"1gdp3md.3h\",\"date\":\"2026-12-06\",\"note\":\"\",\"start\":\"2\",\"proses\":[{\"id\":\"1\",\"proses\":2,\"no_otomatis\":\"P02-A-061226-01-001\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-06\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"\",\"jam_selesai\":\"\",\"keterangan\":\"\",\"total_qty_p1\":300,\"kejernihan\":\"0,00\",\"kadar_air\":\"0,00\",\"purity\":\"0,00\",\"extra\":false,\"bahan\":[{\"ref_type\":\"OUT8\",\"ref_id\":3,\"lot_code\":\"W1A04\\/1\\/N\\/3\\/P01A-01-061226-001\",\"ref_doc\":\"\",\"item_code\":\"W1A04\",\"item_name\":\"MC 50 Box @ 18.8 KG\",\"avail\":856,\"satuan\":\"KG\",\"uoms\":[{\"u\":\"PIECES\",\"f\":0.047},{\"u\":\"PACK\",\"f\":0.47},{\"u\":\"KG\",\"f\":1},{\"u\":\"BOX\",\"f\":18.8}],\"id\":\"1\",\"kind\":\"N\",\"tangki\":\"\",\"pemakaian\":\"PRODUKSI\",\"qty\":846,\"uom\":\"KG\",\"qty_uom\":846,\"keterangan\":\"\",\"mk\":\"mmxo8dps21\"},{\"ref_type\":\"WH\",\"ref_id\":4104,\"lot_code\":\"B31-C01-B003\\/1\\/Y\\/16\\/\",\"ref_doc\":\"BAI-PRMPS01\",\"item_code\":\"B31-C01-B003\",\"item_name\":\"BOX MC 50 ( 390 X 285 X 330 ) PLUS SEKAT\",\"avail\":100,\"satuan\":\"ROLL\",\"uoms\":[{\"u\":\"LEMBAR\",\"f\":1},{\"u\":\"ROLL\",\"f\":1}],\"id\":null,\"kind\":\"N\",\"tangki\":\"\",\"pemakaian\":\"PRODUKSI\",\"qty\":45,\"uom\":\"ROLL\",\"qty_uom\":45,\"keterangan\":\"\",\"mk\":\"mmxo8dps21\"}],\"hasil\":[{\"id\":1,\"hasil_jadi\":\"P02-A-061226-01-001-1A04-001\",\"noid_code_hasil\":\"1A04\",\"qrcode\":\"1A04\\/1\\/N\\/3\\/1LIRUIUR\",\"used\":\"0.000000\",\"orig_date\":\"2026-12-06\",\"mk\":\"mmxo8dps21\",\"code\":\"\",\"date\":\"2026-12-06\",\"tangki\":\"\",\"pemakaian\":\"PRODUKSI\",\"qty\":45,\"uom\":\"BOX\",\"qty_uom\":45,\"keterangan\":\"\",\"kejernihan\":\"0,00\",\"ph\":\"0,00\",\"kadar_air\":\"0,00\",\"purity\":\"0,00\",\"bocor\":0.2,\"massa\":18.8,\"std_bawah\":\"\",\"std_atas\":\"\",\"operator\":\"Andi Saputra\"}]}]}', 'draft', NULL, NULL, NULL, '2026-12-15 12:01:11', '2026-12-15 12:01:14', '2026-12-15 12:01:14'),
(468, 2, 'b001', 8, 1, '3b8e0eed-1b57-4150-bb25-bef12bd61d0d', 'PA001_061226_0001 — Batch Production 01 — Packing BAI • 2026-12-06', NULL, 'synced', NULL, 1, 'PA001_061226_0001', '2026-12-15 12:04:39', '2026-12-15 12:04:42', '2026-12-15 12:04:47'),
(471, 2, 'b003', 6, 3, 'dca36791-f4ba-48f3-aa91-171a82c427b2', 'SA08N_061126_0001 — Batch Production 08 — Saccharin • 2026-11-06', NULL, 'synced', NULL, 3, 'SA08N_061126_0001', '2026-12-15 13:54:54', '2026-12-15 13:49:47', '2026-12-15 13:55:18'),
(472, 2, 'b003', 7, 3, 'b49a9f73-5072-4b92-afef-693ab8f238e8', 'SA0912N_081126_0001 — Batch Production 09-12 — Saccharin • 2026-11-08', NULL, 'synced', NULL, 3, 'SA0912N_081126_0001', '2026-12-15 13:56:01', '2026-12-15 13:51:24', '2026-12-15 13:56:07'),
(490, 2, 'b003', 6, 3, 'cd2b1f13-4d0c-44e6-aff7-9361c317abd4', 'SA08N_061126_0001 — Batch Production 08 — Saccharin • 2026-11-06', NULL, 'synced', NULL, 3, 'SA08N_061126_0001', '2026-12-15 13:56:33', '2026-12-15 13:56:36', '2026-12-15 13:56:48'),
(492, 2, 'b003', 5, NULL, '30579fc2-c4f1-40ae-bc69-f0568f4c3b8a', 'Baru — Batch Production Proses SA 01 ~ 07 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 44, 'SA0107N_151226_0001', '2026-12-15 14:03:42', '2026-12-15 13:57:58', '2026-12-15 14:04:29'),
(500, 2, 'b003', 5, 44, 'f496d1e6-968a-4535-9208-1e29e8bed62d', 'SA0107N_151226_0001 — Batch Production 01-07 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 44, 'SA0107N_151226_0001', '2026-12-15 14:04:50', '2026-12-15 14:04:42', '2026-12-15 14:04:54'),
(504, 2, 'b003', 5, 44, 'def8ac10-8e24-437c-88b0-eaa409f8f9a0', 'SA0107N_151226_0001 — Batch Production 01-07 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 44, 'SA0107N_151226_0001', '2026-12-15 14:05:00', '2026-12-15 14:05:03', '2026-12-15 14:06:02'),
(506, 2, 'b003', 5, 44, 'bd173c9e-7aec-41df-b21e-e7beb4538d68', 'SA0107N_151226_0001 — Batch Production 01-07 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 44, 'SA0107N_151226_0001', '2026-12-15 14:16:08', '2026-12-15 14:06:10', '2026-12-15 14:16:16'),
(535, 2, 'b003', 5, 44, '853a9042-c0ac-4cb1-8fd4-ce14fcf136cc', 'SA0107N_151226_0001', NULL, 'synced', NULL, 44, 'SA0107N_151226_0001', '2026-12-15 14:16:41', '2026-12-15 14:16:41', '2026-12-15 14:16:41'),
(536, 2, 'b003', 5, 44, '58c4e827-c58b-4f15-b8d1-9df435ae9128', 'SA0107N_151226_0001 — Batch Production 01-07 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 44, 'SA0107N_151226_0001', '2026-12-15 14:35:03', '2026-12-15 14:17:03', '2026-12-15 14:35:08'),
(538, 2, 'b003', 7, NULL, '57277905-2e0a-42be-8552-407e7405d915', 'Baru — Batch Production Proses SA 09 ~ 12 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 42, 'SA0912N_151226_0001', '2026-12-15 14:34:24', '2026-12-15 14:17:58', '2026-12-15 14:34:34'),
(571, 10, 'b003', 7, 42, '7f8aa46d-efd9-4739-87a5-29583c12e072', 'SA0912N_151226_0001', NULL, 'synced', NULL, 42, 'SA0912N_151226_0001', '2026-12-15 14:37:00', '2026-12-15 14:37:00', '2026-12-15 14:37:00'),
(572, 2, 'b003', 7, 42, '1fe8565a-5949-4901-a19e-56da8249d067', 'SA0912N_151226_0001', NULL, 'synced', NULL, 42, 'SA0912N_151226_0001', '2026-12-15 14:40:13', '2026-12-15 14:40:13', '2026-12-15 14:40:13'),
(573, 2, 'b003', 5, NULL, '653f2b43-019e-48c6-9684-8fd72b191024', 'Baru — Batch Production Proses SA 01 ~ 07 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 45, 'SA0107N_151226_0002', '2026-12-15 14:43:31', '2026-12-15 14:41:20', '2026-12-15 14:43:39'),
(587, 2, 'b003', 5, 45, 'b465f880-cd47-4bb1-91b1-77621de96c83', 'SA0107N_151226_0002 — Batch Production 01-07 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 45, 'SA0107N_151226_0002', '2026-12-15 14:51:02', '2026-12-15 14:44:00', '2026-12-15 14:51:25'),
(617, 2, 'b003', 7, NULL, 'f89855e3-c676-4f5c-92bd-804f1064e309', 'Baru — Batch Production Proses SA 09 ~ 12 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 43, 'SA0912N_151226_0002', '2026-12-15 15:00:15', '2026-12-15 14:51:55', '2026-12-15 15:00:23'),
(652, 2, 'b003', 5, NULL, '05eb1bde-c7ce-443f-9dbd-aeebee2a40f3', 'Baru — Batch Production Proses SA 01 ~ 07 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 46, 'SA0107N_151226_0003', '2026-12-15 15:06:09', '2026-12-15 15:01:42', '2026-12-15 15:06:14'),
(672, 2, 'b003', 6, NULL, '4d854f62-903a-4c5c-be4d-9ae79dd0edb9', 'Baru — Batch Production Proses SA 08 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 41, 'SA08N_151226_0001', '2026-12-15 15:09:20', '2026-12-15 15:07:10', '2026-12-15 15:09:41'),
(678, 2, 'b003', 7, NULL, '070414bf-4572-4bfd-9874-2e1ef4beac7a', 'Baru — Batch Production Proses SA 09 ~ 12 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 44, 'SA0912N_151226_0003', '2026-12-15 15:12:10', '2026-12-15 15:10:15', '2026-12-15 15:12:15'),
(682, 2, 'b003', 6, 41, '22ef1835-28d5-424d-a723-cc0bfe94697b', 'SA08N_151226_0001 — Batch Production 08 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 41, 'SA08N_151226_0001', '2026-12-15 15:10:56', '2026-12-15 15:10:59', '2026-12-15 15:11:03'),
(684, 2, 'b003', 6, 41, '763f03d2-484a-44ef-9a87-f732b1474ac9', 'SA08N_151226_0001 — Batch Production 08 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 41, 'SA08N_151226_0001', '2026-12-15 15:12:49', '2026-12-15 15:11:39', '2026-12-15 15:12:57'),
(685, 2, 'b003', 5, 46, '0a5f6b52-556e-4c6b-a9ba-260d6cbd26d0', 'SA0107N_151226_0003 — Batch Production 01-07 — Saccharin • 2026-12-15', '{\"_sess\":\"9e41c08cbdba0b24\",\"_base\":\"184ekin.98\",\"date\":\"2026-12-15\",\"note\":\"\",\"start\":\"1\",\"proses\":[{\"id\":\"297\",\"proses\":5,\"no_otomatis\":\"P05-A-171226-01-001\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-17\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"08:00\",\"jam_selesai\":\"09:00\",\"keterangan\":\"\",\"total_qty_p1\":1150,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":false,\"bahan\":[{\"ref_type\":\"OUT5\",\"ref_id\":7,\"lot_code\":\"B91-A002\\/1\\/N\\/16\\/P07C-01-041126-001\",\"ref_doc\":\"\",\"item_code\":\"B91-A002\",\"item_name\":\"LIQUID\",\"avail\":430,\"satuan\":\"KG\",\"uoms\":[{\"u\":\"KG\",\"f\":1}],\"id\":\"154\",\"kind\":\"R\",\"tangki\":\"A1\",\"pemakaian\":\"WIP\",\"qty\":430,\"uom\":\"\",\"qty_uom\":\"\",\"keterangan\":\"\",\"mk\":\"\"},{\"ref_type\":\"OUT5\",\"ref_id\":78,\"lot_code\":\"B91-A002\\/1\\/N\\/16\\/P07A-01-151226-001\",\"ref_doc\":\"\",\"item_code\":\"B91-A002\",\"item_name\":\"LIQUID\",\"avail\":305,\"satuan\":\"KG\",\"uoms\":[{\"u\":\"KG\",\"f\":1}],\"id\":\"155\",\"kind\":\"R\",\"tangki\":\"A1\",\"pemakaian\":\"WIP\",\"qty\":305,\"uom\":\"\",\"qty_uom\":\"\",\"keterangan\":\"\",\"mk\":\"\"},{\"ref_type\":\"OUT5\",\"ref_id\":80,\"lot_code\":\"B91-A002\\/1\\/N\\/16\\/P07A-01-161226-001\",\"ref_doc\":\"\",\"item_code\":\"B91-A002\",\"item_name\":\"LIQUID\",\"avail\":430,\"satuan\":\"KG\",\"uoms\":[{\"u\":\"KG\",\"f\":1}],\"id\":\"156\",\"kind\":\"R\",\"tangki\":\"A1\",\"pemakaian\":\"WIP\",\"qty\":430,\"uom\":\"\",\"qty_uom\":\"\",\"keterangan\":\"\",\"mk\":\"\"}],\"hasil\":[]},{\"id\":\"298\",\"proses\":6,\"no_otomatis\":\"P06-A-171226-01-001\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-17\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"09:00\",\"jam_selesai\":\"11:00\",\"keterangan\":\"\",\"total_qty_p1\":1150,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":true,\"bahan\":[],\"hasil\":[]},{\"id\":\"299\",\"proses\":7,\"no_otomatis\":\"P07-A-171226-01-001\",\"locked\":true,\"used_by_next\":0,\"date\":\"2026-12-17\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"11:00\",\"jam_selesai\":\"12:00\",\"keterangan\":\"\",\"total_qty_p1\":1150,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":true,\"bahan\":[],\"hasil\":[{\"id\":81,\"hasil_jadi\":\"B91-A001\\/1\\/N\\/16\\/P07A-01-171226-001\",\"noid_code_hasil\":\"B91-A001\",\"qrcode\":\"\",\"used\":\"1150.000000\",\"orig_date\":\"2026-12-17\",\"mk\":\"\",\"code\":\"\",\"date\":\"2026-12-17\",\"tangki\":\"W1\",\"pemakaian\":\"PRODUKSI\",\"qty\":1150,\"uom\":\"\",\"qty_uom\":\"\",\"keterangan\":\"\",\"bocor\":\"\",\"massa\":\"\",\"std_bawah\":\"\",\"std_atas\":\"\",\"operator\":\"\"}]}]}', 'draft', NULL, NULL, NULL, '2026-12-15 15:12:21', '2026-12-15 15:11:59', '2026-12-15 15:12:24'),
(693, 2, 'b003', 7, 44, '2d6c45b6-28bd-4125-9075-0720b49e0b46', 'SA0912N_151226_0003 — Batch Production 09-12 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 44, 'SA0912N_151226_0003', '2026-12-15 15:15:52', '2026-12-15 15:13:13', '2026-12-15 15:16:01'),
(712, 10, 'b003', 7, 43, '081d8c8b-dab1-403a-9ef5-dd51ed5c18bc', 'SA0912N_151226_0002', NULL, 'synced', NULL, 43, 'SA0912N_151226_0002', '2026-12-15 15:16:55', '2026-12-15 15:16:55', '2026-12-15 15:16:55'),
(713, 10, 'b003', 7, 44, '95332193-f751-43c8-a68c-3e7c613927d3', 'SA0912N_151226_0003', NULL, 'synced', NULL, 44, 'SA0912N_151226_0003', '2026-12-15 15:17:14', '2026-12-15 15:17:14', '2026-12-15 15:17:14'),
(718, 2, 'b003', 7, NULL, 'b23cebab-f339-4f5d-926b-9ba818177be7', 'Baru — Batch Production Proses SA 09 ~ 12 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 45, 'SA0912N_151226_0004', '2026-12-15 15:27:24', '2026-12-15 15:20:40', '2026-12-15 15:27:29'),
(743, 2, 'b003', 7, 45, 'e55e39d7-bb1d-4e0d-aa77-e0af80073b3d', 'SA0912N_151226_0004 — Batch Production 09-12 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 45, 'SA0912N_151226_0004', '2026-12-15 15:27:43', '2026-12-15 15:27:41', '2026-12-15 15:27:52'),
(746, 10, 'b003', 7, 45, 'a1b5eb2a-977b-4169-87c0-850364a99def', 'SA0912N_151226_0004', NULL, 'synced', NULL, 45, 'SA0912N_151226_0004', '2026-12-15 15:28:14', '2026-12-15 15:28:14', '2026-12-15 15:28:14'),
(747, 2, 'b003', 7, 45, '337f8d37-d071-4b0e-b726-a270c565f57b', 'SA0912N_151226_0004', NULL, 'synced', NULL, 45, 'SA0912N_151226_0004', '2026-12-15 15:28:33', '2026-12-15 15:28:33', '2026-12-15 15:28:33'),
(748, 2, 'b003', 5, NULL, '7577d612-1260-4458-a780-f52964438835', 'Baru — Batch Production Proses SA 01 ~ 07 — Saccharin • 2026-12-15', NULL, 'synced', NULL, 47, 'SA0107N_151226_0004', '2026-12-15 16:10:16', '2026-12-15 15:51:16', '2026-12-15 16:10:29'),
(764, 2, 'b003', 5, 47, 'a09db095-62b5-4455-88f9-a83779c12fed', 'SA0107N_151226_0004 — Batch Production 01-07 — Saccharin • 2026-12-15', '{\"_sess\":\"77d2483dda7d9a59\",\"_base\":\"wdxjpz.d3\",\"date\":\"2026-12-15\",\"note\":\"\",\"start\":\"1\",\"proses\":[{\"id\":\"300\",\"proses\":1,\"no_otomatis\":\"P01-A-151226-01-002\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-15\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"\",\"jam_selesai\":\"\",\"keterangan\":\"\",\"total_qty_p1\":1180,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":false,\"bahan\":[{\"ref_type\":\"WH\",\"ref_id\":956,\"lot_code\":\"B11-A01-2001\\/1\\/Y\\/16\\/DUMMY2610\",\"ref_doc\":\"\",\"item_code\":\"B11-A01-2001\",\"item_name\":\"2 CARBOMETHOXY BS (CBS \\/ IS)\",\"avail\":18920,\"satuan\":\"KG\",\"uoms\":[{\"u\":\"KG\",\"f\":1},{\"u\":\"TON\",\"f\":1000}],\"id\":\"157\",\"kind\":\"N\",\"tangki\":\"A1\",\"pemakaian\":\"PRODUKSI\",\"qty\":1000,\"uom\":\"KG\",\"qty_uom\":1000,\"keterangan\":\"\",\"mk\":\"\"},{\"ref_type\":\"WH\",\"ref_id\":960,\"lot_code\":\"B11-A02-C001\\/1\\/Y\\/16\\/DUMMY2610\",\"ref_doc\":\"\",\"item_code\":\"B11-A02-C001\",\"item_name\":\"CAUSTIC SODA LIQUID (NAOH CAIR)\",\"avail\":6852.5,\"satuan\":\"KG\",\"uoms\":[{\"u\":\"LITER\",\"f\":0.6667},{\"u\":\"KG\",\"f\":1},{\"u\":\"TON\",\"f\":1000}],\"id\":\"158\",\"kind\":\"N\",\"tangki\":\"A1\",\"pemakaian\":\"PRODUKSI\",\"qty\":382.5,\"uom\":\"KG\",\"qty_uom\":382.5,\"keterangan\":\"\",\"mk\":\"\"},{\"ref_type\":\"WH\",\"ref_id\":4785,\"lot_code\":\"B11-A01-2001\\/1\\/Y\\/16\\/DUMMY2611\",\"ref_doc\":\"BAI-PRMPS03\",\"item_code\":\"B11-A01-2001\",\"item_name\":\"2 CARBOMETHOXY BS (CBS \\/ IS)\",\"avail\":0,\"satuan\":\"KG\",\"uoms\":[{\"u\":\"KG\",\"f\":1},{\"u\":\"TON\",\"f\":1000}],\"id\":null,\"kind\":\"N\",\"tangki\":\"\",\"pemakaian\":\"PRODUKSI\",\"qty\":\"\",\"uom\":\"KG\",\"qty_uom\":\"\",\"keterangan\":\"\",\"mk\":\"\"}],\"hasil\":[]},{\"id\":\"301\",\"proses\":2,\"no_otomatis\":\"P02-A-151226-01-002\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-15\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"\",\"jam_selesai\":\"\",\"keterangan\":\"\",\"total_qty_p1\":1180,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":false,\"bahan\":[{\"ref_type\":\"WH\",\"ref_id\":957,\"lot_code\":\"B11-A01-A001\\/1\\/Y\\/16\\/19092026\",\"ref_doc\":\"\",\"item_code\":\"B11-A01-A001\",\"item_name\":\"ACTIVE CARBON (AC)\",\"avail\":343,\"satuan\":\"KG\",\"uoms\":[{\"u\":\"KG\",\"f\":1},{\"u\":\"TON\",\"f\":1000}],\"id\":\"159\",\"kind\":\"N\",\"tangki\":\"\",\"pemakaian\":\"PRODUKSI\",\"qty\":9,\"uom\":\"KG\",\"qty_uom\":9,\"keterangan\":\"\",\"mk\":\"\"}],\"hasil\":[]},{\"id\":\"302\",\"proses\":3,\"no_otomatis\":\"P03-A-151226-01-002\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-15\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"\",\"jam_selesai\":\"\",\"keterangan\":\"\",\"total_qty_p1\":1180,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":false,\"bahan\":[],\"hasil\":[]},{\"id\":\"303\",\"proses\":4,\"no_otomatis\":\"P04-A-151226-01-002\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-15\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"\",\"jam_selesai\":\"\",\"keterangan\":\"\",\"total_qty_p1\":1180,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":false,\"bahan\":[],\"hasil\":[]},{\"id\":\"304\",\"proses\":5,\"no_otomatis\":\"P05-A-151226-01-002\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-15\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"\",\"jam_selesai\":\"\",\"keterangan\":\"\",\"total_qty_p1\":1180,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":false,\"bahan\":[],\"hasil\":[]},{\"id\":\"305\",\"proses\":6,\"no_otomatis\":\"P06-A-151226-01-002\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-15\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"\",\"jam_selesai\":\"\",\"keterangan\":\"\",\"total_qty_p1\":1180,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":false,\"bahan\":[],\"hasil\":[]},{\"id\":\"306\",\"proses\":7,\"no_otomatis\":\"P07-A-151226-01-002\",\"locked\":false,\"used_by_next\":0,\"date\":\"2026-12-15\",\"shift\":\"A\",\"cuisine\":\"1\",\"suhu\":\"0,00\",\"ph\":\"0,00\",\"baume\":\"0,00\",\"jam_mulai\":\"\",\"jam_selesai\":\"\",\"keterangan\":\"\",\"total_qty_p1\":1180,\"kejernihan\":\"\",\"kadar_air\":\"\",\"purity\":\"\",\"extra\":false,\"bahan\":[],\"hasil\":[{\"id\":82,\"hasil_jadi\":\"B91-A001\\/1\\/N\\/16\\/P07A-01-151226-002\",\"noid_code_hasil\":\"B91-A001\",\"qrcode\":\"\",\"used\":\"0.000000\",\"orig_date\":\"2026-12-15\",\"mk\":\"\",\"code\":\"\",\"date\":\"2026-12-15\",\"tangki\":\"\",\"pemakaian\":\"PRODUKSI\",\"qty\":1000,\"uom\":\"\",\"qty_uom\":\"\",\"keterangan\":\"\",\"bocor\":\"\",\"massa\":\"\",\"std_bawah\":\"\",\"std_atas\":\"\",\"operator\":\"\"},{\"id\":83,\"hasil_jadi\":\"B91-A002\\/1\\/N\\/16\\/P07A-01-151226-002\",\"noid_code_hasil\":\"B91-A002\",\"qrcode\":\"\",\"used\":\"0.000000\",\"orig_date\":\"2026-12-15\",\"mk\":\"\",\"code\":\"\",\"date\":\"2026-12-15\",\"tangki\":\"\",\"pemakaian\":\"PRODUKSI\",\"qty\":180,\"uom\":\"\",\"qty_uom\":\"\",\"keterangan\":\"\",\"bocor\":\"\",\"massa\":\"\",\"std_bawah\":\"\",\"std_atas\":\"\",\"operator\":\"\"}]}]}', 'draft', NULL, NULL, NULL, '2026-12-15 18:18:03', '2026-12-15 18:18:06', '2026-12-15 18:18:06');

-- --------------------------------------------------------

--
-- Table structure for table `upload_log`
--

CREATE TABLE `upload_log` (
  `id` int NOT NULL,
  `modul` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `filename` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total` int NOT NULL DEFAULT '0',
  `success` int NOT NULL DEFAULT '0',
  `failed` int NOT NULL DEFAULT '0',
  `note` text COLLATE utf8mb4_unicode_ci,
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departemen_akses` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'kode divisi lain yang boleh diakses, pisah koma',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('admin','user') COLLATE utf8mb4_unicode_ci DEFAULT 'user',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `email`, `email_verified_at`, `departemen`, `departemen_akses`, `password`, `role`, `is_active`, `last_login`, `created_at`) VALUES
(2, 'admin', 'admin', 'admin@dummy.test', '2026-11-15 22:46:48', NULL, NULL, '$2y$10$/mxkrChFmCwIqmb7yZ13XeHjpYB2K5nOjKRXklG.lmGXXUNqWZ7eG', 'admin', 1, '2026-12-15 18:16:19', '2026-10-22 01:08:48'),
(7, 'user', 'wiwik', 'adm.saccharin@miki-industries.com', NULL, 'b003', '', '$2y$10$GEGzNfhTz0THKPgUgh4LhOH3TAd2W7hnBhzo18k5AVCV314hL3Gpm', 'user', 1, NULL, '2026-11-24 13:22:39'),
(8, 'Operator Packing BAI', 'op_pack', 'op_pack@dummy.test', NULL, 'b001', '', '$2y$10$WhgMUOhJLkqsvgO5zLS.zOa0djKD91tcaPeg4vuRY2ArSQ3UOjpOO', 'user', 1, NULL, '2026-12-08 08:17:21'),
(9, 'Operator Cyclamate', 'op_cyc', 'op_cyc@dummy.test', NULL, 'b002', '', '$2y$10$u2weruVRqrCeFmaeYXm4LOvjRlFhLzL2NzRmmKKfDPqutQRDdr9ku', 'user', 1, NULL, '2026-12-08 08:17:21'),
(10, 'qc01', 'qc01', NULL, NULL, 'a001', 'b003', '$2y$10$mtCwDm89TZ73RsLlUlHrheXBTl/fVVbbLl5lQzPUvgVbxea8GFKGu', 'user', 1, '2026-12-15 14:36:27', '2026-12-14 18:09:59');

-- --------------------------------------------------------

--
-- Table structure for table `user_akses`
--

CREATE TABLE `user_akses` (
  `user_id` int NOT NULL,
  `menu` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'kosong = semua divisi',
  `v` tinyint(1) NOT NULL DEFAULT '0',
  `a` tinyint(1) NOT NULL DEFAULT '0',
  `e` tinyint(1) NOT NULL DEFAULT '0',
  `d` tinyint(1) NOT NULL DEFAULT '0',
  `c` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Close / buka dokumen',
  `x` tinyint(1) NOT NULL DEFAULT '0',
  `k` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'ubah / hapus bahan proses yang hasilnya sudah dipakai',
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_akses`
--

INSERT INTO `user_akses` (`user_id`, `menu`, `departemen`, `v`, `a`, `e`, `d`, `c`, `x`, `k`, `updated_by`, `updated_at`) VALUES
(10, 'cari', 'b003', 1, 0, 0, 0, 0, 0, 0, 'admin', '2026-12-14 18:13:23'),
(10, 'print_qr', 'b003', 1, 0, 0, 0, 0, 0, 0, 'admin', '2026-12-14 18:13:23'),
(10, 'rpt_inventory', 'b003', 0, 0, 0, 0, 0, 0, 0, 'admin', '2026-12-14 18:13:23'),
(10, 'rpt_pakai', 'b003', 0, 0, 0, 0, 0, 0, 0, 'admin', '2026-12-14 18:13:23'),
(10, 'rpt_relasi', 'b003', 0, 0, 0, 0, 0, 0, 0, 'admin', '2026-12-14 18:13:23'),
(10, 'rpt_stok', 'b003', 0, 0, 0, 0, 0, 0, 0, 'admin', '2026-12-14 18:13:23'),
(10, 'trx5', 'b003', 1, 0, 0, 0, 0, 0, 0, 'admin', '2026-12-14 18:13:23'),
(10, 'trx6', 'b003', 1, 0, 0, 0, 0, 0, 0, 'admin', '2026-12-14 18:13:23'),
(10, 'trx7', 'b003', 1, 0, 0, 0, 0, 0, 0, 'admin', '2026-12-14 18:13:23');

-- --------------------------------------------------------

--
-- Table structure for table `user_akses_proses`
--

CREATE TABLE `user_akses_proses` (
  `user_id` int NOT NULL,
  `departemen` varchar(20) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `stage` int NOT NULL,
  `proses` int NOT NULL,
  `v` tinyint(1) NOT NULL DEFAULT '0',
  `a` tinyint(1) NOT NULL DEFAULT '0',
  `e` tinyint(1) NOT NULL DEFAULT '0',
  `d` tinyint(1) NOT NULL DEFAULT '0',
  `updated_by` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='hak akses per proses dalam bagian';

--
-- Dumping data for table `user_akses_proses`
--

INSERT INTO `user_akses_proses` (`user_id`, `departemen`, `stage`, `proses`, `v`, `a`, `e`, `d`, `updated_by`, `updated_at`) VALUES
(10, 'b003', 7, 12, 1, 0, 1, 0, 'admin', '2026-12-14 11:13:23');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_pemakaian_lot`
-- (See below for the actual view)
--
CREATE TABLE `v_pemakaian_lot` (
`ref_type` varchar(8)
,`ref_id` int
,`qty_used` decimal(36,6)
,`jml_pakai` bigint
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_stok_lot`
-- (See below for the actual view)
--
CREATE TABLE `v_stok_lot` (
`lot_type` varchar(5)
,`lot_id` int
,`lot_code` varchar(255)
,`ref_doc` varchar(100)
,`doc_no` varchar(100)
,`stage` bigint
,`proses` bigint unsigned
,`item_code` varchar(60)
,`item_name` mediumtext
,`code_hasil` varchar(255)
,`tangki` varchar(50)
,`qty_in` decimal(44,6)
,`qty_used` decimal(59,6)
,`qty_sisa` decimal(59,6)
,`tanggal` datetime
,`departemen` varchar(20)
,`reproses` bigint
,`gudang` varchar(40)
,`satuan` varchar(30)
);

-- --------------------------------------------------------

--
-- Table structure for table `warehouse`
--

CREATE TABLE `warehouse` (
  `id` int NOT NULL,
  `kode` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'PT-KODE SAP, mis. BAI-PRMPS03',
  `pt` varchar(5) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'bai / imi / st',
  `kode_sap` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'kode gudang SAP (To Warehouse Item Transfer), mis. PRMPS03',
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cabang` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Pusat / Jakarta / Semarang / Surabaya (kosong = ikut Master Warehouse)',
  `status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `warehouse`
--

INSERT INTO `warehouse` (`id`, `kode`, `pt`, `kode_sap`, `nama`, `cabang`, `status`, `note`, `created_at`, `updated_at`) VALUES
(5, 'BAI-PRMPS01', 'bai', 'PRMPS01', 'RM Packing', 'Pusat', 'Active', '', '2026-11-24 09:21:16', '2026-12-08 08:19:26'),
(6, 'BAI-PRMPS02', 'bai', 'PRMPS02', 'RM Cyclamate', 'Pusat', 'Active', '', '2026-11-24 09:21:34', '2026-12-08 08:19:26'),
(7, 'BAI-PRMPS03', 'bai', 'PRMPS03', 'RM Saccharin', 'Pusat', 'Active', '', '2026-11-24 09:21:51', '2026-12-08 08:19:26'),
(8, 'BAI-PINPS01', 'bai', 'PINPS01', 'Inbound', 'Pusat', 'Active', '', '2026-11-26 10:01:13', '2026-12-08 08:19:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `app_menu`
--
ALTER TABLE `app_menu`
  ADD PRIMARY KEY (`kode`);

--
-- Indexes for table `app_setting`
--
ALTER TABLE `app_setting`
  ADD PRIMARY KEY (`k`);

--
-- Indexes for table `bom_detail`
--
ALTER TABLE `bom_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_item` (`bom_item_id`);

--
-- Indexes for table `bom_header`
--
ALTER TABLE `bom_header`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pt` (`pt`,`date_from`);

--
-- Indexes for table `bom_item`
--
ALTER TABLE `bom_item`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_bom` (`bom_id`);

--
-- Indexes for table `code_hasil`
--
ALTER TABLE `code_hasil`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_noid_code_hasil` (`noid_code_hasil`),
  ADD KEY `idx_divisi_group` (`departemen`,`group`);

--
-- Indexes for table `departemen`
--
ALTER TABLE `departemen`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_kode` (`kode`);

--
-- Indexes for table `fg_out`
--
ALTER TABLE `fg_out`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_fg_out` (`pt`,`source`,`doc_no`,`line_no`),
  ADD KEY `idx_item_batch` (`item_code`,`batch_no`),
  ADD KEY `idx_tgl` (`posting_date`);

--
-- Indexes for table `form_kolom`
--
ALTER TABLE `form_kolom`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_kolom` (`departemen`,`area`,`proses`,`kolom`);

--
-- Indexes for table `group_satuan`
--
ALTER TABLE `group_satuan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_pt_nama` (`pt`,`nama_group`),
  ADD KEY `idx_default` (`unit_default_id`),
  ADD KEY `fk_gs_terbesar` (`uom_terbesar_id`);

--
-- Indexes for table `group_satuan_detail`
--
ALTER TABLE `group_satuan_detail`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_group_unit` (`group_id`,`satuan_id`),
  ADD KEY `idx_satuan` (`satuan_id`);

--
-- Indexes for table `grposap_bai`
--
ALTER TABLE `grposap_bai`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_grpo_codeqr` (`noid_grpo`,`codeqr`),
  ADD KEY `idx_codeqr` (`codeqr`),
  ADD KEY `idx_item_code` (`item_code`),
  ADD KEY `idx_divisi` (`departemen`);

--
-- Indexes for table `item_category`
--
ALTER TABLE `item_category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_item_category` (`nama`);

--
-- Indexes for table `item_pilihan`
--
ALTER TABLE `item_pilihan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_pilihan` (`departemen`,`jenis`,`item_code`,`proses`);

--
-- Indexes for table `item_transfer`
--
ALTER TABLE `item_transfer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_line` (`pt`,`transfer_no`,`line_no`),
  ADD KEY `idx_grpo` (`grpo_no`,`item_code`,`batch_no`),
  ADD KEY `idx_wh` (`pt`,`to_wh`,`posting_date`),
  ADD KEY `ix_grpo_id` (`grpo_id`);

--
-- Indexes for table `list_proses`
--
ALTER TABLE `list_proses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_divisi_proses` (`departemen`,`proses_id`);

--
-- Indexes for table `login_token`
--
ALTER TABLE `login_token`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_token` (`token_hash`),
  ADD KEY `idx_user` (`user_id`,`purpose`,`created_at`),
  ADD KEY `idx_ip` (`ip`,`created_at`);

--
-- Indexes for table `lot_komposisi`
--
ALTER TABLE `lot_komposisi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_lk_key` (`lot_key`),
  ADD KEY `ix_lk_code` (`lot_code`);

--
-- Indexes for table `master_item`
--
ALTER TABLE `master_item`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_pt_itemno` (`item_no`,`code_pt`),
  ADD UNIQUE KEY `uk_pt_codebar2` (`code_bar2`,`code_pt`),
  ADD KEY `idx_code_bar1` (`code_bar1`),
  ADD KEY `idx_code_pt` (`code_pt`),
  ADD KEY `idx_nama_pt` (`nama_pt`),
  ADD KEY `idx_div_codebar1` (`departemen`,`code_bar1`),
  ADD KEY `idx_group_satuan` (`group_satuan_id`);

--
-- Indexes for table `operator_produksi`
--
ALTER TABLE `operator_produksi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_operator` (`nama`,`departemen`);

--
-- Indexes for table `p0_batch_groupheader`
--
ALTER TABLE `p0_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_two` (`noid_two`),
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p0_batch_header`
--
ALTER TABLE `p0_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_otomatis` (`no_otomatis`),
  ADD UNIQUE KEY `unique_no_otomatis` (`noid_two`,`no_otomatis`),
  ADD KEY `noid_two` (`noid_two`);

--
-- Indexes for table `p0_batch_output`
--
ALTER TABLE `p0_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_tds_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_two_tds_noid` (`noid_code_hasil`) USING BTREE,
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p0_batch_proses`
--
ALTER TABLE `p0_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_td_noid` (`noid_one`),
  ADD KEY `idx_two_td_bahan` (`bahan`),
  ADD KEY `idx_two_noid_bahan` (`noid_one`,`bahan`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p1_batch_groupheader`
--
ALTER TABLE `p1_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `NoID` (`noid_one`) USING BTREE,
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p1_batch_header`
--
ALTER TABLE `p1_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `No_Otomatis` (`no_otomatis`),
  ADD KEY `NoID` (`noid_one`),
  ADD KEY `idx_covering` (`noid_one`,`proses`,`total_qty_p2`),
  ADD KEY `idx_one_noauto` (`noid_one`,`no_otomatis`),
  ADD KEY `idx_noid_proses_id` (`noid_one`,`proses`,`id`),
  ADD KEY `idx_one_proses` (`noid_one`,`proses`);

--
-- Indexes for table `p1_batch_output`
--
ALTER TABLE `p1_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_noid_one` (`noid_one`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p1_batch_proses`
--
ALTER TABLE `p1_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `NoID` (`noid_one`),
  ADD KEY `No_Otomatis` (`no_otomatis`),
  ADD KEY `idx_doc_bahan` (`noid_grpo`,`bahan`),
  ADD KEY `idx_no_otomatis_docdetail` (`no_otomatis`,`noid_grpo`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`);

--
-- Indexes for table `p2_batch_groupheader`
--
ALTER TABLE `p2_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_two` (`noid_two`),
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p2_batch_header`
--
ALTER TABLE `p2_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_otomatis` (`no_otomatis`),
  ADD UNIQUE KEY `unique_no_otomatis` (`noid_two`,`no_otomatis`),
  ADD KEY `noid_two` (`noid_two`);

--
-- Indexes for table `p2_batch_output`
--
ALTER TABLE `p2_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_tds_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_two_tds_noid` (`noid_code_hasil`) USING BTREE,
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p2_batch_proses`
--
ALTER TABLE `p2_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_td_noid` (`noid_one`),
  ADD KEY `idx_two_td_bahan` (`bahan`),
  ADD KEY `idx_two_noid_bahan` (`noid_one`,`bahan`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p3_batch_groupheader`
--
ALTER TABLE `p3_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_three` (`noid_three`),
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p3_batch_header`
--
ALTER TABLE `p3_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_three` (`noid_three`,`no_otomatis`),
  ADD UNIQUE KEY `uk_no_otomatis` (`no_otomatis`),
  ADD KEY `idx_noid_three` (`noid_three`);

--
-- Indexes for table `p3_batch_output`
--
ALTER TABLE `p3_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `noid_three` (`noid_three`),
  ADD KEY `idx_three_tds_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_three_tds_noid` (`noid_code_hasil`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p3_batch_proses`
--
ALTER TABLE `p3_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_three_proses` (`noid_three`,`noid_two`,`bahan`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p4_batch_groupheader`
--
ALTER TABLE `p4_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_four` (`noid_four`),
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p4_batch_header`
--
ALTER TABLE `p4_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_four` (`noid_four`,`no_otomatis`),
  ADD UNIQUE KEY `uk_no_otomatis` (`no_otomatis`),
  ADD KEY `idx_noid_four` (`noid_four`);

--
-- Indexes for table `p4_batch_output`
--
ALTER TABLE `p4_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `noid_four` (`noid_four`),
  ADD KEY `idx_four_tds_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_four_tds_noid` (`noid_code_hasil`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p4_batch_proses`
--
ALTER TABLE `p4_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_four_proses` (`noid_four`,`noid_three`,`bahan`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p5_batch_groupheader`
--
ALTER TABLE `p5_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_two` (`noid_two`),
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p5_batch_header`
--
ALTER TABLE `p5_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_otomatis` (`no_otomatis`),
  ADD UNIQUE KEY `unique_no_otomatis` (`noid_two`,`no_otomatis`),
  ADD KEY `noid_two` (`noid_two`);

--
-- Indexes for table `p5_batch_output`
--
ALTER TABLE `p5_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_tds_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_two_tds_noid` (`noid_code_hasil`) USING BTREE,
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p5_batch_proses`
--
ALTER TABLE `p5_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_td_noid` (`noid_one`),
  ADD KEY `idx_two_td_bahan` (`bahan`),
  ADD KEY `idx_two_noid_bahan` (`noid_one`,`bahan`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p6_batch_groupheader`
--
ALTER TABLE `p6_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_two` (`noid_two`),
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p6_batch_header`
--
ALTER TABLE `p6_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_otomatis` (`no_otomatis`),
  ADD UNIQUE KEY `unique_no_otomatis` (`noid_two`,`no_otomatis`),
  ADD KEY `noid_two` (`noid_two`);

--
-- Indexes for table `p6_batch_output`
--
ALTER TABLE `p6_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_tds_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_two_tds_noid` (`noid_code_hasil`) USING BTREE,
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p6_batch_proses`
--
ALTER TABLE `p6_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_td_noid` (`noid_one`),
  ADD KEY `idx_two_td_bahan` (`bahan`),
  ADD KEY `idx_two_noid_bahan` (`noid_one`,`bahan`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p7_batch_groupheader`
--
ALTER TABLE `p7_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_four` (`noid_four`),
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p7_batch_header`
--
ALTER TABLE `p7_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_four` (`noid_four`,`no_otomatis`),
  ADD UNIQUE KEY `uk_no_otomatis` (`no_otomatis`),
  ADD KEY `idx_noid_four` (`noid_four`);

--
-- Indexes for table `p7_batch_output`
--
ALTER TABLE `p7_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `noid_four` (`noid_four`),
  ADD KEY `idx_four_tds_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_four_tds_noid` (`noid_code_hasil`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p7_batch_proses`
--
ALTER TABLE `p7_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_four_proses` (`noid_four`,`noid_three`,`bahan`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p8_batch_groupheader`
--
ALTER TABLE `p8_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_two` (`noid_two`),
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p8_batch_header`
--
ALTER TABLE `p8_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `no_otomatis` (`no_otomatis`),
  ADD UNIQUE KEY `unique_no_otomatis` (`noid_two`,`no_otomatis`),
  ADD KEY `noid_two` (`noid_two`);

--
-- Indexes for table `p8_batch_output`
--
ALTER TABLE `p8_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_tds_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_two_tds_noid` (`noid_code_hasil`) USING BTREE,
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p8_batch_proses`
--
ALTER TABLE `p8_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `noid_two` (`noid_two`),
  ADD KEY `idx_two_td_noid` (`noid_one`),
  ADD KEY `idx_two_td_bahan` (`bahan`),
  ADD KEY `idx_two_noid_bahan` (`noid_one`,`bahan`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p9_batch_groupheader`
--
ALTER TABLE `p9_batch_groupheader`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_four` (`noid_four`),
  ADD KEY `idx_divisi` (`departemen`,`date`);

--
-- Indexes for table `p9_batch_header`
--
ALTER TABLE `p9_batch_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `noid_four` (`noid_four`,`no_otomatis`),
  ADD UNIQUE KEY `uk_no_otomatis` (`no_otomatis`),
  ADD KEY `idx_noid_four` (`noid_four`);

--
-- Indexes for table `p9_batch_output`
--
ALTER TABLE `p9_batch_output`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_hasil_jadi` (`hasil_jadi`),
  ADD KEY `noid_four` (`noid_four`),
  ADD KEY `idx_four_tds_hasil_jadi` (`hasil_jadi`),
  ADD KEY `idx_four_tds_noid` (`noid_code_hasil`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `p9_batch_proses`
--
ALTER TABLE `p9_batch_proses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_four_proses` (`noid_four`,`noid_three`,`bahan`),
  ADD KEY `idx_ref` (`ref_type`,`ref_id`),
  ADD KEY `idx_no_otomatis` (`no_otomatis`);

--
-- Indexes for table `plan_detail`
--
ALTER TABLE `plan_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_plan` (`plan_id`),
  ADD KEY `idx_item` (`item_code`);

--
-- Indexes for table `plan_header`
--
ALTER TABLE `plan_header`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_plan_doc` (`doc_no`),
  ADD KEY `idx_plan_aktif` (`pt`,`date_from`,`date_to`);

--
-- Indexes for table `process_limit`
--
ALTER TABLE `process_limit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_divisi_group_folder` (`departemen`,`group`,`folder`);

--
-- Indexes for table `qrcode_fix_log`
--
ALTER TABLE `qrcode_fix_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_output` (`output_id`);

--
-- Indexes for table `satuan`
--
ALTER TABLE `satuan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_nama` (`nama_unit`);

--
-- Indexes for table `sop_aktivitas`
--
ALTER TABLE `sop_aktivitas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_jenis` (`id_jenis_kegiatan`,`urutan`);

--
-- Indexes for table `sop_bagian`
--
ALTER TABLE `sop_bagian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_dept` (`id_dept`);

--
-- Indexes for table `sop_departemen`
--
ALTER TABLE `sop_departemen`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_kode_dept` (`kode_departemen`),
  ADD KEY `idx_perusahaan` (`id_perusahaan`);

--
-- Indexes for table `sop_jenis_kegiatan`
--
ALTER TABLE `sop_jenis_kegiatan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_dept` (`id_dept`);

--
-- Indexes for table `sop_laporan`
--
ALTER TABLE `sop_laporan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_laporan_harian` (`id_user`,`id_jenis_kegiatan`,`shift`,`tgl_input`),
  ADD KEY `idx_tgl` (`tgl_input`),
  ADD KEY `idx_user_tgl` (`id_user`,`tgl_input`),
  ADD KEY `idx_status` (`status_approval`),
  ADD KEY `idx_approver` (`id_spv_approver`);

--
-- Indexes for table `sop_laporan_detail`
--
ALTER TABLE `sop_laporan_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_laporan` (`id_laporan_ik`),
  ADD KEY `idx_aktivitas` (`id_aktivitas`);

--
-- Indexes for table `sop_perusahaan`
--
ALTER TABLE `sop_perusahaan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_kode_pt` (`kode_pt`);

--
-- Indexes for table `sop_sub_bagian`
--
ALTER TABLE `sop_sub_bagian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_bagian` (`id_bagian`);

--
-- Indexes for table `sop_user`
--
ALTER TABLE `sop_user`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_nik` (`nik`),
  ADD KEY `idx_spv` (`id_spv`),
  ADD KEY `idx_dept` (`id_dept`);

--
-- Indexes for table `sop_user_dept`
--
ALTER TABLE `sop_user_dept`
  ADD PRIMARY KEY (`user_id`,`id_dept`),
  ADD KEY `idx_dept` (`id_dept`);

--
-- Indexes for table `stage_def`
--
ALTER TABLE `stage_def`
  ADD PRIMARY KEY (`no`);

--
-- Indexes for table `stok_adjust`
--
ALTER TABLE `stok_adjust`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_wh` (`warehouse`,`item_code`,`batch_no`),
  ADD KEY `idx_tgl` (`tanggal`),
  ADD KEY `idx_doc` (`doc_no`);

--
-- Indexes for table `stok_awal`
--
ALTER TABLE `stok_awal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_wh` (`warehouse`,`item_code`,`batch_no`),
  ADD KEY `idx_tgl` (`tanggal`),
  ADD KEY `idx_doc` (`doc_no`);

--
-- Indexes for table `stok_mutasi`
--
ALTER TABLE `stok_mutasi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_sm_item` (`item_code`,`pt`),
  ADD KEY `ix_sm_wh` (`warehouse`,`item_code`,`batch_no`),
  ADD KEY `ix_sm_tgl` (`tanggal`);

--
-- Indexes for table `stok_tabel`
--
ALTER TABLE `stok_tabel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_kode` (`kode`);

--
-- Indexes for table `stok_wh`
--
ALTER TABLE `stok_wh`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_wh_item_batch` (`warehouse`,`item_code`,`batch_no`),
  ADD KEY `idx_item_batch` (`pt`,`item_code`,`batch_no`);

--
-- Indexes for table `trx_draft`
--
ALTER TABLE `trx_draft`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_user_client` (`user_id`,`client_id`),
  ADD KEY `idx_user_status` (`user_id`,`status`),
  ADD KEY `idx_doc` (`departemen`,`stage`,`doc_id`);

--
-- Indexes for table `upload_log`
--
ALTER TABLE `upload_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_modul` (`modul`,`created_at`),
  ADD KEY `idx_divisi` (`departemen`,`created_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `uk_email` (`email`);

--
-- Indexes for table `user_akses`
--
ALTER TABLE `user_akses`
  ADD PRIMARY KEY (`user_id`,`menu`,`departemen`),
  ADD KEY `idx_menu` (`menu`);

--
-- Indexes for table `user_akses_proses`
--
ALTER TABLE `user_akses_proses`
  ADD PRIMARY KEY (`user_id`,`departemen`,`stage`,`proses`);

--
-- Indexes for table `warehouse`
--
ALTER TABLE `warehouse`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_kode` (`kode`),
  ADD UNIQUE KEY `uk_pt_sap` (`pt`,`kode_sap`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bom_detail`
--
ALTER TABLE `bom_detail`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=879;

--
-- AUTO_INCREMENT for table `bom_header`
--
ALTER TABLE `bom_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `bom_item`
--
ALTER TABLE `bom_item`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=153;

--
-- AUTO_INCREMENT for table `code_hasil`
--
ALTER TABLE `code_hasil`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `departemen`
--
ALTER TABLE `departemen`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `fg_out`
--
ALTER TABLE `fg_out`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2036;

--
-- AUTO_INCREMENT for table `form_kolom`
--
ALTER TABLE `form_kolom`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `group_satuan`
--
ALTER TABLE `group_satuan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

--
-- AUTO_INCREMENT for table `group_satuan_detail`
--
ALTER TABLE `group_satuan_detail`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=214;

--
-- AUTO_INCREMENT for table `grposap_bai`
--
ALTER TABLE `grposap_bai`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=569;

--
-- AUTO_INCREMENT for table `item_category`
--
ALTER TABLE `item_category`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=110;

--
-- AUTO_INCREMENT for table `item_pilihan`
--
ALTER TABLE `item_pilihan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `item_transfer`
--
ALTER TABLE `item_transfer`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3077;

--
-- AUTO_INCREMENT for table `list_proses`
--
ALTER TABLE `list_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `login_token`
--
ALTER TABLE `login_token`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lot_komposisi`
--
ALTER TABLE `lot_komposisi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25195;

--
-- AUTO_INCREMENT for table `master_item`
--
ALTER TABLE `master_item`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=325;

--
-- AUTO_INCREMENT for table `operator_produksi`
--
ALTER TABLE `operator_produksi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `p0_batch_groupheader`
--
ALTER TABLE `p0_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `p0_batch_header`
--
ALTER TABLE `p0_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `p0_batch_output`
--
ALTER TABLE `p0_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `p0_batch_proses`
--
ALTER TABLE `p0_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `p1_batch_groupheader`
--
ALTER TABLE `p1_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=669;

--
-- AUTO_INCREMENT for table `p1_batch_header`
--
ALTER TABLE `p1_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2216;

--
-- AUTO_INCREMENT for table `p1_batch_output`
--
ALTER TABLE `p1_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `p1_batch_proses`
--
ALTER TABLE `p1_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1669;

--
-- AUTO_INCREMENT for table `p2_batch_groupheader`
--
ALTER TABLE `p2_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=304;

--
-- AUTO_INCREMENT for table `p2_batch_header`
--
ALTER TABLE `p2_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=784;

--
-- AUTO_INCREMENT for table `p2_batch_output`
--
ALTER TABLE `p2_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=504;

--
-- AUTO_INCREMENT for table `p2_batch_proses`
--
ALTER TABLE `p2_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=610;

--
-- AUTO_INCREMENT for table `p3_batch_groupheader`
--
ALTER TABLE `p3_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=409;

--
-- AUTO_INCREMENT for table `p3_batch_header`
--
ALTER TABLE `p3_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=409;

--
-- AUTO_INCREMENT for table `p3_batch_output`
--
ALTER TABLE `p3_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=410;

--
-- AUTO_INCREMENT for table `p3_batch_proses`
--
ALTER TABLE `p3_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=379;

--
-- AUTO_INCREMENT for table `p4_batch_groupheader`
--
ALTER TABLE `p4_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=263;

--
-- AUTO_INCREMENT for table `p4_batch_header`
--
ALTER TABLE `p4_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=909;

--
-- AUTO_INCREMENT for table `p4_batch_output`
--
ALTER TABLE `p4_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=227;

--
-- AUTO_INCREMENT for table `p4_batch_proses`
--
ALTER TABLE `p4_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=233;

--
-- AUTO_INCREMENT for table `p5_batch_groupheader`
--
ALTER TABLE `p5_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `p5_batch_header`
--
ALTER TABLE `p5_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=307;

--
-- AUTO_INCREMENT for table `p5_batch_output`
--
ALTER TABLE `p5_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;

--
-- AUTO_INCREMENT for table `p5_batch_proses`
--
ALTER TABLE `p5_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=160;

--
-- AUTO_INCREMENT for table `p6_batch_groupheader`
--
ALTER TABLE `p6_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `p6_batch_header`
--
ALTER TABLE `p6_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `p6_batch_output`
--
ALTER TABLE `p6_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `p6_batch_proses`
--
ALTER TABLE `p6_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `p7_batch_groupheader`
--
ALTER TABLE `p7_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `p7_batch_header`
--
ALTER TABLE `p7_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=173;

--
-- AUTO_INCREMENT for table `p7_batch_output`
--
ALTER TABLE `p7_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `p7_batch_proses`
--
ALTER TABLE `p7_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `p8_batch_groupheader`
--
ALTER TABLE `p8_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `p8_batch_header`
--
ALTER TABLE `p8_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `p8_batch_output`
--
ALTER TABLE `p8_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `p8_batch_proses`
--
ALTER TABLE `p8_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `p9_batch_groupheader`
--
ALTER TABLE `p9_batch_groupheader`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `p9_batch_header`
--
ALTER TABLE `p9_batch_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `p9_batch_output`
--
ALTER TABLE `p9_batch_output`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `p9_batch_proses`
--
ALTER TABLE `p9_batch_proses`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `plan_detail`
--
ALTER TABLE `plan_detail`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

--
-- AUTO_INCREMENT for table `plan_header`
--
ALTER TABLE `plan_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `process_limit`
--
ALTER TABLE `process_limit`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `qrcode_fix_log`
--
ALTER TABLE `qrcode_fix_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `satuan`
--
ALTER TABLE `satuan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `sop_aktivitas`
--
ALTER TABLE `sop_aktivitas`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sop_bagian`
--
ALTER TABLE `sop_bagian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sop_departemen`
--
ALTER TABLE `sop_departemen`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sop_jenis_kegiatan`
--
ALTER TABLE `sop_jenis_kegiatan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sop_laporan`
--
ALTER TABLE `sop_laporan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sop_laporan_detail`
--
ALTER TABLE `sop_laporan_detail`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sop_perusahaan`
--
ALTER TABLE `sop_perusahaan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sop_sub_bagian`
--
ALTER TABLE `sop_sub_bagian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stok_adjust`
--
ALTER TABLE `stok_adjust`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT for table `stok_awal`
--
ALTER TABLE `stok_awal`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=236;

--
-- AUTO_INCREMENT for table `stok_mutasi`
--
ALTER TABLE `stok_mutasi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23402;

--
-- AUTO_INCREMENT for table `stok_tabel`
--
ALTER TABLE `stok_tabel`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stok_wh`
--
ALTER TABLE `stok_wh`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4786;

--
-- AUTO_INCREMENT for table `trx_draft`
--
ALTER TABLE `trx_draft`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=765;

--
-- AUTO_INCREMENT for table `upload_log`
--
ALTER TABLE `upload_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `warehouse`
--
ALTER TABLE `warehouse`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

-- --------------------------------------------------------

--
-- Structure for view `v_pemakaian_lot`
--
DROP TABLE IF EXISTS `v_pemakaian_lot`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_pemakaian_lot`  AS SELECT `x`.`ref_type` AS `ref_type`, `x`.`ref_id` AS `ref_id`, sum(`x`.`qty`) AS `qty_used`, count(0) AS `jml_pakai` FROM (select `p5_batch_proses`.`ref_type` AS `ref_type`,`p5_batch_proses`.`ref_id` AS `ref_id`,`p5_batch_proses`.`qty` AS `qty` from `p5_batch_proses` where (`p5_batch_proses`.`ref_id` is not null) union all select `p6_batch_proses`.`ref_type` AS `ref_type`,`p6_batch_proses`.`ref_id` AS `ref_id`,`p6_batch_proses`.`qty` AS `qty` from `p6_batch_proses` where (`p6_batch_proses`.`ref_id` is not null) union all select `p7_batch_proses`.`ref_type` AS `ref_type`,`p7_batch_proses`.`ref_id` AS `ref_id`,`p7_batch_proses`.`qty` AS `qty` from `p7_batch_proses` where (`p7_batch_proses`.`ref_id` is not null) union all select `p8_batch_proses`.`ref_type` AS `ref_type`,`p8_batch_proses`.`ref_id` AS `ref_id`,`p8_batch_proses`.`qty` AS `qty` from `p8_batch_proses` where (`p8_batch_proses`.`ref_id` is not null) union all select `p9_batch_proses`.`ref_type` AS `ref_type`,`p9_batch_proses`.`ref_id` AS `ref_id`,`p9_batch_proses`.`qty` AS `qty` from `p9_batch_proses` where (`p9_batch_proses`.`ref_id` is not null) union all select `p0_batch_proses`.`ref_type` AS `ref_type`,`p0_batch_proses`.`ref_id` AS `ref_id`,`p0_batch_proses`.`qty` AS `qty` from `p0_batch_proses` where (`p0_batch_proses`.`ref_id` is not null)) AS `x` GROUP BY `x`.`ref_type`, `x`.`ref_id` ;

-- --------------------------------------------------------

--
-- Structure for view `v_stok_lot`
--
DROP TABLE IF EXISTS `v_stok_lot`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_stok_lot`  AS SELECT 'GRPO' AS `lot_type`, `g`.`id` AS `lot_id`, `g`.`codeqr` AS `lot_code`, `g`.`noid_grpo` AS `ref_doc`, `g`.`noid_grpo` AS `doc_no`, 0 AS `stage`, NULL AS `proses`, `g`.`item_code` AS `item_code`, `g`.`item_description` AS `item_name`, '' AS `code_hasil`, `g`.`warehouse` AS `tangki`, (coalesce(`g`.`grpo_qty`,0) + coalesce(`g`.`adjustment`,0)) AS `qty_in`, (coalesce(`u`.`qty_used`,0) + coalesce(`t`.`q`,0)) AS `qty_used`, (((coalesce(`g`.`grpo_qty`,0) + coalesce(`g`.`adjustment`,0)) - coalesce(`u`.`qty_used`,0)) - coalesce(`t`.`q`,0)) AS `qty_sisa`, `g`.`posting_date` AS `tanggal`, `g`.`departemen` AS `departemen`, 0 AS `reproses`, NULL AS `gudang`, `g`.`satuan` AS `satuan` FROM ((`grposap_bai` `g` left join `v_pemakaian_lot` `u` on(((`u`.`ref_type` = 'GRPO') and (`u`.`ref_id` = `g`.`id`)))) left join (select `item_transfer`.`pt` AS `pt`,`item_transfer`.`grpo_no` AS `grpo_no`,`item_transfer`.`item_code` AS `item_code`,`item_transfer`.`batch_no` AS `batch_no`,sum(`item_transfer`.`qty`) AS `q` from `item_transfer` group by `item_transfer`.`pt`,`item_transfer`.`grpo_no`,`item_transfer`.`item_code`,`item_transfer`.`batch_no`) `t` on(((`t`.`grpo_no` = `g`.`no_grpo`) and (`t`.`item_code` = `g`.`item_code`) and (`t`.`batch_no` = `g`.`batch_number`) and (`t`.`pt` = coalesce(`g`.`pt`,'bai'))))) WHERE (upper(coalesce(`g`.`source`,'GRPO')) <> 'IT')union all select 'TRF' AS `TRF`,`it`.`id` AS `id`,coalesce(`gq`.`codeqr`,concat(`it`.`item_code`,'/',coalesce(`it`.`batch_no`,''))) AS `Name_exp_22`,`it`.`transfer_no` AS `transfer_no`,concat(`it`.`transfer_no`,'-',`it`.`line_no`) AS `CONCAT(it.transfer_no, '-', it.line_no)`,0 AS `0`,NULL AS `NULL`,`it`.`item_code` AS `item_code`,`it`.`item_description` AS `item_description`,'' AS `Name_exp_29`,`it`.`to_wh` AS `to_wh`,coalesce(`it`.`qty`,0) AS `COALESCE(it.qty,0)`,coalesce(`u`.`qty_used`,0) AS `COALESCE(u.qty_used,0)`,(coalesce(`it`.`qty`,0) - coalesce(`u`.`qty_used`,0)) AS `COALESCE(it.qty,0) - COALESCE(u.qty_used,0)`,`it`.`posting_date` AS `posting_date`,NULL AS `NULL`,0 AS `0`,concat(upper(`it`.`pt`),'-',`it`.`to_wh`) AS `CONCAT(UPPER(it.pt), '-', it.to_wh)`,`it`.`satuan` AS `satuan` from ((`item_transfer` `it` left join (select coalesce(`grposap_bai`.`pt`,'bai') AS `pt`,`grposap_bai`.`no_grpo` AS `no_grpo`,`grposap_bai`.`item_code` AS `item_code`,`grposap_bai`.`batch_number` AS `batch_number`,min(`grposap_bai`.`codeqr`) AS `codeqr` from `grposap_bai` group by coalesce(`grposap_bai`.`pt`,'bai'),`grposap_bai`.`no_grpo`,`grposap_bai`.`item_code`,`grposap_bai`.`batch_number`) `gq` on(((`gq`.`no_grpo` = `it`.`grpo_no`) and (`gq`.`item_code` = `it`.`item_code`) and (`gq`.`batch_number` = `it`.`batch_no`) and (`gq`.`pt` = `it`.`pt`)))) left join `v_pemakaian_lot` `u` on(((`u`.`ref_type` = 'TRF') and (`u`.`ref_id` = `it`.`id`)))) union all select 'WH' AS `WH`,`w`.`id` AS `id`,coalesce(`w`.`codeqr`,concat(`w`.`item_code`,'/',`w`.`batch_no`)) AS `COALESCE(w.codeqr, CONCAT(w.item_code, '/', w.batch_no))`,`w`.`warehouse` AS `warehouse`,`w`.`warehouse` AS `warehouse`,0 AS `0`,NULL AS `NULL`,`w`.`item_code` AS `item_code`,`w`.`item_description` AS `item_description`,'' AS `Name_exp_48`,`w`.`wh_sap` AS `wh_sap`,((coalesce(`a`.`q`,0) + coalesce(`t`.`q`,0)) + coalesce(`j`.`q`,0)) AS `COALESCE(a.q,0) + COALESCE(t.q,0) + COALESCE(j.q,0)`,(coalesce(`u`.`qty_used`,0) + coalesce(`tu`.`q`,0)) AS `COALESCE(u.qty_used,0) + COALESCE(tu.q,0)`,((((coalesce(`a`.`q`,0) + coalesce(`t`.`q`,0)) + coalesce(`j`.`q`,0)) - coalesce(`u`.`qty_used`,0)) - coalesce(`tu`.`q`,0)) AS `Name_exp_52`,coalesce(`t`.`d`,`a`.`d`,`j`.`d`,`w`.`updated_at`) AS `COALESCE(t.d, a.d, j.d, w.updated_at)`,NULL AS `NULL`,0 AS `0`,`w`.`warehouse` AS `warehouse`,`w`.`satuan` AS `satuan` from (((((`stok_wh` `w` left join (select concat(upper(`item_transfer`.`pt`),'-',`item_transfer`.`to_wh`) AS `wh`,`item_transfer`.`item_code` AS `item_code`,coalesce(`item_transfer`.`batch_no`,'') AS `batch_no`,sum(`item_transfer`.`qty`) AS `q`,min(`item_transfer`.`posting_date`) AS `d` from `item_transfer` group by concat(upper(`item_transfer`.`pt`),'-',`item_transfer`.`to_wh`),`item_transfer`.`item_code`,coalesce(`item_transfer`.`batch_no`,'')) `t` on(((`t`.`wh` = `w`.`warehouse`) and (`t`.`item_code` = `w`.`item_code`) and (`t`.`batch_no` = `w`.`batch_no`)))) left join (select `stok_awal`.`warehouse` AS `warehouse`,`stok_awal`.`item_code` AS `item_code`,`stok_awal`.`batch_no` AS `batch_no`,sum(`stok_awal`.`qty`) AS `q`,min(`stok_awal`.`tanggal`) AS `d` from `stok_awal` group by `stok_awal`.`warehouse`,`stok_awal`.`item_code`,`stok_awal`.`batch_no`) `a` on(((`a`.`warehouse` = `w`.`warehouse`) and (`a`.`item_code` = `w`.`item_code`) and (`a`.`batch_no` = `w`.`batch_no`)))) left join (select `stok_adjust`.`warehouse` AS `warehouse`,`stok_adjust`.`item_code` AS `item_code`,`stok_adjust`.`batch_no` AS `batch_no`,sum(if((`stok_adjust`.`jenis` = '-'),-(`stok_adjust`.`qty`),`stok_adjust`.`qty`)) AS `q`,min(if((`stok_adjust`.`jenis` = '-'),NULL,`stok_adjust`.`tanggal`)) AS `d` from `stok_adjust` group by `stok_adjust`.`warehouse`,`stok_adjust`.`item_code`,`stok_adjust`.`batch_no`) `j` on(((`j`.`warehouse` = `w`.`warehouse`) and (`j`.`item_code` = `w`.`item_code`) and (`j`.`batch_no` = `w`.`batch_no`)))) left join (select concat(upper(`it`.`pt`),'-',`it`.`to_wh`) AS `wh`,`it`.`item_code` AS `item_code`,coalesce(`it`.`batch_no`,'') AS `batch_no`,sum(`u2`.`qty_used`) AS `q` from (`item_transfer` `it` join `v_pemakaian_lot` `u2` on(((`u2`.`ref_type` = 'TRF') and (`u2`.`ref_id` = `it`.`id`)))) group by concat(upper(`it`.`pt`),'-',`it`.`to_wh`),`it`.`item_code`,coalesce(`it`.`batch_no`,'')) `tu` on(((`tu`.`wh` = `w`.`warehouse`) and (`tu`.`item_code` = `w`.`item_code`) and (`tu`.`batch_no` = `w`.`batch_no`)))) left join `v_pemakaian_lot` `u` on(((`u`.`ref_type` = 'WH') and (`u`.`ref_id` = `w`.`id`)))) where (`w`.`out_id` is null) union all select 'OUT5' AS `OUT5`,`o`.`id` AS `id`,`o`.`hasil_jadi` AS `hasil_jadi`,`o`.`no_otomatis` AS `no_otomatis`,`o`.`noid_two` AS `noid_two`,5 AS `5`,cast(substr(`o`.`no_otomatis`,2,2) as unsigned) AS `CAST(SUBSTRING(o.no_otomatis,2,2) AS UNSIGNED)`,`o`.`noid_code_hasil` AS `noid_code_hasil`,coalesce(`kk`.`keterangan`,`kk`.`description`,`mw`.`d`,`mwp`.`d`,'') AS `COALESCE(kk.keterangan, kk.description, mw.d, mwp.d, '')`,coalesce(`kk`.`description`,`mw`.`d`,`mwp`.`d`,'') AS `COALESCE(kk.description, mw.d, mwp.d, '')`,`o`.`tangki` AS `tangki`,coalesce(`o`.`qty`,0) AS `COALESCE(o.qty,0)`,(coalesce(`u`.`qty_used`,0) + coalesce(`aj`.`q`,0)) AS `COALESCE(u.qty_used,0) + COALESCE(aj.q,0)`,((coalesce(`o`.`qty`,0) - coalesce(`u`.`qty_used`,0)) - coalesce(`aj`.`q`,0)) AS `COALESCE(o.qty,0) - COALESCE(u.qty_used,0) - COALESCE(aj.q,0)`,`o`.`date` AS `date`,`gg`.`departemen` AS `departemen`,coalesce(`kk`.`reproses`,`mw`.`r`,`mwp`.`r`,0) AS `COALESCE(kk.reproses, mw.r, mwp.r, 0)`,NULL AS `NULL`,NULL AS `NULL` from ((((((((`p5_batch_output` `o` join `p5_batch_groupheader` `gg` on((`gg`.`noid_two` = `o`.`noid_two`))) left join `code_hasil` `kk` on((`kk`.`noid_code_hasil` = `o`.`noid_code_hasil`))) left join (select `master_item`.`departemen` AS `departemen`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `d`,max(`master_item`.`reproses`) AS `r` from `master_item` where (upper(`master_item`.`category`) like 'WIP%') group by `master_item`.`departemen`,`master_item`.`code_bar1`) `mw` on(((`mw`.`code_bar1` = `o`.`noid_code_hasil`) and (`mw`.`departemen` = `gg`.`departemen`)))) left join `departemen` `dvw` on((`dvw`.`kode` = `gg`.`departemen`))) left join (select `master_item`.`code_pt` AS `code_pt`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `d`,max(`master_item`.`reproses`) AS `r` from `master_item` where (upper(`master_item`.`category`) like 'WIP%') group by `master_item`.`code_pt`,`master_item`.`code_bar1`) `mwp` on(((`mwp`.`code_bar1` = `o`.`noid_code_hasil`) and (`mwp`.`code_pt` = (case lower(`dvw`.`pt`) when 'imi' then 2 when 'st' then 3 else 1 end))))) left join `v_pemakaian_lot` `u` on(((`u`.`ref_type` = 'OUT5') and (`u`.`ref_id` = `o`.`id`)))) left join `stok_wh` `smw` on(((`smw`.`out_type` = 'OUT5') and (`smw`.`out_id` = `o`.`id`)))) left join (select `stok_adjust`.`warehouse` AS `warehouse`,`stok_adjust`.`item_code` AS `item_code`,`stok_adjust`.`batch_no` AS `batch_no`,sum(if((`stok_adjust`.`jenis` = '-'),`stok_adjust`.`qty`,-(`stok_adjust`.`qty`))) AS `q` from `stok_adjust` group by `stok_adjust`.`warehouse`,`stok_adjust`.`item_code`,`stok_adjust`.`batch_no`) `aj` on((((`mw`.`code_bar1` is not null) or (`mwp`.`code_bar1` is not null)) and (`aj`.`warehouse` = `smw`.`warehouse`) and (`aj`.`item_code` = `o`.`noid_code_hasil`) and (`aj`.`batch_no` = substring_index(`o`.`hasil_jadi`,'/',-(1)))))) union all select 'OUT6' AS `OUT6`,`o`.`id` AS `id`,`o`.`hasil_jadi` AS `hasil_jadi`,`o`.`no_otomatis` AS `no_otomatis`,`o`.`noid_two` AS `noid_two`,6 AS `6`,cast(substr(`o`.`no_otomatis`,2,2) as unsigned) AS `CAST(SUBSTRING(o.no_otomatis,2,2) AS UNSIGNED)`,`o`.`noid_code_hasil` AS `noid_code_hasil`,coalesce(`kk`.`keterangan`,`kk`.`description`,`mw`.`d`,`mwp`.`d`,'') AS `COALESCE(kk.keterangan, kk.description, mw.d, mwp.d, '')`,coalesce(`kk`.`description`,`mw`.`d`,`mwp`.`d`,'') AS `COALESCE(kk.description, mw.d, mwp.d, '')`,`o`.`tangki` AS `tangki`,coalesce(`o`.`qty`,0) AS `COALESCE(o.qty,0)`,(coalesce(`u`.`qty_used`,0) + coalesce(`aj`.`q`,0)) AS `COALESCE(u.qty_used,0) + COALESCE(aj.q,0)`,((coalesce(`o`.`qty`,0) - coalesce(`u`.`qty_used`,0)) - coalesce(`aj`.`q`,0)) AS `COALESCE(o.qty,0) - COALESCE(u.qty_used,0) - COALESCE(aj.q,0)`,`o`.`date` AS `date`,`gg`.`departemen` AS `departemen`,coalesce(`kk`.`reproses`,`mw`.`r`,`mwp`.`r`,0) AS `COALESCE(kk.reproses, mw.r, mwp.r, 0)`,NULL AS `NULL`,NULL AS `NULL` from ((((((((`p6_batch_output` `o` join `p6_batch_groupheader` `gg` on((`gg`.`noid_two` = `o`.`noid_two`))) left join `code_hasil` `kk` on((`kk`.`noid_code_hasil` = `o`.`noid_code_hasil`))) left join (select `master_item`.`departemen` AS `departemen`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `d`,max(`master_item`.`reproses`) AS `r` from `master_item` where (upper(`master_item`.`category`) like 'WIP%') group by `master_item`.`departemen`,`master_item`.`code_bar1`) `mw` on(((`mw`.`code_bar1` = `o`.`noid_code_hasil`) and (`mw`.`departemen` = `gg`.`departemen`)))) left join `departemen` `dvw` on((`dvw`.`kode` = `gg`.`departemen`))) left join (select `master_item`.`code_pt` AS `code_pt`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `d`,max(`master_item`.`reproses`) AS `r` from `master_item` where (upper(`master_item`.`category`) like 'WIP%') group by `master_item`.`code_pt`,`master_item`.`code_bar1`) `mwp` on(((`mwp`.`code_bar1` = `o`.`noid_code_hasil`) and (`mwp`.`code_pt` = (case lower(`dvw`.`pt`) when 'imi' then 2 when 'st' then 3 else 1 end))))) left join `v_pemakaian_lot` `u` on(((`u`.`ref_type` = 'OUT6') and (`u`.`ref_id` = `o`.`id`)))) left join `stok_wh` `smw` on(((`smw`.`out_type` = 'OUT6') and (`smw`.`out_id` = `o`.`id`)))) left join (select `stok_adjust`.`warehouse` AS `warehouse`,`stok_adjust`.`item_code` AS `item_code`,`stok_adjust`.`batch_no` AS `batch_no`,sum(if((`stok_adjust`.`jenis` = '-'),`stok_adjust`.`qty`,-(`stok_adjust`.`qty`))) AS `q` from `stok_adjust` group by `stok_adjust`.`warehouse`,`stok_adjust`.`item_code`,`stok_adjust`.`batch_no`) `aj` on((((`mw`.`code_bar1` is not null) or (`mwp`.`code_bar1` is not null)) and (`aj`.`warehouse` = `smw`.`warehouse`) and (`aj`.`item_code` = `o`.`noid_code_hasil`) and (`aj`.`batch_no` = substring_index(`o`.`hasil_jadi`,'/',-(1)))))) union all select 'OUT7' AS `OUT7`,`o`.`id` AS `id`,`o`.`hasil_jadi` AS `hasil_jadi`,`o`.`no_otomatis` AS `no_otomatis`,`o`.`noid_four` AS `noid_four`,7 AS `7`,cast(substr(`o`.`no_otomatis`,2,2) as unsigned) AS `CAST(SUBSTRING(o.no_otomatis,2,2) AS UNSIGNED)`,`o`.`noid_code_hasil` AS `noid_code_hasil`,coalesce(`mi`.`item_description`,`mp`.`item_description`,'') AS `COALESCE(mi.item_description, mp.item_description, '')`,coalesce(`o`.`qrcode`,'') AS `COALESCE(o.qrcode,'')`,`o`.`tangki` AS `tangki`,coalesce(`o`.`qty`,0) AS `COALESCE(o.qty,0)`,(coalesce(`u`.`qty_used`,0) + coalesce(`aj`.`q`,0)) AS `COALESCE(u.qty_used,0) + COALESCE(aj.q,0)`,((coalesce(`o`.`qty`,0) - coalesce(`u`.`qty_used`,0)) - coalesce(`aj`.`q`,0)) AS `COALESCE(o.qty,0) - COALESCE(u.qty_used,0) - COALESCE(aj.q,0)`,`o`.`date` AS `date`,`gg`.`departemen` AS `departemen`,0 AS `0`,NULL AS `NULL`,NULL AS `NULL` from (((((((`p7_batch_output` `o` join `p7_batch_groupheader` `gg` on((`gg`.`noid_four` = `o`.`noid_four`))) left join (select `master_item`.`departemen` AS `departemen`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `item_description` from `master_item` group by `master_item`.`departemen`,`master_item`.`code_bar1`) `mi` on(((`mi`.`code_bar1` = `o`.`noid_code_hasil`) and (`mi`.`departemen` = `gg`.`departemen`)))) left join `departemen` `dvm` on((`dvm`.`kode` = `gg`.`departemen`))) left join (select `master_item`.`code_pt` AS `code_pt`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `item_description` from `master_item` group by `master_item`.`code_pt`,`master_item`.`code_bar1`) `mp` on(((`mp`.`code_bar1` = `o`.`noid_code_hasil`) and (`mp`.`code_pt` = (case lower(`dvm`.`pt`) when 'imi' then 2 when 'st' then 3 else 1 end))))) left join `v_pemakaian_lot` `u` on(((`u`.`ref_type` = 'OUT7') and (`u`.`ref_id` = `o`.`id`)))) left join `stok_wh` `smw` on(((`smw`.`out_type` = 'OUT7') and (`smw`.`out_id` = `o`.`id`)))) left join (select `stok_adjust`.`warehouse` AS `warehouse`,`stok_adjust`.`item_code` AS `item_code`,`stok_adjust`.`batch_no` AS `batch_no`,sum(if((`stok_adjust`.`jenis` = '-'),`stok_adjust`.`qty`,-(`stok_adjust`.`qty`))) AS `q` from `stok_adjust` group by `stok_adjust`.`warehouse`,`stok_adjust`.`item_code`,`stok_adjust`.`batch_no`) `aj` on(((`aj`.`warehouse` = `smw`.`warehouse`) and (`aj`.`item_code` = `o`.`noid_code_hasil`) and (`aj`.`batch_no` = substring_index(`o`.`hasil_jadi`,'/',-(1)))))) union all select 'OUT8' AS `OUT8`,`o`.`id` AS `id`,`o`.`hasil_jadi` AS `hasil_jadi`,`o`.`no_otomatis` AS `no_otomatis`,`o`.`noid_two` AS `noid_two`,8 AS `8`,cast(substr(`o`.`no_otomatis`,2,2) as unsigned) AS `CAST(SUBSTRING(o.no_otomatis,2,2) AS UNSIGNED)`,`o`.`noid_code_hasil` AS `noid_code_hasil`,coalesce(`kk`.`keterangan`,`kk`.`description`,`mw`.`d`,`mwp`.`d`,'') AS `COALESCE(kk.keterangan, kk.description, mw.d, mwp.d, '')`,coalesce(`kk`.`description`,`mw`.`d`,`mwp`.`d`,'') AS `COALESCE(kk.description, mw.d, mwp.d, '')`,`o`.`tangki` AS `tangki`,coalesce(`o`.`qty`,0) AS `COALESCE(o.qty,0)`,(coalesce(`u`.`qty_used`,0) + coalesce(`aj`.`q`,0)) AS `COALESCE(u.qty_used,0) + COALESCE(aj.q,0)`,((coalesce(`o`.`qty`,0) - coalesce(`u`.`qty_used`,0)) - coalesce(`aj`.`q`,0)) AS `COALESCE(o.qty,0) - COALESCE(u.qty_used,0) - COALESCE(aj.q,0)`,`o`.`date` AS `date`,`gg`.`departemen` AS `departemen`,coalesce(`kk`.`reproses`,`mw`.`r`,`mwp`.`r`,0) AS `COALESCE(kk.reproses, mw.r, mwp.r, 0)`,NULL AS `NULL`,NULL AS `NULL` from ((((((((`p8_batch_output` `o` join `p8_batch_groupheader` `gg` on((`gg`.`noid_two` = `o`.`noid_two`))) left join `code_hasil` `kk` on((`kk`.`noid_code_hasil` = `o`.`noid_code_hasil`))) left join (select `master_item`.`departemen` AS `departemen`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `d`,max(`master_item`.`reproses`) AS `r` from `master_item` where (upper(`master_item`.`category`) like 'WIP%') group by `master_item`.`departemen`,`master_item`.`code_bar1`) `mw` on(((`mw`.`code_bar1` = `o`.`noid_code_hasil`) and (`mw`.`departemen` = `gg`.`departemen`)))) left join `departemen` `dvw` on((`dvw`.`kode` = `gg`.`departemen`))) left join (select `master_item`.`code_pt` AS `code_pt`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `d`,max(`master_item`.`reproses`) AS `r` from `master_item` where (upper(`master_item`.`category`) like 'WIP%') group by `master_item`.`code_pt`,`master_item`.`code_bar1`) `mwp` on(((`mwp`.`code_bar1` = `o`.`noid_code_hasil`) and (`mwp`.`code_pt` = (case lower(`dvw`.`pt`) when 'imi' then 2 when 'st' then 3 else 1 end))))) left join `v_pemakaian_lot` `u` on(((`u`.`ref_type` = 'OUT8') and (`u`.`ref_id` = `o`.`id`)))) left join `stok_wh` `smw` on(((`smw`.`out_type` = 'OUT8') and (`smw`.`out_id` = `o`.`id`)))) left join (select `stok_adjust`.`warehouse` AS `warehouse`,`stok_adjust`.`item_code` AS `item_code`,`stok_adjust`.`batch_no` AS `batch_no`,sum(if((`stok_adjust`.`jenis` = '-'),`stok_adjust`.`qty`,-(`stok_adjust`.`qty`))) AS `q` from `stok_adjust` group by `stok_adjust`.`warehouse`,`stok_adjust`.`item_code`,`stok_adjust`.`batch_no`) `aj` on((((`mw`.`code_bar1` is not null) or (`mwp`.`code_bar1` is not null)) and (`aj`.`warehouse` = `smw`.`warehouse`) and (`aj`.`item_code` = `o`.`noid_code_hasil`) and (`aj`.`batch_no` = substring_index(`o`.`hasil_jadi`,'/',-(1)))))) union all select 'OUT9' AS `OUT9`,`o`.`id` AS `id`,`o`.`hasil_jadi` AS `hasil_jadi`,`o`.`no_otomatis` AS `no_otomatis`,`o`.`noid_four` AS `noid_four`,9 AS `9`,cast(substr(`o`.`no_otomatis`,2,2) as unsigned) AS `CAST(SUBSTRING(o.no_otomatis,2,2) AS UNSIGNED)`,`o`.`noid_code_hasil` AS `noid_code_hasil`,coalesce(`mi`.`item_description`,`mp`.`item_description`,'') AS `COALESCE(mi.item_description, mp.item_description, '')`,coalesce(`o`.`qrcode`,'') AS `COALESCE(o.qrcode,'')`,`o`.`tangki` AS `tangki`,coalesce(`o`.`qty`,0) AS `COALESCE(o.qty,0)`,(coalesce(`u`.`qty_used`,0) + coalesce(`aj`.`q`,0)) AS `COALESCE(u.qty_used,0) + COALESCE(aj.q,0)`,((coalesce(`o`.`qty`,0) - coalesce(`u`.`qty_used`,0)) - coalesce(`aj`.`q`,0)) AS `COALESCE(o.qty,0) - COALESCE(u.qty_used,0) - COALESCE(aj.q,0)`,`o`.`date` AS `date`,`gg`.`departemen` AS `departemen`,0 AS `0`,NULL AS `NULL`,NULL AS `NULL` from (((((((`p9_batch_output` `o` join `p9_batch_groupheader` `gg` on((`gg`.`noid_four` = `o`.`noid_four`))) left join (select `master_item`.`departemen` AS `departemen`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `item_description` from `master_item` group by `master_item`.`departemen`,`master_item`.`code_bar1`) `mi` on(((`mi`.`code_bar1` = `o`.`noid_code_hasil`) and (`mi`.`departemen` = `gg`.`departemen`)))) left join `departemen` `dvm` on((`dvm`.`kode` = `gg`.`departemen`))) left join (select `master_item`.`code_pt` AS `code_pt`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `item_description` from `master_item` group by `master_item`.`code_pt`,`master_item`.`code_bar1`) `mp` on(((`mp`.`code_bar1` = `o`.`noid_code_hasil`) and (`mp`.`code_pt` = (case lower(`dvm`.`pt`) when 'imi' then 2 when 'st' then 3 else 1 end))))) left join `v_pemakaian_lot` `u` on(((`u`.`ref_type` = 'OUT9') and (`u`.`ref_id` = `o`.`id`)))) left join `stok_wh` `smw` on(((`smw`.`out_type` = 'OUT9') and (`smw`.`out_id` = `o`.`id`)))) left join (select `stok_adjust`.`warehouse` AS `warehouse`,`stok_adjust`.`item_code` AS `item_code`,`stok_adjust`.`batch_no` AS `batch_no`,sum(if((`stok_adjust`.`jenis` = '-'),`stok_adjust`.`qty`,-(`stok_adjust`.`qty`))) AS `q` from `stok_adjust` group by `stok_adjust`.`warehouse`,`stok_adjust`.`item_code`,`stok_adjust`.`batch_no`) `aj` on(((`aj`.`warehouse` = `smw`.`warehouse`) and (`aj`.`item_code` = `o`.`noid_code_hasil`) and (`aj`.`batch_no` = substring_index(`o`.`hasil_jadi`,'/',-(1)))))) union all select 'OUT10' AS `OUT10`,`o`.`id` AS `id`,`o`.`hasil_jadi` AS `hasil_jadi`,`o`.`no_otomatis` AS `no_otomatis`,`o`.`noid_two` AS `noid_two`,10 AS `10`,cast(substr(`o`.`no_otomatis`,2,2) as unsigned) AS `CAST(SUBSTRING(o.no_otomatis,2,2) AS UNSIGNED)`,`o`.`noid_code_hasil` AS `noid_code_hasil`,coalesce(`kk`.`keterangan`,`kk`.`description`,`mw`.`d`,`mwp`.`d`,'') AS `COALESCE(kk.keterangan, kk.description, mw.d, mwp.d, '')`,coalesce(`kk`.`description`,`mw`.`d`,`mwp`.`d`,'') AS `COALESCE(kk.description, mw.d, mwp.d, '')`,`o`.`tangki` AS `tangki`,coalesce(`o`.`qty`,0) AS `COALESCE(o.qty,0)`,(coalesce(`u`.`qty_used`,0) + coalesce(`aj`.`q`,0)) AS `COALESCE(u.qty_used,0) + COALESCE(aj.q,0)`,((coalesce(`o`.`qty`,0) - coalesce(`u`.`qty_used`,0)) - coalesce(`aj`.`q`,0)) AS `COALESCE(o.qty,0) - COALESCE(u.qty_used,0) - COALESCE(aj.q,0)`,`o`.`date` AS `date`,`gg`.`departemen` AS `departemen`,coalesce(`kk`.`reproses`,`mw`.`r`,`mwp`.`r`,0) AS `COALESCE(kk.reproses, mw.r, mwp.r, 0)`,NULL AS `NULL`,NULL AS `NULL` from ((((((((`p0_batch_output` `o` join `p0_batch_groupheader` `gg` on((`gg`.`noid_two` = `o`.`noid_two`))) left join `code_hasil` `kk` on((`kk`.`noid_code_hasil` = `o`.`noid_code_hasil`))) left join (select `master_item`.`departemen` AS `departemen`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `d`,max(`master_item`.`reproses`) AS `r` from `master_item` where (upper(`master_item`.`category`) like 'WIP%') group by `master_item`.`departemen`,`master_item`.`code_bar1`) `mw` on(((`mw`.`code_bar1` = `o`.`noid_code_hasil`) and (`mw`.`departemen` = `gg`.`departemen`)))) left join `departemen` `dvw` on((`dvw`.`kode` = `gg`.`departemen`))) left join (select `master_item`.`code_pt` AS `code_pt`,`master_item`.`code_bar1` AS `code_bar1`,min(`master_item`.`item_description`) AS `d`,max(`master_item`.`reproses`) AS `r` from `master_item` where (upper(`master_item`.`category`) like 'WIP%') group by `master_item`.`code_pt`,`master_item`.`code_bar1`) `mwp` on(((`mwp`.`code_bar1` = `o`.`noid_code_hasil`) and (`mwp`.`code_pt` = (case lower(`dvw`.`pt`) when 'imi' then 2 when 'st' then 3 else 1 end))))) left join `v_pemakaian_lot` `u` on(((`u`.`ref_type` = 'OUT10') and (`u`.`ref_id` = `o`.`id`)))) left join `stok_wh` `smw` on(((`smw`.`out_type` = 'OUT10') and (`smw`.`out_id` = `o`.`id`)))) left join (select `stok_adjust`.`warehouse` AS `warehouse`,`stok_adjust`.`item_code` AS `item_code`,`stok_adjust`.`batch_no` AS `batch_no`,sum(if((`stok_adjust`.`jenis` = '-'),`stok_adjust`.`qty`,-(`stok_adjust`.`qty`))) AS `q` from `stok_adjust` group by `stok_adjust`.`warehouse`,`stok_adjust`.`item_code`,`stok_adjust`.`batch_no`) `aj` on((((`mw`.`code_bar1` is not null) or (`mwp`.`code_bar1` is not null)) and (`aj`.`warehouse` = `smw`.`warehouse`) and (`aj`.`item_code` = `o`.`noid_code_hasil`) and (`aj`.`batch_no` = substring_index(`o`.`hasil_jadi`,'/',-(1))))))  ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bom_detail`
--
ALTER TABLE `bom_detail`
  ADD CONSTRAINT `fk_bom_detail` FOREIGN KEY (`bom_item_id`) REFERENCES `bom_item` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bom_item`
--
ALTER TABLE `bom_item`
  ADD CONSTRAINT `fk_bom_item` FOREIGN KEY (`bom_id`) REFERENCES `bom_header` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `group_satuan`
--
ALTER TABLE `group_satuan`
  ADD CONSTRAINT `fk_gs_default` FOREIGN KEY (`unit_default_id`) REFERENCES `satuan` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_gs_terbesar` FOREIGN KEY (`uom_terbesar_id`) REFERENCES `satuan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `group_satuan_detail`
--
ALTER TABLE `group_satuan_detail`
  ADD CONSTRAINT `fk_gsd_group` FOREIGN KEY (`group_id`) REFERENCES `group_satuan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_gsd_satuan` FOREIGN KEY (`satuan_id`) REFERENCES `satuan` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `p0_batch_header`
--
ALTER TABLE `p0_batch_header`
  ADD CONSTRAINT `fk10_hd_7b8f2a` FOREIGN KEY (`noid_two`) REFERENCES `p0_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p0_batch_output`
--
ALTER TABLE `p0_batch_output`
  ADD CONSTRAINT `fk10_out_15a9c1` FOREIGN KEY (`no_otomatis`) REFERENCES `p0_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk10_out_25da70` FOREIGN KEY (`noid_two`) REFERENCES `p0_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p0_batch_proses`
--
ALTER TABLE `p0_batch_proses`
  ADD CONSTRAINT `fk10_pr_32333e` FOREIGN KEY (`no_otomatis`) REFERENCES `p0_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk10_pr_74f023` FOREIGN KEY (`noid_two`) REFERENCES `p0_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p1_batch_header`
--
ALTER TABLE `p1_batch_header`
  ADD CONSTRAINT `fk1_header_group` FOREIGN KEY (`noid_one`) REFERENCES `p1_batch_groupheader` (`noid_one`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p1_batch_output`
--
ALTER TABLE `p1_batch_output`
  ADD CONSTRAINT `fk1_output_group` FOREIGN KEY (`noid_one`) REFERENCES `p1_batch_groupheader` (`noid_one`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk1_output_header` FOREIGN KEY (`no_otomatis`) REFERENCES `p1_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p1_batch_proses`
--
ALTER TABLE `p1_batch_proses`
  ADD CONSTRAINT `fk1_proses_group` FOREIGN KEY (`noid_one`) REFERENCES `p1_batch_groupheader` (`noid_one`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk1_proses_header` FOREIGN KEY (`no_otomatis`) REFERENCES `p1_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p2_batch_header`
--
ALTER TABLE `p2_batch_header`
  ADD CONSTRAINT `fk2_header_group` FOREIGN KEY (`noid_two`) REFERENCES `p2_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p2_batch_output`
--
ALTER TABLE `p2_batch_output`
  ADD CONSTRAINT `fk2_output_group` FOREIGN KEY (`noid_two`) REFERENCES `p2_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk2_output_header` FOREIGN KEY (`no_otomatis`) REFERENCES `p2_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p2_batch_proses`
--
ALTER TABLE `p2_batch_proses`
  ADD CONSTRAINT `fk2_proses_group` FOREIGN KEY (`noid_two`) REFERENCES `p2_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk2_proses_header` FOREIGN KEY (`no_otomatis`) REFERENCES `p2_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p3_batch_header`
--
ALTER TABLE `p3_batch_header`
  ADD CONSTRAINT `fk3_header_group` FOREIGN KEY (`noid_three`) REFERENCES `p3_batch_groupheader` (`noid_three`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p3_batch_output`
--
ALTER TABLE `p3_batch_output`
  ADD CONSTRAINT `fk3_output_group` FOREIGN KEY (`noid_three`) REFERENCES `p3_batch_groupheader` (`noid_three`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk3_output_header` FOREIGN KEY (`no_otomatis`) REFERENCES `p3_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p3_batch_proses`
--
ALTER TABLE `p3_batch_proses`
  ADD CONSTRAINT `fk3_proses_group` FOREIGN KEY (`noid_three`) REFERENCES `p3_batch_groupheader` (`noid_three`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk3_proses_header` FOREIGN KEY (`no_otomatis`) REFERENCES `p3_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p4_batch_header`
--
ALTER TABLE `p4_batch_header`
  ADD CONSTRAINT `fk4_header_group` FOREIGN KEY (`noid_four`) REFERENCES `p4_batch_groupheader` (`noid_four`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p4_batch_output`
--
ALTER TABLE `p4_batch_output`
  ADD CONSTRAINT `fk4_output_group` FOREIGN KEY (`noid_four`) REFERENCES `p4_batch_groupheader` (`noid_four`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk4_output_header` FOREIGN KEY (`no_otomatis`) REFERENCES `p4_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p4_batch_proses`
--
ALTER TABLE `p4_batch_proses`
  ADD CONSTRAINT `fk4_proses_group` FOREIGN KEY (`noid_four`) REFERENCES `p4_batch_groupheader` (`noid_four`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk4_proses_header` FOREIGN KEY (`no_otomatis`) REFERENCES `p4_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p5_batch_header`
--
ALTER TABLE `p5_batch_header`
  ADD CONSTRAINT `fk5_hd_7b8f2a` FOREIGN KEY (`noid_two`) REFERENCES `p5_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p5_batch_output`
--
ALTER TABLE `p5_batch_output`
  ADD CONSTRAINT `fk5_out_15a9c1` FOREIGN KEY (`no_otomatis`) REFERENCES `p5_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk5_out_25da70` FOREIGN KEY (`noid_two`) REFERENCES `p5_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p5_batch_proses`
--
ALTER TABLE `p5_batch_proses`
  ADD CONSTRAINT `fk5_pr_32333e` FOREIGN KEY (`no_otomatis`) REFERENCES `p5_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk5_pr_74f023` FOREIGN KEY (`noid_two`) REFERENCES `p5_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p6_batch_header`
--
ALTER TABLE `p6_batch_header`
  ADD CONSTRAINT `fk6_hd_7b8f2a` FOREIGN KEY (`noid_two`) REFERENCES `p6_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p6_batch_output`
--
ALTER TABLE `p6_batch_output`
  ADD CONSTRAINT `fk6_out_15a9c1` FOREIGN KEY (`no_otomatis`) REFERENCES `p6_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk6_out_25da70` FOREIGN KEY (`noid_two`) REFERENCES `p6_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p6_batch_proses`
--
ALTER TABLE `p6_batch_proses`
  ADD CONSTRAINT `fk6_pr_32333e` FOREIGN KEY (`no_otomatis`) REFERENCES `p6_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk6_pr_74f023` FOREIGN KEY (`noid_two`) REFERENCES `p6_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p7_batch_header`
--
ALTER TABLE `p7_batch_header`
  ADD CONSTRAINT `fk7_hd_ca6cf8` FOREIGN KEY (`noid_four`) REFERENCES `p7_batch_groupheader` (`noid_four`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p7_batch_output`
--
ALTER TABLE `p7_batch_output`
  ADD CONSTRAINT `fk7_out_c0e122` FOREIGN KEY (`no_otomatis`) REFERENCES `p7_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk7_out_c8f907` FOREIGN KEY (`noid_four`) REFERENCES `p7_batch_groupheader` (`noid_four`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p7_batch_proses`
--
ALTER TABLE `p7_batch_proses`
  ADD CONSTRAINT `fk7_pr_5cf801` FOREIGN KEY (`noid_four`) REFERENCES `p7_batch_groupheader` (`noid_four`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk7_pr_e63f7e` FOREIGN KEY (`no_otomatis`) REFERENCES `p7_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p8_batch_header`
--
ALTER TABLE `p8_batch_header`
  ADD CONSTRAINT `fk8_hd_7b8f2a` FOREIGN KEY (`noid_two`) REFERENCES `p8_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p8_batch_output`
--
ALTER TABLE `p8_batch_output`
  ADD CONSTRAINT `fk8_out_15a9c1` FOREIGN KEY (`no_otomatis`) REFERENCES `p8_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk8_out_25da70` FOREIGN KEY (`noid_two`) REFERENCES `p8_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p8_batch_proses`
--
ALTER TABLE `p8_batch_proses`
  ADD CONSTRAINT `fk8_pr_32333e` FOREIGN KEY (`no_otomatis`) REFERENCES `p8_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk8_pr_74f023` FOREIGN KEY (`noid_two`) REFERENCES `p8_batch_groupheader` (`noid_two`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p9_batch_header`
--
ALTER TABLE `p9_batch_header`
  ADD CONSTRAINT `fk9_hd_ca6cf8` FOREIGN KEY (`noid_four`) REFERENCES `p9_batch_groupheader` (`noid_four`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p9_batch_output`
--
ALTER TABLE `p9_batch_output`
  ADD CONSTRAINT `fk9_out_c0e122` FOREIGN KEY (`no_otomatis`) REFERENCES `p9_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk9_out_c8f907` FOREIGN KEY (`noid_four`) REFERENCES `p9_batch_groupheader` (`noid_four`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `p9_batch_proses`
--
ALTER TABLE `p9_batch_proses`
  ADD CONSTRAINT `fk9_pr_5cf801` FOREIGN KEY (`noid_four`) REFERENCES `p9_batch_groupheader` (`noid_four`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk9_pr_e63f7e` FOREIGN KEY (`no_otomatis`) REFERENCES `p9_batch_header` (`no_otomatis`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `plan_detail`
--
ALTER TABLE `plan_detail`
  ADD CONSTRAINT `fk_plan_detail` FOREIGN KEY (`plan_id`) REFERENCES `plan_header` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

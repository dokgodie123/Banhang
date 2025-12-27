-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2025 at 07:18 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dataonline`
--

-- --------------------------------------------------------

--
-- Table structure for table `chitietdonhang`
--

CREATE TABLE `chitietdonhang` (
  `iddonhang` int(11) NOT NULL,
  `idsp` int(11) NOT NULL,
  `soluong` int(11) NOT NULL,
  `gia` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `chitietdonhang`
--

INSERT INTO `chitietdonhang` (`iddonhang`, `idsp`, `soluong`, `gia`) VALUES
(13, 28, 1, ''),
(13, 27, 2, ''),
(14, 28, 1, '11990000'),
(14, 27, 2, '10990000'),
(15, 28, 1, '11990000'),
(15, 27, 2, '10990000'),
(16, 27, 1, '10990000'),
(16, 26, 2, '13490000'),
(17, 27, 2, '10990000'),
(17, 25, 3, '4790000'),
(18, 17, 1, '16790000'),
(18, 19, 1, '31990000'),
(19, 23, 1, '16290000'),
(19, 22, 1, '19990000'),
(20, 28, 1, '11990000'),
(20, 27, 1, '10990000'),
(21, 25, 2, '4790000'),
(21, 27, 2, '10990000'),
(22, 27, 1, '10990000'),
(22, 25, 2, '4790000'),
(24, 26, 1, '13490000'),
(25, 10, 1, '24990000'),
(26, 27, 3, '10990000'),
(27, 28, 1, '11990000'),
(28, 27, 1, '10990000'),
(40, 27, 2, '10990000'),
(40, 26, 1, '13490000'),
(41, 22, 1, '19990000'),
(42, 19, 2, '31990000'),
(43, 22, 2, '19990000'),
(43, 23, 1, '16290000'),
(44, 21, 1, '21990000'),
(44, 23, 1, '16290000'),
(45, 27, 1, '10990000'),
(46, 23, 1, '16290000'),
(48, 22, 1, '19990000'),
(49, 23, 1, '16290000'),
(51, 28, 1, '11990000'),
(52, 26, 1, '13490000'),
(53, 25, 1, '4790000'),
(56, 26, 1, '13490000'),
(57, 28, 1, '11990000'),
(58, 27, 1, '10990000'),
(59, 19, 1, '31990000'),
(61, 27, 1, '10990000'),
(62, 25, 1, '4790000'),
(63, 26, 1, '13490000'),
(64, 25, 1, '4790000'),
(65, 23, 1, '16290000'),
(66, 24, 1, '24990000'),
(67, 24, 1, '24990000'),
(68, 27, 1, '10990000'),
(69, 28, 1, '11990000'),
(70, 27, 1, '10990000'),
(71, 23, 1, '16290000'),
(71, 21, 1, '21990000'),
(72, 21, 1, '21990000'),
(72, 23, 1, '16290000'),
(73, 23, 1, '16290000'),
(74, 25, 1, '4790000'),
(75, 22, 1, '19990000'),
(76, 25, 3, '4790000'),
(77, 23, 1, '16290000'),
(78, 19, 1, '31990000'),
(79, 17, 1, '16790000'),
(80, 17, 1, '16790000'),
(81, 25, 3, '8490000'),
(82, 25, 3, '8490000'),
(83, 25, 3, '8490000'),
(84, 25, 3, '8490000'),
(85, 25, 2, '8490000'),
(86, 30, 1, '3650000'),
(87, 30, 1, '3650000'),
(88, 29, 1, '10500000'),
(89, 29, 1, '10500000'),
(90, 24, 1, '35490000'),
(91, 15, 1, '9690000'),
(93, 29, 1, '10500000'),
(94, 9, 1, '16290000'),
(95, 6, 1, '26990000'),
(96, 6, 1, '26990000'),
(97, 3, 1, '16790000'),
(98, 30, 1, '3650000');

-- --------------------------------------------------------

--
-- Table structure for table `donhang`
--

CREATE TABLE `donhang` (
  `id` int(11) NOT NULL,
  `iduser` int(11) NOT NULL,
  `diachi` text NOT NULL,
  `sodienthoai` varchar(250) NOT NULL,
  `email` varchar(250) NOT NULL,
  `soluong` int(11) NOT NULL,
  `tongtien` varchar(250) NOT NULL,
  `trangthai` int(2) NOT NULL DEFAULT 0,
  `momo` text NOT NULL,
  `ngaydat` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `donhang`
--

INSERT INTO `donhang` (`id`, `iduser`, `diachi`, `sodienthoai`, `email`, `soluong`, `tongtien`, `trangthai`, `momo`, `ngaydat`) VALUES
(16, 13, 'hanoi', '0375235324', 'bqvu2805@gmail.com', 3, '37970000', 0, '', '2025-03-01'),
(17, 13, 'hoang mai', '0375235324', 'bqvu2805@gmail.com', 5, '36350000', 0, '', '2025-03-02'),
(18, 13, 'vinh phuc', '0375235324', 'bqvu2805@gmail.com', 2, '48780000', 0, '', '2025-03-03'),
(19, 14, 'vinh phuc', '0375235324', 'buivu2805@gmail.com', 2, '36280000', 0, '', '2025-03-04'),
(20, 14, 'test', '0375235324', 'buivu2805@gmail.com', 2, '22980000', 0, '', '2025-03-05'),
(21, 14, 'abc', '0375235324', 'buivu2805@gmail.com', 4, '31560000', 0, '', '2025-03-06'),
(22, 14, 'abc', '0375235324', 'buivu2805@gmail.com', 3, '20570000', 0, '', '2025-03-07'),
(23, 14, 'acd', '0375235324', 'buivu2805@gmail.com', 1, '4790000', 0, '', '2025-03-08'),
(24, 14, 'sadfg', '0375235324', 'buivu2805@gmail.com', 1, '13490000', 0, '', '2025-03-09'),
(25, 14, 'dsgqweg', '0375235324', 'buivu2805@gmail.com', 1, '24990000', 0, '', '2025-03-10'),
(26, 14, 'egwergre', '0375235324', 'buivu2805@gmail.com', 3, '32970000', 0, '', '2025-03-11'),
(27, 16, 'hanoi', '0987231546', 'user1@gmail.com', 1, '11990000', 0, '', '2025-03-12'),
(28, 16, 'test', '0987231546', 'user1@gmail.com', 1, '10990000', 0, '', '2025-03-13'),
(40, 18, 'hanoi', '0734351645', 'bqvu2805@gmail.com', 3, '35470000', 0, '', '2025-04-30'),
(41, 18, 'hoang mai', '0734351645', 'bqvu2805@gmail.com', 1, '19990000', 3, '', '2025-04-29'),
(42, 18, 'test1', '0734351645', 'bqvu2805@gmail.com', 2, '63980000', 3, '', '2025-04-28'),
(43, 18, 'test2', '0734351645', 'bqvu2805@gmail.com', 3, '56270000', 3, '', '2025-04-27'),
(44, 19, 'user2', '0613164964', 'user2@gmail.com', 2, '38280000', 1, '', '2025-04-26'),
(45, 19, 'test', '0613164964', 'user2@gmail.com', 1, '10990000', 3, '', '2025-04-25'),
(46, 19, 'donate', '0613164964', 'user2@gmail.com', 1, '16290000', 0, '12334556', '2025-04-24'),
(47, 19, 'donate', '0613164964', 'user2@gmail.com', 1, '16290000', 0, '123345569', '2025-04-23'),
(48, 19, 'donate 2', '0613164964', 'user2@gmail.com', 1, '19990000', 0, '123345569', '2025-04-22'),
(49, 19, 'tam duong, vinh phuc', '0613164964', 'user2@gmail.com', 1, '16290000', 0, '', '2025-04-21'),
(50, 19, 'tam duong, vinh phuc', '0613164964', 'user2@gmail.com', 1, '16290000', 0, '123345569', '2025-04-20'),
(51, 19, 'test', '0613164964', 'user2@gmail.com', 1, '11990000', 0, '', '2025-04-19'),
(52, 19, 'jahdishs', '0613164964', 'user2@gmail.com', 1, '13490000', 0, '', '2025-04-18'),
(53, 19, 'test123', '0613164964', 'user2@gmail.com', 1, '4790000', 0, '', '2025-04-17'),
(54, 19, 'test123', '0613164964', 'user2@gmail.com', 1, '4790000', 4, '', '2025-05-01'),
(55, 19, 'test123', '0613164964', 'user2@gmail.com', 1, '4790000', 0, '', '2025-05-02'),
(56, 19, 'test11', '0613164964', 'user2@gmail.com', 1, '13490000', 0, '', '2025-05-03'),
(57, 19, 'test', '0613164964', 'user2@gmail.com', 1, '11990000', 0, '', '2025-05-04'),
(58, 19, 'rgxdgde', '0613164964', 'user2@gmail.com', 1, '10990000', 0, '', '2025-05-05'),
(59, 19, 'jsidhwi2882', '0613164964', 'user2@gmail.com', 1, '31990000', 0, '', '2025-05-06'),
(60, 19, 'jsidhwi2882', '0613164964', 'user2@gmail.com', 1, '31990000', 0, '', '2025-05-07'),
(61, 19, 'test', '0613164964', 'user2@gmail.com', 1, '10990000', 0, 'ACkes1AmE5nuxkONi8J5BxPw', '2025-05-08'),
(62, 19, '123466', '0613164964', 'user2@gmail.com', 1, '4790000', 0, '', '2025-05-09'),
(63, 19, 'wtthrhrh', '0613164964', 'user2@gmail.com', 1, '13490000', 0, '', '2025-05-10'),
(64, 19, 'êttjjetj', '0613164964', 'user2@gmail.com', 1, '4790000', 0, '', '2025-05-11'),
(65, 19, 'me', '0613164964', 'user2@gmail.com', 1, '16290000', 0, '', '2025-05-12'),
(66, 15, '4444', '0375235324', 'buivu2805@gmail.com', 1, '24990000', 0, '', '2025-05-13'),
(67, 19, '66557', '0613164964', 'user2@gmail.com', 1, '24990000', 0, '', '2025-05-14'),
(68, 19, '11', '0613164964', 'user2@gmail.com', 1, '10990000', 0, '', '2025-05-15'),
(69, 19, 'tttt', '0613164964', 'user2@gmail.com', 1, '11990000', 0, '', '2025-06-16'),
(70, 19, '444332', '0613164964', 'user2@gmail.com', 1, '10990000', 0, '', '2025-06-16'),
(71, 19, 'grttrggg', '0613164964', 'user2@gmail.com', 2, '38280000', 0, '', '2025-06-16'),
(72, 19, 'uuwjsjs', '0613164964', 'user2@gmail.com', 2, '38280000', 0, '', '2025-06-16'),
(73, 19, 'jsjjekek', '0613164964', 'user2@gmail.com', 1, '16290000', 0, '', '2025-06-16'),
(74, 19, 'yeghrgh', '0613164964', 'user2@gmail.com', 1, '4790000', 4, '', '2025-06-16'),
(75, 19, 'hdttrfgg', '0613164964', 'user2@gmail.com', 1, '19990000', 0, 'ACuETRKYri_D2HhA7xjmYp5w', '2025-06-16'),
(76, 19, 'donate', '0613164964', 'user2@gmail.com', 3, '14370000', 0, '', '2025-06-16'),
(77, 19, 'test', '0613164964', 'user2@gmail.com', 1, '16290000', 0, '', '2025-06-16'),
(78, 21, 'hanoi', '0922113134', 'user6@gmail.com', 1, '31990000', 0, '', '2025-06-16'),
(79, 18, 'ttttttt', '0375235324', 'bqvu2805@gmail.com', 1, '16790000', 0, '', '2025-06-16'),
(80, 18, 'ttttttt', '0375235324', 'bqvu2805@gmail.com', 1, '16790000', 3, 'ACWG-TgdQFp11o65zTgGZh2g', '2025-06-16'),
(81, 18, 'tesst', '0375235324', 'bqvu2805@gmail.com', 3, '25470000', 0, '', '2025-06-18'),
(85, 18, 'gfffgff', '0375235324', 'bqvu2805@gmail.com', 2, '16980000', 0, '', '2025-06-18'),
(86, 18, 'ggggg', '0375235324', 'bqvu2805@gmail.com', 1, '3650000', 0, '', '2025-06-27'),
(87, 18, 'ggggg', '0375235324', 'bqvu2805@gmail.com', 1, '3650000', 0, '', '2025-06-27'),
(88, 18, 'gggg', '0375235324', 'bqvu2805@gmail.com', 1, '10500000', 0, '', '2025-06-27'),
(89, 18, 'ttttt', '0375235324', 'bqvu2805@gmail.com', 1, '10500000', 0, '', '2025-06-27'),
(90, 18, 'ffffff', '0375235324', 'bqvu2805@gmail.com', 1, '35490000', 0, '', '2025-06-27'),
(91, 18, 'ttttt', '0375235324', 'bqvu2805@gmail.com', 1, '9690000', 3, 'ACDNhzRMM8-vqkbMPpPLXq9A', '2025-06-27'),
(93, 18, 'hn', '0375235324', 'bqvu2805@gmail.com', 1, '10500000', 0, '', '2025-09-19'),
(94, 18, 'hà nội', '0375235324', 'bqvu2805@gmail.com', 1, '16290000', 1, 'ACVET9gI5Er-kBg3wdLylWFA', '2025-09-30'),
(95, 18, 'hanoi', '0375235324', 'bqvu2805@gmail.com', 1, '26990000', 0, '', '2025-10-10'),
(96, 18, 'hanoi', '0375235324', 'bqvu2805@gmail.com', 1, '26990000', 0, '', '2025-10-10'),
(97, 18, 'hanoi', '0375235324', 'bqvu2805@gmail.com', 1, '16790000', 0, '', '2025-10-10'),
(98, 18, 'hn', '0375235324', 'bqvu2805@gmail.com', 1, '3650000', 0, '', '2025-10-10');

-- --------------------------------------------------------

--
-- Table structure for table `khuyenmai`
--

CREATE TABLE `khuyenmai` (
  `id` int(11) NOT NULL,
  `url` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `thongtin` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `khuyenmai`
--

INSERT INTO `khuyenmai` (`id`, `url`, `thongtin`) VALUES
(1, 'http://172.16.103.220:8080/banhang/images/mangquangcao1.jpg', 'Trải nghiệm sức mạnh của công nghệ và sự sang trọng đỉnh cao với iPhone 16 Pro Max – chiếc smartphone mới nhất từ Apple.\r\n\r\nĐược mệnh danh là \"một studio Pro trong túi bạn\", thiết bị mang lại khả năng quay phim, chụp ảnh chuyên nghiệp đến ạo diệu. Công nghệ camera đột phá, chip A-series mới nhất, thiết kế titan cao cấp – tất cả gộp phần tạo nên sự hoàn hảo.\r\n\r\nTrợ giá lên đến 3 triệu, khách hàng mới được giảm ngay 300K, đặc biệt có hỗ trợ trả góp 0% lên đến 15 tháng.\r\n\r\niPhone 16 Pro Max – để khẳng định đẳng cấp và bản lĩnh.'),
(2, 'http://172.16.103.220:8080/banhang/images/mangquangcao2.jpg', 'Asus TUF Gaming – Chiếc laptop gaming chính hãng dành cho game thủ chinh phục mọi tựa game!\r\n\r\nGiá chỉ 16.99 triệu đồng, được trang bị cấu hình mạnh mẻ: CPU AMD Ryzen hoặc Intel Gen mới, GPU rời NVIDIA, màn hình tần số quét cao, đáp ứng mọt mà cho mọi trải nghiệm.\r\n\r\nHọc sinh, sinh viên được giảm thêm 4% và nâng cấp RAM lên 16GB hoàn toàn miễn phí. Trả góp linh hoạt 0% lãi suất, trả trước 0 đồng.\r\n\r\nTự tin đánh bại mọi đối thủ với Asus TUF Gaming!'),
(3, 'http://172.16.103.220:8080/banhang/images/mangquangcao3.jpg', 'Đột phá công nghệ với Galaxy S25 Ultra – smartphone cao cấp nhất từ Samsung.\r\n\r\nVới giá ưu đãi chỉ từ 28.49 triệu, bạn được nhận thêm gói trợ giá đổi mới lên đến 2 triệu, tặng bảo hành mở rộng 12 tháng.\r\n\r\nNgười dùng thuộc chương trình S-Teacher và S-Student còn được giảm thêm 600K.\r\n\r\nS25 Ultra sở hữu camera siêu zoom, chip Snapdragon mới, thiết kế sang trọng, pin trâu.\r\n\r\nKhẳng định dấu ấn cá nhân với Galaxy S25 Ultra – trải nghiệm đỉnh cao.'),
(4, 'http://172.16.103.220:8080/banhang/images/mangquangcao4.jpg', 'OPPO Reno14 Series 5G – Chuyên gia chân dung AI, giúp bạn tỏa sáng với mọi khoảnh khắc.\r\n\r\nĐặt sớm từ 01 - 11.07 để nhận ngay quà tặng lên đến 4.5 triệu đồng, bao gồm loa InnoSound S1 cao cấp.\r\n\r\nNgoài ra, OPPO tặng bảo hành 24 tháng, bảo hiểm màn hình 12 tháng, hỗ trợ đổi mới lên đến 2 triệu.\r\n\r\nVới thiết kế thời thượng, camera sở hữu AI thông minh, OPPO Reno14 sẽ là trợ thủ đáng tin cậy cho mọi tín đồ đam mê nhiếp ảnh.'),
(5, 'http://172.16.103.220:8080/banhang/images/mangquangcao5.jpg', 'Khám phá phong cách công nghệ tối giản đầy ấn tượng với Nothing Phone 3A – chiếc smartphone đang “gây bão” trong giới trẻ.\r\n\r\nChỉ từ 8.49 triệu đồng, bạn đã có thể sở hữu thiết bị với thiết kế trong suốt độc đáo, giao diện Nothing OS mượt mà và tối ưu.\r\n\r\nChương trình ưu đãi hấp dẫn: giảm thêm đến 200K cho học sinh, sinh viên, giáo viên. Hỗ trợ trả góp 0% lãi suất, trả trước 0 đồng, không phụ phí.\r\n\r\nNothing Phone 3A không chỉ là điện thoại, mà còn là tuyên ngôn cá tính.'),
(6, 'http://172.16.103.220:8080/banhang/images/mangquangcao6.jpg', 'Sở hữu ngay vivo Y19s Pro – smartphone pin trâu, thiết kế hiện đại, giá cực tốt chỉ có tại Thế Giới Di Động!\r\n\r\nHot sale từ 20/6 đến 31/7 với ưu đãi giảm trực tiếp 200.000đ hoặc phiếu mua hàng 250.000đ, kèm theo quà tặng hấp dẫn.\r\n\r\nTrang bị viên pin khủng 6000mAh, sạc nhanh 44W, bảo hành 18 tháng, hỗ trợ trả chậm 0% lãi suất, trả trước 0đ.\r\n\r\nThiết kế trẻ trung, cụm 3 camera linh hoạt, hỗ trợ NFC – vivo Y19s Pro là lựa chọn hàng đầu cho giới trẻ năng động!'),
(7, 'http://172.16.103.220:8080/banhang/images/mangquangcao7.jpg', 'Đón đầu xu hướng AI với Redmi Note 14 Series – smartphone mới từ Xiaomi với mức giá siêu hợp lý và hiệu năng mạnh mẽ.\r\n\r\nTừ 24/05 đến 30/06, khi mua Redmi Note 14 Pro Plus 5G, khách hàng được tặng ngay loa Bluetooth Sound Outdoor trị giá đến 600.000đ, kèm ưu đãi đổi máy cũ giảm ngay 1.5 triệu đồng.\r\n\r\nThiết kế hiện đại, camera AI bắt trọn từng khoảnh khắc, pin bền bỉ, màn hình sống động.\r\n\r\nKèm theo bảo hành chính hãng 24 tháng, hỗ trợ trả góp 0% – Redmi Note 14 là lựa chọn tối ưu cho người trẻ yêu công nghệ!'),
(8, 'http://172.16.103.220:8080/banhang/images/mangquangcao8.jpg', 'Không cần chi nhiều, vẫn có thể sở hữu smartphone đắng cấp với OPPO A5x – lựa chọn hoàn hảo cho người dùng muốn tối ưu chi phí.\r\n\r\nChỉ từ 3.690.000đ, OPPO A5x sở hữu viên pin siêu lớn đảm bảo suốt ngày, giúc bạn xem phim, lướt web, học tập hay làm việc mà không lo hết pin. Bạn còn có thể yên tâm với tính năng siêu kháng nước, đảm bảo thiết bị hoạt động tốt dù trới mưa bất chợt hoặc môi trường ẩm ướt.\r\n\r\nTrang bị giao diện ColorOS tối ưu, chip xử lý hiệu quả cao và RAM lớn, OPPO A5x cho trải nghiệm siêu mượt, không giật lạc khi chơi game hay đa nhiệm.\r\n\r\nThiết kế trẻ trung, cá tính, màu sắc tinh tế, A5x còn là phụ kiện thời trang cho bạn trẻ hiện đại.\r\n\r\nOPPO A5x – siêu pin, siêu mượt, siêu kháng nước, giá siêu mềm. Lựa chọn đáng giá cho cuộc sống năng động!');

-- --------------------------------------------------------

--
-- Table structure for table `sanpham`
--

CREATE TABLE `sanpham` (
  `id` int(11) NOT NULL,
  `tensanpham` varchar(100) NOT NULL,
  `hinhanh` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `sanpham`
--

INSERT INTO `sanpham` (`id`, `tensanpham`, `hinhanh`) VALUES
(1, 'Trang chủ', 'http://172.16.103.220:8080/banhang/images/home.png'),
(2, 'Điện thoại', 'http://172.16.103.220:8080/banhang/images/mobile.png'),
(3, 'Laptop', 'http://172.16.103.220:8080/banhang/images/laptop.png'),
(4, 'Thông tin liên hệ', 'http://172.16.103.220:8080/banhang/images/lienhemuahang.png'),
(5, 'Đơn hàng', 'http://172.16.103.220:8080/banhang/images/donhang.png');

-- --------------------------------------------------------

--
-- Table structure for table `sanphammoi`
--

CREATE TABLE `sanphammoi` (
  `id` int(11) NOT NULL,
  `tensp` varchar(250) NOT NULL,
  `giasp` varchar(100) NOT NULL,
  `hinhanh` mediumtext NOT NULL,
  `mota` mediumtext NOT NULL,
  `loai` int(2) NOT NULL,
  `linkvideo` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `sltonkho` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sanphammoi`
--

INSERT INTO `sanphammoi` (`id`, `tensp`, `giasp`, `hinhanh`, `mota`, `loai`, `linkvideo`, `sltonkho`) VALUES
(1, 'iPhone 16 Pro Max 256GB', '30990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/i/p/iphone-16-pro-max.png', '- Màn hình Super Retina XDR 6,9 inch lớn hơn có viền mỏng hơn, đem đến cảm giác tuyệt vời khi cầm trên tay.\r\n- Điều khiển Camera - Chỉ cần trượt ngón tay để điều chỉnh camera giúp chụp ảnh hoặc quay video đẹp hoàn hảo và siêu nhanh.\r\n- iPhone 16 Pro Max có thiết kế titan cấp 5 với lớp hoàn thiện mới, tinh tế được xử lý bề mặt vi điểm.\r\n- iPhone 16 Pro Max được cài đặt sẵn hệ điều hành iOS 18, cho giao diện trực quan, dễ sử dụng và nhiều tính năng hữu ích.\r\n\r\niPhone 16 Pro Max sở hữu màn hình Super Retina XDR OLED 6.9 inch với công nghệ ProMotion, mang lại trải nghiệm hiển thị mượt mà và sắc nét, lý tưởng cho giải trí và làm việc. Với chipset A18 Pro mạnh mẽ, mẫu iPhone đời mới này cung cấp hiệu suất vượt trội, giúp xử lý mượt mà các tác vụ nặng như chơi game hay edit video. Chiếc điện thoại iPhone 16 mới này còn sở hữu hệ thống camera Ultra Wide 48MP cho khả năng chụp ảnh cực kỳ chi tiết, mang đến chất lượng hình ảnh ấn tượng trong mọi tình huống.', 1, 'XczODu3N_E0', 100),
(2, 'Samsung Galaxy S25 Ultra 12GB 256GB', '27990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/d/i/dien-thoai-samsung-galaxy-s25-ultra_1__3.png', '- Chuẩn IP68 trên Samsung S25 Ultra 5G – - Chống nước, chống bụi, thiết kế cao cấp, sang trọng.\r\n- Âm thanh Dolby Atmos, loa kép AKG – Trải nghiệm âm thanh sống động, chân thực.\r\n- Màn hình S25 Ultra Dynamic AMOLED 2X 6.9 inch, 120Hz – Hiển thị sắc nét, mượt mà, tiết kiệm pin.\r\n- Camera 200MP + Zoom 100X – Cảm biến lớn, chụp thiếu sáng tốt, zoom xa chi tiết.\r\n\r\nSamsung S25 Ultra mạnh mẽ với chip Snapdragon 8 Elite For Galaxy mới nhất, RAM 12GB và bộ nhớ trong 256GB-1TB. Hệ thống 3 camera sau chất lượng gồm camera chính 200MP, camera tele 50MP và camera góc siêu rộng 50MP. Thiết kế kính cường lực Corning Gorilla Armor 2 và khung viền Titanium, màn hình Dynamic AMOLED 6.9 inch. Điện thoại này còn có viên pin 5000mAh, hỗ trợ 5G và Galaxy AI ấn tượng, nâng cao trải nghiệm người dùng!', 1, 'A7ujIUiD0tY', 16),
(3, 'Laptop Gaming Acer Nitro V ANV15-51-58AN', '16790000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/t/e/text_ng_n_9__4_4.png', '- CPU Intel Core i5-13420H cân mọi tựa game từ AAA đến game Esport.\r\n- GPU GeForce RTX 2050 mới nhất cho đồ họa cực đỉnh, chiến mọi tựa game với mức cài đặt cao.\r\n- RAM 16 GB DDR5 5200Mhz, khả năng xử lý đa nhiệm và đa tác vụ của máy càng được tăng tốc tối đa.\r\n- Màn hình 15.6 inch Full HD, tần số quét chuẩn chiến game 144Hz.\r\n- Ổ cứng 512GB PCIE rộng rãi, lưu mọi tựa game dễ dàng.\r\n\r\nLaptop Acer Nitro V mang một thiết kế gaming mạnh mẽ, màn hình 15.6” 144Hz FHD, cấu hình cân mọi tựa game với chip i5-13420H từ Intel. Bên cạnh đó, dòng laptop này còn được tích hợp GPU GeForce RTX 2050, RAM 16GB và lưu trữ khổng lồ với SSD 512GB tốc độ cao giúp mang lại trải nghiệm vượt trội cho người dùng.', 2, 'qXbUzB7XTzw', 15),
(4, 'Apple MacBook Air M2 2024 8CPU 8GPU 16GB 256GB', '22890000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/m/a/macbook_air_m2_1_1_1.jpg', '- Thiết kế sang trọng, lịch lãm - siêu mỏng 11.3mm, chỉ 1.24kg\r\n- Hiệu năng hàng đầu - Chip Apple m2, 8 nhân GPU, hỗ trợ tốt các phần mềm như Word, Axel, Adoble Premier\r\n- Đa nhiệm mượt mà - Ram 16GB, SSD 256GB cho phép vừa làm việc, vừa nghe nhạc\r\n- Màn hình sắc nét - Độ phân giải 2560 x 1664 cùng độ sáng 500 nits\r\n- Âm thanh sống động - 4 loa tramg bị công nghệ dolby atmos và âm thanh đa chiều.\r\n\r\nApple Macbook Air M2 2024 16GB 256GB thiết kế siêu mỏng 1.13cm, trang bị chip M2 8 nhân GPU, 16 nhân Neural Engine, RAM khủng 16GB, SSD 256GB, màn hình IPS Liquid Retina Display cùng hệ thống 4 loa cho trải nghiệm đỉnh cao.', 2, 'KyCvDikX85A', 16),
(5, 'Xiaomi 15 Ultra 5G 16GB 512GB', '31990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/d/i/dien-thoai-xiaomi-15-ultra.png', '- Hiệu năng Xiaomi Mi 15 Ultra vượt trội Snapdragon 8 Elite với hai lõi Oryon 2 cho khả năng xử lý mượt mà các tác vụ nặng\r\n- Cụm camera sau 200 MP với khả năng zoom kỹ thuật số đến 120x, cho phép chụp ảnh sắc nét trong mọi điều kiện ánh sáng\r\nHyperOS 2 hệ điều hành tối ưu hóa trải nghiệm sử dụng, giảm độ trễ và xử lý đa nhiệm mượt mà\r\n- Tính năng HyperAI hỗ trợ nhận diện giọng nói, dịch ngôn ngữ thời gian thực và chỉnh sửa hình ảnh/video ngay trên thiết bị\r\n- Dung lượng pin Xiaomi 15 Ultra lớn giúp kéo dài thời gian sử dụng, đảm bảo hoạt động bền bỉ cho người dùng.\r\n\r\nXiaomi 15 Ultra trang bị chip Snapdragon 8 Elite mạnh mẽ và RAM lên đến 16GB, người dùng sẽ có trải nghiệm mượt mà và dung lượng lưu trữ 512GB. Thiết bị này được nâng cấp nhờ trang bị ống kính tele có độ phân giải cao đến 200 megapixel. Viên pin lớn 5410 mAh, sẽ giúp nâng cao thời gian dùng điện thoại của người dùng. Đồng thời, Mi 15 Ultra trang bị tấm nền AMOLED, sẽ đem lại chất lượng hiển thị nổi bật và chi tiết về màu sắc.', 1, 'LTIaXWGCKQQ', 16),
(6, 'MacBook Air M4 13 inch 2025 10CPU 8GPU 16GB 256GB', '26990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/t/e/text_ng_n_2__9_14.png', '- MacBook Air 13 M4 2025 sở hữu thiết kế siêu mỏng nhẹ với màu sắc sang trọng, độ dày chỉ 1.13 cm và trọng lượng 1.24 kg.\r\n- Máy được trang bị chip M4 thế hệ mới nhất của Apple với 10 CPU và 8 GPU, mang lại hiệu năng xử lý mạnh mẽ và khả năng đồ họa ấn tượng.\r\n- RAM 16GB và ổ cứng SSD 256GB giúp đa nhiệm mượt mà, khởi động nhanh chóng và lưu trữ đủ dùng cho công việc hàng ngày.\r\n- Màn hình Liquid Retina 13.6 inch với độ phân giải 2560x1664 pixels cho hình ảnh sắc nét, màu sắc chân thực và độ sáng cao lên đến 500 nits.\r\n\r\nMacBook Air M4 13 inch 2025 10CPU 8GPU 16GB 256GB với cấu hình được xây dựng quanh chip Apple M4 thế hệ mới nhất, mang đến hiệu năng ấn tượng. Với 10 nhân CPU, chiếc MacBook Air M4 này cung cấp khả năng xử lý đa tác vụ nhanh chóng, mượt mà, từ công việc văn phòng, học tập đến duyệt web hay các ứng dụng sáng tạo. 8 nhân GPU tích hợp đảm bảo hiệu suất đồ họa tốt, đủ sức mạnh cho việc chỉnh sửa ảnh, biên tập video cơ bản và trải nghiệm giải trí sống động.\r\n\r\nHệ thống xử lý được bổ trợ bởi 16GB RAM, cho phép bạn mở nhiều ứng dụng cùng lúc, chuyển đổi giữa các tác vụ một cách trơn tru mà không gặp phải tình trạng chậm trễ. Điều này giúp tối ưu hóa năng suất làm việc và học tập hàng ngày.\r\n\r\nVề lưu trữ, ổ cứng SSD 256GB cung cấp không gian đủ dùng cho hệ điều hành, các ứng dụng cần thiết và tài liệu quan trọng. Ưu điểm lớn nhất của SSD là tốc độ truy xuất dữ liệu cực nhanh, giúp MacBook Air khởi động gần như tức thì, tải ứng dụng nhanh chóng và sao chép tập tin hiệu quả.', 2, 'SlIt-bccnho', 14),
(7, 'Xiaomi 15 5G 12GB 256GB', '21990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/d/i/dien-thoai-xiaomi-15_11_.png', '- Xiaomi 15 với Chipset Snapdragon 8 Elite cung cấp hiệu suất xử lý mạnh mẽ và đồ họa đỉnh cao, giúp nâng cao trải nghiệm chơi game, xem video\r\n- Camera sau ba ống kính 50MP đáp ứng xuất sắc mọi nhu cầu chụp ảnh từ phong cảnh đến chân dung, với chế độ chụp đêm nâng cấp\r\n- Quay video 8K HDR mang lại những thước phim chất lượng cao với Dolby Vision HDR và 4K HDR10+\r\n- Màn hình CrystalRes AMOLED 6.36 inch hiển thị 68 tỷ màu, tần số quét 120Hz, mang đến trải nghiệm hình ảnh sống động và mượt mà\r\n- Pin Mi15 lên đến 5240mAh công nghệ pin Si/C tiên tiến cung cấp thời lượng sử dụng ấn tượng suốt cả ngày.\r\n\r\nXiaomi 15 sở hữu màn hình CrystalRes AMOLED 6.36 inch, độ phân giải 1200 x 2670 pixels, hỗ trợ 68 tỷ màu, công nghệ HDR10+ và tốc độ làm mới 120Hz. Máy sử dụng chip Qualcomm Snapdragon 8 Elite siêu mạnh mẽ, RAM 12GB, bộ nhớ trong 256GB cùng pin 5240mAh. Bên cạnh đó, điện thoại Mi 15 còn hỗ trợ sạc nhanh 90W, camera sau gồm 3 ống kính 50MP, camera trước 32MP.', 1, 'Ki-Q4ew7Soc', 16),
(8, 'Laptop ASUS TUF Gaming F15 FX507ZC4-HN095W', '19990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/t/e/text_ng_n_9_7.png', '- Bộ vi xử lý Intel Core i5-12500H cho hiệu năng mạnh mẽ để chơi game mượt mà, xử lý các tác vụ đa nhiệm và sáng tạo nội dung.\r\n- Màn hình 15.6 inch với tần số quét 144Hz cho hình ảnh chuyển động mượt mà, giảm thiểu hiện tượng xé hình và giật lag, mang đến trải nghiệm chơi game tuyệt vời.\r\n- Hệ thống âm thanh 2 loa với công nghệ Dolby Atmos cho âm thanh sống động và chi tiết, mang đến trải nghiệm giải trí và chơi game tuyệt vời.\r\n- Ổ cứng SSD có dung lượng lưu trữ 512GB kèm tốc độ đọc/ghi dữ liệu cực cao, tải tựa game chỉ trong giây lát để bạn tận hưởng.\r\n\r\nLaptop Asus TUF Gaming F15 FX507ZC4-HN095W có ổ cứng SSD 512GB, với dung lượng RAM 16GB, giúp mang đến tốc độ truy cập thông tin ổn định và mượt mà hơn. Máy có màu sắc hiện đại, kích thước chỉ 35.4 x 25.1 x 2.24 ~ 2.49 cm không lo cồng kềnh khi mang theo. Bên cạnh đó, card đồ họa NVIDIA® GeForce RTX™ 3050, giúp nâng cao đồ họa sắc nét khi sử dụng. Bộ xử lý Intel® Core™ i5-12500H thế hệ 12, đáp ứng nhu cầu khác nhau của người dùng.', 2, 'GtF2uJXlnrU', 16),
(9, 'iPhone 16e 128GB', '16290000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/i/p/iphone-16e-128gb.png', '- iPhone 16e được trang bị chip xử lý Apple A18 mạnh mẽ, mang đến khả năng xử lý mượt mà mọi tác vụ hàng ngày, từ công việc đến giải trí.\r\n- Màn hình Super Retina XDR với độ phân giải 2532x1170 pixel mang lại chất lượng hình ảnh, sắc nét, chân thực và sống động.\r\n- Dung lượng pin lớn lên đến 26 giở sử dụng cho bạn thoải mái trải nghiệm cả ngày dài.\r\n\r\niPhone 16e sở hữu màn hình Super Retina XDR 6.1 inch độ phân giải 2532x1170 pixel mang đến trải nghiệm hình ảnh sống động và sắc nét. Con chip Apple A18 cùng Neural Engine 16 lõi cung cấp cho máy khả năng xử lý mạnh mẽ. Đặc biệt, mẫu iPhone mới này còn sở hữu hệ thống camera chính 2 trong 1 độ phân giải 48MP cùng công nghệ Deep Fusion cao cấp.', 1, 'gQfnAsupJ7k', 15),
(10, 'Laptop Lenovo LOQ 15IAX9 83GS000RVN', '24990000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/t/e/text_ng_n_47__3.png', '- Trang bị bộ vi xử lý Intel Core i5-12450HX cân mọi tác vụ từ văn phòng cho đến chơi game.\r\n- Card đồ họa RTX 4050 hỗ trợ chỉnh sửa ảnh, video 3D, chơi game mượt mà.\r\n- RAM 16GB DDR5-4800 SO-DIMM cùng ổ cứng 512GB SSD cho không gian lưu trữ rộng rãi, hỗ trợ mở ứng dụng, tài liệu nhanh chóng.\r\n- Màn hình 15.6 inch FHD cùng tần số quét 144Hz cho bạn thoải mái chơi game, bắt kịp mọi thao tác của đối thủ.\r\n\r\nLaptop Lenovo LOQ 15IAX9 83GS000RVN sở hữu một hiệu năng mạnh mẽ khi được trang bị bộ vi xử lý Intel Core i5 12450HX cùng card đồ hoạ rời RTX 4050. Đi kèm là 16GB RAM cùng ổ cứng SSD 512GB để có được khả năng đa nhiệm mượt mà, tốc độ đọc/ghi dữ liệu nhanh chóng. Màn hình 15,6 inch Full HD 144Hz tích hợp công nghệ G-Sync được tối ưu để mang tới khả năng hiển thị ấn tượng cho mục đích giải trí.', 2, 'DrlrxHC6KYk', 16),
(11, 'Xiaomi Redmi Note 14 6GB 128GB', '4790000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/d/i/dien-thoai-xiaomi-redmi-note-14_2__2.png', '- Redmi Note 14 5G sở hữu camera AI 108MP kết hợp với zoom trong cảm biến 3x, cho ra những bức ảnh sắc nét, chi tiết dù chụp chủ thể ở xa hay cận cảnh phức tạp.\r\n- Sản phẩm được trang bị bộ xử lý MediaTek Helio G99-Ultra 6nm, mang đến hiệu suất mượt mà, phản hồi nhanh, dù là đa nhiệm, chơi game hay phát trực tuyến.\r\n- Màn hình Xiaomi Redmi Note 14 6,67 inch, tốc độ làm mới lên đến 120Hz đảm bảo dù ở trong nhà hay ngoài trời mang đến trải nghiệm xem thú vị, đắm chìm.\r\n- Thiết kế với các cạnh bo tròn, tiện dụng giúp bạn dễ dàng cầm nắm, dù đang di chuyển trong ngày làm việc bận rộn hay thư giãn vào buổi tối.', 1, 'wsxT4iq4kSA', 16),
(12, 'Laptop ASUS Vivobook 15 X1504ZA-NJ517W', '13490000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/t/e/text_ng_n_7_50.png', '- Trang bị vi xử lý Intel Core i5-1235U, cùng với card đồ họa tích hợp Intel Iris Xe Graphics, mang lại hiệu suất mạnh mẽ cho mọi nhu cầu từ công việc đến giải trí.\r\n- Màn hình FHD 15.6 inch với độ sáng 250 nits và độ phủ màu 45% NTSC, mang lại hình ảnh sắc nét và sống động.\r\n- Công nghệ âm thanh SonicMaster, cùng với loa tích hợp và micrô mảng, tạo ra trải nghiệm âm thanh vượt trội.\r\n- Bảo mật với cảm biến vân tay tích hợp vào touchpad hỗ trợ mở máy chỉ với một chạm\r\n- Pin 42WHrs cho thời lượng sử dụng lâu dài, không bị gián đoạn trong công việc hoặc giải trí.\r\n\r\nLaptop Asus Vivobook 15 X1504ZA-NJ517W được trang bị bộ vi xử lý Intel Core i5-1235U cùng card đồ họa Intel Xe Graphics hạn chế độ trễ của khung hình. Sản phẩm sử dụng RAM 16GB DDR4 với ổ cứng SSD M.2 NVMe PCIe 3.0 dung lượng 512GB cung cấp kho lưu trữ lớn. Màn hình FHD 15.6 inch theo chuẩn tỉ lệ 16:9 tích hợp công nghệ màn hình Anti-Glare chống lóa. Thiết kế máy mỏng gọn với bản lề xoay 180 độ linh hoạt, dễ điều chỉnh.', 2, 'sY7DO0O_3Aw', 16),
(13, 'OPPO Reno10 Pro+ 5G 12GB 256GB', '10990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/o/p/oppo-reno10-pro-plus-tim.png', '- Trải nghiệm hình ảnh sống động, rực rỡ và sắc nét với tấm nền AMOLED 6.74 inch cùng tần số quét 120Hz mượt mà.\r\n- Hiệu năng mạnh mẽ cho khả năng xử lý đa nhiệm mượt mà, chơi game cấu hình cao.\r\n- Chụp ảnh chuyên nghiệp, sắc nét và ấn tượng với camera sau AI 50MP (chính) & Phụ 64 MP, 8 MP.\r\n- Sử dụng thoải mái cả ngày dài với pin dung lượng cao 4700mAh, hỗ trợ sạc nhanh SuperVOOC 100W.\r\n\r\nOPPO Reno10 Pro Plus 5G chính là phiên bản điện thoại mới nhất trong dòng OPPO Reno và rất được mong đợi. Đây là chiếc điện thoại thông minh có hỗ trợ 5G với những thông số gây ấn tượng mạnh. Cụ thể, Reno10 Pro+ tạo được điểm chú ý đầu tiên từ ngay trong thiết kế của sản phẩm. Những tính năng tuyệt vời được trang bị trên chiếc điện thoại này bao gồm bộ xử lý mạnh mẽ, màn hình lớn sống động và hệ thống 3 camera với độ phân giải rất đáng để mong đợi.', 1, 'IDzNx4DdKEM', 16),
(14, 'Laptop MSI Modern 14 C12MO-660VN', '11990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/t/e/text_ng_n_5_16.png', '- Thiết kế gọn nhẹ chỉ 1.4kg cơ động sẵn sàng theo bạn đi khắp nơi\r\n- CPU Intel Core i5-1235U giải quyết nhanh gọn mọi tác vụ văn phòng\r\n- RAM 16GB kết hợp ổ cứng 512GB SSD cho hiệu suất nhanh chóng, lưu trữ thoải mái\r\n- Màn hình 14 inch Full HD cùng tấm nền IPS cho khả năng hiển thị sắc nét\r\n\r\nLaptop MSI Modern 14 C12MO-660VN là chiếc laptop doanh nhân có nhiều cải tiến về sức mạnh và thiết kế. Cụ thể thiết bị được tích hợp chiếc CPU Intel core i5 và vỏ nhựa bền bỉ và rất nhẹ. Hãy xem đoạn mô tả sau đây để biết được thiết kế của laptop MSI Modern sang trọng như thế nào và khả năng xử lý dữ liệu ra sao nhé!', 2, '0QVnC86BQNo', 16),
(15, 'Nothing Phone 3A 12GB 256GB', '9690000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/d/i/dien-thoai-nothing-phone-3a-12gb-256gb_2__1.png', 'Nothing Phone 3A có khả năng vận hành ổn định với bộ xử lý Qualcomm SM7635 Snapdragon 7s Gen 3 và dung lượng pin ấn tượng đến 5000 mAh. Sản phẩm còn có hệ thống 4 camera tiên tiến, hỗ trợ công cụ AI TrueLens 3. Thiết kế sang trọng và khả năng hiển thị trực quan của thiết bị cũng được người dùng đánh giá cao.\r\n\r\nĐiện thoại Nothing Phone 3A là dòng sản phẩm nổi tiếng của thương hiệu Nothing đến từ Anh Quốc. Dù chỉ mới ra mắt nhưng phiên bản điện thoại Nothing Phone mới này đã được nhiều người săn đón bởi sở hữu các ưu điểm vượt trội như dưới đây.\r\n\r\nDòng Nothing Phone 3A sử dụng loại chip Qualcomm SM7635 Snapdragon 7s Gen 3 vừa ra mắt trong năm 2024. Đi cùng là CPU Kryo 8 nhân sản xuất trên tiến trình 4nm, tốc độ nhanh hơn 33% so với phiên bản Nothing Phone 2A. Dung lượng RAM của máy lên đến 8GB và bộ nhớ trong đạt 128GB, mang lại khả năng xử lý tác vụ đa nhiệm.', 1, '4NdA0lZiV1o', 15),
(16, 'Nothing Phone 2A Plus 5G 12GB 256GB', '8490000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/d/i/dien-thoai-nothing-phone-2a-plus_2_.png', '- Điện thoại Nothing Phone 2a Plus - Cấu hình mạnh với Dimensity 7350 \r\nNothing Phone 2a Plus là sản phẩm điện thoại Nothing Phone tối ưu các trải nghiệm dùng nhờ một cấu hình mạnh. Máy có thể mang lại nhiều trải nghiệm sử dụng tối ưu đến với người dùng.\r\n- Camera 50MP ấn tượng, AI hỗ trợ\r\nĐiện thoại Nothing Phone 2a Plus được trang bị ống kính trước với độ phân giải 50MP ấn tượng. Mặt sau máy là ống kính siêu rộng 50MP với khẩu độ F/2.2 cùng trường nhìn rộng 114 độ. Ống kính chính 50MP với cảm biến 1/1.57 inch nhờ đó mang lại khả năng quay chụp ấn tượng.\r\n- Nothing Phone 2a Plus sở hữu viên pin dung lượng 5000 mAh, viên pin dung lượng lớn giúp kéo dài thời gian sử dụng bền bỉ có thể đến 2 ngày. Cùng với đó, máy còn được trang bị sạc công suất 50W giúp máy bổ sung được năng lượng đáng kể chỉ trong 20 phút sạc. Cụ thể theo các thông số hãng, điện thoại cho thời gian sử dụng đến 41 tiếng đàm thoại. Trường hợp sử dụng xem video thời gian có thể đến 21.9 tiếng ấn tượng.', 1, 'rP76FSFfJWk', 16),
(17, 'Laptop Dell Inspiron 15 3520 I3520-7896BLK-PUS', '18890000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/g/r/group_828_5_.png', '- CPU Intel Core i5-13420H cân mọi tựa game từ AAA đến game Esport.\r\n- GPU GeForce RTX 2050 mới nhất cho đồ họa cực đỉnh, chiến mọi tựa game với mức cài đặt cao.\r\n- RAM 16 GB DDR5 5200Mhz, khả năng xử lý đa nhiệm và đa tác vụ của máy càng được tăng tốc tối đa.\r\n- Màn hình 15.6 inch Full HD, tần số quét chuẩn chiến game 144Hz.\r\n- Ổ cứng 512GB PCIE rộng rãi, lưu mọi tựa game dễ dàng.\r\n\r\nLaptop Acer Nitro V mang một thiết kế gaming mạnh mẽ, màn hình 15.6” 144Hz FHD, cấu hình cân mọi tựa game với chip i5-13420H từ Intel. Bên cạnh đó, dòng laptop này còn được tích hợp GPU GeForce RTX 2050, RAM 16GB và lưu trữ khổng lồ với SSD 512GB tốc độ cao giúp mang lại trải nghiệm vượt trội cho người dùng.', 2, 'US2fL6Zu6wA', 16),
(18, 'Laptop HP Victus 16-R0376TX AY8Z2PA', '24490000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/t/e/text_d_i_6_57.png', '- Thiết kế sang trọng, lịch lãm - siêu mỏng 11.3mm, chỉ 1.24kg\r\n- Hiệu năng hàng đầu - Chip Apple m2, 8 nhân GPU, hỗ trợ tốt các phần mềm như Word, Axel, Adoble Premier\r\n- Đa nhiệm mượt mà - Ram 16GB, SSD 256GB cho phép vừa làm việc, vừa nghe nhạc\r\n- Màn hình sắc nét - Độ phân giải 2560 x 1664 cùng độ sáng 500 nits\r\n- Âm thanh sống động - 4 loa tramg bị công nghệ dolby atmos và âm thanh đa chiều.\r\n\r\nApple Macbook Air M2 2024 16GB 256GB thiết kế siêu mỏng 1.13cm, trang bị chip M2 8 nhân GPU, 16 nhân Neural Engine, RAM khủng 16GB, SSD 256GB, màn hình IPS Liquid Retina Display cùng hệ thống 4 loa cho trải nghiệm đỉnh cao.', 2, 'ZyMX8Lj-0Ss', 16),
(19, 'Xiaomi POCO X7 Pro 5G 12GB 256GB', '9190000', 'https://cdn2.cellphones.com.vn/358x/media/catalog/product/d/i/dien-thoai-poco-x7-pro-5g_1.png', '- Hiệu năng Xiaomi Mi 15 Ultra vượt trội Snapdragon 8 Elite với hai lõi Oryon 2 cho khả năng xử lý mượt mà các tác vụ nặng\r\n- Cụm camera sau 200 MP với khả năng zoom kỹ thuật số đến 120x, cho phép chụp ảnh sắc nét trong mọi điều kiện ánh sáng\r\nHyperOS 2 hệ điều hành tối ưu hóa trải nghiệm sử dụng, giảm độ trễ và xử lý đa nhiệm mượt mà\r\n- Tính năng HyperAI hỗ trợ nhận diện giọng nói, dịch ngôn ngữ thời gian thực và chỉnh sửa hình ảnh/video ngay trên thiết bị\r\n- Dung lượng pin Xiaomi 15 Ultra lớn giúp kéo dài thời gian sử dụng, đảm bảo hoạt động bền bỉ cho người dùng.\r\n\r\nXiaomi 15 Ultra trang bị chip Snapdragon 8 Elite mạnh mẽ và RAM lên đến 16GB, người dùng sẽ có trải nghiệm mượt mà và dung lượng lưu trữ 512GB. Thiết bị này được nâng cấp nhờ trang bị ống kính tele có độ phân giải cao đến 200 megapixel. Viên pin lớn 5410 mAh, sẽ giúp nâng cao thời gian dùng điện thoại của người dùng. Đồng thời, Mi 15 Ultra trang bị tấm nền AMOLED, sẽ đem lại chất lượng hiển thị nổi bật và chi tiết về màu sắc.', 1, 'nmgFvg-jyNY', 16),
(20, 'Laptop Huawei Matebook D15', '10990000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/m/a/matebook_d15.png', '- MacBook Air 13 M4 2025 sở hữu thiết kế siêu mỏng nhẹ với màu sắc sang trọng, độ dày chỉ 1.13 cm và trọng lượng 1.24 kg.\r\n- Máy được trang bị chip M4 thế hệ mới nhất của Apple với 10 CPU và 8 GPU, mang lại hiệu năng xử lý mạnh mẽ và khả năng đồ họa ấn tượng.\r\n- RAM 16GB và ổ cứng SSD 256GB giúp đa nhiệm mượt mà, khởi động nhanh chóng và lưu trữ đủ dùng cho công việc hàng ngày.\r\n- Màn hình Liquid Retina 13.6 inch với độ phân giải 2560x1664 pixels cho hình ảnh sắc nét, màu sắc chân thực và độ sáng cao lên đến 500 nits.\r\n\r\nMacBook Air M4 13 inch 2025 10CPU 8GPU 16GB 256GB với cấu hình được xây dựng quanh chip Apple M4 thế hệ mới nhất, mang đến hiệu năng ấn tượng. Với 10 nhân CPU, chiếc MacBook Air M4 này cung cấp khả năng xử lý đa tác vụ nhanh chóng, mượt mà, từ công việc văn phòng, học tập đến duyệt web hay các ứng dụng sáng tạo. 8 nhân GPU tích hợp đảm bảo hiệu suất đồ họa tốt, đủ sức mạnh cho việc chỉnh sửa ảnh, biên tập video cơ bản và trải nghiệm giải trí sống động.\r\n\r\nHệ thống xử lý được bổ trợ bởi 16GB RAM, cho phép bạn mở nhiều ứng dụng cùng lúc, chuyển đổi giữa các tác vụ một cách trơn tru mà không gặp phải tình trạng chậm trễ. Điều này giúp tối ưu hóa năng suất làm việc và học tập hàng ngày.\r\n\r\nVề lưu trữ, ổ cứng SSD 256GB cung cấp không gian đủ dùng cho hệ điều hành, các ứng dụng cần thiết và tài liệu quan trọng. Ưu điểm lớn nhất của SSD là tốc độ truy xuất dữ liệu cực nhanh, giúp MacBook Air khởi động gần như tức thì, tải ứng dụng nhanh chóng và sao chép tập tin hiệu quả.', 2, 'XUnEI63gVs4', 16),
(21, 'Honor 200 5G 12GB 512GB', '9990000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/d/i/dien-thoai-honor-200_2__2.png', '- Xiaomi 15 với Chipset Snapdragon 8 Elite cung cấp hiệu suất xử lý mạnh mẽ và đồ họa đỉnh cao, giúp nâng cao trải nghiệm chơi game, xem video\r\n- Camera sau ba ống kính 50MP đáp ứng xuất sắc mọi nhu cầu chụp ảnh từ phong cảnh đến chân dung, với chế độ chụp đêm nâng cấp\r\n- Quay video 8K HDR mang lại những thước phim chất lượng cao với Dolby Vision HDR và 4K HDR10+\r\n- Màn hình CrystalRes AMOLED 6.36 inch hiển thị 68 tỷ màu, tần số quét 120Hz, mang đến trải nghiệm hình ảnh sống động và mượt mà\r\n- Pin Mi15 lên đến 5240mAh công nghệ pin Si/C tiên tiến cung cấp thời lượng sử dụng ấn tượng suốt cả ngày.\r\n\r\nXiaomi 15 sở hữu màn hình CrystalRes AMOLED 6.36 inch, độ phân giải 1200 x 2670 pixels, hỗ trợ 68 tỷ màu, công nghệ HDR10+ và tốc độ làm mới 120Hz. Máy sử dụng chip Qualcomm Snapdragon 8 Elite siêu mạnh mẽ, RAM 12GB, bộ nhớ trong 256GB cùng pin 5240mAh. Bên cạnh đó, điện thoại Mi 15 còn hỗ trợ sạc nhanh 90W, camera sau gồm 3 ống kính 50MP, camera trước 32MP.', 1, 'w_uYqcpQYiY', 16),
(22, 'Laptop LG Gram 2024 14Z90S-G.AH75A5', '24990000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/t/e/text_d_i_1__3_5.png', '- Bộ vi xử lý Intel Core i5-12500H cho hiệu năng mạnh mẽ để chơi game mượt mà, xử lý các tác vụ đa nhiệm và sáng tạo nội dung.\r\n- Màn hình 15.6 inch với tần số quét 144Hz cho hình ảnh chuyển động mượt mà, giảm thiểu hiện tượng xé hình và giật lag, mang đến trải nghiệm chơi game tuyệt vời.\r\n- Hệ thống âm thanh 2 loa với công nghệ Dolby Atmos cho âm thanh sống động và chi tiết, mang đến trải nghiệm giải trí và chơi game tuyệt vời.\r\n- Ổ cứng SSD có dung lượng lưu trữ 512GB kèm tốc độ đọc/ghi dữ liệu cực cao, tải tựa game chỉ trong giây lát để bạn tận hưởng.\r\n\r\nLaptop Asus TUF Gaming F15 FX507ZC4-HN095W có ổ cứng SSD 512GB, với dung lượng RAM 16GB, giúp mang đến tốc độ truy cập thông tin ổn định và mượt mà hơn. Máy có màu sắc hiện đại, kích thước chỉ 35.4 x 25.1 x 2.24 ~ 2.49 cm không lo cồng kềnh khi mang theo. Bên cạnh đó, card đồ họa NVIDIA® GeForce RTX™ 3050, giúp nâng cao đồ họa sắc nét khi sử dụng. Bộ xử lý Intel® Core™ i5-12500H thế hệ 12, đáp ứng nhu cầu khác nhau của người dùng.', 2, 'Nx7fl5VeYnA', 16),
(23, 'vivo Y19S 8GB 128GB', '4930000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/d/i/dien-thoai-vivo-y19s_1_1.png', '- iPhone 16e được trang bị chip xử lý Apple A18 mạnh mẽ, mang đến khả năng xử lý mượt mà mọi tác vụ hàng ngày, từ công việc đến giải trí.\r\n- Màn hình Super Retina XDR với độ phân giải 2532x1170 pixel mang lại chất lượng hình ảnh, sắc nét, chân thực và sống động.\r\n- Dung lượng pin lớn lên đến 26 giở sử dụng cho bạn thoải mái trải nghiệm cả ngày dài.\r\n\r\niPhone 16e sở hữu màn hình Super Retina XDR 6.1 inch độ phân giải 2532x1170 pixel mang đến trải nghiệm hình ảnh sống động và sắc nét. Con chip Apple A18 cùng Neural Engine 16 lõi cung cấp cho máy khả năng xử lý mạnh mẽ. Đặc biệt, mẫu iPhone mới này còn sở hữu hệ thống camera chính 2 trong 1 độ phân giải 48MP cùng công nghệ Deep Fusion cao cấp.', 1, 'CsHnG5cJYec', 16),
(24, 'Laptop LG Gram 2024 Pro 16Z90SP-K.AH75A5', '35490000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:358:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/t/e/text_d_i_10__1_2.png', '- Trang bị bộ vi xử lý Intel Core i5-12450HX cân mọi tác vụ từ văn phòng cho đến chơi game.\r\n- Card đồ họa RTX 4050 hỗ trợ chỉnh sửa ảnh, video 3D, chơi game mượt mà.\r\n- RAM 16GB DDR5-4800 SO-DIMM cùng ổ cứng 512GB SSD cho không gian lưu trữ rộng rãi, hỗ trợ mở ứng dụng, tài liệu nhanh chóng.\r\n- Màn hình 15.6 inch FHD cùng tần số quét 144Hz cho bạn thoải mái chơi game, bắt kịp mọi thao tác của đối thủ.\r\n\r\nLaptop Lenovo LOQ 15IAX9 83GS000RVN sở hữu một hiệu năng mạnh mẽ khi được trang bị bộ vi xử lý Intel Core i5 12450HX cùng card đồ hoạ rời RTX 4050. Đi kèm là 16GB RAM cùng ổ cứng SSD 512GB để có được khả năng đa nhiệm mượt mà, tốc độ đọc/ghi dữ liệu nhanh chóng. Màn hình 15,6 inch Full HD 144Hz tích hợp công nghệ G-Sync được tối ưu để mang tới khả năng hiển thị ấn tượng cho mục đích giải trí.', 2, 'Nx7fl5VeYnA', 15),
(25, 'vivo V30E 12GB 256GB', '8490000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/v/3/v30e_1_.png', '- Redmi Note 14 5G sở hữu camera AI 108MP kết hợp với zoom trong cảm biến 3x, cho ra những bức ảnh sắc nét, chi tiết dù chụp chủ thể ở xa hay cận cảnh phức tạp.\r\n- Sản phẩm được trang bị bộ xử lý MediaTek Helio G99-Ultra 6nm, mang đến hiệu suất mượt mà, phản hồi nhanh, dù là đa nhiệm, chơi game hay phát trực tuyến.\r\n- Màn hình Xiaomi Redmi Note 14 6,67 inch, tốc độ làm mới lên đến 120Hz đảm bảo dù ở trong nhà hay ngoài trời mang đến trải nghiệm xem thú vị, đắm chìm.\r\n- Thiết kế với các cạnh bo tròn, tiện dụng giúp bạn dễ dàng cầm nắm, dù đang di chuyển trong ngày làm việc bận rộn hay thư giãn vào buổi tối.', 1, 'VFUgqqYYKxw', 2),
(26, 'Laptop ASUS Vivobook 15 X1504ZA-NJ517W', '13490000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/t/e/text_ng_n_7_50.png', '- Trang bị vi xử lý Intel Core i5-1235U, cùng với card đồ họa tích hợp Intel Iris Xe Graphics, mang lại hiệu suất mạnh mẽ cho mọi nhu cầu từ công việc đến giải trí.\r\n- Màn hình FHD 15.6 inch với độ sáng 250 nits và độ phủ màu 45% NTSC, mang lại hình ảnh sắc nét và sống động.\r\n- Công nghệ âm thanh SonicMaster, cùng với loa tích hợp và micrô mảng, tạo ra trải nghiệm âm thanh vượt trội.\r\n- Bảo mật với cảm biến vân tay tích hợp vào touchpad hỗ trợ mở máy chỉ với một chạm\r\n- Pin 42WHrs cho thời lượng sử dụng lâu dài, không bị gián đoạn trong công việc hoặc giải trí.\r\n\r\nLaptop Asus Vivobook 15 X1504ZA-NJ517W được trang bị bộ vi xử lý Intel Core i5-1235U cùng card đồ họa Intel Xe Graphics hạn chế độ trễ của khung hình. Sản phẩm sử dụng RAM 16GB DDR4 với ổ cứng SSD M.2 NVMe PCIe 3.0 dung lượng 512GB cung cấp kho lưu trữ lớn. Màn hình FHD 15.6 inch theo chuẩn tỉ lệ 16:9 tích hợp công nghệ màn hình Anti-Glare chống lóa. Thiết kế máy mỏng gọn với bản lề xoay 180 độ linh hoạt, dễ điều chỉnh.', 2, 'sY7DO0O_3Aw', 16),
(27, 'OPPO Reno10 Pro+ 5G 12GB 256GB', '10990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/o/p/oppo-reno10-pro-plus-tim.png', '- Trải nghiệm hình ảnh sống động, rực rỡ và sắc nét với tấm nền AMOLED 6.74 inch cùng tần số quét 120Hz mượt mà.\r\n- Hiệu năng mạnh mẽ cho khả năng xử lý đa nhiệm mượt mà, chơi game cấu hình cao.\r\n- Chụp ảnh chuyên nghiệp, sắc nét và ấn tượng với camera sau AI 50MP (chính) & Phụ 64 MP, 8 MP.\r\n- Sử dụng thoải mái cả ngày dài với pin dung lượng cao 4700mAh, hỗ trợ sạc nhanh SuperVOOC 100W.\r\n\r\nOPPO Reno10 Pro Plus 5G chính là phiên bản điện thoại mới nhất trong dòng OPPO Reno và rất được mong đợi. Đây là chiếc điện thoại thông minh có hỗ trợ 5G với những thông số gây ấn tượng mạnh. Cụ thể, Reno10 Pro+ tạo được điểm chú ý đầu tiên từ ngay trong thiết kế của sản phẩm. Những tính năng tuyệt vời được trang bị trên chiếc điện thoại này bao gồm bộ xử lý mạnh mẽ, màn hình lớn sống động và hệ thống 3 camera với độ phân giải rất đáng để mong đợi.', 1, 'IDzNx4DdKEM', 16),
(28, 'Laptop MSI Modern 14 C12MO-660VN', '11990000', 'https://cdn2.cellphones.com.vn/x/media/catalog/product/t/e/text_ng_n_5_16.png', '- Thiết kế gọn nhẹ chỉ 1.4kg cơ động sẵn sàng theo bạn đi khắp nơi\r\n- CPU Intel Core i5-1235U giải quyết nhanh gọn mọi tác vụ văn phòng\r\n- RAM 16GB kết hợp ổ cứng 512GB SSD cho hiệu suất nhanh chóng, lưu trữ thoải mái\r\n- Màn hình 14 inch Full HD cùng tấm nền IPS cho khả năng hiển thị sắc nét\r\n\r\nLaptop MSI Modern 14 C12MO-660VN là chiếc laptop doanh nhân có nhiều cải tiến về sức mạnh và thiết kế. Cụ thể thiết bị được tích hợp chiếc CPU Intel core i5 và vỏ nhựa bền bỉ và rất nhẹ. Hãy xem đoạn mô tả sau đây để biết được thiết kế của laptop MSI Modern sang trọng như thế nào và khả năng xử lý dữ liệu ra sao nhé!', 2, '0QVnC86BQNo', 8),
(29, 'OPPO Reno14 5G', '10500000', 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/o/p/oppo-reno14-g.jpg', '- Trang bị bộ vi xử lý Intel Core i5-12450HX cân mọi tác vụ từ văn phòng cho đến chơi game.\r\n- Card đồ họa RTX 4050 hỗ trợ chỉnh sửa ảnh, video 3D, chơi game mượt mà.\r\n- RAM 16GB DDR5-4800 SO-DIMM cùng ổ cứng 512GB SSD cho không gian lưu trữ rộng rãi, hỗ trợ mở ứng dụng, tài liệu nhanh chóng.\r\n- Màn hình 15.6 inch FHD cùng tần số quét 144Hz cho bạn thoải mái chơi game, bắt kịp mọi thao tác của đối thủ.\r\n\r\nLaptop Lenovo LOQ 15IAX9 83GS000RVN sở hữu một hiệu năng mạnh mẽ khi được trang bị bộ vi xử lý Intel Core i5 12450HX cùng card đồ hoạ rời RTX 4050. Đi kèm là 16GB RAM cùng ổ cứng SSD 512GB để có được khả năng đa nhiệm mượt mà, tốc độ đọc/ghi dữ liệu nhanh chóng. Màn hình 15,6 inch Full HD 144Hz tích hợp công nghệ G-Sync được tối ưu để mang tới khả năng hiển thị ấn tượng cho mục đích giải trí.', 1, 'WsuVXZyX_fQ', 7),
(30, 'OPPO A5x', '3650000', 'https://cdn.mobilecity.vn/mobilecity-vn/images/2025/06/w300/oppo-a5x-den-xanh.jpg', '- Redmi Note 14 5G sở hữu camera AI 108MP kết hợp với zoom trong cảm biến 3x, cho ra những bức ảnh sắc nét, chi tiết dù chụp chủ thể ở xa hay cận cảnh phức tạp.\r\n- Sản phẩm được trang bị bộ xử lý MediaTek Helio G99-Ultra 6nm, mang đến hiệu suất mượt mà, phản hồi nhanh, dù là đa nhiệm, chơi game hay phát trực tuyến.\r\n- Màn hình Xiaomi Redmi Note 14 6,67 inch, tốc độ làm mới lên đến 120Hz đảm bảo dù ở trong nhà hay ngoài trời mang đến trải nghiệm xem thú vị, đắm chìm.\r\n- Thiết kế với các cạnh bo tròn, tiện dụng giúp bạn dễ dàng cầm nắm, dù đang di chuyển trong ngày làm việc bận rộn hay thư giãn vào buổi tối.', 1, '0nfEpX1_nFE', 5);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(250) NOT NULL,
  `pass` varchar(250) NOT NULL,
  `username` varchar(100) NOT NULL,
  `mobile` varchar(10) NOT NULL,
  `uid` text NOT NULL,
  `token` text NOT NULL,
  `status` int(2) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `email`, `pass`, `username`, `mobile`, `uid`, `token`, `status`) VALUES
(15, 'buivu2805@gmail.com', '1234567890', 'vu1', '0375235324', 'DI46HCUdGKNYhPAGvhIpwKzKY8C3', 'cJAWlNlgS2OYLmqB6KMOWj:APA91bEK4k4JAIXUpEi1YKvoZoUCsvLikKIIZVHP78g0jrpEIO5Lr9vP_NQrf9YmzrDXALB7WgCHBjCKaDla4KQ0fQHqbMT-vTy7WHSxyn5ZuasJl2hmzsg', 1),
(16, 'user1@gmail.com', '123456', 'user1', '0987231546', 'yD1fvqousHN3bLfHYcYyFvfGMGn2', 'dm4zqgAXQ42YdwgCnRzsjx:APA91bE2Sah2Z0fgrwa9b8c3TTfRa9su1oewurhGPmQoPOXWEg1kYm9yQUhr1ad9qUWvK69Signsiz6mw88uyHbiejXy-yUUF7EKWkj7b2q9RSzeT2daQFM', 0),
(18, 'bqvu2805@gmail.com', '123456789', 'vu2', '0375235324', 'K4F46tsJdSY3IikkPEvqJjiGALz1', 'dlh_NjZ6RACLgQWU9byT-C:APA91bHmI0NurUGcj2T4xeinhUhwu59pY_OU6ekWmmDsInNglHNgowb3GslpiXsZr19cmrk_YufosQAPL7WWPDbfGoRce4l3QREAzZ5hXFcWIPdPihknTfE', 0),
(19, 'user2@gmail.com', '123456', 'user2', '0613164964', '4BYVPHTD5UNmwQzvC2BgbaMHrK02', 'dauQOYn8SeCibd0Yu_t6rn:APA91bGz-cd4bChD7SDNNtDTHfSeaUoefxvBzE4id2CiULJfA69m4qAGKSV0eSAAJitIxl-vpFYwko3N4g1ibYhR0UV0IgvwVIHWpnTs_slvZLQNx2-ttHE', 0),
(20, 'user3@gmail.com', '123456', 'user3', '0985165113', 'COBBewIZZ7YlDwV3gl8oL3Q9Uy93', 'eQYmiMBjSXeJrRro8ezlt-:APA91bHqfSpQYcdxnDAmqN6nYQCmSW9nTsZuE5ttNj4AcjqnGK8quiKbdyeuTpLKbZhV7IRg2j0_8v0oNMW0MqOSQf4_dLzn6tlzXRXW39z6GPos6gsWSlQ', 0),
(21, 'user6@gmail.com', 'onfirebase', 'user6', '0922113134', 'fARuSN9ptUYS6hRxMsgkxtTabfi2', 'dauQOYn8SeCibd0Yu_t6rn:APA91bGz-cd4bChD7SDNNtDTHfSeaUoefxvBzE4id2CiULJfA69m4qAGKSV0eSAAJitIxl-vpFYwko3N4g1ibYhR0UV0IgvwVIHWpnTs_slvZLQNx2-ttHE', 0),
(22, 'thanh1@gmail.com', 'onfirebase', 'thanh1', '0945434623', 'kbBwLisUFdQkICfl8U2lu5iQyak2', 'dlh_NjZ6RACLgQWU9byT-C:APA91bHmI0NurUGcj2T4xeinhUhwu59pY_OU6ekWmmDsInNglHNgowb3GslpiXsZr19cmrk_YufosQAPL7WWPDbfGoRce4l3QREAzZ5hXFcWIPdPihknTfE', 0),
(23, 'vuuu@gmail.com', 'onfirebase', 'vuuu', '0676134646', 'WAtT0GbKBVhNbXcfFNIwIwCjTXh2', 'dlh_NjZ6RACLgQWU9byT-C:APA91bHmI0NurUGcj2T4xeinhUhwu59pY_OU6ekWmmDsInNglHNgowb3GslpiXsZr19cmrk_YufosQAPL7WWPDbfGoRce4l3QREAzZ5hXFcWIPdPihknTfE', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `donhang`
--
ALTER TABLE `donhang`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `khuyenmai`
--
ALTER TABLE `khuyenmai`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sanpham`
--
ALTER TABLE `sanpham`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sanphammoi`
--
ALTER TABLE `sanphammoi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `donhang`
--
ALTER TABLE `donhang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `khuyenmai`
--
ALTER TABLE `khuyenmai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `sanpham`
--
ALTER TABLE `sanpham`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `sanphammoi`
--
ALTER TABLE `sanphammoi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

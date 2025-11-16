-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th10 20, 2025 lúc 10:39 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `db_2024`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `auth_tokens`
--

CREATE TABLE `auth_tokens` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `selector` varchar(128) NOT NULL,
  `token_hash` varchar(128) NOT NULL,
  `expires` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Địa điểm ven sông'),
(2, 'Công trình giao thông'),
(3, 'Bảo tàng - di tích lịch sử'),
(5, 'DEMO INSERT NGUYEN HOAI TAM');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `cateid` int(11) NOT NULL,
  `img` varchar(255) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `posts`
--

INSERT INTO `posts` (`id`, `title`, `description`, `cateid`, `img`, `date`) VALUES
(1, 'Bến Nhà Rồng – Bảo tàng Hồ Chí Minh', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_1.jpg', '2025-09-09 19:59:49'),
(2, 'Dinh Độc Lập', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_2.jpg', '2025-09-09 19:59:49'),
(3, 'Bảo tàng Chứng tích Chiến tranh', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_3.jpg', '2025-09-09 19:59:49'),
(4, 'Bảo tàng Lịch sử TP.HCM', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_4.jpg', '2025-09-09 19:59:49'),
(5, 'Bảo tàng Mỹ thuật TP.HCM', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_5.jpg', '2025-09-09 19:59:49'),
(6, 'Nhà thờ Đức Bà Sài Gòn', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_6.jpg', '2025-09-09 19:59:49'),
(7, 'Bưu điện Trung tâm Sài Gòn', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_7.jpg', '2025-09-09 19:59:49'),
(8, 'Địa đạo Củ Chi', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_8.jpg', '2025-09-09 19:59:49'),
(9, 'Khu di tích Ngã Ba Giồng', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_9.jpg', '2025-09-09 19:59:49'),
(10, 'Hầm bí mật 1968', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 3, 'BaoTang_10.jpg', '2025-09-09 19:59:49'),
(11, 'Công viên Bạch Đằng', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_1.jpg', '2025-09-09 20:00:58'),
(12, 'Cầu Ba Son', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_2.jpg', '2025-09-09 20:00:58'),
(13, 'Giáo xứ Fatima Bình Triệu', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_3.jpg', '2025-09-09 20:00:58'),
(14, 'Chùa Vĩnh Nghiêm', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_4.jpg', '2025-09-09 20:00:58'),
(15, 'Cầu Khánh Hội', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_5.jpg', '2025-09-09 20:00:58'),
(16, 'Phố ẩm thực Vĩnh Khánh', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_6.jpg', '2025-09-09 20:00:58'),
(17, 'Khu du lịch Bình Quới', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_7.jpg', '2025-09-09 20:00:58'),
(18, 'Bến phà Bình Khánh', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_8.jpg', '2025-09-09 20:00:58'),
(19, 'Cảng Nhà Rồng', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_9.jpg', '2025-09-09 20:00:58'),
(20, 'Quảng trường Thủ Thiêm', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 1, 'DiaDiem_10.jpg', '2025-09-09 20:00:58'),
(21, 'Cầu Sài Gòn', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_1.jpg', '2025-09-09 20:01:59'),
(22, 'Cầu Phú Mỹ', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_2.jpg', '2025-09-09 20:01:59'),
(23, 'Cầu Nguyễn Văn Cừ', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_3.jpg', '2025-09-09 20:01:59'),
(24, 'Cầu Bình Triệu', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_4.jpg', '2025-09-09 20:01:59'),
(25, 'Hầm Thủ Thiêm', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_5.jpg', '2025-09-09 20:01:59'),
(26, 'Cầu Thủ Thiêm 1', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_6.jpg', '2025-09-09 20:01:59'),
(27, 'Cầu Khánh Hội', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_7.jpg', '2025-09-09 20:01:59'),
(28, 'Cầu Mống', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_8.jpg', '2025-09-09 20:01:59'),
(29, 'Cầu Bình Lợi', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_9.jpg', '2025-09-09 20:01:59'),
(30, 'Cầu Thủ Thiêm 2', 'Đây là một địa điểm tiêu biểu của TP.HCM, gắn liền với lịch sử và văn hóa. Nơi này thu hút đông đảo khách tham quan bởi kiến trúc đặc sắc và ý nghĩa tinh thần. Đây cũng là điểm đến quen thuộc của du khách trong và ngoài nước. Giá trị của địa điểm không chỉ nằm ở cảnh quan mà còn ở chiều sâu lịch sử. Hiện nay địa điểm này vẫn được gìn giữ và phát huy giá trị.', 2, 'GiaoThong_10.jpg', '2025-09-09 20:01:59');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `role` int(11) NOT NULL DEFAULT 0,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `name`, `role`, `password`) VALUES
(1, 'nguyenhoaitam', 0, '$2y$10$EHmNkoQDG/eLq39.2aWSvuIFR4CB5UFK0n7Be0eds1mfCbUqkoLem'),
(2, 'nguyenhoaitam123', 0, '$2y$10$3VYci50Zs.orQfKs7gYVUuQzw6zhc/ZvK2q6pTZ2k2527dG/V5SD6'),
(3, 'admin', 1, '$2y$10$bCr2P7Hl8DsmjzBJ3j9qZOWiVyGPYrjyT1GPQkGloyfd/bXQnt5N.');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `auth_tokens`
--
ALTER TABLE `auth_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_auth_users` (`userId`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `auth_tokens`
--
ALTER TABLE `auth_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `auth_tokens`
--
ALTER TABLE `auth_tokens`
  ADD CONSTRAINT `fk_auth_users` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

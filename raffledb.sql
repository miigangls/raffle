-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 19-03-2025 a las 20:00:08
-- Versión del servidor: 10.4.21-MariaDB
-- Versión de PHP: 8.0.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `raffledb`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `admins`
--

CREATE TABLE `admins` (
  `id_admin` int(11) NOT NULL,
  `email_admin` text DEFAULT NULL,
  `password_admin` text DEFAULT NULL,
  `rol_admin` text DEFAULT NULL,
  `permissions_admin` text DEFAULT NULL,
  `token_admin` text DEFAULT NULL,
  `token_exp_admin` text DEFAULT NULL,
  `status_admin` int(11) DEFAULT 1,
  `title_admin` text DEFAULT NULL,
  `symbol_admin` text DEFAULT NULL,
  `font_admin` text DEFAULT NULL,
  `color_admin` text DEFAULT NULL,
  `back_admin` text DEFAULT NULL,
  `scode_admin` text DEFAULT NULL,
  `chatgpt_admin` text DEFAULT NULL,
  `date_created_admin` date DEFAULT NULL,
  `date_updated_admin` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `admins`
--

INSERT INTO `admins` (`id_admin`, `email_admin`, `password_admin`, `rol_admin`, `permissions_admin`, `token_admin`, `token_exp_admin`, `status_admin`, `title_admin`, `symbol_admin`, `font_admin`, `color_admin`, `back_admin`, `scode_admin`, `chatgpt_admin`, `date_created_admin`, `date_updated_admin`) VALUES
(1, 'superadmin@rifamania.com', '$2a$07$azybxcags23425sdg23sdeanQZqjaf6Birm2NvcYTNtJw24CsO5uq', 'superadmin', '{\"todo\":\"on\"}', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NDI0MDE1MDEsImV4cCI6MTc0MjQ4NzkwMSwiZGF0YSI6eyJpZCI6IjEiLCJlbWFpbCI6InN1cGVyYWRtaW5AcmlmYW1hbmlhLmNvbSJ9fQ.AvMgB1qyNtjnAULkfuY4oVo10VwQ1ZHlqHac4yZJqtU', '1742487901', 1, 'RifaMania', '<i class=\"bi bi-amd\"></i>', '<link rel=\"preconnect\" href=\"https://fonts.googleapis.com\">\r\n<link rel=\"preconnect\" href=\"https://fonts.gstatic.com\" crossorigin>\r\n<link href=\"https://fonts.googleapis.com/css2?family=Lato:ital,wght@0,100;0,300;0,400;0,700;0,900;1,100;1,300;1,400;1,700;1,900&display=swap\" rel=\"stylesheet\">', '#440555', 'http://cms.raffle.com/views/assets/files/67cb1905bedef21.jpg', '20ot7c', NULL, '2025-03-06', '2025-03-19 16:25:01'),
(2, 'admin@rifamania.com', '$2a$07$azybxcags23425sdg23sdeanQZqjaf6Birm2NvcYTNtJw24CsO5uq', 'admin', '%7B%22todo%22%3A%22on%22%7D', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NDEzNjQ3MjQsImV4cCI6MTc0MTQ1MTEyNCwiZGF0YSI6eyJpZCI6IjIiLCJlbWFpbCI6ImFkbWluQHJpZmFtYW5pYS5jb20ifX0.EX8MbXT2cfaqQfr3An7KGmzH2oRHSPvz7K1QV1nLFw0', '1741451124', 1, '', '', '', '', '', '', '%7B%7D', '2025-03-07', '2025-03-07 16:25:24'),
(3, 'editor1@rifamania.com', '$2a$07$azybxcags23425sdg23sdeanQZqjaf6Birm2NvcYTNtJw24CsO5uq', 'editor', '%7B%22archivos%22%3A%22on%22%7D', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NDEzNjQ4ODAsImV4cCI6MTc0MTQ1MTI4MCwiZGF0YSI6eyJpZCI6IjMiLCJlbWFpbCI6ImVkaXRvcjFAcmlmYW1hbmlhLmNvbSJ9fQ.Loj9QoQRg-ZLOfOI_gbGyai1tX4o0a45rKrgFRSHdQo', '1741451280', 1, '', '', '', '', '', '', '%7B%7D', '2025-03-07', '2025-03-07 16:28:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clients`
--

CREATE TABLE `clients` (
  `id_client` int(11) NOT NULL,
  `name_client` text DEFAULT NULL,
  `surname_client` text DEFAULT NULL,
  `phone_client` text DEFAULT NULL,
  `email_client` text DEFAULT NULL,
  `numbers_client` text DEFAULT NULL,
  `id_raffle_client` int(11) DEFAULT 0,
  `id_order_client` int(11) DEFAULT 0,
  `date_created_client` date DEFAULT NULL,
  `date_updated_client` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `clients`
--

INSERT INTO `clients` (`id_client`, `name_client`, `surname_client`, `phone_client`, `email_client`, `numbers_client`, `id_raffle_client`, `id_order_client`, `date_created_client`, `date_updated_client`) VALUES
(8, 'Julia', 'Gomez', '+57(123)523-52-43', 'julia@gmail.com', '15,93', 1, 8, '2025-03-19', '2025-03-19 16:29:26'),
(11, 'Lucas', 'Jaramillo', '+57(234)325-23-46', 'lucas@gmail.com', '51,70,83', 1, 11, '2025-03-19', '2025-03-19 17:36:53');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `columns`
--

CREATE TABLE `columns` (
  `id_column` int(11) NOT NULL,
  `id_module_column` int(11) DEFAULT 0,
  `title_column` text DEFAULT NULL,
  `alias_column` text DEFAULT NULL,
  `type_column` text DEFAULT NULL,
  `matrix_column` text DEFAULT NULL,
  `visible_column` int(11) DEFAULT 1,
  `date_created_column` date DEFAULT NULL,
  `date_updated_column` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `columns`
--

INSERT INTO `columns` (`id_column`, `id_module_column`, `title_column`, `alias_column`, `type_column`, `matrix_column`, `visible_column`, `date_created_column`, `date_updated_column`) VALUES
(1, 2, 'rol_admin', 'rol', 'select', 'superadmin,admin,editor', 1, '2025-03-06', '2025-03-06 01:34:48'),
(2, 2, 'permissions_admin', 'permisos', 'object', '', 1, '2025-03-06', '2025-03-06 01:34:48'),
(3, 2, 'email_admin', 'email', 'email', '', 1, '2025-03-06', '2025-03-06 01:34:48'),
(4, 2, 'password_admin', 'pass', 'password', '', 0, '2025-03-06', '2025-03-06 01:34:48'),
(5, 2, 'token_admin', 'token', 'text', '', 0, '2025-03-06', '2025-03-06 01:34:48'),
(6, 2, 'token_exp_admin', 'expiración', 'text', '', 0, '2025-03-06', '2025-03-06 01:34:48'),
(7, 2, 'status_admin', 'estado', 'boolean', '', 1, '2025-03-06', '2025-03-06 01:34:48'),
(8, 2, 'title_admin', 'título', 'text', '', 0, '2025-03-06', '2025-03-06 01:34:48'),
(9, 2, 'symbol_admin', 'simbolo', 'text', '', 0, '2025-03-06', '2025-03-06 01:34:49'),
(10, 2, 'font_admin', 'tipografía', 'text', '', 0, '2025-03-06', '2025-03-06 01:34:49'),
(11, 2, 'color_admin', 'color', 'text', '', 0, '2025-03-06', '2025-03-06 01:34:49'),
(12, 2, 'back_admin', 'fondo', 'text', '', 0, '2025-03-06', '2025-03-06 01:34:49'),
(13, 2, 'scode_admin', 'seguridad', 'text', '', 0, '2025-03-06', '2025-03-06 01:34:49'),
(14, 2, 'chatgpt_admin', 'chatgpt', 'object', '', 0, '2025-03-06', '2025-03-06 01:34:49'),
(17, 6, 'title_template', 'Nombre', 'text', NULL, 1, '2025-03-07', '2025-03-07 16:50:51'),
(18, 6, 'status_template', 'Estado', 'boolean', NULL, 1, '2025-03-07', '2025-03-07 16:50:51'),
(19, 6, 'color0_template', 'Color0', 'color', NULL, 1, '2025-03-07', '2025-03-07 16:50:51'),
(20, 6, 'color1_template', 'Color1', 'color', NULL, 1, '2025-03-07', '2025-03-07 16:50:52'),
(21, 6, 'color2_template', 'Color2', 'color', NULL, 1, '2025-03-07', '2025-03-07 16:50:52'),
(22, 6, 'color3_template', 'Color3', 'color', NULL, 1, '2025-03-07', '2025-03-07 16:50:52'),
(23, 6, 'color4_template', 'Color4', 'color', NULL, 1, '2025-03-07', '2025-03-07 16:50:52'),
(24, 6, 'color5_template', 'Color5', 'color', NULL, 1, '2025-03-07', '2025-03-07 16:50:53'),
(25, 6, 'color6_template', 'Color6', 'color', NULL, 1, '2025-03-07', '2025-03-07 16:50:53'),
(26, 6, 'color7_template', 'Color7', 'color', NULL, 1, '2025-03-07', '2025-03-07 16:50:53'),
(27, 6, 'color8_template', 'Color8', 'color', NULL, 1, '2025-03-07', '2025-03-07 16:50:53'),
(28, 6, 'filters_template', 'Filtros', 'object', NULL, 1, '2025-03-07', '2025-03-07 16:50:53'),
(29, 8, 'title_product', 'Título', 'text', NULL, 1, '2025-03-07', '2025-03-07 20:25:50'),
(30, 8, 'description_product', 'Descripción', 'textarea', NULL, 1, '2025-03-07', '2025-03-07 20:25:50'),
(31, 8, 'img_product', 'Imagen', 'image', NULL, 1, '2025-03-07', '2025-03-07 20:25:50'),
(32, 8, 'video_product', 'Video', 'video', NULL, 1, '2025-03-07', '2025-03-07 20:25:51'),
(33, 10, 'title_gallery', 'Título', 'text', NULL, 1, '2025-03-07', '2025-03-07 20:58:40'),
(34, 10, 'description_gallery', 'Descripción', 'textarea', NULL, 1, '2025-03-07', '2025-03-07 20:58:40'),
(35, 10, 'img_gallery', 'Imagen', 'image', NULL, 1, '2025-03-07', '2025-03-07 20:58:40'),
(36, 10, 'id_product_gallery', 'Producto', 'relations', 'products', 1, '2025-03-07', '2025-03-07 21:00:01'),
(37, 12, 'title_raffle', 'Título', 'text', NULL, 1, '2025-03-07', '2025-03-07 21:22:56'),
(38, 12, 'status_raffle', 'Estado', 'boolean', NULL, 1, '2025-03-07', '2025-03-07 21:40:57'),
(39, 12, 'id_product_raffle', 'Producto', 'relations', 'products', 1, '2025-03-07', '2025-03-07 21:23:20'),
(40, 12, 'text_raffle', 'Texto', 'textarea', NULL, 1, '2025-03-07', '2025-03-07 21:22:57'),
(41, 12, 'end_date_raffle', 'Fecha de Sorteo', 'datetime', NULL, 1, '2025-03-07', '2025-03-07 21:22:57'),
(42, 12, 'location_raffle', 'Locación', 'textarea', NULL, 1, '2025-03-07', '2025-03-07 21:22:57'),
(43, 12, 'numbers_raffle', 'Números', 'array', NULL, 1, '2025-03-07', '2025-03-07 21:22:57'),
(44, 12, 'email_raffle', 'Email', 'email', NULL, 1, '2025-03-07', '2025-03-07 21:22:57'),
(45, 12, 'phone_raffle', 'Celular', 'text', NULL, 1, '2025-03-07', '2025-03-07 21:22:57'),
(46, 12, 'price_raffle', 'Precio', 'money', NULL, 1, '2025-03-07', '2025-03-07 21:22:58'),
(47, 12, 'group_ws_raffle', 'Grupo WS', 'link', NULL, 1, '2025-03-07', '2025-03-07 21:22:58'),
(48, 12, 'video_live_raffle', 'Video en Vivo', 'link', NULL, 1, '2025-03-07', '2025-03-07 21:22:58'),
(49, 12, 'win_raffle', 'Ganador', 'relations', 'clients', 1, '2025-03-07', '2025-03-19 18:37:43'),
(50, 12, 'number_win_raffle', 'Número Ganandor', 'int', NULL, 1, '2025-03-07', '2025-03-07 21:22:58'),
(51, 14, 'question_faq', 'Pregunta', 'textarea', NULL, 1, '2025-03-08', '2025-03-07 23:56:58'),
(52, 14, 'answer_faq', 'Respuesta', 'textarea', NULL, 1, '2025-03-08', '2025-03-07 23:56:58'),
(53, 16, 'name_client', 'Nombre', 'text', NULL, 1, '2025-03-11', '2025-03-11 20:50:19'),
(54, 16, 'surname_client', 'Apellido', 'text', NULL, 1, '2025-03-11', '2025-03-11 20:50:19'),
(55, 16, 'phone_client', 'WhatsApp', 'text', NULL, 1, '2025-03-11', '2025-03-11 20:50:19'),
(56, 16, 'email_client', 'Email', 'email', NULL, 1, '2025-03-11', '2025-03-11 20:50:20'),
(57, 16, 'numbers_client', 'Números', 'array', NULL, 1, '2025-03-11', '2025-03-11 20:50:20'),
(58, 16, 'id_raffle_client', 'Sorteo', 'relations', 'raffles', 1, '2025-03-11', '2025-03-11 21:31:53'),
(59, 18, 'ref_order', 'Referencia', 'text', NULL, 1, '2025-03-11', '2025-03-11 21:06:07'),
(60, 18, 'id_raffle_order', 'Sorteo', 'relations', 'raffles', 1, '2025-03-11', '2025-03-11 21:32:24'),
(61, 18, 'id_client_order', 'Cliente', 'relations', 'clients', 1, '2025-03-11', '2025-03-11 21:32:29'),
(62, 18, 'numbers_order', 'Números', 'array', NULL, 1, '2025-03-11', '2025-03-11 21:06:08'),
(63, 18, 'total_order', 'Total', 'money', NULL, 1, '2025-03-11', '2025-03-11 21:06:08'),
(64, 18, 'method_order', 'Pasarela', 'text', NULL, 1, '2025-03-11', '2025-03-11 21:06:08'),
(65, 18, 'id_pay_order', 'Id Pago', 'text', NULL, 1, '2025-03-11', '2025-03-11 21:06:08'),
(66, 18, 'status_order', 'Estado', 'select', 'PENDING,PAID', 1, '2025-03-11', '2025-03-11 21:32:39'),
(67, 16, 'id_order_client', 'Orden', 'relations', 'orders', 1, '2025-03-11', '2025-03-11 21:31:59'),
(68, 20, 'id_raffle_sale', 'Sorteo', 'relations', 'raffles', 1, '2025-03-11', '2025-03-11 21:33:11'),
(69, 20, 'id_client_sale', 'Cliente', 'relations', 'clients', 1, '2025-03-11', '2025-03-11 21:33:14'),
(70, 20, 'id_order_sale', 'Orden', 'relations', 'orders', 1, '2025-03-11', '2025-03-11 21:33:18'),
(71, 20, 'number_sale', 'Número', 'int', NULL, 1, '2025-03-11', '2025-03-11 21:27:16'),
(72, 20, 'status_sale', 'Estado', 'select', 'PENDING,PAID', 1, '2025-03-11', '2025-03-11 21:33:24');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `faqs`
--

CREATE TABLE `faqs` (
  `id_faq` int(11) NOT NULL,
  `question_faq` text DEFAULT NULL,
  `answer_faq` text DEFAULT NULL,
  `date_created_faq` date DEFAULT NULL,
  `date_updated_faq` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `faqs`
--

INSERT INTO `faqs` (`id_faq`, `question_faq`, `answer_faq`, `date_created_faq`, `date_updated_faq`) VALUES
(1, '%C2%BFC%C3%B3mo+se+realiza+el+deposito+de+fondos%3F', 'Lorem+ipsum%2C+dolor+sit+amet+consectetur+adipisicing+elit.+Temporibus+aliquam+est+illo+adipisci+veritatis+ipsa+ratione+expedita+quibusdam+corporis+quis+omnis+sapiente+autem+laborum%2C+obcaecati+accusamus+in+ducimus+deleniti%2C+laudantium.', '2025-03-08', '2025-03-07 23:57:31'),
(2, '%C2%BFC%C3%B3mo+s%C3%A9+qui%C3%A9n+es+el+ganador%3F', 'Lorem+ipsum+dolor+sit+amet+consectetur+adipisicing+elit.+Animi%2C+perferendis%2C+explicabo.+Quo%2C+sit+accusantium+dolores%2C+dolorum%2C+in+soluta%2C+voluptate+dolor+minus+nesciunt+ipsa+totam+repellendus+obcaecati+illo+placeat+amet+autem.', '2025-03-08', '2025-03-07 23:57:53'),
(3, '%C2%BFCu%C3%A1nto+se+demoran+en+entregar+el+premio%3F', 'Lorem+ipsum+dolor%2C+sit+amet+consectetur+adipisicing%2C+elit.+Fugit+expedita+accusantium+minima+molestiae+libero+harum+numquam+voluptatum+ut+excepturi+adipisci+possimus+perspiciatis+suscipit%2C+voluptates%21+Ipsam+iure+molestiae+earum+recusandae+iste%3F', '2025-03-08', '2025-03-07 23:58:14'),
(4, '%C2%BFC%C3%B3mo+se+entrega+el+premio%3F', 'Lorem+ipsum+dolor%2C+sit+amet+consectetur+adipisicing%2C+elit.+Fugit+expedita+accusantium+minima+molestiae+libero+harum+numquam+voluptatum+ut+excepturi+adipisci+possimus+perspiciatis+suscipit%2C+voluptates%21+Ipsam+iure+molestiae+earum+recusandae+iste%3F', '2025-03-08', '2025-03-07 23:58:27');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `files`
--

CREATE TABLE `files` (
  `id_file` int(11) NOT NULL,
  `id_folder_file` int(11) DEFAULT 0,
  `name_file` text DEFAULT NULL,
  `extension_file` text DEFAULT NULL,
  `type_file` text DEFAULT NULL,
  `size_file` double DEFAULT 0,
  `link_file` text DEFAULT NULL,
  `thumbnail_vimeo_file` text DEFAULT NULL,
  `id_mailchimp_file` text DEFAULT NULL,
  `date_created_file` date DEFAULT NULL,
  `date_updated_file` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `files`
--

INSERT INTO `files` (`id_file`, `id_folder_file`, `name_file`, `extension_file`, `type_file`, `size_file`, `link_file`, `thumbnail_vimeo_file`, `id_mailchimp_file`, `date_created_file`, `date_updated_file`) VALUES
(2, 1, 'oneplus_8_pro_2-wallpaper-1600x900', 'jpg', 'image/jpeg', 149110, 'http://cms.raffle.com/views/assets/files/67cb1905bedef21.jpg', NULL, NULL, '2025-03-07', '2025-03-07 16:04:21'),
(3, 1, 'hero-car', 'png', 'image/png', 96896, 'http://cms.raffle.com/views/assets/files/67cb5697065943.png', NULL, NULL, '2025-03-07', '2025-03-07 20:27:03'),
(4, 1, 'bg', 'mp4', 'video/mp4', 13292671, 'http://cms.raffle.com/views/assets/files/67cb56b64fa1e34.mp4', NULL, NULL, '2025-03-07', '2025-03-07 20:27:34'),
(5, 1, '67bf9cd5d4a9c33', 'jpg', 'image/jpeg', 590159, 'http://cms.raffle.com/views/assets/files/67cb5a3c841ae36.jpg', NULL, NULL, '2025-03-07', '2025-03-07 20:42:36'),
(6, 1, '67bf8bbab362034', 'png', 'image/png', 211036, 'http://cms.raffle.com/views/assets/files/67cb5a58087aa4.png', NULL, NULL, '2025-03-07', '2025-03-07 20:43:04'),
(7, 1, '67bf914143bb39', 'png', 'image/png', 410099, 'http://cms.raffle.com/views/assets/files/67cb5a701ed1f28.png', NULL, NULL, '2025-03-07', '2025-03-07 20:43:28'),
(8, 1, '67bf97f44d90a44', 'png', 'image/png', 1052441, 'http://cms.raffle.com/views/assets/files/67cb5a8860f0f52.png', NULL, NULL, '2025-03-07', '2025-03-07 20:43:52'),
(9, 1, 'slide', 'png', 'image/png', 208655, 'http://cms.raffle.com/views/assets/files/67cb5e3fd9d6743.png', NULL, NULL, '2025-03-07', '2025-03-07 20:59:43'),
(10, 1, '67bf88a17693b21', 'JPG', 'image/jpeg', 202264, 'http://cms.raffle.com/views/assets/files/67cb5f44e4b3a4.JPG', NULL, NULL, '2025-03-07', '2025-03-07 21:04:04'),
(11, 1, '67bf88a17690c21', 'JPG', 'image/jpeg', 209884, 'http://cms.raffle.com/views/assets/files/67cb5f44e4fef4.JPG', NULL, NULL, '2025-03-07', '2025-03-07 21:04:04'),
(12, 1, '67bf88a176b7421', 'JPG', 'image/jpeg', 274384, 'http://cms.raffle.com/views/assets/files/67cb5f44e4fc54.JPG', NULL, NULL, '2025-03-07', '2025-03-07 21:04:04'),
(13, 1, '67bf88a179df821', 'JPG', 'image/jpeg', 278629, 'http://cms.raffle.com/views/assets/files/67cb5f44e25404.JPG', NULL, NULL, '2025-03-07', '2025-03-07 21:04:04'),
(14, 1, '67bf8e3dd5fea17', 'jpg', 'image/jpeg', 131782, 'http://cms.raffle.com/views/assets/files/67cb5fa1f142837.jpg', NULL, NULL, '2025-03-07', '2025-03-07 21:05:38'),
(15, 1, '67bf8e202e89448', 'jpg', 'image/jpeg', 23728, 'http://cms.raffle.com/views/assets/files/67cb5fa1f2b0c37.jpg', NULL, NULL, '2025-03-07', '2025-03-07 21:05:38'),
(16, 1, '67bf944665a8b2', 'jpg', 'image/jpeg', 768502, 'http://cms.raffle.com/views/assets/files/67cb5feace09f50.jpg', NULL, NULL, '2025-03-07', '2025-03-07 21:06:50'),
(17, 1, '67bf944663f3b2', 'jpg', 'image/jpeg', 744436, 'http://cms.raffle.com/views/assets/files/67cb5feaccb2350.jpg', NULL, NULL, '2025-03-07', '2025-03-07 21:06:50'),
(18, 1, '67bf94466465b2', 'jpg', 'image/jpeg', 402723, 'http://cms.raffle.com/views/assets/files/67cb5fead04be50.jpg', NULL, NULL, '2025-03-07', '2025-03-07 21:06:51'),
(19, 1, '67bf9e56c042858', 'jpg', 'image/jpeg', 313465, 'http://cms.raffle.com/views/assets/files/67cb602d5545357.jpg', NULL, NULL, '2025-03-07', '2025-03-07 21:07:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `folders`
--

CREATE TABLE `folders` (
  `id_folder` int(11) NOT NULL,
  `name_folder` text DEFAULT NULL,
  `size_folder` text DEFAULT NULL,
  `total_folder` double DEFAULT 0,
  `max_upload_folder` text DEFAULT NULL,
  `url_folder` text DEFAULT NULL,
  `keys_folder` text DEFAULT NULL,
  `date_created_folder` date DEFAULT NULL,
  `date_updated_folder` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `folders`
--

INSERT INTO `folders` (`id_folder`, `name_folder`, `size_folder`, `total_folder`, `max_upload_folder`, `url_folder`, `keys_folder`, `date_created_folder`, `date_updated_folder`) VALUES
(1, 'Server', '200000000000', 19360864, '500000000', 'http://cms.raffle.com', NULL, '2025-03-06', '2025-03-07 21:07:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `galleries`
--

CREATE TABLE `galleries` (
  `id_gallery` int(11) NOT NULL,
  `title_gallery` text DEFAULT NULL,
  `description_gallery` text DEFAULT NULL,
  `img_gallery` text DEFAULT NULL,
  `id_product_gallery` int(11) DEFAULT 0,
  `date_created_gallery` date DEFAULT NULL,
  `date_updated_gallery` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `galleries`
--

INSERT INTO `galleries` (`id_gallery`, `title_gallery`, `description_gallery`, `img_gallery`, `id_product_gallery`, `date_created_gallery`, `date_updated_gallery`) VALUES
(1, 'The+Breeze+Zodiac', 'Thank+you%2C+Chicago%21', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5e3fd9d6743.png', 1, '2025-03-07', '2025-03-07 21:01:31'),
(2, 'The+Breeze+Zodiac', 'Thank+you%2C+Chicago%21', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5e3fd9d6743.png', 1, '2025-03-07', '2025-03-07 21:01:40'),
(3, 'The Breeze Zodiac', 'Thank you, Mexico!', 'http://cms.raffle.com/views/assets/files/67cb5e3fd9d6743.png', 1, '2025-03-07', '2025-03-07 22:53:40'),
(4, 'Ocean Art', 'Lorem ipsum dolor sit', 'http://cms.raffle.com/views/assets/files/67cb5f44e25404.JPG', 2, '2025-03-07', '2025-03-07 21:04:18'),
(5, 'Ocean+Art', 'Lorem+ipsum+dolor+sit', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5f44e4fc54.JPG', 2, '2025-03-07', '2025-03-07 21:04:29'),
(6, 'Ocean Art', 'Lorem ipsum dolor sit', 'http://cms.raffle.com/views/assets/files/67cb5f44e4fef4.JPG', 2, '2025-03-07', '2025-03-07 21:05:04'),
(7, 'Kit+Electro', 'Amet+consectetur+adipisicing', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5fa1f142837.jpg', 3, '2025-03-07', '2025-03-07 21:05:43'),
(8, 'Kit+Electro', 'Amet+consectetur+adipisicing', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5fa1f2b0c37.jpg', 3, '2025-03-07', '2025-03-07 21:06:07'),
(9, 'Vuelta+al+Mundo', 'Placeat+numquam+debitis+nihil', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5feaccb2350.jpg', 4, '2025-03-07', '2025-03-07 21:06:58'),
(10, 'Vuelta+al+Mundo', 'Placeat+numquam+debitis+nihil', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5feace09f50.jpg', 4, '2025-03-07', '2025-03-07 21:07:12'),
(11, 'Vuelta+al+Mundo', 'Placeat+numquam+debitis+nihil', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5fead04be50.jpg', 4, '2025-03-07', '2025-03-07 21:07:27'),
(12, 'Bolsa+Millonaria', 'Tempora+nulla+incidunt+tempore', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb602d5545357.jpg', 5, '2025-03-07', '2025-03-07 21:08:03');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modules`
--

CREATE TABLE `modules` (
  `id_module` int(11) NOT NULL,
  `id_page_module` int(11) DEFAULT 0,
  `type_module` text DEFAULT NULL,
  `title_module` text DEFAULT NULL,
  `suffix_module` text DEFAULT NULL,
  `content_module` text DEFAULT NULL,
  `width_module` int(11) DEFAULT 100,
  `editable_module` int(11) DEFAULT 1,
  `date_created_module` date DEFAULT NULL,
  `date_updated_module` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `modules`
--

INSERT INTO `modules` (`id_module`, `id_page_module`, `type_module`, `title_module`, `suffix_module`, `content_module`, `width_module`, `editable_module`, `date_created_module`, `date_updated_module`) VALUES
(1, 2, 'breadcrumbs', 'Administradores', NULL, NULL, 100, 1, '2025-03-06', '2025-03-06 01:34:47'),
(2, 2, 'tables', 'admins', 'admin', NULL, 100, 0, '2025-03-06', '2025-03-06 01:34:48'),
(5, 5, 'breadcrumbs', 'plantillas', '', '', 100, 1, '2025-03-07', '2025-03-07 16:42:30'),
(6, 5, 'tables', 'templates', 'template', '', 100, 1, '2025-03-07', '2025-03-07 16:50:50'),
(7, 6, 'breadcrumbs', 'productos', '', '', 100, 1, '2025-03-07', '2025-03-07 20:24:11'),
(8, 6, 'tables', 'products', 'product', '', 100, 1, '2025-03-07', '2025-03-07 20:25:49'),
(9, 7, 'breadcrumbs', 'galerías', '', '', 100, 1, '2025-03-07', '2025-03-07 20:54:40'),
(10, 7, 'tables', 'galleries', 'gallery', '', 100, 1, '2025-03-07', '2025-03-07 20:58:39'),
(11, 8, 'breadcrumbs', 'sorteos', '', '', 100, 1, '2025-03-07', '2025-03-07 21:12:38'),
(12, 8, 'tables', 'raffles', 'raffle', '', 100, 1, '2025-03-07', '2025-03-07 21:22:55'),
(13, 9, 'breadcrumbs', 'preguntas frecuentes', '', '', 100, 1, '2025-03-08', '2025-03-07 23:55:42'),
(14, 9, 'tables', 'faqs', 'faq', '', 100, 1, '2025-03-08', '2025-03-07 23:56:58'),
(15, 10, 'breadcrumbs', 'clientes', '', '', 100, 1, '2025-03-11', '2025-03-11 20:48:34'),
(16, 10, 'tables', 'clients', 'client', '', 100, 1, '2025-03-11', '2025-03-11 20:50:19'),
(17, 11, 'breadcrumbs', 'Órdenes', '', '', 100, 1, '2025-03-11', '2025-03-11 21:02:23'),
(18, 11, 'tables', 'orders', 'order', '', 100, 1, '2025-03-11', '2025-03-11 21:06:07'),
(19, 12, 'breadcrumbs', 'ventas', '', '', 100, 1, '2025-03-11', '2025-03-11 21:18:41'),
(20, 12, 'tables', 'sales', 'sale', '', 100, 1, '2025-03-11', '2025-03-11 21:20:32');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orders`
--

CREATE TABLE `orders` (
  `id_order` int(11) NOT NULL,
  `ref_order` text DEFAULT NULL,
  `id_raffle_order` int(11) DEFAULT 0,
  `id_client_order` int(11) DEFAULT 0,
  `numbers_order` text DEFAULT NULL,
  `total_order` double DEFAULT 0,
  `method_order` text DEFAULT NULL,
  `id_pay_order` text DEFAULT NULL,
  `status_order` text DEFAULT NULL,
  `date_created_order` date DEFAULT NULL,
  `date_updated_order` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `orders`
--

INSERT INTO `orders` (`id_order`, `ref_order`, `id_raffle_order`, `id_client_order`, `numbers_order`, `total_order`, `method_order`, `id_pay_order`, `status_order`, `date_created_order`, `date_updated_order`) VALUES
(8, '571742401766', 1, 8, '15,93', 20, 'dlocal', 'DP-88613', 'PAID', '2025-03-19', '2025-03-19 17:16:13'),
(11, '321742405812', 1, 11, '51,70,83', 30, 'paypal', '6J467999AD2874706', 'PAID', '2025-03-19', '2025-03-19 17:37:32');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pages`
--

CREATE TABLE `pages` (
  `id_page` int(11) NOT NULL,
  `title_page` text DEFAULT NULL,
  `url_page` text DEFAULT NULL,
  `icon_page` text DEFAULT NULL,
  `type_page` text DEFAULT NULL,
  `order_page` int(11) DEFAULT 1,
  `date_created_page` date DEFAULT NULL,
  `date_updated_page` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `pages`
--

INSERT INTO `pages` (`id_page`, `title_page`, `url_page`, `icon_page`, `type_page`, `order_page`, `date_created_page`, `date_updated_page`) VALUES
(1, 'Inicio', 'inicio', 'bi bi-house-door-fill', 'modules', 1, '2025-03-06', '2025-03-06 01:34:47'),
(2, 'Admins', 'admins', 'bi bi-person-fill-gear', 'modules', 3, '2025-03-06', '2025-03-06 02:17:01'),
(3, 'Archivos', 'archivos', 'bi bi-file-earmark-image', 'custom', 2, '2025-03-06', '2025-03-06 02:23:00'),
(5, 'Plantillas', 'plantillas', 'bi bi-filetype-css', 'modules', 4, '2025-03-07', '2025-03-11 21:01:45'),
(6, 'Productos', 'productos', 'bi bi-box2-heart', 'modules', 5, '2025-03-07', '2025-03-11 21:01:45'),
(7, 'Galerías', 'galerias', 'bi bi-images', 'modules', 6, '2025-03-07', '2025-03-11 21:01:45'),
(8, 'Sorteos', 'sorteos', 'bi bi-trophy-fill', 'modules', 7, '2025-03-07', '2025-03-11 21:01:45'),
(9, 'FAQs', 'faqs', 'bi bi-question-circle-fill', 'modules', 11, '2025-03-08', '2025-03-11 21:36:33'),
(10, 'Clientes', 'clientes', 'bi bi-people-fill', 'modules', 8, '2025-03-11', '2025-03-11 21:01:45'),
(11, 'Órdenes', 'ordenes', 'bi bi-cash-stack', 'modules', 9, '2025-03-11', '2025-03-11 21:18:07'),
(12, 'Ventas', 'ventas', 'bi bi-coin', 'modules', 10, '2025-03-11', '2025-03-11 21:36:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `products`
--

CREATE TABLE `products` (
  `id_product` int(11) NOT NULL,
  `title_product` text DEFAULT NULL,
  `description_product` text DEFAULT NULL,
  `img_product` text DEFAULT NULL,
  `video_product` text DEFAULT NULL,
  `date_created_product` date DEFAULT NULL,
  `date_updated_product` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `products`
--

INSERT INTO `products` (`id_product`, `title_product`, `description_product`, `img_product`, `video_product`, `date_created_product`, `date_updated_product`) VALUES
(1, 'The Breeze Zodiac', 'Lorem, ipsum dolor sit amet consectetur, adipisicing elit. Quibusdam perferendis facilis sequi quidem at architecto itaque voluptatibus quaerat sapiente, consequatur harum, amet, dolore laudantium quis ut atque beatae enim natus.', 'http://cms.raffle.com/views/assets/files/67cb5697065943.png', 'http://cms.raffle.com/views/assets/files/67cb56b64fa1e34.mp4', '2025-03-07', '2025-03-07 20:27:54'),
(2, 'Ocean+Art', 'Lorem%2C+ipsum+dolor+sit+amet+consectetur%2C+adipisicing+elit.+Quibusdam+perferendis+facilis+sequi+quidem+at+architecto+itaque+voluptatibus+quaerat+sapiente%2C+consequatur+harum%2C+amet%2C+dolore+laudantium+quis+ut+atque+beatae+enim+natus.', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5a3c841ae36.jpg', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb56b64fa1e34.mp4', '2025-03-07', '2025-03-07 20:42:39'),
(3, 'Kit+Electro', 'Lorem%2C+ipsum+dolor+sit+amet+consectetur%2C+adipisicing+elit.+Quibusdam+perferendis+facilis+sequi+quidem+at+architecto+itaque+voluptatibus+quaerat+sapiente%2C+consequatur+harum%2C+amet%2C+dolore+laudantium+quis+ut+atque+beatae+enim+natus.', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5a58087aa4.png', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb56b64fa1e34.mp4', '2025-03-07', '2025-03-07 20:43:09'),
(4, 'Vuelta+al+Mundo', 'Lorem%2C+ipsum+dolor+sit+amet+consectetur%2C+adipisicing+elit.+Quibusdam+perferendis+facilis+sequi+quidem+at+architecto+itaque+voluptatibus+quaerat+sapiente%2C+consequatur+harum%2C+amet%2C+dolore+laudantium+quis+ut+atque+beatae+enim+natus.', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5a701ed1f28.png', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb56b64fa1e34.mp4', '2025-03-07', '2025-03-07 20:43:36'),
(5, 'Bolsa+Millonaria', 'Lorem%2C+ipsum+dolor+sit+amet+consectetur%2C+adipisicing+elit.+Quibusdam+perferendis+facilis+sequi+quidem+at+architecto+itaque+voluptatibus+quaerat+sapiente%2C+consequatur+harum%2C+amet%2C+dolore+laudantium+quis+ut+atque+beatae+enim+natus.', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb5a8860f0f52.png', 'http%3A%2F%2Fcms.raffle.com%2Fviews%2Fassets%2Ffiles%2F67cb56b64fa1e34.mp4', '2025-03-07', '2025-03-07 20:43:56');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `raffles`
--

CREATE TABLE `raffles` (
  `id_raffle` int(11) NOT NULL,
  `title_raffle` text DEFAULT NULL,
  `status_raffle` int(11) DEFAULT 1,
  `id_product_raffle` int(11) DEFAULT 0,
  `text_raffle` text DEFAULT NULL,
  `end_date_raffle` datetime DEFAULT NULL,
  `location_raffle` text DEFAULT NULL,
  `numbers_raffle` text DEFAULT NULL,
  `email_raffle` text DEFAULT NULL,
  `phone_raffle` text DEFAULT NULL,
  `price_raffle` double DEFAULT 0,
  `group_ws_raffle` text DEFAULT NULL,
  `video_live_raffle` text DEFAULT NULL,
  `win_raffle` int(11) DEFAULT 0,
  `number_win_raffle` int(11) DEFAULT 0,
  `date_created_raffle` date DEFAULT NULL,
  `date_updated_raffle` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `raffles`
--

INSERT INTO `raffles` (`id_raffle`, `title_raffle`, `status_raffle`, `id_product_raffle`, `text_raffle`, `end_date_raffle`, `location_raffle`, `numbers_raffle`, `email_raffle`, `phone_raffle`, `price_raffle`, `group_ws_raffle`, `video_live_raffle`, `win_raffle`, `number_win_raffle`, `date_created_raffle`, `date_updated_raffle`) VALUES
(1, 'The Breeze Zodiac', 1, 1, '¡De Ganar un coche!', '2025-03-29 20:00:00', 'Por las dos últimas cifras de la lotería del Paísita - Canal Teleantioquia', '1,99', 'contacto@rifamania.com', '573215678976', 10, 'https://chat.whatsapp.com/DpENS79fDZP52KsQTTMVU4', 'https://www.youtube.com/embed/C6GUdNUTBtQ?si=QnrxyJHQ-VdX9m6y', 0, 0, '2025-03-07', '2025-03-19 18:59:11'),
(2, 'Ocean Art', 0, 2, '¡De Ganar esta Obra de Arte!', '2025-09-06 20:00:00', 'Por las dos últimas cifras de la lotería del Paísita - Canal Teleantioquia', '1,99', 'contacto@rifamania.com', '573013965432', 20, 'https://chat.whatsapp.com/DpENS79fDZP52KsQTTMVU4', 'https://www.youtube.com/embed/C6GUdNUTBtQ?si=QnrxyJHQ-VdX9m6y', 0, 0, '2025-03-07', '2025-03-19 18:50:45'),
(3, 'Kit Electro', 0, 3, '¡De Ganar este Kit!', '2025-09-06 20:00:00', 'Por las dos últimas cifras de la lotería del Paísita - Canal Teleantioquia', '1,99', 'contacto@rifamania.com', '573013965432', 15, 'https://chat.whatsapp.com/DpENS79fDZP52KsQTTMVU4', 'https://www.youtube.com/embed/C6GUdNUTBtQ?si=QnrxyJHQ-VdX9m6y', 0, 0, '2025-03-07', '2025-03-19 18:50:47'),
(4, 'Vuelta al Mundo', 0, 4, '¡De Ganar una Vuelta al Mundo!', '2025-09-06 20:00:00', 'Por las dos últimas cifras de la lotería del Paísita - Canal Teleantioquia', '1,99', 'contacto@rifamania.com', '573013965432', 19.99, 'https://chat.whatsapp.com/DpENS79fDZP52KsQTTMVU4', 'https://www.youtube.com/embed/C6GUdNUTBtQ?si=QnrxyJHQ-VdX9m6y', 0, 0, '2025-03-07', '2025-03-19 18:50:48'),
(5, 'Bolsa Millonaria', 0, 5, '¡De Ganar $100.000 dólares!', '2025-09-06 20:00:00', 'Por las dos últimas cifras de la lotería del Paísita - Canal Teleantioquia', '10,999', 'contacto@rifamania.com', '573013965432', 200, 'https://chat.whatsapp.com/DpENS79fDZP52KsQTTMVU4', 'https://www.youtube.com/embed/C6GUdNUTBtQ?si=QnrxyJHQ-VdX9m6y', 0, 0, '2025-03-07', '2025-03-19 18:50:50');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sales`
--

CREATE TABLE `sales` (
  `id_sale` int(11) NOT NULL,
  `id_raffle_sale` int(11) DEFAULT 0,
  `id_client_sale` int(11) DEFAULT 0,
  `id_order_sale` int(11) DEFAULT 0,
  `number_sale` int(11) DEFAULT 0,
  `status_sale` text DEFAULT NULL,
  `date_created_sale` date DEFAULT NULL,
  `date_updated_sale` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `sales`
--

INSERT INTO `sales` (`id_sale`, `id_raffle_sale`, `id_client_sale`, `id_order_sale`, `number_sale`, `status_sale`, `date_created_sale`, `date_updated_sale`) VALUES
(15, 1, 8, 8, 15, 'PAID', '2025-03-19', '2025-03-19 17:16:13'),
(16, 1, 8, 8, 93, 'PAID', '2025-03-19', '2025-03-19 17:16:13'),
(23, 1, 11, 11, 51, 'PAID', '2025-03-19', '2025-03-19 17:37:32'),
(24, 1, 11, 11, 70, 'PAID', '2025-03-19', '2025-03-19 17:37:32'),
(25, 1, 11, 11, 83, 'PAID', '2025-03-19', '2025-03-19 17:37:32');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `templates`
--

CREATE TABLE `templates` (
  `id_template` int(11) NOT NULL,
  `title_template` text DEFAULT NULL,
  `status_template` int(11) DEFAULT 1,
  `color0_template` text DEFAULT NULL,
  `color1_template` text DEFAULT NULL,
  `color2_template` text DEFAULT NULL,
  `color3_template` text DEFAULT NULL,
  `color4_template` text DEFAULT NULL,
  `color5_template` text DEFAULT NULL,
  `color6_template` text DEFAULT NULL,
  `color7_template` text DEFAULT NULL,
  `color8_template` text DEFAULT NULL,
  `filters_template` text DEFAULT '{}',
  `date_created_template` date DEFAULT NULL,
  `date_updated_template` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `templates`
--

INSERT INTO `templates` (`id_template`, `title_template`, `status_template`, `color0_template`, `color1_template`, `color2_template`, `color3_template`, `color4_template`, `color5_template`, `color6_template`, `color7_template`, `color8_template`, `filters_template`, `date_created_template`, `date_updated_template`) VALUES
(1, 'Cars', 1, '#ffffff', '#100235', '#360254', '#693df5', '#a83ef5', '#ba2163', '#f02080', '#ec6624', '#ffb200', '{\"hue\":\"0\",\"saturate\":\"100\",\"invert\":\"0\"}', '2025-03-07', '2025-03-11 17:52:10'),
(2, 'Arts', 0, '#000000', '#e8f7ff', '#ffffff', '#aeac9d', '#837e91', '#ffffff', '#d7f8f9', '#00d1ce', '#049d9f', '{\"hue\":\"151\",\"saturate\":\"100\",\"invert\":\"100\"}', '2025-02-26', '2025-03-08 00:15:56'),
(3, 'Electro', 0, '#ffffff', '#001316', '#004458', '#74438c', '#001e30', '#ffffff', '#053648', '#387e66', '#03fcd3', '{\"hue\":\"279\",\"saturate\":\"100\",\"invert\":\"0\"}', '2025-02-26', '2025-03-08 00:18:00'),
(4, 'Travels', 0, '#000000', '#fff0d9', '#ffffff', '#7bc385', '#77def3', '#bee6f4', '#e8ba9c', '#084e4a', '#c18861', '{\"hue\":\"305\",\"saturate\":\"100\",\"invert\":\"100\"}', '2025-02-26', '2025-03-08 00:18:26'),
(5, 'Money', 0, '#ffffff', '#071007', '#515043', '#24451d', '#071007', '#ffffff', '#564f2f', '#387e66', '#d5d0b9', '{\"hue\":\"203\",\"saturate\":\"50\",\"invert\":\"0\"}', '2025-02-26', '2025-03-11 17:52:10'),
(7, 'Bicycles', 0, '#19022c', '#ffeeff', '#ffffff', '#693df5', '#a83ef5', '#f8ddf8', '#a83ef5', '#ec6624', '#87408c', '{\"hue\":\"192\",\"saturate\":\"100\",\"invert\":\"100\"}', '2025-03-07', '2025-03-07 18:58:21');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indices de la tabla `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id_client`);

--
-- Indices de la tabla `columns`
--
ALTER TABLE `columns`
  ADD PRIMARY KEY (`id_column`);

--
-- Indices de la tabla `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id_faq`);

--
-- Indices de la tabla `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id_file`);

--
-- Indices de la tabla `folders`
--
ALTER TABLE `folders`
  ADD PRIMARY KEY (`id_folder`);

--
-- Indices de la tabla `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id_gallery`);

--
-- Indices de la tabla `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id_module`);

--
-- Indices de la tabla `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`);

--
-- Indices de la tabla `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id_page`);

--
-- Indices de la tabla `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id_product`);

--
-- Indices de la tabla `raffles`
--
ALTER TABLE `raffles`
  ADD PRIMARY KEY (`id_raffle`);

--
-- Indices de la tabla `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id_sale`);

--
-- Indices de la tabla `templates`
--
ALTER TABLE `templates`
  ADD PRIMARY KEY (`id_template`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `admins`
--
ALTER TABLE `admins`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `clients`
--
ALTER TABLE `clients`
  MODIFY `id_client` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `columns`
--
ALTER TABLE `columns`
  MODIFY `id_column` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT de la tabla `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id_faq` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `files`
--
ALTER TABLE `files`
  MODIFY `id_file` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `folders`
--
ALTER TABLE `folders`
  MODIFY `id_folder` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `galleries`
--
ALTER TABLE `galleries`
  MODIFY `id_gallery` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `modules`
--
ALTER TABLE `modules`
  MODIFY `id_module` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `orders`
--
ALTER TABLE `orders`
  MODIFY `id_order` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `pages`
--
ALTER TABLE `pages`
  MODIFY `id_page` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `products`
--
ALTER TABLE `products`
  MODIFY `id_product` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `raffles`
--
ALTER TABLE `raffles`
  MODIFY `id_raffle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `sales`
--
ALTER TABLE `sales`
  MODIFY `id_sale` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `templates`
--
ALTER TABLE `templates`
  MODIFY `id_template` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

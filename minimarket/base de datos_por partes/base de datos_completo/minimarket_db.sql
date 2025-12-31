-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-10-2025 a las 20:24:34
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `minimarket_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `categoria_id` int(11) NOT NULL,
  `categoria_nombre` varchar(50) NOT NULL,
  `categoria_descripcion` text DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`categoria_id`, `categoria_nombre`, `categoria_descripcion`, `fecha_creacion`) VALUES
(1, 'Lácteos y Huevos', 'Leche, yogurt, queso, mantequilla, huevos', '2025-10-24 17:54:59'),
(2, 'Abarrotes', 'Arroz, azúcar, fideos, aceite, conservas', '2025-10-24 17:54:59'),
(3, 'Bebidas', 'Refrescos, jugos, agua, cervezas, vinos', '2025-10-24 17:54:59'),
(4, 'Limpieza', 'Detergentes, jabones, desinfectantes', '2025-10-24 17:54:59'),
(5, 'Cuidado Personal', 'Shampoo, pasta dental, desodorantes', '2025-10-24 17:54:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `devolucion`
--

CREATE TABLE `devolucion` (
  `devolucion_id` int(11) NOT NULL,
  `venta_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `motivo` enum('defectuoso','cliente_insatisfecho','error_caja','caducado') NOT NULL,
  `observaciones` text DEFAULT NULL,
  `fecha_devolucion` datetime DEFAULT current_timestamp(),
  `usuario_id` int(11) DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario_historial`
--

CREATE TABLE `inventario_historial` (
  `historial_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `tipo_movimiento` enum('entrada','salida','ajuste') NOT NULL,
  `cantidad` int(11) NOT NULL,
  `cantidad_anterior` int(11) NOT NULL,
  `cantidad_nueva` int(11) NOT NULL,
  `motivo` varchar(100) DEFAULT NULL,
  `referencia` varchar(50) DEFAULT NULL,
  `fecha_movimiento` datetime DEFAULT current_timestamp(),
  `usuario_id` int(11) DEFAULT NULL
) ;

--
-- Volcado de datos para la tabla `inventario_historial`
--

INSERT INTO `inventario_historial` (`historial_id`, `producto_id`, `tipo_movimiento`, `cantidad`, `cantidad_anterior`, `cantidad_nueva`, `motivo`, `referencia`, `fecha_movimiento`, `usuario_id`) VALUES
(1, 1, 'salida', 1, 49, 48, 'venta', 'FINAL-TEST', '2025-10-24 13:33:19', 3),
(2, 5, 'salida', 2, 78, 76, 'venta', 'FINAL-TEST', '2025-10-24 13:33:19', 3),
(3, 11, 'entrada', 40, 0, 40, 'stock_inicial', 'PROD-P0015', '2025-10-24 14:15:59', 1),
(4, 12, 'entrada', 35, 0, 35, 'stock_inicial', 'PROD-P0016', '2025-10-24 14:15:59', 1),
(5, 13, 'entrada', 18, 0, 18, 'stock_inicial', 'PROD-P0017', '2025-10-24 14:15:59', 1),
(6, 14, 'entrada', 50, 0, 50, 'stock_inicial', 'PROD-P0020', '2025-10-24 14:15:59', 1),
(7, 15, 'entrada', 20, 0, 20, 'stock_inicial', 'PROD-P0021', '2025-10-24 14:15:59', 1),
(8, 16, 'entrada', 60, 0, 60, 'stock_inicial', 'PROD-P0023', '2025-10-24 14:15:59', 1),
(9, 31, 'entrada', 15, 0, 15, 'stock_inicial', 'PROD-P0011', '2025-10-24 14:17:06', 1),
(10, 32, 'entrada', 25, 0, 25, 'stock_inicial', 'PROD-P0012', '2025-10-24 14:17:06', 1),
(11, 33, 'entrada', 30, 0, 30, 'stock_inicial', 'PROD-P0013', '2025-10-24 14:17:06', 1),
(12, 34, 'entrada', 20, 0, 20, 'stock_inicial', 'PROD-P0014', '2025-10-24 14:17:06', 1),
(13, 35, 'entrada', 22, 0, 22, 'stock_inicial', 'PROD-P0018', '2025-10-24 14:17:06', 1),
(14, 36, 'entrada', 28, 0, 28, 'stock_inicial', 'PROD-P0019', '2025-10-24 14:17:06', 1),
(15, 51, 'entrada', 15, 0, 15, 'stock_inicial', 'PROD-P0111', '2025-10-24 14:19:11', 1),
(16, 52, 'entrada', 25, 0, 25, 'stock_inicial', 'PROD-P0112', '2025-10-24 14:19:11', 1),
(17, 53, 'entrada', 30, 0, 30, 'stock_inicial', 'PROD-P0113', '2025-10-24 14:19:11', 1),
(18, 54, 'entrada', 20, 0, 20, 'stock_inicial', 'PROD-P0114', '2025-10-24 14:19:11', 1),
(19, 55, 'entrada', 40, 0, 40, 'stock_inicial', 'PROD-P0115', '2025-10-24 14:19:11', 1),
(20, 56, 'entrada', 35, 0, 35, 'stock_inicial', 'PROD-P0116', '2025-10-24 14:19:11', 1),
(21, 57, 'entrada', 18, 0, 18, 'stock_inicial', 'PROD-P0117', '2025-10-24 14:19:11', 1),
(22, 58, 'entrada', 22, 0, 22, 'stock_inicial', 'PROD-P0118', '2025-10-24 14:19:11', 1),
(23, 59, 'entrada', 28, 0, 28, 'stock_inicial', 'PROD-P0119', '2025-10-24 14:19:11', 1),
(24, 60, 'entrada', 50, 0, 50, 'stock_inicial', 'PROD-P0120', '2025-10-24 14:19:11', 1),
(25, 61, 'entrada', 20, 0, 20, 'stock_inicial', 'PROD-P0121', '2025-10-24 14:20:26', 1),
(26, 62, 'entrada', 45, 0, 45, 'stock_inicial', 'PROD-P0122', '2025-10-24 14:20:26', 1),
(27, 63, 'entrada', 60, 0, 60, 'stock_inicial', 'PROD-P0123', '2025-10-24 14:20:26', 1),
(28, 64, 'entrada', 15, 0, 15, 'stock_inicial', 'PROD-P0124', '2025-10-24 14:20:26', 1),
(29, 65, 'entrada', 40, 0, 40, 'stock_inicial', 'PROD-P0125', '2025-10-24 14:20:26', 1),
(30, 66, 'entrada', 25, 0, 25, 'stock_inicial', 'PROD-P0126', '2025-10-24 14:20:26', 1),
(31, 67, 'entrada', 30, 0, 30, 'stock_inicial', 'PROD-P0127', '2025-10-24 14:20:26', 1),
(32, 68, 'entrada', 22, 0, 22, 'stock_inicial', 'PROD-P0128', '2025-10-24 14:20:26', 1),
(33, 69, 'entrada', 28, 0, 28, 'stock_inicial', 'PROD-P0129', '2025-10-24 14:20:26', 1),
(34, 70, 'entrada', 35, 0, 35, 'stock_inicial', 'PROD-P0130', '2025-10-24 14:20:26', 1),
(35, 3, 'salida', 2, 98, 96, 'venta', 'V0001', '2025-10-24 14:25:25', 3),
(36, 5, 'salida', 1, 77, 76, 'venta', 'V0001', '2025-10-24 14:25:25', 3),
(37, 8, 'salida', 1, 34, 33, 'venta', 'V0001', '2025-10-24 14:25:25', 3),
(38, 10, 'salida', 2, 68, 66, 'venta', 'V0001', '2025-10-24 14:25:25', 3),
(39, 1, 'salida', 1, 48, 47, 'venta', 'V0001', '2025-10-24 14:25:25', 3),
(40, 1, 'salida', 1, 47, 46, 'venta', 'V0002', '2025-10-24 14:25:25', 4),
(41, 4, 'salida', 1, 39, 38, 'venta', 'V0002', '2025-10-24 14:25:25', 4),
(42, 6, 'salida', 2, 73, 71, 'venta', 'V0002', '2025-10-24 14:25:25', 4),
(43, 9, 'salida', 3, 42, 39, 'venta', 'V0002', '2025-10-24 14:25:25', 4),
(44, 2, 'salida', 1, 29, 28, 'venta', 'V0002', '2025-10-24 14:25:25', 4),
(45, 7, 'salida', 1, 59, 58, 'venta', 'V0002', '2025-10-24 14:25:25', 4),
(46, 10, 'salida', 1, 67, 66, 'venta', 'V0002', '2025-10-24 14:25:25', 4),
(47, 2, 'salida', 1, 28, 27, 'venta', 'V0003', '2025-10-24 14:25:25', 3),
(48, 7, 'salida', 1, 58, 57, 'venta', 'V0003', '2025-10-24 14:25:25', 3),
(49, 5, 'salida', 1, 76, 75, 'venta', 'V0003', '2025-10-24 14:25:25', 3),
(50, 8, 'salida', 1, 33, 32, 'venta', 'V0003', '2025-10-24 14:25:25', 3),
(51, 3, 'salida', 3, 95, 92, 'venta', 'V0005', '2025-10-24 14:25:25', 4),
(52, 5, 'salida', 2, 74, 72, 'venta', 'V0005', '2025-10-24 14:25:25', 4),
(53, 8, 'salida', 2, 31, 29, 'venta', 'V0005', '2025-10-24 14:25:25', 4),
(54, 10, 'salida', 3, 64, 61, 'venta', 'V0005', '2025-10-24 14:25:25', 4),
(55, 1, 'salida', 2, 45, 43, 'venta', 'V0005', '2025-10-24 14:25:25', 4),
(56, 4, 'salida', 1, 38, 37, 'venta', 'V0005', '2025-10-24 14:25:25', 4),
(57, 6, 'salida', 1, 72, 71, 'venta', 'V0005', '2025-10-24 14:25:25', 4),
(58, 4, 'salida', 1, 37, 36, 'venta', 'V0006', '2025-10-24 14:25:25', 3),
(59, 6, 'salida', 1, 71, 70, 'venta', 'V0006', '2025-10-24 14:25:25', 3),
(60, 9, 'salida', 2, 40, 38, 'venta', 'V0006', '2025-10-24 14:25:25', 3),
(61, 2, 'salida', 1, 27, 26, 'venta', 'V0006', '2025-10-24 14:25:25', 3),
(62, 7, 'salida', 1, 57, 56, 'venta', 'V0006', '2025-10-24 14:25:25', 3),
(63, 1, 'salida', 2, 43, 41, 'venta', 'V0008', '2025-10-24 14:25:25', 4),
(64, 5, 'salida', 1, 73, 72, 'venta', 'V0008', '2025-10-24 14:25:25', 4),
(65, 7, 'salida', 1, 56, 55, 'venta', 'V0008', '2025-10-24 14:25:25', 4),
(66, 8, 'salida', 1, 30, 29, 'venta', 'V0008', '2025-10-24 14:25:25', 4),
(67, 10, 'salida', 2, 62, 60, 'venta', 'V0008', '2025-10-24 14:25:25', 4),
(68, 3, 'salida', 1, 94, 93, 'venta', 'V0008', '2025-10-24 14:25:25', 4),
(69, 6, 'salida', 1, 70, 69, 'venta', 'V0008', '2025-10-24 14:25:25', 4),
(70, 3, 'salida', 1, 93, 92, 'venta', 'V0009', '2025-10-24 14:25:25', 3),
(71, 6, 'salida', 2, 68, 66, 'venta', 'V0009', '2025-10-24 14:25:25', 3),
(72, 8, 'salida', 1, 29, 28, 'venta', 'V0009', '2025-10-24 14:25:25', 3),
(73, 10, 'salida', 1, 61, 60, 'venta', 'V0009', '2025-10-24 14:25:25', 3),
(74, 1, 'salida', 1, 42, 41, 'venta', 'V0009', '2025-10-24 14:25:25', 3),
(75, 4, 'salida', 1, 36, 35, 'venta', 'V0009', '2025-10-24 14:25:25', 3),
(76, 3, 'salida', 2, 91, 89, 'venta', 'V0001', '2025-10-24 14:26:24', 3),
(77, 5, 'salida', 1, 72, 71, 'venta', 'V0001', '2025-10-24 14:26:24', 3),
(78, 8, 'salida', 1, 28, 27, 'venta', 'V0001', '2025-10-24 14:26:24', 3),
(79, 10, 'salida', 2, 59, 57, 'venta', 'V0001', '2025-10-24 14:26:24', 3),
(80, 1, 'salida', 1, 41, 40, 'venta', 'V0001', '2025-10-24 14:26:24', 3),
(81, 1, 'salida', 1, 40, 39, 'venta', 'V0002', '2025-10-24 14:26:24', 4),
(82, 4, 'salida', 1, 35, 34, 'venta', 'V0002', '2025-10-24 14:26:24', 4),
(83, 6, 'salida', 2, 66, 64, 'venta', 'V0002', '2025-10-24 14:26:24', 4),
(84, 9, 'salida', 3, 37, 34, 'venta', 'V0002', '2025-10-24 14:26:24', 4),
(85, 2, 'salida', 1, 26, 25, 'venta', 'V0002', '2025-10-24 14:26:24', 4),
(86, 2, 'salida', 1, 25, 24, 'venta', 'V0003', '2025-10-24 14:26:24', 3),
(87, 7, 'salida', 1, 55, 54, 'venta', 'V0003', '2025-10-24 14:26:24', 3),
(88, 5, 'salida', 1, 71, 70, 'venta', 'V0003', '2025-10-24 14:26:24', 3),
(89, 8, 'salida', 1, 27, 26, 'venta', 'V0003', '2025-10-24 14:26:24', 3),
(90, 3, 'salida', 3, 88, 85, 'venta', 'V0005', '2025-10-24 14:26:24', 4),
(91, 5, 'salida', 2, 69, 67, 'venta', 'V0005', '2025-10-24 14:26:24', 4),
(92, 8, 'salida', 2, 25, 23, 'venta', 'V0005', '2025-10-24 14:26:24', 4),
(93, 10, 'salida', 3, 56, 53, 'venta', 'V0005', '2025-10-24 14:26:24', 4),
(94, 4, 'salida', 1, 34, 33, 'venta', 'V0006', '2025-10-24 14:26:24', 3),
(95, 6, 'salida', 1, 65, 64, 'venta', 'V0006', '2025-10-24 14:26:24', 3),
(96, 9, 'salida', 2, 35, 33, 'venta', 'V0006', '2025-10-24 14:26:24', 3),
(97, 2, 'salida', 1, 24, 23, 'venta', 'V0006', '2025-10-24 14:26:24', 3),
(98, 1, 'salida', 2, 38, 36, 'venta', 'V0008', '2025-10-24 14:26:24', 4),
(99, 5, 'salida', 1, 68, 67, 'venta', 'V0008', '2025-10-24 14:26:24', 4),
(100, 7, 'salida', 1, 54, 53, 'venta', 'V0008', '2025-10-24 14:26:24', 4),
(101, 8, 'salida', 1, 24, 23, 'venta', 'V0008', '2025-10-24 14:26:24', 4),
(102, 3, 'salida', 1, 87, 86, 'venta', 'V0009', '2025-10-24 14:26:24', 3),
(103, 6, 'salida', 2, 63, 61, 'venta', 'V0009', '2025-10-24 14:26:24', 3),
(104, 8, 'salida', 1, 23, 22, 'venta', 'V0009', '2025-10-24 14:26:24', 3),
(105, 10, 'salida', 1, 55, 54, 'venta', 'V0009', '2025-10-24 14:26:24', 3),
(106, 3, 'salida', 2, 85, 83, 'venta', 'V1003', '2025-10-24 14:29:54', 3),
(107, 5, 'salida', 1, 67, 66, 'venta', 'V1003', '2025-10-24 14:29:54', 3),
(108, 8, 'salida', 1, 22, 21, 'venta', 'V1003', '2025-10-24 14:29:54', 3),
(109, 10, 'salida', 2, 53, 51, 'venta', 'V1003', '2025-10-24 14:29:54', 3),
(110, 1, 'salida', 1, 37, 36, 'venta', 'V1003', '2025-10-24 14:29:54', 3),
(111, 1, 'salida', 1, 36, 35, 'venta', 'V1004', '2025-10-24 14:29:54', 4),
(112, 4, 'salida', 1, 33, 32, 'venta', 'V1004', '2025-10-24 14:29:54', 4),
(113, 6, 'salida', 2, 61, 59, 'venta', 'V1004', '2025-10-24 14:29:54', 4),
(114, 9, 'salida', 3, 32, 29, 'venta', 'V1004', '2025-10-24 14:29:54', 4),
(115, 2, 'salida', 1, 23, 22, 'venta', 'V1004', '2025-10-24 14:29:54', 4),
(116, 2, 'salida', 1, 22, 21, 'venta', 'V1005', '2025-10-24 14:29:54', 3),
(117, 7, 'salida', 1, 53, 52, 'venta', 'V1005', '2025-10-24 14:29:54', 3),
(118, 5, 'salida', 1, 66, 65, 'venta', 'V1005', '2025-10-24 14:29:54', 3),
(119, 8, 'salida', 1, 21, 20, 'venta', 'V1005', '2025-10-24 14:29:54', 3),
(120, 3, 'salida', 3, 82, 79, 'venta', 'V1006', '2025-10-24 14:29:54', 4),
(121, 5, 'salida', 2, 64, 62, 'venta', 'V1006', '2025-10-24 14:29:54', 4),
(122, 8, 'salida', 2, 19, 17, 'venta', 'V1006', '2025-10-24 14:29:54', 4),
(123, 10, 'salida', 3, 50, 47, 'venta', 'V1006', '2025-10-24 14:29:54', 4),
(124, 4, 'salida', 1, 32, 31, 'venta', 'V1007', '2025-10-24 14:29:54', 3),
(125, 6, 'salida', 1, 60, 59, 'venta', 'V1007', '2025-10-24 14:29:54', 3),
(126, 9, 'salida', 2, 30, 28, 'venta', 'V1007', '2025-10-24 14:29:54', 3),
(127, 2, 'salida', 1, 21, 20, 'venta', 'V1007', '2025-10-24 14:29:54', 3),
(128, 7, 'salida', 1, 52, 51, 'venta', 'V1007', '2025-10-24 14:29:54', 3),
(129, 1, 'salida', 2, 34, 32, 'venta', 'V1008', '2025-10-24 14:29:54', 4),
(130, 5, 'salida', 1, 63, 62, 'venta', 'V1008', '2025-10-24 14:29:54', 4),
(131, 7, 'salida', 1, 51, 50, 'venta', 'V1008', '2025-10-24 14:29:54', 4),
(132, 8, 'salida', 1, 18, 17, 'venta', 'V1008', '2025-10-24 14:29:54', 4),
(133, 10, 'salida', 2, 48, 46, 'venta', 'V1008', '2025-10-24 14:29:54', 4),
(134, 3, 'salida', 1, 81, 80, 'venta', 'V1009', '2025-10-24 14:29:54', 3),
(135, 6, 'salida', 2, 58, 56, 'venta', 'V1009', '2025-10-24 14:29:54', 3),
(136, 8, 'salida', 1, 17, 16, 'venta', 'V1009', '2025-10-24 14:29:54', 3),
(137, 10, 'salida', 1, 47, 46, 'venta', 'V1009', '2025-10-24 14:29:54', 3),
(138, 1, 'salida', 1, 33, 32, 'venta', 'V1009', '2025-10-24 14:29:54', 3),
(139, 4, 'salida', 2, 30, 28, 'venta', 'V1010', '2025-10-24 14:29:54', 4),
(140, 5, 'salida', 3, 60, 57, 'venta', 'V1010', '2025-10-24 14:29:54', 4),
(141, 9, 'salida', 1, 29, 28, 'venta', 'V1010', '2025-10-24 14:29:54', 4),
(142, 2, 'salida', 1, 20, 19, 'venta', 'V1010', '2025-10-24 14:29:54', 4),
(143, 7, 'salida', 1, 50, 49, 'venta', 'V1010', '2025-10-24 14:29:54', 4),
(144, 10, 'salida', 1, 46, 45, 'venta', 'V20251024232151', '2025-10-24 16:21:51', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marca`
--

CREATE TABLE `marca` (
  `marca_id` int(11) NOT NULL,
  `marca_nombre` varchar(50) NOT NULL,
  `proveedor_id` int(11) DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `marca`
--

INSERT INTO `marca` (`marca_id`, `marca_nombre`, `proveedor_id`, `fecha_registro`) VALUES
(1, 'Gloria', 1, '2025-10-24 17:54:59'),
(2, 'Nestlé', 1, '2025-10-24 17:54:59'),
(3, 'Laive', 1, '2025-10-24 17:54:59'),
(4, 'Alicorp', 2, '2025-10-24 17:54:59'),
(5, 'Primor', 2, '2025-10-24 17:54:59'),
(6, 'Coca Cola', 3, '2025-10-24 17:54:59'),
(7, 'Inca Kola', 3, '2025-10-24 17:54:59'),
(8, 'Unilever', 4, '2025-10-24 17:54:59'),
(9, 'Dove', 4, '2025-10-24 17:54:59'),
(10, 'Local', 5, '2025-10-24 17:54:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `producto_id` int(11) NOT NULL,
  `producto_codigo` varchar(30) NOT NULL,
  `producto_nombre` varchar(100) NOT NULL,
  `producto_descripcion` text DEFAULT NULL,
  `producto_categoria` varchar(50) NOT NULL,
  `producto_unidad` varchar(20) NOT NULL,
  `producto_precio_compra` decimal(10,2) NOT NULL,
  `producto_precio_venta` decimal(10,2) NOT NULL,
  `producto_stock` int(11) NOT NULL DEFAULT 0,
  `stock_minimo` int(11) NOT NULL DEFAULT 5,
  `producto_activo` tinyint(1) DEFAULT 1,
  `marca_id` int(11) NOT NULL,
  `proveedor_id` int(11) DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `categoria_id` int(11) DEFAULT NULL
) ;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`producto_id`, `producto_codigo`, `producto_nombre`, `producto_descripcion`, `producto_categoria`, `producto_unidad`, `producto_precio_compra`, `producto_precio_venta`, `producto_stock`, `stock_minimo`, `producto_activo`, `marca_id`, `proveedor_id`, `fecha_creacion`, `fecha_actualizacion`, `categoria_id`) VALUES
(1, 'P0001', 'Leche Gloria Entera 1L', NULL, 'Lácteos y Huevos', 'unidad', 3.20, 4.50, 33, 5, 1, 1, NULL, '2025-10-24 17:54:59', '2025-10-24 19:29:54', NULL),
(2, 'P0002', 'Yogurt Gloria Fresa 1KG', NULL, 'Lácteos y Huevos', 'unidad', 5.80, 8.00, 20, 5, 1, 1, NULL, '2025-10-24 17:54:59', '2025-10-24 19:29:54', NULL),
(3, 'P0003', 'Arroz Costeño 1KG', NULL, 'Abarrotes', 'paquete', 2.50, 3.80, 81, 5, 1, 4, NULL, '2025-10-24 17:54:59', '2025-10-24 19:29:54', NULL),
(4, 'P0004', 'Aceite Primor 1L', NULL, 'Abarrotes', 'botella', 8.00, 11.00, 30, 5, 1, 5, NULL, '2025-10-24 17:54:59', '2025-10-24 19:29:54', NULL),
(5, 'P0005', 'Coca Cola 1.5L', NULL, 'Bebidas', 'botella', 3.50, 5.50, 60, 5, 1, 6, NULL, '2025-10-24 17:54:59', '2025-10-24 19:29:54', NULL),
(6, 'P0006', 'Inca Kola 1L', NULL, 'Bebidas', 'botella', 2.80, 4.50, 58, 5, 1, 7, NULL, '2025-10-24 17:54:59', '2025-10-24 19:29:54', NULL),
(7, 'P0007', 'Detergente Bolívar 500G', NULL, 'Limpieza', 'paquete', 4.50, 6.80, 50, 5, 1, 4, NULL, '2025-10-24 17:54:59', '2025-10-24 19:29:54', NULL),
(8, 'P0008', 'Shampoo Dove 400ML', NULL, 'Cuidado Personal', 'botella', 8.50, 12.50, 17, 5, 1, 9, NULL, '2025-10-24 17:54:59', '2025-10-24 19:29:54', NULL),
(9, 'P0009', 'Pasta Dental Colgate 75ML', NULL, 'Cuidado Personal', 'tubo', 3.80, 6.00, 29, 5, 1, 4, NULL, '2025-10-24 17:54:59', '2025-10-24 19:29:54', NULL),
(10, 'P0010', 'Galletas Soda V 180G', NULL, 'Abarrotes', 'paquete', 2.20, 3.50, 45, 5, 1, 4, NULL, '2025-10-24 17:54:59', '2025-10-24 21:21:51', NULL),
(11, 'P0015', 'Manzana Roja', 'Manzana roja importada', 'Frutas y Verduras', 'kilo', 3.80, 6.00, 40, 10, 1, 10, 5, '2025-10-24 19:15:59', '2025-10-24 19:15:59', NULL),
(12, 'P0016', 'Plátano de Seda', 'Plátano orgánico', 'Frutas y Verduras', 'kilo', 2.50, 4.00, 35, 8, 1, 10, 5, '2025-10-24 19:15:59', '2025-10-24 19:15:59', NULL),
(13, 'P0017', 'Leche de Almendras', 'Leche vegetal de almendras', 'Lácteos Alternativos', 'litro', 6.50, 9.50, 18, 5, 1, 2, 1, '2025-10-24 19:15:59', '2025-10-24 19:15:59', NULL),
(14, 'P0020', 'Cerveza Cusqueña', 'Cerveza rubia botella 620ml', 'Bebidas Alcohólicas', 'botella', 4.50, 7.50, 50, 15, 1, 10, 3, '2025-10-24 19:15:59', '2025-10-24 19:15:59', NULL),
(15, 'P0021', 'Vino Tinto Tacama', 'Vino tinto selección', 'Bebidas Alcohólicas', 'botella', 18.00, 25.00, 20, 5, 1, 10, 3, '2025-10-24 19:15:59', '2025-10-24 19:15:59', NULL),
(16, 'P0023', 'Caramelos Surtidos', 'Mezcla de caramelos de frutas', 'Dulces y Chocolates', 'bolsa', 3.20, 5.00, 60, 20, 1, 10, 5, '2025-10-24 19:15:59', '2025-10-24 19:15:59', NULL),
(31, 'P0011', 'Pollo Entero San Fernando', 'Pollo entero fresco', 'Carnes y Embutidos', 'unidad', 12.00, 16.00, 15, 3, 1, 10, 5, '2025-10-24 19:17:06', '2025-10-24 19:17:06', NULL),
(32, 'P0012', 'Jamón de Pavo', 'Jamón de pavo en rebanadas', 'Carnes y Embutidos', 'paquete', 8.50, 12.00, 25, 5, 1, 10, 5, '2025-10-24 19:17:06', '2025-10-24 19:17:06', NULL),
(33, 'P0013', 'Pan de Molde Bimbo', 'Pan de molde integral', 'Panadería y Pastelería', 'paquete', 4.20, 6.50, 30, 8, 1, 10, 5, '2025-10-24 19:17:06', '2025-10-24 19:17:06', NULL),
(34, 'P0014', 'Croissants', 'Croissants de mantequilla', 'Panadería y Pastelería', 'paquete', 3.50, 5.50, 20, 5, 1, 10, 5, '2025-10-24 19:17:06', '2025-10-24 19:17:06', NULL),
(35, 'P0018', 'Hamburguesas de Res', 'Hamburguesas de res congeladas', 'Congelados', 'paquete', 7.80, 11.50, 22, 6, 1, 10, 5, '2025-10-24 19:17:06', '2025-10-24 19:17:06', NULL),
(36, 'P0019', 'Papas Fritas Congeladas', 'Papas fritas para freír', 'Congelados', 'paquete', 5.20, 8.00, 28, 7, 1, 10, 5, '2025-10-24 19:17:06', '2025-10-24 19:17:06', NULL),
(51, 'P0111', 'Pollo Entero San Fernando', 'Pollo entero fresco', 'Carnes y Embutidos', 'unidad', 12.00, 16.00, 15, 3, 1, 10, 5, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(52, 'P0112', 'Jamón de Pavo', 'Jamón de pavo en rebanadas', 'Carnes y Embutidos', 'paquete', 8.50, 12.00, 25, 5, 1, 10, 5, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(53, 'P0113', 'Pan de Molde Bimbo', 'Pan de molde integral', 'Panadería y Pastelería', 'paquete', 4.20, 6.50, 30, 8, 1, 10, 5, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(54, 'P0114', 'Croissants', 'Croissants de mantequilla', 'Panadería y Pastelería', 'paquete', 3.50, 5.50, 20, 5, 1, 10, 5, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(55, 'P0115', 'Manzana Roja', 'Manzana roja importada', 'Frutas y Verduras', 'kilo', 3.80, 6.00, 40, 10, 1, 10, 5, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(56, 'P0116', 'Plátano de Seda', 'Plátano orgánico', 'Frutas y Verduras', 'kilo', 2.50, 4.00, 35, 8, 1, 10, 5, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(57, 'P0117', 'Leche de Almendras', 'Leche vegetal de almendras', 'Lácteos Alternativos', 'litro', 6.50, 9.50, 18, 5, 1, 2, 1, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(58, 'P0118', 'Hamburguesas de Res', 'Hamburguesas de res congeladas', 'Congelados', 'paquete', 7.80, 11.50, 22, 6, 1, 10, 5, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(59, 'P0119', 'Papas Fritas Congeladas', 'Papas fritas para freír', 'Congelados', 'paquete', 5.20, 8.00, 28, 7, 1, 10, 5, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(60, 'P0120', 'Cerveza Cusqueña', 'Cerveza rubia botella 620ml', 'Bebidas Alcohólicas', 'botella', 4.50, 7.50, 50, 15, 1, 10, 3, '2025-10-24 19:19:11', '2025-10-24 19:19:11', NULL),
(61, 'P0121', 'Vino Tinto Tacama', 'Vino tinto selección', 'Bebidas Alcohólicas', 'botella', 18.00, 25.00, 20, 5, 1, 10, 3, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL),
(62, 'P0122', 'Chocolate La Iberica', 'Tableta de chocolate 50% cacao', 'Dulces y Chocolates', 'unidad', 4.80, 7.50, 45, 12, 1, 10, 5, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL),
(63, 'P0123', 'Caramelos Surtidos', 'Mezcla de caramelos de frutas', 'Dulces y Chocolates', 'bolsa', 3.20, 5.00, 60, 20, 1, 10, 5, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL),
(64, 'P0124', 'Alimento para Perro Pedigree', 'Alimento adulto raza pequeña', 'Mascotas', 'bolsa', 25.00, 35.00, 15, 4, 1, 10, 5, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL),
(65, 'P0125', 'Alimento para Gato Whiskas', 'Alimento húmedo para gatos', 'Mascotas', 'lata', 2.80, 4.50, 40, 10, 1, 10, 5, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL),
(66, 'P0126', 'Detergente Líquido Cif', 'Detergente para ropa', 'Limpieza', 'botella', 7.50, 11.00, 25, 6, 1, 4, 4, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL),
(67, 'P0127', 'Desinfectante Ayudín', 'Desinfectante multiusos', 'Limpieza', 'botella', 5.80, 8.50, 30, 8, 1, 4, 4, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL),
(68, 'P0128', 'Shampoo Head & Shoulders', 'Shampoo anticaspa', 'Cuidado Personal', 'botella', 9.20, 14.00, 22, 5, 1, 4, 4, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL),
(69, 'P0129', 'Crema Corporal Nivea', 'Crema hidratante para cuerpo', 'Cuidado Personal', 'frasco', 6.50, 10.00, 28, 7, 1, 4, 4, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL),
(70, 'P0130', 'Jugo de Naranja Frugos', 'Jugo de naranja natural', 'Bebidas', 'caja', 4.20, 6.50, 35, 10, 1, 4, 3, '2025-10-24 19:20:26', '2025-10-24 19:20:26', NULL);

--
-- Disparadores `producto`
--
DELIMITER $$
CREATE TRIGGER `after_producto_insert` AFTER INSERT ON `producto` FOR EACH ROW BEGIN
    INSERT INTO inventario_historial (
        producto_id, 
        tipo_movimiento, 
        cantidad, 
        cantidad_anterior, 
        cantidad_nueva, 
        motivo, 
        referencia,
        usuario_id
    )
    VALUES (
        NEW.producto_id, 
        'entrada', 
        NEW.producto_stock, 
        0, 
        NEW.producto_stock, 
        'stock_inicial', 
        CONCAT('PROD-', NEW.producto_codigo),
        1
    );
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `prevent_compra_proveedor_inactivo` BEFORE INSERT ON `producto` FOR EACH ROW BEGIN
    DECLARE v_proveedor_activo BOOLEAN;
    
    IF NEW.proveedor_id IS NOT NULL THEN
        SELECT proveedor_activo INTO v_proveedor_activo 
        FROM proveedor 
        WHERE proveedor_id = NEW.proveedor_id;
        
        IF v_proveedor_activo = FALSE THEN
            SIGNAL SQLSTATE '45000' 
            SET MESSAGE_TEXT = 'No se puede agregar producto de proveedor inactivo';
        END IF;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `update_producto_agotado` BEFORE UPDATE ON `producto` FOR EACH ROW BEGIN
    IF NEW.producto_stock = 0 AND OLD.producto_stock > 0 THEN
        SET NEW.producto_activo = 0;
    END IF;
    
    IF NEW.producto_stock > 0 AND OLD.producto_activo = 0 THEN
        SET NEW.producto_activo = 1;
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `proveedor_id` int(11) NOT NULL,
  `proveedor_nombre` varchar(100) NOT NULL,
  `proveedor_ruc` varchar(20) DEFAULT NULL,
  `proveedor_telefono` varchar(15) DEFAULT NULL,
  `proveedor_direccion` text DEFAULT NULL,
  `proveedor_email` varchar(100) DEFAULT NULL,
  `proveedor_activo` tinyint(1) DEFAULT 1,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`proveedor_id`, `proveedor_nombre`, `proveedor_ruc`, `proveedor_telefono`, `proveedor_direccion`, `proveedor_email`, `proveedor_activo`, `fecha_registro`) VALUES
(1, 'Gloria SA', '20100055555', '014215000', 'Av. Argentina 4793, Callao', NULL, 1, '2025-10-24 17:54:59'),
(2, 'Alicorp SA', '20100066666', '014200100', 'Av. Argentina 4793, Callao', NULL, 1, '2025-10-24 17:54:59'),
(3, 'Coca-Cola Perú', '20100099999', '014170000', 'Av. Juan de Arona 151, Lima', NULL, 1, '2025-10-24 17:54:59'),
(4, 'Unilever Perú', '20100100000', '014165000', 'Av. República de Panamá 3055, Lima', NULL, 1, '2025-10-24 17:54:59'),
(5, 'Proveedor Local', '20100111111', '014444444', 'Mercado Central de Lima', NULL, 1, '2025-10-24 17:54:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `usuario_id` int(11) NOT NULL,
  `usuario_nombre` varchar(50) NOT NULL,
  `usuario_apellido` varchar(50) NOT NULL,
  `usuario_email` varchar(100) NOT NULL,
  `usuario_usuario` varchar(30) NOT NULL,
  `usuario_clave` varchar(255) NOT NULL,
  `usuario_rol` enum('cajero','supervisor','admin') NOT NULL DEFAULT 'cajero',
  `usuario_activo` tinyint(1) DEFAULT 1,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`usuario_id`, `usuario_nombre`, `usuario_apellido`, `usuario_email`, `usuario_usuario`, `usuario_clave`, `usuario_rol`, `usuario_activo`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 'Pilar', 'Quenallata', 'pilar.quenallata@minimarket.com', 'pquenallata', 'clave123', 'admin', 1, '2025-10-24 17:54:59', '2025-10-24 18:24:17'),
(2, 'Carlos', 'Rodríguez', 'carlos.rodriguez@minimarket.com', 'crodriguez', 'clave123', 'supervisor', 1, '2025-10-24 17:54:59', '2025-10-24 17:54:59'),
(3, 'Blanquita', 'Flores', 'blanquita.flores@minimarket.com', 'bflores', 'clave123', 'cajero', 1, '2025-10-24 17:54:59', '2025-10-27 19:03:07'),
(4, 'Pedro', 'Martínez', 'pedro.martinez@minimarket.com', 'pmartinez', 'clave123', 'cajero', 1, '2025-10-24 17:54:59', '2025-10-24 17:54:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `venta_id` int(11) NOT NULL,
  `venta_codigo` varchar(50) NOT NULL,
  `venta_fecha` date NOT NULL,
  `venta_hora` time NOT NULL,
  `venta_subtotal` decimal(12,2) NOT NULL,
  `venta_igv` decimal(12,2) NOT NULL DEFAULT 0.00,
  `venta_total` decimal(12,2) NOT NULL,
  `venta_efectivo` decimal(12,2) NOT NULL,
  `venta_vuelto` decimal(12,2) NOT NULL,
  `venta_estado` enum('completada','anulada') DEFAULT 'completada',
  `usuario_id` int(11) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Volcado de datos para la tabla `venta`
--

INSERT INTO `venta` (`venta_id`, `venta_codigo`, `venta_fecha`, `venta_hora`, `venta_subtotal`, `venta_igv`, `venta_total`, `venta_efectivo`, `venta_vuelto`, `venta_estado`, `usuario_id`, `fecha_registro`) VALUES
(1, 'FINAL-TEST', '2025-10-24', '13:33:19', 15.00, 2.70, 17.70, 20.00, 2.30, 'completada', 3, '2025-10-24 18:33:19'),
(2, 'V0001', '2025-10-24', '08:15:00', 45.50, 8.19, 53.69, 60.00, 6.31, 'completada', 3, '2025-10-24 19:21:23'),
(3, 'V0002', '2025-10-24', '09:30:00', 28.80, 5.18, 33.98, 40.00, 6.02, 'completada', 4, '2025-10-24 19:21:23'),
(4, 'V0003', '2025-10-24', '10:45:00', 67.20, 12.10, 79.30, 80.00, 0.70, 'completada', 3, '2025-10-24 19:21:23'),
(5, 'V0005', '2025-10-24', '12:15:00', 89.70, 16.15, 105.85, 110.00, 4.15, 'completada', 4, '2025-10-24 19:21:23'),
(6, 'V0006', '2025-10-24', '13:40:00', 34.20, 6.16, 40.36, 50.00, 9.64, 'completada', 3, '2025-10-24 19:21:23'),
(7, 'V0008', '2025-10-24', '15:10:00', 41.30, 7.43, 48.73, 50.00, 1.27, 'completada', 4, '2025-10-24 19:21:23'),
(8, 'V0009', '2025-10-24', '16:35:00', 73.90, 13.30, 87.20, 100.00, 12.80, 'completada', 3, '2025-10-24 19:21:23'),
(12, 'V0004', '2025-10-24', '11:20:00', 22.50, 4.05, 26.55, 30.00, 3.45, 'completada', 4, '2025-10-24 19:22:24'),
(13, 'V0007', '2025-10-24', '14:25:00', 56.80, 10.22, 67.02, 70.00, 2.98, 'completada', 3, '2025-10-24 19:22:24'),
(14, 'V0010', '2025-10-24', '17:20:00', 29.60, 5.33, 34.93, 40.00, 5.07, 'completada', 4, '2025-10-24 19:22:24'),
(22, 'V1001', '2025-10-24', '08:15:00', 45.50, 8.19, 53.69, 60.00, 6.31, 'completada', 3, '2025-10-24 19:23:57'),
(23, 'V1002', '2025-10-24', '09:30:00', 28.80, 5.18, 33.98, 40.00, 6.02, 'completada', 4, '2025-10-24 19:23:57'),
(24, 'V1003', '2025-10-24', '10:45:00', 67.20, 12.10, 79.30, 80.00, 0.70, 'completada', 3, '2025-10-24 19:23:57'),
(25, 'V1004', '2025-10-24', '11:20:00', 22.50, 4.05, 26.55, 30.00, 3.45, 'completada', 4, '2025-10-24 19:23:57'),
(26, 'V1005', '2025-10-24', '12:15:00', 89.70, 16.15, 105.85, 110.00, 4.15, 'completada', 3, '2025-10-24 19:23:57'),
(27, 'V1006', '2025-10-24', '13:40:00', 34.20, 6.16, 40.36, 50.00, 9.64, 'completada', 4, '2025-10-24 19:23:57'),
(28, 'V1007', '2025-10-24', '14:25:00', 56.80, 10.22, 67.02, 70.00, 2.98, 'completada', 3, '2025-10-24 19:23:57'),
(29, 'V1008', '2025-10-24', '15:10:00', 41.30, 7.43, 48.73, 50.00, 1.27, 'completada', 4, '2025-10-24 19:23:57'),
(30, 'V1009', '2025-10-24', '16:35:00', 73.90, 13.30, 87.20, 100.00, 12.80, 'completada', 3, '2025-10-24 19:23:57'),
(31, 'V1010', '2025-10-24', '17:20:00', 29.60, 5.33, 34.93, 40.00, 5.07, 'completada', 4, '2025-10-24 19:23:57'),
(32, 'V20251024232151', '2025-10-24', '16:21:51', 3.50, 0.63, 4.13, 9.99, 5.86, 'completada', 3, '2025-10-24 21:21:51');

--
-- Disparadores `venta`
--
DELIMITER $$
CREATE TRIGGER `before_venta_delete` BEFORE DELETE ON `venta` FOR EACH ROW BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'No se pueden eliminar ventas registradas. Use anulación si es necesario.';
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `before_venta_insert` BEFORE INSERT ON `venta` FOR EACH ROW BEGIN
    IF NEW.venta_fecha > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se pueden registrar ventas con fecha futura';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `check_total_venta` BEFORE INSERT ON `venta` FOR EACH ROW BEGIN
    IF ABS(NEW.venta_total - (NEW.venta_subtotal + NEW.venta_igv)) > 0.01 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'El total debe ser igual al subtotal + IGV';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta_detalle`
--

CREATE TABLE `venta_detalle` (
  `detalle_id` int(11) NOT NULL,
  `venta_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ;

--
-- Volcado de datos para la tabla `venta_detalle`
--

INSERT INTO `venta_detalle` (`detalle_id`, `venta_id`, `producto_id`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
(1, 1, 1, 1, 4.50, 4.50),
(2, 1, 5, 2, 5.50, 11.00),
(3, 2, 3, 2, 3.80, 7.60),
(4, 2, 5, 1, 5.50, 5.50),
(5, 2, 8, 1, 12.50, 12.50),
(6, 2, 10, 2, 3.50, 7.00),
(7, 2, 1, 1, 4.50, 4.50),
(8, 3, 1, 1, 4.50, 4.50),
(9, 3, 4, 1, 11.00, 11.00),
(10, 3, 6, 2, 4.50, 9.00),
(11, 3, 9, 3, 6.00, 18.00),
(12, 3, 2, 1, 8.00, 8.00),
(13, 3, 7, 1, 6.80, 6.80),
(14, 3, 10, 1, 3.50, 3.50),
(15, 4, 2, 1, 8.00, 8.00),
(16, 4, 7, 1, 6.80, 6.80),
(17, 4, 5, 1, 5.50, 5.50),
(18, 4, 8, 1, 12.50, 12.50),
(19, 5, 3, 3, 3.80, 11.40),
(20, 5, 5, 2, 5.50, 11.00),
(21, 5, 8, 2, 12.50, 25.00),
(22, 5, 10, 3, 3.50, 10.50),
(23, 5, 1, 2, 4.50, 9.00),
(24, 5, 4, 1, 11.00, 11.00),
(25, 5, 6, 1, 4.50, 4.50),
(26, 6, 4, 1, 11.00, 11.00),
(27, 6, 6, 1, 4.50, 4.50),
(28, 6, 9, 2, 6.00, 12.00),
(29, 6, 2, 1, 8.00, 8.00),
(30, 6, 7, 1, 6.80, 6.80),
(31, 7, 1, 2, 4.50, 9.00),
(32, 7, 5, 1, 5.50, 5.50),
(33, 7, 7, 1, 6.80, 6.80),
(34, 7, 8, 1, 12.50, 12.50),
(35, 7, 10, 2, 3.50, 7.00),
(36, 7, 3, 1, 3.80, 3.80),
(37, 7, 6, 1, 4.50, 4.50),
(38, 8, 3, 1, 3.80, 3.80),
(39, 8, 6, 2, 4.50, 9.00),
(40, 8, 8, 1, 12.50, 12.50),
(41, 8, 10, 1, 3.50, 3.50),
(42, 8, 1, 1, 4.50, 4.50),
(43, 8, 4, 1, 11.00, 11.00),
(55, 2, 3, 2, 3.80, 7.60),
(56, 2, 5, 1, 5.50, 5.50),
(57, 2, 8, 1, 12.50, 12.50),
(58, 2, 10, 2, 3.50, 7.00),
(59, 2, 1, 1, 4.50, 4.50),
(60, 3, 1, 1, 4.50, 4.50),
(61, 3, 4, 1, 11.00, 11.00),
(62, 3, 6, 2, 4.50, 9.00),
(63, 3, 9, 3, 6.00, 18.00),
(64, 3, 2, 1, 8.00, 8.00),
(65, 4, 2, 1, 8.00, 8.00),
(66, 4, 7, 1, 6.80, 6.80),
(67, 4, 5, 1, 5.50, 5.50),
(68, 4, 8, 1, 12.50, 12.50),
(69, 5, 3, 3, 3.80, 11.40),
(70, 5, 5, 2, 5.50, 11.00),
(71, 5, 8, 2, 12.50, 25.00),
(72, 5, 10, 3, 3.50, 10.50),
(73, 6, 4, 1, 11.00, 11.00),
(74, 6, 6, 1, 4.50, 4.50),
(75, 6, 9, 2, 6.00, 12.00),
(76, 6, 2, 1, 8.00, 8.00),
(77, 7, 1, 2, 4.50, 9.00),
(78, 7, 5, 1, 5.50, 5.50),
(79, 7, 7, 1, 6.80, 6.80),
(80, 7, 8, 1, 12.50, 12.50),
(81, 8, 3, 1, 3.80, 3.80),
(82, 8, 6, 2, 4.50, 9.00),
(83, 8, 8, 1, 12.50, 12.50),
(84, 8, 10, 1, 3.50, 3.50),
(93, 24, 3, 2, 3.80, 7.60),
(94, 24, 5, 1, 5.50, 5.50),
(95, 24, 8, 1, 12.50, 12.50),
(96, 24, 10, 2, 3.50, 7.00),
(97, 24, 1, 1, 4.50, 4.50),
(98, 25, 1, 1, 4.50, 4.50),
(99, 25, 4, 1, 11.00, 11.00),
(100, 25, 6, 2, 4.50, 9.00),
(101, 25, 9, 3, 6.00, 18.00),
(102, 25, 2, 1, 8.00, 8.00),
(103, 26, 2, 1, 8.00, 8.00),
(104, 26, 7, 1, 6.80, 6.80),
(105, 26, 5, 1, 5.50, 5.50),
(106, 26, 8, 1, 12.50, 12.50),
(107, 27, 3, 3, 3.80, 11.40),
(108, 27, 5, 2, 5.50, 11.00),
(109, 27, 8, 2, 12.50, 25.00),
(110, 27, 10, 3, 3.50, 10.50),
(111, 28, 4, 1, 11.00, 11.00),
(112, 28, 6, 1, 4.50, 4.50),
(113, 28, 9, 2, 6.00, 12.00),
(114, 28, 2, 1, 8.00, 8.00),
(115, 28, 7, 1, 6.80, 6.80),
(116, 29, 1, 2, 4.50, 9.00),
(117, 29, 5, 1, 5.50, 5.50),
(118, 29, 7, 1, 6.80, 6.80),
(119, 29, 8, 1, 12.50, 12.50),
(120, 29, 10, 2, 3.50, 7.00),
(121, 30, 3, 1, 3.80, 3.80),
(122, 30, 6, 2, 4.50, 9.00),
(123, 30, 8, 1, 12.50, 12.50),
(124, 30, 10, 1, 3.50, 3.50),
(125, 30, 1, 1, 4.50, 4.50),
(126, 31, 4, 2, 11.00, 22.00),
(127, 31, 5, 3, 5.50, 16.50),
(128, 31, 9, 1, 6.00, 6.00),
(129, 31, 2, 1, 8.00, 8.00),
(130, 31, 7, 1, 6.80, 6.80),
(131, 32, 10, 1, 3.50, 3.50);

--
-- Disparadores `venta_detalle`
--
DELIMITER $$
CREATE TRIGGER `after_venta_detalle_historial` AFTER INSERT ON `venta_detalle` FOR EACH ROW BEGIN
    DECLARE v_stock_anterior INT;
    DECLARE v_venta_codigo VARCHAR(50);
    DECLARE v_usuario_id INT;
    
    -- Obtener stock anterior
    SELECT producto_stock INTO v_stock_anterior
    FROM producto 
    WHERE producto_id = NEW.producto_id;
    
    -- Obtener información de la venta
    SELECT venta_codigo, usuario_id INTO v_venta_codigo, v_usuario_id
    FROM venta 
    WHERE venta_id = NEW.venta_id;
    
    -- Registrar en historial
    INSERT INTO inventario_historial (producto_id, tipo_movimiento, cantidad, cantidad_anterior, cantidad_nueva, motivo, referencia, usuario_id)
    VALUES (NEW.producto_id, 'salida', NEW.cantidad, v_stock_anterior, (v_stock_anterior - NEW.cantidad), 'venta', v_venta_codigo, v_usuario_id);
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `after_venta_detalle_insert` AFTER INSERT ON `venta_detalle` FOR EACH ROW BEGIN
    UPDATE producto 
    SET producto_stock = producto_stock - NEW.cantidad,
        fecha_actualizacion = CURRENT_TIMESTAMP
    WHERE producto_id = NEW.producto_id;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `before_venta_detalle_insert` BEFORE INSERT ON `venta_detalle` FOR EACH ROW BEGIN
    DECLARE v_stock_actual INT;
    DECLARE v_producto_activo BOOLEAN;
    
    -- Verificar stock y estado del producto
    SELECT producto_stock, producto_activo 
    INTO v_stock_actual, v_producto_activo
    FROM producto 
    WHERE producto_id = NEW.producto_id;
    
    IF v_producto_activo = FALSE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Producto no disponible para venta';
    END IF;
    
    IF v_stock_actual < NEW.cantidad THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock insuficiente para realizar la venta';
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `prevent_venta_producto_inactivo` BEFORE INSERT ON `venta_detalle` FOR EACH ROW BEGIN
    DECLARE v_producto_activo BOOLEAN;
    
    SELECT producto_activo INTO v_producto_activo 
    FROM producto 
    WHERE producto_id = NEW.producto_id;
    
    IF v_producto_activo = FALSE THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'No se puede vender un producto inactivo';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_productos_bajo_stock`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_productos_bajo_stock` (
`producto_id` int(11)
,`producto_codigo` varchar(30)
,`producto_nombre` varchar(100)
,`producto_categoria` varchar(50)
,`producto_stock` int(11)
,`stock_minimo` int(11)
,`porcentaje_stock` decimal(16,2)
,`estado_stock` varchar(7)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_productos_populares`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_productos_populares` (
`producto_id` int(11)
,`producto_nombre` varchar(100)
,`producto_categoria` varchar(50)
,`total_vendido` decimal(32,0)
,`ingreso_total` decimal(34,2)
,`total_ventas` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_productos_rentables`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_productos_rentables` (
`producto_id` int(11)
,`producto_nombre` varchar(100)
,`producto_categoria` varchar(50)
,`producto_precio_compra` decimal(10,2)
,`producto_precio_venta` decimal(10,2)
,`ganancia_unitaria` decimal(11,2)
,`margen_porcentaje` decimal(17,2)
,`total_vendido` decimal(32,0)
,`ingreso_total` decimal(34,2)
,`ganancia_total` decimal(43,2)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_stock_critico`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_stock_critico` (
`producto_id` int(11)
,`producto_codigo` varchar(30)
,`producto_nombre` varchar(100)
,`producto_stock` int(11)
,`stock_minimo` int(11)
,`producto_categoria` varchar(50)
,`stock_critico` int(1)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ventas_hoy`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ventas_hoy` (
`venta_id` int(11)
,`venta_codigo` varchar(50)
,`cajero` varchar(101)
,`venta_total` decimal(12,2)
,`venta_efectivo` decimal(12,2)
,`venta_vuelto` decimal(12,2)
,`hora_venta` time
,`total_items` bigint(21)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vista_ventas_por_dia`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vista_ventas_por_dia` (
`venta_fecha` date
,`total_ventas` bigint(21)
,`ingreso_total` decimal(34,2)
,`promedio_venta` decimal(16,6)
,`venta_maxima` decimal(12,2)
,`venta_minima` decimal(12,2)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_productos_bajo_stock`
--
DROP TABLE IF EXISTS `vista_productos_bajo_stock`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_productos_bajo_stock`  AS SELECT `p`.`producto_id` AS `producto_id`, `p`.`producto_codigo` AS `producto_codigo`, `p`.`producto_nombre` AS `producto_nombre`, `p`.`producto_categoria` AS `producto_categoria`, `p`.`producto_stock` AS `producto_stock`, `p`.`stock_minimo` AS `stock_minimo`, round(`p`.`producto_stock` / `p`.`stock_minimo` * 100,2) AS `porcentaje_stock`, CASE WHEN `p`.`producto_stock` = 0 THEN 'AGOTADO' WHEN `p`.`producto_stock` <= `p`.`stock_minimo` THEN 'CRÍTICO' WHEN `p`.`producto_stock` <= `p`.`stock_minimo` * 2 THEN 'BAJO' ELSE 'NORMAL' END AS `estado_stock` FROM `producto` AS `p` WHERE `p`.`producto_activo` = 1 ORDER BY `p`.`producto_stock` ASC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_productos_populares`
--
DROP TABLE IF EXISTS `vista_productos_populares`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_productos_populares`  AS SELECT `p`.`producto_id` AS `producto_id`, `p`.`producto_nombre` AS `producto_nombre`, `p`.`producto_categoria` AS `producto_categoria`, coalesce(sum(`vd`.`cantidad`),0) AS `total_vendido`, coalesce(sum(`vd`.`subtotal`),0) AS `ingreso_total`, count(distinct `v`.`venta_id`) AS `total_ventas` FROM ((`producto` `p` left join `venta_detalle` `vd` on(`p`.`producto_id` = `vd`.`producto_id`)) left join `venta` `v` on(`vd`.`venta_id` = `v`.`venta_id` and `v`.`venta_estado` = 'completada')) GROUP BY `p`.`producto_id`, `p`.`producto_nombre`, `p`.`producto_categoria` ORDER BY coalesce(sum(`vd`.`cantidad`),0) DESC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_productos_rentables`
--
DROP TABLE IF EXISTS `vista_productos_rentables`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_productos_rentables`  AS SELECT `p`.`producto_id` AS `producto_id`, `p`.`producto_nombre` AS `producto_nombre`, `p`.`producto_categoria` AS `producto_categoria`, `p`.`producto_precio_compra` AS `producto_precio_compra`, `p`.`producto_precio_venta` AS `producto_precio_venta`, `p`.`producto_precio_venta`- `p`.`producto_precio_compra` AS `ganancia_unitaria`, round((`p`.`producto_precio_venta` - `p`.`producto_precio_compra`) / `p`.`producto_precio_compra` * 100,2) AS `margen_porcentaje`, coalesce(sum(`vd`.`cantidad`),0) AS `total_vendido`, coalesce(sum(`vd`.`subtotal`),0) AS `ingreso_total`, coalesce(sum(`vd`.`cantidad` * (`p`.`producto_precio_venta` - `p`.`producto_precio_compra`)),0) AS `ganancia_total` FROM ((`producto` `p` left join `venta_detalle` `vd` on(`p`.`producto_id` = `vd`.`producto_id`)) left join `venta` `v` on(`vd`.`venta_id` = `v`.`venta_id` and `v`.`venta_estado` = 'completada')) GROUP BY `p`.`producto_id`, `p`.`producto_nombre`, `p`.`producto_categoria`, `p`.`producto_precio_compra`, `p`.`producto_precio_venta` ORDER BY coalesce(sum(`vd`.`cantidad` * (`p`.`producto_precio_venta` - `p`.`producto_precio_compra`)),0) DESC LIMIT 0, 10 ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_stock_critico`
--
DROP TABLE IF EXISTS `vista_stock_critico`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_stock_critico`  AS SELECT `producto`.`producto_id` AS `producto_id`, `producto`.`producto_codigo` AS `producto_codigo`, `producto`.`producto_nombre` AS `producto_nombre`, `producto`.`producto_stock` AS `producto_stock`, `producto`.`stock_minimo` AS `stock_minimo`, `producto`.`producto_categoria` AS `producto_categoria`, `producto`.`producto_stock`<= `producto`.`stock_minimo` AS `stock_critico` FROM `producto` WHERE `producto`.`producto_activo` = 1 ORDER BY `producto`.`producto_stock` ASC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ventas_hoy`
--
DROP TABLE IF EXISTS `vista_ventas_hoy`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ventas_hoy`  AS SELECT `v`.`venta_id` AS `venta_id`, `v`.`venta_codigo` AS `venta_codigo`, ifnull(concat(`u`.`usuario_nombre`,' ',`u`.`usuario_apellido`),'Sin cajero') AS `cajero`, `v`.`venta_total` AS `venta_total`, `v`.`venta_efectivo` AS `venta_efectivo`, `v`.`venta_vuelto` AS `venta_vuelto`, cast(`v`.`venta_hora` as time) AS `hora_venta`, (select count(0) from `venta_detalle` where `venta_detalle`.`venta_id` = `v`.`venta_id`) AS `total_items` FROM (`venta` `v` left join `usuarios` `u` on(`v`.`usuario_id` = `u`.`usuario_id`)) WHERE `v`.`venta_estado` = 'completada' ORDER BY `v`.`venta_hora` ASC ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vista_ventas_por_dia`
--
DROP TABLE IF EXISTS `vista_ventas_por_dia`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vista_ventas_por_dia`  AS SELECT `venta`.`venta_fecha` AS `venta_fecha`, count(0) AS `total_ventas`, sum(`venta`.`venta_total`) AS `ingreso_total`, avg(`venta`.`venta_total`) AS `promedio_venta`, max(`venta`.`venta_total`) AS `venta_maxima`, min(`venta`.`venta_total`) AS `venta_minima` FROM `venta` WHERE `venta`.`venta_estado` = 'completada' GROUP BY `venta`.`venta_fecha` ORDER BY `venta`.`venta_fecha` DESC ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`categoria_id`),
  ADD UNIQUE KEY `categoria_nombre` (`categoria_nombre`);

--
-- Indices de la tabla `devolucion`
--
ALTER TABLE `devolucion`
  ADD PRIMARY KEY (`devolucion_id`),
  ADD KEY `venta_id` (`venta_id`),
  ADD KEY `producto_id` (`producto_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `inventario_historial`
--
ALTER TABLE `inventario_historial`
  ADD PRIMARY KEY (`historial_id`),
  ADD KEY `producto_id` (`producto_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`marca_id`),
  ADD UNIQUE KEY `marca_nombre` (`marca_nombre`),
  ADD KEY `proveedor_id` (`proveedor_id`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`producto_id`),
  ADD UNIQUE KEY `producto_codigo` (`producto_codigo`),
  ADD KEY `marca_id` (`marca_id`),
  ADD KEY `proveedor_id` (`proveedor_id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`proveedor_id`),
  ADD UNIQUE KEY `proveedor_ruc` (`proveedor_ruc`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`usuario_id`),
  ADD UNIQUE KEY `usuario_email` (`usuario_email`),
  ADD UNIQUE KEY `usuario_usuario` (`usuario_usuario`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`venta_id`),
  ADD UNIQUE KEY `venta_codigo` (`venta_codigo`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `venta_detalle`
--
ALTER TABLE `venta_detalle`
  ADD PRIMARY KEY (`detalle_id`),
  ADD KEY `venta_id` (`venta_id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `categoria_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `devolucion`
--
ALTER TABLE `devolucion`
  MODIFY `devolucion_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `inventario_historial`
--
ALTER TABLE `inventario_historial`
  MODIFY `historial_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `marca`
--
ALTER TABLE `marca`
  MODIFY `marca_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `producto_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  MODIFY `proveedor_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `usuario_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `venta`
--
ALTER TABLE `venta`
  MODIFY `venta_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `venta_detalle`
--
ALTER TABLE `venta_detalle`
  MODIFY `detalle_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `devolucion`
--
ALTER TABLE `devolucion`
  ADD CONSTRAINT `devolucion_ibfk_1` FOREIGN KEY (`venta_id`) REFERENCES `venta` (`venta_id`),
  ADD CONSTRAINT `devolucion_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `producto` (`producto_id`),
  ADD CONSTRAINT `devolucion_ibfk_3` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`);

--
-- Filtros para la tabla `inventario_historial`
--
ALTER TABLE `inventario_historial`
  ADD CONSTRAINT `inventario_historial_ibfk_1` FOREIGN KEY (`producto_id`) REFERENCES `producto` (`producto_id`),
  ADD CONSTRAINT `inventario_historial_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`);

--
-- Filtros para la tabla `marca`
--
ALTER TABLE `marca`
  ADD CONSTRAINT `marca_ibfk_1` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedor` (`proveedor_id`);

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`marca_id`) REFERENCES `marca` (`marca_id`),
  ADD CONSTRAINT `producto_ibfk_2` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedor` (`proveedor_id`),
  ADD CONSTRAINT `producto_ibfk_3` FOREIGN KEY (`categoria_id`) REFERENCES `categoria` (`categoria_id`);

--
-- Filtros para la tabla `venta`
--
ALTER TABLE `venta`
  ADD CONSTRAINT `venta_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`usuario_id`);

--
-- Filtros para la tabla `venta_detalle`
--
ALTER TABLE `venta_detalle`
  ADD CONSTRAINT `venta_detalle_ibfk_1` FOREIGN KEY (`venta_id`) REFERENCES `venta` (`venta_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `venta_detalle_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `producto` (`producto_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

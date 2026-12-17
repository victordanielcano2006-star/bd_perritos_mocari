-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 17-12-2026 a las 18:01:30
-- Versión del servidor: 10.11.16-MariaDB
-- Versión de PHP: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `perritos_mocari`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` varchar(20) NOT NULL,
  `nombre` varchar(40) NOT NULL,
  `telefono` varchar(30) NOT NULL,
  `direccion` varchar(80) NOT NULL,
  `barrio` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nombre`, `telefono`, `direccion`, `barrio`) VALUES
('111', 'Andres Perez', '3104578964', 'Calle 1, 7 de mayo', 'Mocari'),
('222', 'Camilo Giraldo', '356582', 'Calle 10, La granja', 'La granja'),
('333', 'Fernando Campo', '3526626', 'Calle 7', 'Villa los Alpes');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE `pago` (
  `id_pago` varchar(20) NOT NULL,
  `metodo_pago` varchar(40) NOT NULL,
  `monto_total` decimal(10,2) NOT NULL,
  `fecha_pago` datetime NOT NULL,
  `id_pedido` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`id_pago`, `metodo_pago`, `monto_total`, `fecha_pago`, `id_pedido`) VALUES
('pag111', 'Nequi', 6000.00, '2026-11-24 18:10:15', 'ped111'),
('pag222', 'Efectivo', 18000.00, '2026-11-28 19:17:05', 'ped222'),
('pag333', 'Efectivo', 53000.00, '2026-11-24 15:08:20', 'ped333');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido`
--

CREATE TABLE `pedido` (
  `id_pedido` varchar(20) NOT NULL,
  `fecha_pedido` datetime NOT NULL,
  `estado` varchar(50) NOT NULL,
  `costo_domicilio` decimal(10,2) NOT NULL,
  `id_cliente` varchar(20) DEFAULT NULL,
  `id_repartidor` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedido`
--

INSERT INTO `pedido` (`id_pedido`, `fecha_pedido`, `estado`, `costo_domicilio`, `id_cliente`, `id_repartidor`) VALUES
('ped111', '2026-11-24 18:08:00', 'preparando', 4000.00, '111', 'rep111'),
('ped222', '2026-11-28 19:15:05', 'En camino', 4000.00, '222', 'rep333'),
('ped333', '2026-11-24 15:07:10', 'preparando', 5000.00, '333', 'rep222');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedido_producto`
--

CREATE TABLE `pedido_producto` (
  `id` varchar(20) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `id_pedido` varchar(20) DEFAULT NULL,
  `id_producto` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedido_producto`
--

INSERT INTO `pedido_producto` (`id`, `cantidad`, `subtotal`, `id_pedido`, `id_producto`) VALUES
('AAA111', 1, 2000.00, 'ped111', 'perro111'),
('AAA222', 2, 14000.00, 'ped222', 'perro222'),
('AAA333', 4, 48000.00, 'ped333', 'perro333');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id_producto` varchar(20) NOT NULL,
  `nombre_producto` varchar(60) NOT NULL,
  `descripcion` varchar(80) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`id_producto`, `nombre_producto`, `descripcion`, `precio`) VALUES
('perro111', 'Perro sencillo', 'Pequeño pequeño sencillo', 2000.00),
('perro222', 'Perro americano', 'Salchicha americana, queso, papa chips y salsa de la casa', 7000.00),
('perro333', 'Perro mexicano', 'Salchicha america, queso, tostacos, guacamole y sour crema', 12000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `repartidor`
--

CREATE TABLE `repartidor` (
  `id_repartidor` varchar(20) NOT NULL,
  `nombre` varchar(40) NOT NULL,
  `telefono` varchar(30) NOT NULL,
  `placa_vehiculo` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `repartidor`
--

INSERT INTO `repartidor` (`id_repartidor`, `nombre`, `telefono`, `placa_vehiculo`) VALUES
('rep111', 'Juanito Lopez', '52321', 'tt25'),
('rep222', 'Libardo Campo', '6352', 'hhd4'),
('rep333', 'Victor', '563525', 'fdf5d565');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `id_pedido` (`id_pedido`);

--
-- Indices de la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `id_cliente` (`id_cliente`),
  ADD KEY `id_repartidor` (`id_repartidor`);

--
-- Indices de la tabla `pedido_producto`
--
ALTER TABLE `pedido_producto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `repartidor`
--
ALTER TABLE `repartidor`
  ADD PRIMARY KEY (`id_repartidor`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `pago_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`);

--
-- Filtros para la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  ADD CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`id_repartidor`) REFERENCES `repartidor` (`id_repartidor`);

--
-- Filtros para la tabla `pedido_producto`
--
ALTER TABLE `pedido_producto`
  ADD CONSTRAINT `pedido_producto_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  ADD CONSTRAINT `pedido_producto_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

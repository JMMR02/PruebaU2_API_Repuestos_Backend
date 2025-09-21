-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 21-09-2025 a las 02:29:08
-- Versión del servidor: 8.0.42
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `appjapon`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `idCategoria` int NOT NULL,
  `nombre` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`idCategoria`, `nombre`) VALUES
(1, 'Repuestos'),
(2, 'Mangueras'),
(3, 'Eléctricos'),
(4, 'Filtros'),
(5, 'Cauchos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `idProductos` int NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `idCategoria` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`idProductos`, `nombre`, `descripcion`, `precio`, `idCategoria`) VALUES
(4, 'Bujia de Precalentamiento', 'Repuesto', 25.00, 3),
(5, 'Manguera Retorno Aceite', 'Manguera', 58.00, 2),
(7, 'Manguera Inyectores ', 'Manguera', 28.00, 2),
(8, 'Filtro de Aire', 'Filtro de Aire Mercedes Benz Sprinter 315', 15.00, 4),
(9, 'Filtro de Aceite', 'Filtro de Aceite Mercedes Benz Sprinter 315', 8.50, 4),
(10, 'Volante de Motor', 'Volante de Motor Mercedes Benz Sprinter 315', 450.00, 1),
(11, 'Kit de Embrague', 'Kit de Embrague Mercedes Benz Sprinter 315', 320.00, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tblrol`
--

CREATE TABLE `tblrol` (
  `idRol` int NOT NULL,
  `descripcionRol` varchar(100) DEFAULT NULL,
  `estadoRol` char(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `tblrol`
--

INSERT INTO `tblrol` (`idRol`, `descripcionRol`, `estadoRol`) VALUES
(1, 'Administrador', 'A'),
(2, 'Estudiante', 'A'),
(3, 'Cliente', 'A'),
(4, 'Ventas', 'A'),
(5, 'test', 'a');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tblusuario`
--

CREATE TABLE `tblusuario` (
  `idUsuario` int NOT NULL,
  `cedulaUsuario` varchar(15) DEFAULT NULL,
  `nombresUsuario` varchar(100) DEFAULT NULL,
  `apellidosUsuarios` varchar(100) DEFAULT NULL,
  `correoUsuario` varchar(100) DEFAULT NULL,
  `nomloginUsuario` varchar(100) DEFAULT NULL,
  `contraseniaUsario` varchar(100) DEFAULT NULL,
  `idRol` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `tblusuario`
--

INSERT INTO `tblusuario` (`idUsuario`, `cedulaUsuario`, `nombresUsuario`, `apellidosUsuarios`, `correoUsuario`, `nomloginUsuario`, `contraseniaUsario`, `idRol`) VALUES
(1, '1726319377', 'Jorge Miguel', 'Martinez Rosero', 'jorgem.jmmr@outlook.es', 'jmartinez', 'Ecua2001', 1),
(2, '1726319393', 'Daniel', 'Martinez', 'danielmartinez@outlook.es', 'dmartinez', 'Ecua2001', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`idCategoria`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`idProductos`),
  ADD KEY `FK_IDCAT` (`idCategoria`);

--
-- Indices de la tabla `tblrol`
--
ALTER TABLE `tblrol`
  ADD PRIMARY KEY (`idRol`);

--
-- Indices de la tabla `tblusuario`
--
ALTER TABLE `tblusuario`
  ADD PRIMARY KEY (`idUsuario`),
  ADD KEY `FK_IDROL` (`idRol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `idCategoria` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `idProductos` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `tblrol`
--
ALTER TABLE `tblrol`
  MODIFY `idRol` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `tblusuario`
--
ALTER TABLE `tblusuario`
  MODIFY `idUsuario` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `FK_IDCAT` FOREIGN KEY (`idCategoria`) REFERENCES `categorias` (`idCategoria`);

--
-- Filtros para la tabla `tblusuario`
--
ALTER TABLE `tblusuario`
  ADD CONSTRAINT `FK_IDROL` FOREIGN KEY (`idRol`) REFERENCES `tblrol` (`idRol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

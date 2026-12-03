-- Esquema y datos iniciales de app_autos (migrado desde db/app_autos.sql de la version CI3).
-- MySQL lo importa automaticamente solo la primera vez que se crea el volumen de la base.

-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         5.7.33 - MySQL Community Server (GPL)
-- SO del servidor:              Win64
-- HeidiSQL Versión:             11.2.0.6213
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;



-- Volcando estructura para tabla app_autos.conductores
CREATE TABLE IF NOT EXISTS `conductores` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `documento` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_documento` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `forma_pago` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoria_brevet` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vencimiento_brevet` date NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `conductores_documento_unique` (`documento`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.conductores: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `conductores` DISABLE KEYS */;
INSERT INTO `conductores` (`id`, `documento`, `tipo_documento`, `forma_pago`, `categoria_brevet`, `vencimiento_brevet`, `status`, `created_at`, `updated_at`) VALUES
	(1, '80249968', 'DNI', 'RECIBO POR HONORARIOS', 'AIII B', '2024-08-17', 1, '2022-05-03 12:00:04', NULL);
/*!40000 ALTER TABLE `conductores` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.estado_vehiculos
CREATE TABLE IF NOT EXISTS `estado_vehiculos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nombre_estado_vehiculo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `estado_vehiculos_nombre_estado_vehiculo_unique` (`nombre_estado_vehiculo`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.estado_vehiculos: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `estado_vehiculos` DISABLE KEYS */;
INSERT INTO `estado_vehiculos` (`id`, `nombre_estado_vehiculo`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'OPERATIVO', 1, '2022-04-16 12:23:35', NULL),
	(2, 'INOPERATIVO POR REPARACION DE MOTOR', 1, '2022-04-16 12:24:38', NULL),
	(3, 'SINIESTRADO', 1, '2022-04-16 12:26:16', NULL),
	(4, 'FALTA PINTURA EN GENERAL /TAPIZADO', 1, '2022-04-16 12:27:02', NULL),
	(5, 'SE ENCUENTRA EN TALLER REPARACION/J&A SOLUCIONES TOTALES S.A.C', 1, '2022-04-16 12:28:07', NULL),
	(6, 'SE ENCUENTRA EN EL TALLER RAUL ALVAREZ', 1, '2022-04-16 12:28:48', NULL),
	(7, 'SE ENCUENTRA EN EL TALLER JHON CRUZ', 1, '2022-04-16 12:29:43', NULL),
	(8, 'SE DA DE BAJA POR EL AREA DE PATRIMONIO POR ESTADO SITUACIONAL DE LA UNIDAD VEHICULAR', 1, '2022-04-16 12:30:43', NULL),
	(9, 'SE RECOMIENDA DAR DE BAJA POR AÑO DE ANTIGÜEDAD/ESTADO SITUACIONAL', 1, '2022-04-16 12:31:31', NULL),
	(10, 'SE RECOMIENDA DAR DE BAJA POR AÑO DE ANTIGÜEDAD/ESTADO SITUACIONAL/// INF 20-2022-GRA/OLP-AS-USZC', 1, '2022-04-16 12:32:33', NULL);
/*!40000 ALTER TABLE `estado_vehiculos` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.failed_jobs: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.mantenimientos
CREATE TABLE IF NOT EXISTS `mantenimientos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tipo_mantenimiento` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mantenimientos_tipo_mantenimiento_unique` (`tipo_mantenimiento`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.mantenimientos: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `mantenimientos` DISABLE KEYS */;
INSERT INTO `mantenimientos` (`id`, `tipo_mantenimiento`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'PREVENTIVO', 1, '2022-05-03 12:01:11', NULL),
	(2, 'CORRECTIVO', 1, '2022-05-03 12:01:33', NULL);
/*!40000 ALTER TABLE `mantenimientos` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.mantenimiento_detalles
CREATE TABLE IF NOT EXISTS `mantenimiento_detalles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `vehiculo_id` bigint(20) unsigned NOT NULL,
  `mantenimiento_id` bigint(20) unsigned NOT NULL,
  `periodo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mantenimiento_detalles_vehiculo_id_foreign` (`vehiculo_id`),
  KEY `mantenimiento_detalles_mantenimiento_id_foreign` (`mantenimiento_id`),
  CONSTRAINT `mantenimiento_detalles_mantenimiento_id_foreign` FOREIGN KEY (`mantenimiento_id`) REFERENCES `mantenimientos` (`id`),
  CONSTRAINT `mantenimiento_detalles_vehiculo_id_foreign` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.mantenimiento_detalles: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `mantenimiento_detalles` DISABLE KEYS */;
INSERT INTO `mantenimiento_detalles` (`id`, `vehiculo_id`, `mantenimiento_id`, `periodo`, `status`, `created_at`, `updated_at`) VALUES
	(1, 28, 1, 'CADA 5000 KM', 1, '2022-05-03 12:04:42', NULL),
	(2, 28, 2, 'CUANDO LO REQUIERA', 1, '2022-05-03 12:05:49', NULL);
/*!40000 ALTER TABLE `mantenimiento_detalles` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.marca_vehiculos
CREATE TABLE IF NOT EXISTS `marca_vehiculos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nombre_marca_vehiculo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `marca_vehiculos_nombre_marca_vehiculo_unique` (`nombre_marca_vehiculo`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.marca_vehiculos: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `marca_vehiculos` DISABLE KEYS */;
INSERT INTO `marca_vehiculos` (`id`, `nombre_marca_vehiculo`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'MAZDA', 1, '2022-04-16 11:42:49', NULL),
	(2, 'TOYOTA', 1, '2022-04-16 11:43:01', NULL),
	(3, 'NISSAN', 1, '2022-04-16 11:44:18', NULL),
	(4, 'MITSUBISHI', 1, '2022-04-16 11:44:56', NULL),
	(5, 'VOLSWAGEN', 1, '2022-04-16 11:45:28', NULL),
	(6, 'FIAT', 1, '2022-04-16 11:46:03', NULL),
	(7, 'VOLVO', 1, '2022-04-16 11:47:09', NULL);
/*!40000 ALTER TABLE `marca_vehiculos` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.migrations: ~16 rows (aproximadamente)
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2014_10_12_000000_create_users_table', 1),
	(2, '2014_10_12_100000_create_password_resets_table', 1),
	(3, '2019_08_19_000000_create_failed_jobs_table', 1),
	(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
	(5, '2022_04_12_172612_create_tipo_vehiculos_table', 1),
	(6, '2022_04_12_172809_create_marca_vehiculos_table', 1),
	(7, '2022_04_12_173035_create_modelo_vehiculos_table', 1),
	(8, '2022_04_12_173138_create_estado_vehiculos_table', 1),
	(9, '2022_04_12_173226_create_vehiculos_table', 1),
	(10, '2022_05_03_145937_create_otros_detalles_table', 1),
	(11, '2022_05_03_150340_create_revision_tecnicas_table', 1),
	(12, '2022_05_03_150403_create_mantenimientos_table', 1),
	(13, '2022_05_03_150744_create_revision_tecnica_detalles_table', 1),
	(14, '2022_05_03_155537_create_conductores_table', 1),
	(15, '2022_05_03_160609_create_responsable_vehiculos_table', 1),
	(16, '2022_05_03_163200_create_mantenimiento_detalles_table', 1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.modelo_vehiculos
CREATE TABLE IF NOT EXISTS `modelo_vehiculos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nombre_modelo_vehiculo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `modelo_vehiculos_nombre_modelo_vehiculo_unique` (`nombre_modelo_vehiculo`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.modelo_vehiculos: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `modelo_vehiculos` DISABLE KEYS */;
INSERT INTO `modelo_vehiculos` (`id`, `nombre_modelo_vehiculo`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'NO APLICA', 1, '2022-04-16 11:40:29', NULL),
	(2, 'HILUX SRV', 1, '2022-04-16 11:41:31', NULL),
	(3, 'HILUX', 1, '2022-04-16 11:55:45', NULL),
	(4, 'FRONTIER', 1, '2022-04-16 11:57:20', NULL),
	(5, 'LAND CROUSIER', 1, '2022-04-16 11:58:01', NULL),
	(6, 'L-200', 1, '2022-04-16 11:58:54', NULL),
	(7, 'FURTUNER', 1, '2022-04-16 12:00:00', NULL),
	(8, 'MONTERO SPORT', 1, '2022-04-16 12:01:05', NULL),
	(9, 'FUSO', 1, '2022-04-16 12:01:42', NULL),
	(10, 'AMAROK TDI', 1, '2022-04-16 12:02:29', NULL),
	(11, 'FUSO ROSA', 1, '2022-04-16 12:04:19', NULL),
	(12, 'NAVARA', 1, '2022-04-16 12:05:59', NULL),
	(13, 'ONEFIRE', 1, '2022-04-16 12:07:14', NULL),
	(14, 'CENTRA', 1, '2022-04-16 12:08:21', NULL),
	(15, 'TIDDA', 1, '2022-04-16 12:09:02', NULL),
	(16, 'CELICA', 1, '2022-04-16 12:09:37', NULL),
	(17, 'HIACE', 1, '2022-04-16 12:10:21', NULL),
	(18, 'FIERA 4x4', 1, '2022-04-16 12:11:08', NULL),
	(19, 'AD-VAN', 1, '2022-04-16 12:11:44', NULL),
	(20, 'RUNNER', 1, '2022-04-16 12:12:23', NULL),
	(21, 'BT-500', 1, '2022-04-16 12:13:46', NULL),
	(22, 'CIVILIAN', 1, '2022-04-16 12:14:38', NULL),
	(23, 'NITRO', 1, '2022-04-16 12:16:44', NULL),
	(24, 'PAJERO', 1, '2022-04-16 12:17:23', NULL),
	(25, '111-021', 1, '2022-04-16 12:18:02', NULL),
	(26, 'BT-50', 1, '2022-04-16 12:18:45', NULL),
	(27, 'NISSAN FIERA', 1, '2022-04-16 12:19:26', NULL);
/*!40000 ALTER TABLE `modelo_vehiculos` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.otros_detalles
CREATE TABLE IF NOT EXISTS `otros_detalles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `estado_soat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vencimiento_soat` date NOT NULL,
  `cambio_aceite` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_combustible` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad_combustible_mes` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehiculo_id` bigint(20) unsigned NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `otros_detalles_vehiculo_id_foreign` (`vehiculo_id`),
  CONSTRAINT `otros_detalles_vehiculo_id_foreign` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.otros_detalles: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `otros_detalles` DISABLE KEYS */;
INSERT INTO `otros_detalles` (`id`, `estado_soat`, `vencimiento_soat`, `cambio_aceite`, `tipo_combustible`, `cantidad_combustible_mes`, `vehiculo_id`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'ACTIVO', '2023-03-16', 'CAMBIO DE ACEITE CADA 5000 KM', '(GASOLINERO) GASOHOL 90 PLUS', '30 GALONES (APROX)', 28, 1, '2022-05-03 12:08:06', NULL);
/*!40000 ALTER TABLE `otros_detalles` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.password_resets
CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.password_resets: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.personal_access_tokens: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.responsable_vehiculos
CREATE TABLE IF NOT EXISTS `responsable_vehiculos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `vehiculo_id` bigint(20) unsigned NOT NULL,
  `conductor_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `responsable_vehiculos_vehiculo_id_foreign` (`vehiculo_id`),
  KEY `responsable_vehiculos_conductor_id_foreign` (`conductor_id`),
  CONSTRAINT `responsable_vehiculos_conductor_id_foreign` FOREIGN KEY (`conductor_id`) REFERENCES `conductores` (`id`),
  CONSTRAINT `responsable_vehiculos_vehiculo_id_foreign` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.responsable_vehiculos: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `responsable_vehiculos` DISABLE KEYS */;
/*!40000 ALTER TABLE `responsable_vehiculos` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.revision_tecnicas
CREATE TABLE IF NOT EXISTS `revision_tecnicas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `estado_revision` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `revision_tecnicas_estado_revision_unique` (`estado_revision`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.revision_tecnicas: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `revision_tecnicas` DISABLE KEYS */;
INSERT INTO `revision_tecnicas` (`id`, `estado_revision`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'VENCIDO EN TRAMITES', 1, '2022-05-03 12:02:12', NULL);
/*!40000 ALTER TABLE `revision_tecnicas` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.revision_tecnica_detalles
CREATE TABLE IF NOT EXISTS `revision_tecnica_detalles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `vehiculo_id` bigint(20) unsigned NOT NULL,
  `revision_tecnica_id` bigint(20) unsigned NOT NULL,
  `fecha_revision` date NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `revision_tecnica_detalles_vehiculo_id_foreign` (`vehiculo_id`),
  KEY `revision_tecnica_detalles_revision_tecnica_id_foreign` (`revision_tecnica_id`),
  CONSTRAINT `revision_tecnica_detalles_revision_tecnica_id_foreign` FOREIGN KEY (`revision_tecnica_id`) REFERENCES `revision_tecnicas` (`id`),
  CONSTRAINT `revision_tecnica_detalles_vehiculo_id_foreign` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.revision_tecnica_detalles: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `revision_tecnica_detalles` DISABLE KEYS */;
INSERT INTO `revision_tecnica_detalles` (`id`, `vehiculo_id`, `revision_tecnica_id`, `fecha_revision`, `status`, `created_at`, `updated_at`) VALUES
	(1, 28, 1, '2022-03-24', 1, '2022-05-03 12:09:12', NULL);
/*!40000 ALTER TABLE `revision_tecnica_detalles` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.tipo_vehiculos
CREATE TABLE IF NOT EXISTS `tipo_vehiculos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nombre_tipo_vehiculo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tipo_vehiculos_nombre_tipo_vehiculo_unique` (`nombre_tipo_vehiculo`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.tipo_vehiculos: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `tipo_vehiculos` DISABLE KEYS */;
INSERT INTO `tipo_vehiculos` (`id`, `nombre_tipo_vehiculo`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'CAMIONETA PICK UP', 1, '2022-04-16 11:26:39', NULL),
	(2, 'CAMIONETA', 1, '2022-04-16 11:28:52', NULL),
	(3, 'OMNIBUS', 1, '2022-04-16 11:30:05', NULL),
	(4, 'AUTO', 1, '2022-04-16 11:31:09', NULL),
	(5, 'CAMBI', 1, '2022-04-16 11:33:12', NULL),
	(6, 'CAMION', 1, '2022-04-16 11:34:47', NULL),
	(7, 'CAMIONETA STATION WAGON', 1, '2022-04-16 11:36:00', NULL),
	(8, 'CAMIONETA PICH UP', 1, '2022-04-16 11:36:57', NULL);
/*!40000 ALTER TABLE `tipo_vehiculos` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombres_apellidos` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_usuario` tinyint(4) NOT NULL,
  `acceso_total_vehiculos` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '1 = puede consultar toda la flota activa',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.users: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `username`, `nombres_apellidos`, `email_verified_at`, `password`, `remember_token`, `estado_usuario`, `acceso_total_vehiculos`, `created_at`, `updated_at`) VALUES
	(1, 'admin', 'Steve Rojas', NULL, '21232f297a57a5a743894a0e4a801fc3', NULL, 1, 1, NULL, NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;

-- Volcando estructura para tabla app_autos.vehiculos
CREATE TABLE IF NOT EXISTS `vehiculos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tipo_id` bigint(20) unsigned NOT NULL,
  `marca_id` bigint(20) unsigned NOT NULL,
  `modelo_id` bigint(20) unsigned NOT NULL,
  `placa` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `anio` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_id` bigint(20) unsigned NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `vehiculos_placa_unique` (`placa`),
  KEY `vehiculos_tipo_id_foreign` (`tipo_id`),
  KEY `vehiculos_marca_id_foreign` (`marca_id`),
  KEY `vehiculos_modelo_id_foreign` (`modelo_id`),
  KEY `vehiculos_estado_id_foreign` (`estado_id`),
  CONSTRAINT `vehiculos_estado_id_foreign` FOREIGN KEY (`estado_id`) REFERENCES `estado_vehiculos` (`id`),
  CONSTRAINT `vehiculos_marca_id_foreign` FOREIGN KEY (`marca_id`) REFERENCES `marca_vehiculos` (`id`),
  CONSTRAINT `vehiculos_modelo_id_foreign` FOREIGN KEY (`modelo_id`) REFERENCES `modelo_vehiculos` (`id`),
  CONSTRAINT `vehiculos_tipo_id_foreign` FOREIGN KEY (`tipo_id`) REFERENCES `tipo_vehiculos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla app_autos.vehiculos: ~0 rows (aproximadamente)
/*!40000 ALTER TABLE `vehiculos` DISABLE KEYS */;
INSERT INTO `vehiculos` (`id`, `tipo_id`, `marca_id`, `modelo_id`, `placa`, `anio`, `estado_id`, `status`, `created_at`, `updated_at`) VALUES
	(1, 1, 1, 26, 'EGL-688', '2013', 1, 1, '2022-04-16 13:04:43', NULL),
	(2, 1, 2, 3, 'EGK-521', '1996', 1, 1, '2022-04-16 13:46:15', NULL),
	(3, 1, 2, 2, 'EGM-038', '2013', 1, 1, '2022-04-16 13:04:43', NULL),
	(4, 1, 2, 2, 'EGN-894', '2013', 1, 1, '2022-04-16 13:04:43', NULL),
	(5, 1, 3, 4, 'EAG-454', '2021', 1, 1, '2022-04-16 13:04:43', NULL),
	(6, 1, 3, 4, 'EAG-473', '2021', 1, 1, '2022-04-16 13:04:43', NULL),
	(7, 1, 3, 4, 'EAG-469', '2021', 1, 1, '2022-04-16 13:04:43', NULL),
	(8, 1, 3, 4, 'EAG-478', '2021', 1, 1, '2022-04-16 13:04:43', NULL),
	(9, 1, 3, 4, 'EAG-488', '2021', 1, 1, '2022-04-16 13:04:43', NULL),
	(10, 1, 2, 3, 'EGD-965', '2010', 1, 1, '2022-04-16 13:04:43', NULL),
	(11, 1, 2, 5, 'RQU-075', '2002', 1, 1, '2022-04-16 13:04:43', NULL),
	(12, 1, 4, 6, 'EGY-901', '2008', 1, 1, '2022-04-16 13:04:43', NULL),
	(13, 1, 2, 2, 'EGM-106', '2013', 1, 1, '2022-04-16 13:04:43', NULL),
	(14, 2, 2, 7, 'EGU-951', '2009', 1, 1, '2022-04-16 13:04:43', NULL),
	(15, 2, 4, 8, 'EAA-975', '2018', 1, 1, '2022-04-16 13:04:43', NULL),
	(16, 1, 3, 4, 'EAD-523', '2020', 1, 1, '2022-04-16 13:04:43', NULL),
	(17, 3, 4, 9, 'EGF-981', '2011', 1, 1, '2022-04-16 13:04:43', NULL),
	(18, 1, 2, 2, 'EGN-666', '2013', 1, 1, '2022-04-16 13:04:43', NULL),
	(19, 1, 5, 10, 'EGK-350', '2012', 1, 1, '2022-04-16 13:04:43', NULL),
	(20, 3, 4, 11, 'EGF-953', '2011', 1, 1, '2022-04-16 13:04:43', NULL),
	(21, 1, 3, 12, 'EGI-101', '2010', 1, 1, '2022-04-16 13:04:43', NULL),
	(22, 2, 2, 5, 'RIJ-229', '1997', 1, 1, '2022-04-16 13:04:43', NULL),
	(23, 1, 3, 12, 'EGF-929', '2011', 1, 1, '2022-04-16 13:04:43', NULL),
	(24, 1, 5, 10, 'EGJ-258', '2012', 1, 1, '2022-04-16 13:04:43', NULL),
	(25, 4, 6, 13, 'PBB-6319', '2008', 1, 1, '2022-04-16 13:04:43', NULL),
	(26, 4, 3, 14, 'B2P-471', '1992', 1, 1, '2022-04-16 13:04:43', NULL),
	(27, 4, 3, 15, 'A9E-223', '2010', 1, 1, '2022-04-16 13:04:43', NULL),
	(28, 4, 2, 16, 'EAC-690', '1999', 1, 1, '2022-04-16 13:04:43', NULL),
	(29, 5, 2, 17, 'EGY-303', '2012', 1, 1, '2022-04-16 13:04:43', NULL),
	(30, 6, 4, 9, 'EGF-808', '2011', 1, 1, '2022-04-16 13:04:43', NULL),
	(31, 2, 2, 5, 'EGD-467', '1989', 1, 1, '2022-04-16 13:04:43', NULL),
	(32, 1, 4, 6, 'EAA-483', '2008', 1, 1, '2022-04-16 13:04:43', NULL),
	(33, 1, 4, 6, 'EGZ-127', '2008', 1, 1, '2022-04-16 13:04:43', NULL),
	(34, 1, 3, 18, 'EGF-557', '2001', 1, 1, '2022-04-16 13:04:43', NULL),
	(35, 1, 3, 18, 'EGF-448', '2001', 1, 1, '2022-04-16 13:04:43', NULL),
	(36, 1, 2, 3, 'EGF-380', '2000', 1, 1, '2022-04-16 13:04:43', NULL),
	(37, 1, 3, 4, 'EGF-376', '2008', 1, 1, '2022-04-16 13:04:43', NULL),
	(38, 7, 3, 19, 'EGD-670', '2004', 1, 1, '2022-04-16 13:04:43', NULL),
	(39, 2, 2, 20, 'EGY-906', '1991', 1, 1, '2022-04-16 13:04:43', NULL),
	(40, 1, 1, 21, 'EGL-743', '2013', 1, 1, '2022-04-16 13:04:43', NULL),
	(41, 1, 3, 12, 'EGF-660', '2011', 1, 1, '2022-04-16 13:04:43', NULL),
	(42, 1, 3, 12, 'EGI-899', '2011', 1, 1, '2022-04-16 13:04:43', NULL),
	(43, 1, 4, 6, 'EGY-902', '2008', 1, 1, '2022-04-16 13:04:43', NULL),
	(44, 1, 4, 6, 'EGY-903', '2008', 1, 1, '2022-04-16 13:04:43', NULL),
	(45, 1, 3, 12, 'EGH-099', '2011', 2, 1, '2022-04-16 13:04:43', NULL),
	(46, 1, 5, 10, 'V4P-755', '2012', 3, 1, '2022-04-16 13:04:43', NULL),
	(47, 3, 3, 22, 'EGY-313', '1992', 4, 1, '2022-04-16 13:04:43', NULL),
	(48, 2, 2, 23, 'C1F-453', '2007', 5, 1, '2022-04-16 13:04:43', NULL),
	(49, 2, 4, 24, 'A1K-002', '', 6, 1, '2022-04-16 13:04:43', NULL),
	(50, 1, 5, 10, 'EGI-910', '2012', 7, 1, '2022-04-16 13:04:43', NULL),
	(51, 1, 2, 3, 'EGL-740', '1996', 8, 1, '2022-04-16 13:04:43', NULL),
	(52, 4, 5, 25, 'BH-4595', '1980', 9, 1, '2022-04-16 13:04:43', NULL),
	(53, 4, 7, 1, 'EGF-182', '1982', 9, 1, '2022-04-16 13:04:43', NULL),
	(54, 2, 2, 5, 'RH-4792', '1990', 10, 1, '2022-04-16 13:04:43', NULL),
	(55, 1, 2, 3, 'EGL-855', '1996', 8, 1, '2022-04-16 13:04:43', NULL),
	(56, 1, 2, 3, 'EGL-755', '1996', 8, 1, '2022-04-16 13:04:43', NULL),
	(57, 1, 2, 3, 'EGL-703', '1996', 8, 1, '2022-04-16 13:04:43', NULL),
	(58, 1, 2, 5, 'PH-9658', '', 9, 1, '2022-04-16 13:04:43', NULL),
	(59, 2, 3, 27, 'EGY-935', '1994', 9, 1, '2022-04-16 13:04:43', NULL),
	(60, 1, 3, 18, 'OQ-5649', '1985', 9, 1, '2022-04-16 13:04:43', NULL),
	(61, 1, 2, 3, 'PGN-273', '1996', 9, 1, '2022-04-16 13:04:43', NULL),
	(62, 1, 2, 3, 'PGN-215', '1996', 9, 1, '2022-04-16 13:04:43', NULL),
	(63, 1, 2, 3, 'EGL-739', '1996', 8, 1, '2022-04-16 13:04:43', NULL),
	(64, 8, 2, 3, 'EGL-704', '1996', 8, 1, '2022-04-16 13:04:43', NULL),
	(65, 8, 2, 3, 'EAB-070', '1996', 8, 1, '2022-04-16 13:04:43', NULL),
	(66, 8, 3, 1, 'PH-8644', '1985', 8, 1, '2022-04-16 13:04:43', NULL);
/*!40000 ALTER TABLE `vehiculos` ENABLE KEYS */;

-- Vehiculos asignados a usuarios sin acceso total (autorizacion a nivel de objeto).
-- Equivale a la migracion 2026-12-02-000001_PermisosVehiculos.
CREATE TABLE IF NOT EXISTS `usuario_vehiculos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `vehiculo_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_vehiculos_unique` (`user_id`, `vehiculo_id`),
  KEY `usuario_vehiculos_vehiculo_id` (`vehiculo_id`),
  CONSTRAINT `usuario_vehiculos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `usuario_vehiculos_vehiculo_id_foreign` FOREIGN KEY (`vehiculo_id`) REFERENCES `vehiculos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;

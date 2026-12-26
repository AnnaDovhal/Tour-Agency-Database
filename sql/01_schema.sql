-- Tour agency database: schema (MySQL 8.0)
-- Tables are listed so that every referenced table is created first.

CREATE DATABASE IF NOT EXISTS tour_firm
  DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE tour_firm;

CREATE TABLE `discount` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `percent` decimal(10,0) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `client` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `middle_name` varchar(45) DEFAULT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('M','F') NOT NULL,
  `city_of_birth` varchar(45) NOT NULL,
  `nationality` varchar(45) NOT NULL,
  `date_of_issue` date NOT NULL,
  `date_of_expiry` date NOT NULL,
  `record_number` varchar(45) NOT NULL,
  `authority` varchar(45) NOT NULL,
  `passport_number` varchar(45) NOT NULL,
  `email` varchar(45) DEFAULT NULL,
  `phone_number` varchar(45) DEFAULT NULL,
  `register_date` date NOT NULL,
  `desires` varchar(200) DEFAULT NULL,
  `discount_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  UNIQUE KEY `passport_number_UNIQUE` (`passport_number`),
  KEY `client_discount_FK_idx` (`discount_id`),
  CONSTRAINT `client_discount_FK` FOREIGN KEY (`discount_id`) REFERENCES `discount` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `international_passport` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `middle_name` varchar(45) DEFAULT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('M','F') NOT NULL,
  `city_of_birth` varchar(45) NOT NULL,
  `nationality` varchar(45) NOT NULL,
  `date_of_issue` date NOT NULL,
  `date_of_expiry` date NOT NULL,
  `passport_number` varchar(45) NOT NULL,
  `record_number` varchar(45) NOT NULL,
  `authority` varchar(45) NOT NULL,
  `type` enum('P','F','R','B') NOT NULL,
  `country_code` varchar(45) NOT NULL,
  `client_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `international_passport_client_FK_idx` (`client_id`),
  CONSTRAINT `international_passport_client_FK` FOREIGN KEY (`client_id`) REFERENCES `client` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `visa_info` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `form` enum('shengen','green') NOT NULL,
  `type` enum('student','touristic','working') NOT NULL,
  `duracity` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `visa` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `visa_info_id` bigint unsigned NOT NULL,
  `client_id` bigint unsigned NOT NULL,
  `date_of_issue` date NOT NULL,
  `date_of_expiry` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `visa_info_FK_idx` (`visa_info_id`),
  KEY `visa_client_FK_idx` (`client_id`),
  CONSTRAINT `visa_client_FK` FOREIGN KEY (`client_id`) REFERENCES `client` (`id`),
  CONSTRAINT `visa_info_FK` FOREIGN KEY (`visa_info_id`) REFERENCES `visa_info` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `country` (
  `id` bigint unsigned NOT NULL,
  `name` varchar(45) NOT NULL,
  `description` varchar(200) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `visa_country` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `visa_info_id` bigint unsigned NOT NULL,
  `country_id` bigint unsigned NOT NULL,
  `country_whitelisted` tinyint unsigned NOT NULL,
  `price_standard` decimal(10,0) unsigned NOT NULL,
  `price_fast` decimal(10,0) unsigned NOT NULL,
  `min_period_standard` int unsigned NOT NULL,
  `max_period_standard` int unsigned NOT NULL,
  `min_period_fast` int unsigned NOT NULL,
  `max_period_fast` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `visa_country_info_id_idx` (`visa_info_id`),
  KEY `visa_country_country_id_FK_idx` (`country_id`),
  CONSTRAINT `visa_country_country_id_FK` FOREIGN KEY (`country_id`) REFERENCES `country` (`id`),
  CONSTRAINT `visa_country_info_id_FK` FOREIGN KEY (`visa_info_id`) REFERENCES `visa_info` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `tour` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(45) NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `price` decimal(10,0) unsigned NOT NULL,
  `date_start` date NOT NULL,
  `date_end` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `station` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(45) NOT NULL,
  `date_arrival` date NOT NULL,
  `date_departure` date NOT NULL,
  `country_id` bigint unsigned NOT NULL,
  `tour_id` bigint unsigned NOT NULL,
  `city` varchar(45) NOT NULL,
  `living_title` varchar(45) DEFAULT NULL,
  `living_address` varchar(45) DEFAULT NULL,
  `living_description` varchar(200) DEFAULT NULL,
  `transport_arrival` enum('plane','train','bus','car','ship','other') NOT NULL,
  `order` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `station_country_idx` (`country_id`),
  KEY `station_tour_idx` (`tour_id`),
  CONSTRAINT `station_country` FOREIGN KEY (`country_id`) REFERENCES `country` (`id`),
  CONSTRAINT `station_tour` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `event` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `description` varchar(200) DEFAULT NULL,
  `time_start` date NOT NULL,
  `time_end` date DEFAULT NULL,
  `place_start` varchar(45) DEFAULT NULL,
  `place_end` varchar(45) DEFAULT NULL,
  `type` varchar(45) DEFAULT NULL,
  `station_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `event_station_FK_idx` (`station_id`),
  CONSTRAINT `event_station_FK` FOREIGN KEY (`station_id`) REFERENCES `station` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `tour_card` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tour_id` bigint unsigned NOT NULL,
  `client_id` bigint unsigned NOT NULL,
  `sold_date` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`id`),
  KEY `card_tour_FK_idx` (`tour_id`),
  KEY `card_client_FK_idx` (`client_id`),
  CONSTRAINT `card_client_FK` FOREIGN KEY (`client_id`) REFERENCES `client` (`id`),
  CONSTRAINT `card_tour_FK` FOREIGN KEY (`tour_id`) REFERENCES `tour` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


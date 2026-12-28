-- MySQL table definitions only. Import into a new, empty database.

CREATE TABLE `contact` (
  `id` int NOT NULL,
  `name` varchar(500) NOT NULL,
  `surname` varchar(500) DEFAULT NULL,
  `email` varchar(500) NOT NULL,
  `subject` varchar(500) NOT NULL,
  `message` varchar(1000) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ;

CREATE TABLE `credits` (
  `id` int NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `max_credit` int NOT NULL DEFAULT '10',
  `available_credit` int NOT NULL DEFAULT '5',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ;

CREATE TABLE `documents` (
  `id` varchar(100) NOT NULL,
  `user_id` varchar(100) CHARACTER SET utf8mb4  NOT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `file_size` varchar(50) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `file_name` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `ocr_text` text,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `is_archive` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ;

CREATE TABLE `feedback` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `rating` int NOT NULL,
  `comment` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ;

CREATE TABLE `pricing` (
  `id` int NOT NULL,
  `plan_name` varchar(255) CHARACTER SET utf8mb4  NOT NULL,
  `description` text,
  `price` decimal(10,2) NOT NULL,
  `maxUploads` int NOT NULL,
  `export_excel` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ;

CREATE TABLE `subscribers` (
  `id` int NOT NULL,
  `email` int NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ;

CREATE TABLE `test` (
  `id` int NOT NULL,
  `name` varchar(20) NOT NULL,
  `email` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ;

CREATE TABLE `users` (
  `id` varchar(50) NOT NULL,
  `name` varchar(500) NOT NULL,
  `lastname` varchar(500) CHARACTER SET utf8mb4  DEFAULT NULL,
  `username` varchar(500) NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4  NOT NULL,
  `password` varchar(500) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `type` varchar(50) NOT NULL DEFAULT 'USER',
  `last_login` datetime DEFAULT CURRENT_TIMESTAMP,
  `profile_img` varchar(1000) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `ref_code` varchar(50) NOT NULL,
  `country` varchar(1000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ;

ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `credits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `credits_fk` (`user_id`);

ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `pricing`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`,`updated_at`);

ALTER TABLE `test`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

ALTER TABLE `contact`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

ALTER TABLE `feedback`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

ALTER TABLE `pricing`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

ALTER TABLE `subscribers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

ALTER TABLE `test`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1;

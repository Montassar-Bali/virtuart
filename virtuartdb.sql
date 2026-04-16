-- ============================================
-- VirtuArts — Complete Database Setup
-- Import this file in phpMyAdmin (localhost/phpmyadmin)
-- Database: virtuartdb
-- ============================================

-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS `virtuartdb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `virtuartdb`;

-- Disable FK checks during import
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================
-- DROP existing tables (clean install)
-- ============================================
DROP TABLE IF EXISTS `drawing_tag`;
DROP TABLE IF EXISTS `drawing_like`;
DROP TABLE IF EXISTS `likes`;
DROP TABLE IF EXISTS `post_tags`;
DROP TABLE IF EXISTS `comments`;
DROP TABLE IF EXISTS `layer`;
DROP TABLE IF EXISTS `contribution_version`;
DROP TABLE IF EXISTS `scene`;
DROP TABLE IF EXISTS `chapter`;
DROP TABLE IF EXISTS `museum`;
DROP TABLE IF EXISTS `museum_submissions`;
DROP TABLE IF EXISTS `posts`;
DROP TABLE IF EXISTS `story`;
DROP TABLE IF EXISTS `drawing`;
DROP TABLE IF EXISTS `pixel_art`;
DROP TABLE IF EXISTS `shapes_3d`;
DROP TABLE IF EXISTS `activity_modules`;
DROP TABLE IF EXISTS `activity`;
DROP TABLE IF EXISTS `tag`;
DROP TABLE IF EXISTS `user`;
DROP TABLE IF EXISTS `doctrine_migration_versions`;
DROP TABLE IF EXISTS `messenger_messages`;

-- ============================================
-- TABLE: user
-- ============================================
CREATE TABLE `user` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `first_name` VARCHAR(255) DEFAULT NULL,
    `last_name` VARCHAR(255) DEFAULT NULL,
    `email` VARCHAR(255) DEFAULT NULL,
    `password` VARCHAR(255) DEFAULT NULL,
    `role` VARCHAR(50) DEFAULT NULL,
    `age` INT DEFAULT 0 NOT NULL,
    `points` INT DEFAULT 0 NOT NULL,
    `level` INT DEFAULT 1 NOT NULL,
    `xp` INT DEFAULT 0 NOT NULL,
    `blocked` TINYINT DEFAULT 0 NOT NULL,
    UNIQUE INDEX `UNIQ_8D93D649E7927C74` (`email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: activity
-- ============================================
CREATE TABLE `activity` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `name` VARCHAR(255) DEFAULT NULL,
    `day` VARCHAR(255) DEFAULT NULL,
    `time` VARCHAR(255) DEFAULT NULL,
    `supervisor` VARCHAR(255) DEFAULT NULL,
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: activity_modules
-- ============================================
CREATE TABLE `activity_modules` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `name` VARCHAR(100) NOT NULL,
    `emoji` VARCHAR(50) DEFAULT NULL,
    `supervisor_name` VARCHAR(100) DEFAULT NULL,
    `status` VARCHAR(20) DEFAULT 'ACTIVE' NOT NULL,
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: tag
-- ============================================
CREATE TABLE `tag` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `name` VARCHAR(255) DEFAULT NULL,
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: story
-- ============================================
CREATE TABLE `story` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `title` VARCHAR(255) DEFAULT NULL,
    `genre` VARCHAR(100) DEFAULT NULL,
    `status` VARCHAR(50) DEFAULT NULL,
    `cover_image` VARCHAR(255) DEFAULT NULL,
    `content` LONGTEXT DEFAULT NULL,
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: chapter
-- ============================================
CREATE TABLE `chapter` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `title` VARCHAR(255) DEFAULT NULL,
    `order_index` INT DEFAULT NULL,
    `story_id` INT DEFAULT NULL,
    INDEX `IDX_F981B52EAA5D4036` (`story_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: scene
-- ============================================
CREATE TABLE `scene` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `title` VARCHAR(255) DEFAULT NULL,
    `content` LONGTEXT DEFAULT NULL,
    `status` VARCHAR(50) DEFAULT NULL,
    `order_index` INT DEFAULT NULL,
    `chapter_id` INT DEFAULT NULL,
    INDEX `IDX_D979EFDA579F4768` (`chapter_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: contribution_version
-- ============================================
CREATE TABLE `contribution_version` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `author_name` VARCHAR(255) DEFAULT NULL,
    `content` LONGTEXT DEFAULT NULL,
    `version_message` LONGTEXT DEFAULT NULL,
    `scene_id` INT DEFAULT NULL,
    INDEX `IDX_FE3DA302166053B4` (`scene_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: drawing
-- ============================================
CREATE TABLE `drawing` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `title` VARCHAR(255) DEFAULT NULL,
    `description` LONGTEXT DEFAULT NULL,
    `created_at` DATETIME DEFAULT NULL,
    `published` TINYINT DEFAULT 0 NOT NULL,
    `user_id` INT DEFAULT NULL,
    INDEX `IDX_996B9FE7A76ED395` (`user_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: drawing_tag (join table)
-- ============================================
CREATE TABLE `drawing_tag` (
    `drawing_id` INT NOT NULL,
    `tag_id` INT NOT NULL,
    INDEX `IDX_FCDFB1B9E6552D89` (`drawing_id`),
    INDEX `IDX_FCDFB1B9BAD26311` (`tag_id`),
    PRIMARY KEY (`drawing_id`, `tag_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: drawing_like
-- ============================================
CREATE TABLE `drawing_like` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `drawing_id` INT DEFAULT NULL,
    `user_id` INT DEFAULT NULL,
    INDEX `IDX_6A90CF07E6552D89` (`drawing_id`),
    INDEX `IDX_6A90CF07A76ED395` (`user_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: layer
-- ============================================
CREATE TABLE `layer` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `name` VARCHAR(255) DEFAULT NULL,
    `order_index` INT DEFAULT NULL,
    `visible` TINYINT DEFAULT 1 NOT NULL,
    `drawing_id` INT DEFAULT NULL,
    INDEX `IDX_E4DB211AE6552D89` (`drawing_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: pixel_art
-- ============================================
CREATE TABLE `pixel_art` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `name` VARCHAR(255) DEFAULT NULL,
    `image_path` VARCHAR(255) DEFAULT NULL,
    `likes` INT DEFAULT 0 NOT NULL,
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: shapes_3d
-- ============================================
CREATE TABLE `shapes_3d` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `shape_type` VARCHAR(255) DEFAULT NULL,
    `color` VARCHAR(255) DEFAULT NULL,
    `texture` VARCHAR(255) DEFAULT NULL,
    `size` INT DEFAULT NULL,
    `image_path` VARCHAR(255) DEFAULT NULL,
    `likes` INT DEFAULT 0 NOT NULL,
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: posts
-- ============================================
CREATE TABLE `posts` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `description` LONGTEXT DEFAULT NULL,
    `image_path` VARCHAR(255) DEFAULT NULL,
    `magic_sparks` INT DEFAULT 0 NOT NULL,
    `author_id` INT DEFAULT NULL,
    `activity_id` INT DEFAULT NULL,
    INDEX `IDX_885DBAFAF675F31B` (`author_id`),
    INDEX `IDX_885DBAFA81C06096` (`activity_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: post_tags
-- ============================================
CREATE TABLE `post_tags` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `tag` VARCHAR(255) DEFAULT NULL,
    `post_id` INT DEFAULT NULL,
    INDEX `IDX_A6E9F32D4B89032C` (`post_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: likes
-- ============================================
CREATE TABLE `likes` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `post_id` INT DEFAULT NULL,
    `user_id` INT DEFAULT NULL,
    INDEX `IDX_49CA4E7D4B89032C` (`post_id`),
    INDEX `IDX_49CA4E7DA76ED395` (`user_id`),
    UNIQUE INDEX `unique_post_user_like` (`post_id`, `user_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: comments
-- ============================================
CREATE TABLE `comments` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `content` LONGTEXT DEFAULT NULL,
    `created_at` DATETIME DEFAULT NULL,
    `pixel_art_id` INT DEFAULT NULL,
    `shape_3d_id` INT DEFAULT NULL,
    `post_id` INT DEFAULT NULL,
    `user_id` INT DEFAULT NULL,
    INDEX `IDX_5F9E962AE85286B2` (`pixel_art_id`),
    INDEX `IDX_5F9E962AC6ACA2AD` (`shape_3d_id`),
    INDEX `IDX_5F9E962A4B89032C` (`post_id`),
    INDEX `IDX_5F9E962AA76ED395` (`user_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: museum
-- ============================================
CREATE TABLE `museum` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `title` VARCHAR(255) DEFAULT NULL,
    `author_name` VARCHAR(255) DEFAULT NULL,
    `description` LONGTEXT DEFAULT NULL,
    `genre` VARCHAR(100) DEFAULT NULL,
    `full_content` LONGTEXT DEFAULT NULL,
    `story_id` INT DEFAULT NULL,
    INDEX `IDX_62474477AA5D4036` (`story_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: museum_submissions
-- ============================================
CREATE TABLE `museum_submissions` (
    `id` INT AUTO_INCREMENT NOT NULL,
    `artwork_id` INT DEFAULT NULL,
    `type` VARCHAR(50) DEFAULT NULL,
    `status` VARCHAR(50) DEFAULT NULL,
    `image_path` VARCHAR(255) DEFAULT NULL,
    `title` VARCHAR(255) DEFAULT NULL,
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: doctrine_migration_versions (Symfony internal)
-- ============================================
CREATE TABLE `doctrine_migration_versions` (
    `version` VARCHAR(191) NOT NULL,
    `executed_at` DATETIME DEFAULT NULL,
    `execution_time` INT DEFAULT NULL,
    PRIMARY KEY (`version`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- TABLE: messenger_messages (Symfony Messenger)
-- ============================================
CREATE TABLE `messenger_messages` (
    `id` BIGINT AUTO_INCREMENT NOT NULL,
    `body` LONGTEXT NOT NULL,
    `headers` LONGTEXT NOT NULL,
    `queue_name` VARCHAR(190) NOT NULL,
    `created_at` DATETIME NOT NULL,
    `available_at` DATETIME NOT NULL,
    `delivered_at` DATETIME DEFAULT NULL,
    INDEX `IDX_75EA56E0FB7336F0` (`queue_name`),
    INDEX `IDX_75EA56E0E3BD61CE` (`available_at`),
    INDEX `IDX_75EA56E016BA31DB` (`delivered_at`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE = InnoDB;

-- ============================================
-- FOREIGN KEY CONSTRAINTS
-- ============================================
ALTER TABLE `chapter` ADD CONSTRAINT `FK_F981B52EAA5D4036` FOREIGN KEY (`story_id`) REFERENCES `story` (`id`);
ALTER TABLE `scene` ADD CONSTRAINT `FK_D979EFDA579F4768` FOREIGN KEY (`chapter_id`) REFERENCES `chapter` (`id`);
ALTER TABLE `contribution_version` ADD CONSTRAINT `FK_FE3DA302166053B4` FOREIGN KEY (`scene_id`) REFERENCES `scene` (`id`);
ALTER TABLE `drawing` ADD CONSTRAINT `FK_996B9FE7A76ED395` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);
ALTER TABLE `drawing_tag` ADD CONSTRAINT `FK_FCDFB1B9E6552D89` FOREIGN KEY (`drawing_id`) REFERENCES `drawing` (`id`) ON DELETE CASCADE;
ALTER TABLE `drawing_tag` ADD CONSTRAINT `FK_FCDFB1B9BAD26311` FOREIGN KEY (`tag_id`) REFERENCES `tag` (`id`) ON DELETE CASCADE;
ALTER TABLE `drawing_like` ADD CONSTRAINT `FK_6A90CF07E6552D89` FOREIGN KEY (`drawing_id`) REFERENCES `drawing` (`id`);
ALTER TABLE `drawing_like` ADD CONSTRAINT `FK_6A90CF07A76ED395` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);
ALTER TABLE `layer` ADD CONSTRAINT `FK_E4DB211AE6552D89` FOREIGN KEY (`drawing_id`) REFERENCES `drawing` (`id`);
ALTER TABLE `posts` ADD CONSTRAINT `FK_885DBAFAF675F31B` FOREIGN KEY (`author_id`) REFERENCES `user` (`id`);
ALTER TABLE `posts` ADD CONSTRAINT `FK_885DBAFA81C06096` FOREIGN KEY (`activity_id`) REFERENCES `activity` (`id`);
ALTER TABLE `post_tags` ADD CONSTRAINT `FK_A6E9F32D4B89032C` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`);
ALTER TABLE `likes` ADD CONSTRAINT `FK_49CA4E7D4B89032C` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`);
ALTER TABLE `likes` ADD CONSTRAINT `FK_49CA4E7DA76ED395` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);
ALTER TABLE `comments` ADD CONSTRAINT `FK_5F9E962AE85286B2` FOREIGN KEY (`pixel_art_id`) REFERENCES `pixel_art` (`id`);
ALTER TABLE `comments` ADD CONSTRAINT `FK_5F9E962AC6ACA2AD` FOREIGN KEY (`shape_3d_id`) REFERENCES `shapes_3d` (`id`);
ALTER TABLE `comments` ADD CONSTRAINT `FK_5F9E962A4B89032C` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`);
ALTER TABLE `comments` ADD CONSTRAINT `FK_5F9E962AA76ED395` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`);
ALTER TABLE `museum` ADD CONSTRAINT `FK_62474477AA5D4036` FOREIGN KEY (`story_id`) REFERENCES `story` (`id`);

-- Re-enable FK checks
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================
-- SEED DATA: Demo Accounts
-- ============================================
-- Admin:      admin@virtuarts.tn      / admin123
-- Supervisor: supervisor@virtuarts.tn / supervisor123
-- User:       user@virtuarts.tn       / user123
-- ============================================

INSERT INTO `user` (`id`, `first_name`, `last_name`, `email`, `password`, `role`, `age`, `points`, `level`, `xp`, `blocked`) VALUES
(1, 'Admin',      'VirtuArts', 'admin@virtuarts.tn',      '$2y$12$uJj3KzcZ9BjIFGNrT4vIverO1DnRZ3CUkHyph5IVlG9sGikMMOVla', 'ADMIN',      30, 0,   1, 0,  0),
(2, 'Supervisor', 'VirtuArts', 'supervisor@virtuarts.tn',  '$2y$12$W/lnBgitOAgUuH2leqPrG.Ex0JqQF0T2A1FoAYpaCZa5mZQXkBSla', 'SUPERVISOR', 28, 0,   1, 0,  0),
(3, 'User',       'Demo',      'user@virtuarts.tn',        '$2y$12$r6FXA4Bp8icxWFyL9AF1vu5loDVPytGqqAnOEc577GNoczaHngt9a', 'USER',       20, 100, 2, 50, 0);

-- ============================================
-- SEED DATA: Activity Modules
-- ============================================
INSERT INTO `activity_modules` (`id`, `name`, `emoji`, `supervisor_name`, `status`) VALUES
(1, 'Music Production',      '🎸', 'Supervisor VirtuArts', 'ACTIVE');

-- ============================================
-- SEED DATA: Sample Activities (Weekly Schedule)
-- ============================================
INSERT INTO `activity` (`id`, `name`, `day`, `time`, `supervisor`) VALUES
(1, 'Drawing Basics',         'Monday',    '10:00', 'Supervisor VirtuArts'),
(2, 'Story Writing',          'Monday',    '14:00', 'Supervisor VirtuArts'),
(3, 'Pixel Art Workshop',     'Tuesday',   '10:00', 'Supervisor VirtuArts'),
(4, 'Music Jam Session',      'Wednesday', '14:00', 'Supervisor VirtuArts'),
(5, 'Advanced Drawing',       'Thursday',  '10:00', 'Supervisor VirtuArts'),
(6, '3D Sculpting',           'Thursday',  '14:00', 'Supervisor VirtuArts'),
(7, 'Museum Curation',        'Friday',    '10:00', 'Supervisor VirtuArts'),
(8, 'Open Studio',            'Saturday',  '10:00', 'Supervisor VirtuArts');

-- ============================================
-- Mark Doctrine migration as executed (prevents re-run)
-- ============================================
INSERT INTO `doctrine_migration_versions` (`version`, `executed_at`, `execution_time`) VALUES
('DoctrineMigrations\\Version20260411112004', NOW(), 1000);

-- ============================================
-- DONE! Your VirtuArts database is ready.
-- ============================================


-- ============================================================
-- CODEV DATABASE
-- ============================================================
-- Project: Codev
-- Description: Developer community platform database
-- Database: codev_db
--
-- Features:
--   1. User accounts and authentication
--   2. User profiles
--   3. Offers and requests
--   4. Developer articles (Confluence integration)
--   5. Membership subscriptions
--   6. Payment records (PayPal)
--   7. AI usage tracking
--
-- This file contains the database structure only.
-- It does not contain real user data, passwords, or API keys.
--
-- ============================================================


-- Create database
CREATE DATABASE IF NOT EXISTS codev_db;

USE codev_db;


-- ============================================================
-- 1. USER ACCOUNT
-- ============================================================
-- Stores registered users and their login credentials.
-- Passwords must be stored as secure hashes.

CREATE TABLE IF NOT EXISTS user_account (
    user_id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    pass VARCHAR(255) NOT NULL,
    sessionId VARCHAR(255) DEFAULT NULL,

    PRIMARY KEY (user_id),
    UNIQUE KEY uq_user_account_email (email),
    UNIQUE KEY uq_user_account_sessionId (sessionId)
);


-- ============================================================
-- 2. USER PROFILE
-- ============================================================
-- Stores additional profile information for each user.

CREATE TABLE IF NOT EXISTS user_profile (
    profile_id INT NOT NULL AUTO_INCREMENT,
    user_id INT NOT NULL,
    bio TEXT DEFAULT NULL,
    location VARCHAR(150) DEFAULT NULL,
    avatar_url VARCHAR(2048) DEFAULT NULL,
    updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (profile_id),
    UNIQUE KEY uq_user_profile_user_id (user_id),

    CONSTRAINT fk_user_profile_user
        FOREIGN KEY (user_id)
        REFERENCES user_account (user_id)
        ON DELETE CASCADE
);


-- ============================================================
-- 3. POSTS
-- ============================================================
-- Stores community offers and requests.
--
-- type:
--   offer   = A user offering a service/resource
--   request = A user looking for something

CREATE TABLE IF NOT EXISTS posts (
    post_id INT NOT NULL AUTO_INCREMENT,
    user_id INT NOT NULL,
    type ENUM('offer', 'request') NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(100) NOT NULL,
    location VARCHAR(150) DEFAULT NULL,
    image_url VARCHAR(2048) DEFAULT NULL,
    expires_at DATETIME DEFAULT NULL,
    created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (post_id),

    KEY idx_posts_user_id (user_id),
    KEY idx_posts_type (type),
    KEY idx_posts_category (category),
    KEY idx_posts_created_at (created_at),

    CONSTRAINT fk_posts_user
        FOREIGN KEY (user_id)
        REFERENCES user_account (user_id)
        ON DELETE CASCADE
);


-- ============================================================
-- 4. ARTICLES
-- ============================================================
-- Stores article metadata connected to Confluence.
-- The actual article content is hosted in Confluence.
--
-- tags:
--   Stores article tags in JSON format.
--
-- confluence_page_id:
--   Unique ID of the corresponding Confluence page.

CREATE TABLE IF NOT EXISTS articles (
    article_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    user_id INT NOT NULL,
    tags LONGTEXT NOT NULL,
    confluence_page_id VARCHAR(100) NOT NULL,
    confluence_url VARCHAR(1000) DEFAULT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (article_id),
    UNIQUE KEY uq_articles_confluence_page_id (confluence_page_id),
    KEY idx_articles_user_id (user_id),

    CONSTRAINT fk_articles_user
        FOREIGN KEY (user_id)
        REFERENCES user_account (user_id)
        ON DELETE CASCADE
);


-- ============================================================
-- 5. CODEV MEMBERSHIPS
-- ============================================================
-- Stores each user's membership plan and expiration date.
--
-- plan:
--   FREE = Free membership
--   PLUS = Paid Plus membership

CREATE TABLE IF NOT EXISTS codev_memberships (
    user_id BIGINT NOT NULL,
    plan VARCHAR(12) NOT NULL DEFAULT 'FREE',
    expires_at DATETIME DEFAULT NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (user_id),

    CONSTRAINT fk_codev_memberships_user
        FOREIGN KEY (user_id)
        REFERENCES user_account (user_id)
        ON DELETE CASCADE
);


-- ============================================================
-- 6. CODEV PAYMENTS
-- ============================================================
-- Stores PayPal payment transactions and membership payment data.

CREATE TABLE IF NOT EXISTS codev_payments (
    payment_id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    paypal_order_id VARCHAR(80) NOT NULL,
    paypal_capture_id VARCHAR(100) DEFAULT NULL,
    amount DECIMAL(12,2) NOT NULL,
    currency CHAR(3) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'CREATED',
    membership_granted_at DATETIME DEFAULT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    captured_at DATETIME DEFAULT NULL,

    PRIMARY KEY (payment_id),
    UNIQUE KEY uq_codev_payments_paypal_order_id (paypal_order_id),
    KEY idx_codev_payments_user_id (user_id),

    CONSTRAINT fk_codev_payments_user
        FOREIGN KEY (user_id)
        REFERENCES user_account (user_id)
        ON DELETE CASCADE
);


-- ============================================================
-- 7. CODEV AI USAGE
-- ============================================================
-- Tracks AI requests made by users on a daily basis.
-- Used for enforcing AI usage limits.

CREATE TABLE IF NOT EXISTS codev_ai_usage (
    user_id BIGINT NOT NULL,
    usage_date DATE NOT NULL,
    request_count INT NOT NULL DEFAULT 0,

    PRIMARY KEY (user_id, usage_date),

    CONSTRAINT fk_codev_ai_usage_user
        FOREIGN KEY (user_id)
        REFERENCES user_account (user_id)
        ON DELETE CASCADE
);


-- ============================================================
-- DATABASE STRUCTURE COMPLETE
-- ============================================================
-- Tables:
--
-- user_account
-- user_profile
-- posts
-- articles
-- codev_memberships
-- codev_payments
-- codev_ai_usage
--
-- ============================================================

CREATE DATABASE social_media_management_system;

USE social_media_management_system;

-- =========================================
-- Phase 00 : Pre-requisites
-- =========================================

-- =========================================
-- Phase 01 : Master Data Management
-- =========================================

CREATE TABLE countries (
    country_id INT PRIMARY KEY AUTO_INCREMENT,
    country_name VARCHAR(100) NOT NULL,
    country_code VARCHAR(10),

    country_status ENUM('active','inactive')
    DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);

-- =========================================

CREATE TABLE states (
    state_id INT PRIMARY KEY AUTO_INCREMENT,

    country_id INT NOT NULL,

    state_name VARCHAR(100) NOT NULL,

    state_status ENUM('active','inactive')
    DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (country_id)
    REFERENCES countries(country_id)
);

-- =========================================

CREATE TABLE cities (
    city_id INT PRIMARY KEY AUTO_INCREMENT,

    state_id INT NOT NULL,

    city_name VARCHAR(100) NOT NULL,

    city_status ENUM('active','inactive')
    DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (state_id)
    REFERENCES states(state_id)
);

-- =========================================

CREATE TABLE user_types (
    user_type_id INT PRIMARY KEY AUTO_INCREMENT,

    user_type_name VARCHAR(100) NOT NULL,
    description TEXT,

    user_type_status ENUM('active','inactive')
    DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);

-- =========================================

CREATE TABLE platform_types (
    platform_type_id INT PRIMARY KEY AUTO_INCREMENT,

    platform_name VARCHAR(100) NOT NULL,
    platform_logo VARCHAR(255),

    platform_status ENUM('active','inactive')
    DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);

-- =========================================

CREATE TABLE content_types (
    content_type_id INT PRIMARY KEY AUTO_INCREMENT,

    content_type_name VARCHAR(100) NOT NULL,
    description TEXT,

    content_type_status ENUM('active','inactive')
    DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);

-- =========================================

CREATE TABLE post_types (
    post_type_id INT PRIMARY KEY AUTO_INCREMENT,

    post_type_name VARCHAR(100) NOT NULL,
    description TEXT,

    post_type_status ENUM('active','inactive')
    DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);

-- =========================================
-- Phase 02 : User Management
-- =========================================

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,

    user_type_id INT NOT NULL,

    country_id INT,
    state_id INT,
    city_id INT,

    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100),

    email VARCHAR(150) UNIQUE NOT NULL,
    mobile_number VARCHAR(20),

    password VARCHAR(255) NOT NULL,

    profile_image VARCHAR(255),

    user_status ENUM('active','inactive','blocked')
    DEFAULT 'active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (user_type_id)
    REFERENCES user_types(user_type_id),

    FOREIGN KEY (country_id)
    REFERENCES countries(country_id),

    FOREIGN KEY (state_id)
    REFERENCES states(state_id),

    FOREIGN KEY (city_id)
    REFERENCES cities(city_id)
);

-- =========================================
-- Phase 03 : Platform Content Management
-- =========================================

/*
    This table defines:
    Which content type belongs to which post type

    Example:
    Reel -> Video
    Story -> Image
    Carousel -> Multiple Images
*/

CREATE TABLE post_content_types (
    post_content_type_id INT PRIMARY KEY AUTO_INCREMENT,

    post_type_id INT NOT NULL,
    content_type_id INT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (post_type_id)
    REFERENCES post_types(post_type_id),

    FOREIGN KEY (content_type_id)
    REFERENCES content_types(content_type_id),

    UNIQUE(post_type_id, content_type_id)
);

-- =========================================

/*
    This table defines:
    Which platform supports which
    post + content combination

    Example:
    Instagram -> Reel + Video
    Facebook -> Story + Image
*/

CREATE TABLE platform_post_content_types (
    platform_post_content_type_id
    INT PRIMARY KEY AUTO_INCREMENT,

    platform_type_id INT NOT NULL,

    post_content_type_id INT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (platform_type_id)
    REFERENCES platform_types(platform_type_id),

    FOREIGN KEY (post_content_type_id)
    REFERENCES post_content_types(post_content_type_id)
);

-- =========================================

/*
    This table stores:
    User connected social platforms

    Example:
    User connected Instagram account
*/

CREATE TABLE user_platform_types (
    user_platform_type_id INT PRIMARY KEY AUTO_INCREMENT,

    user_id INT NOT NULL,

    platform_type_id INT NOT NULL,

    account_name VARCHAR(150),

    account_username VARCHAR(150),

    platform_account_id VARCHAR(255),

    connection_status
    ENUM('connected','disconnected')
    DEFAULT 'connected',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    FOREIGN KEY (platform_type_id)
    REFERENCES platform_types(platform_type_id),

    UNIQUE(user_id, platform_type_id)
);

-- =========================================
-- Explanation
-- =========================================

/*

Explanation
------------

Phase 00 designed for Pre-requisites.

Phase 01 designed for Master Data Management.
which includes the independent tables as master data to manage.
or we can say static data or tables for now.

This phase contains:
    - countries
    - states
    - cities
    - user_types
    - platform_types
    - content_types
    - post_types

These tables are mostly independent
and used as reference/master data
throughout the system.

Phase 02 : User Management

which includes only user table
Because we are designing system
to manage social media &
therefore we need users first.

We will see User roles &
permissions afterwards.

The reason is to design
system easily & smoothly.

This phase contains:
    - users

Phase 03 : Platform Content Management

To manage social media,
obviously we need platform,
post & content.

But there are various types
of platform, post & content.

This variety of platform,
post & content is stored as
independent master tables
in Phase 01.

Now we have connections
to manage like:

    - platforms & their post types
    - posts & their content types
    - users & their social medias

Therefore we have this
Phase 03 as
Platform Content Management.

This phase contains:
    - post_content_types
    - platform_post_content_types
    - user_platform_types
*/
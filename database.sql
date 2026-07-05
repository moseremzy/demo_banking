-- ===========================
-- ADMINS
-- ===========================
CREATE TABLE admin (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(150) UNIQUE,
    password VARCHAR(255)
);


-- ===========================
-- USERS
-- ===========================
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    firstname VARCHAR(255) NOT NULL,
    lastname VARCHAR(255) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20),
    gender VARCHAR(255),
    password VARCHAR(255),
    confirmation_code VARCHAR(250),
    password_reset_token VARCHAR(250),
    country VARCHAR(255),
    address VARCHAR(255),
    profile_photo VARCHAR(255),
    currencyCode VARCHAR(20),
    account_number VARCHAR(20),
    reset_pass_id VARCHAR(255),
    four_digit_pin VARCHAR(4),
    transaction_id INT,
    imf_wbs_confirmation_code VARCHAR(250),
    non_resident_code VARCHAR(250),
    anti_terrorism_verification_code VARCHAR(250),
    account_type ENUM('Savings', 'Corporate', 'Escrow', 'Current') DEFAULT 'Savings',
    virtual_card LONGTEXT NULL,

    monthly_income INT DEFAULT 0,
    monthly_outgoing INT DEFAULT 0,
    transaction_limit INT DEFAULT 0,
    pending_transactions INT DEFAULT 0,
    transactions_volume INT DEFAULT 0,

    user_status ENUM('Active', 'Pending') DEFAULT 'Pending',

    account_created_at DATETIME(6) DEFAULT CURRENT_TIMESTAMP(6)
);


-- ===========================
-- TRANSACTIONS
-- ===========================
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    account_name VARCHAR(250) NOT NULL,
    date DATETIME NOT NULL,
    kind ENUM('credit', 'debit', 'reversal') NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    currencyCode VARCHAR(20) NOT NULL,
    description VARCHAR(250) NOT NULL,

    FOREIGN KEY (user_id) REFERENCES users(id)
);
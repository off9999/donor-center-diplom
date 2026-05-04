-- Створення та вибір бази даних
CREATE DATABASE IF NOT EXISTS donor_center CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE donor_center;

-- Таблиця адміністраторів
CREATE TABLE admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблиця донорів
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    blood_type ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-') NOT NULL,
    ipn VARCHAR(10),
    photo_path VARCHAR(255),
    status ENUM('active','honorary','blocked') DEFAULT 'active',
    blood_donations_count INT DEFAULT 0,
    plasma_donations_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблиця акцій
CREATE TABLE actions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    admin_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    blood_type_needed VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (admin_id) REFERENCES admins(id)
);

-- Таблиця записів на донацію
CREATE TABLE appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    action_id INT DEFAULT NULL,
    type ENUM('blood','plasma','analysis') NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status ENUM('pending','confirmed','cancelled','completed') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (action_id) REFERENCES actions(id) ON DELETE SET NULL
);

-- Таблиця анкет
CREATE TABLE questionnaires (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    appointment_id INT NOT NULL UNIQUE,
    had_illness BOOLEAN DEFAULT FALSE,
    took_medications BOOLEAN DEFAULT FALSE,
    travelled_abroad BOOLEAN DEFAULT FALSE,
    additional_notes TEXT,
    filled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (appointment_id) REFERENCES appointments(id)
);

-- Таблиця результатів донацій
CREATE TABLE donations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    appointment_id INT NOT NULL,
    admin_id INT NOT NULL,
    donation_type ENUM('blood','plasma','analysis') NOT NULL,
    result ENUM('success','failed','cancelled') NOT NULL,
    notes TEXT,
    donation_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (appointment_id) REFERENCES appointments(id),
    FOREIGN KEY (admin_id) REFERENCES admins(id)
);

-- Тестовий адміністратор (пароль: admin123)
INSERT INTO admins (full_name, email, password_hash)
VALUES ('Адміністратор', 'admin@donor.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');
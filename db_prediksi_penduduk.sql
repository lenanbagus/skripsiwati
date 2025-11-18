-- Database: `db_prediksi_penduduk`

-- 1. Tabel untuk menyimpan data pengguna (login)
CREATE TABLE `users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `username` VARCHAR(100) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Tabel untuk menyimpan data sampel kependudukan
--    Setiap baris data terhubung ke seorang pengguna (user_id)
CREATE TABLE `population_data` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT NOT NULL,
  `tahun` INT(4) NOT NULL,
  `lahir` INT NOT NULL,
  `mati` INT NOT NULL,
  `datang` INT NOT NULL,
  `pindah` INT NOT NULL,
  `pertambahan_aktual` INT NOT NULL, -- Ini adalah variabel Y (Target/Label)
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 3. Tabel untuk menyimpan model yang sudah dilatih
--    Kita simpan koefisien (beta) hasil regresi di sini
CREATE TABLE `models` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT NOT NULL UNIQUE,
  `intercept` DOUBLE NOT NULL, -- Ini adalah b0
  `b_lahir` DOUBLE NOT NULL,   -- Ini adalah b1
  `b_mati` DOUBLE NOT NULL,    -- Ini adalah b2
  `b_datang` DOUBLE NOT NULL,  -- Ini adalah b3
  `b_pindah` DOUBLE NOT NULL,  -- Ini adalah b4
  `last_trained` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
) ENGINE=InnoDB;
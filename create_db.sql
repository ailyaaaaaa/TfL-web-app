# Create database script for Postcode Sorter

# Create the database
CREATE DATABASE IF NOT EXISTS postcode_sorter;
USE postcode_sorter;

# Create the tables
CREATE TABLE trainees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    postcode VARCHAR(10) NOT NULL
);

CREATE TABLE journey_times (
    id INT AUTO_INCREMENT PRIMARY KEY,
    school_postcode VARCHAR(10) NOT NULL,
    trainee_id INT NOT NULL,
    travel_time_minutes INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (trainee_id) REFERENCES trainees(id)
);

# Create the app user
CREATE USER IF NOT EXISTS 'postcode_sorter_app'@'localhost' IDENTIFIED BY 'qwertyuiop'; 
GRANT ALL PRIVILEGES ON postcode_sorter.* TO ' postcode_sorter_app'@'localhost';

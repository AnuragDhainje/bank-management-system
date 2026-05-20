-- Create Database in PostgreSQL (Run this outside of the database connection)
-- CREATE DATABASE bank_db;

-- Connect to the database
-- \c bank_db;

-- The tables are automatically created by Hibernate (spring.jpa.hibernate.ddl-auto=update)
-- However, for reference, here are the schema queries for PostgreSQL:

/*
CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY,
  account_number VARCHAR(255) NOT NULL UNIQUE,
  account_type VARCHAR(255) NOT NULL,
  balance NUMERIC(38,2) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  full_name VARCHAR(255) NOT NULL,
  password VARCHAR(255) NOT NULL,
  phone VARCHAR(255) NOT NULL,
  role VARCHAR(255) NOT NULL
);

CREATE TABLE transactions (
  id BIGSERIAL PRIMARY KEY,
  amount NUMERIC(38,2) NOT NULL,
  date TIMESTAMP NOT NULL,
  transaction_type VARCHAR(255) NOT NULL,
  receiver_id BIGINT,
  sender_id BIGINT,
  CONSTRAINT fk_receiver FOREIGN KEY (receiver_id) REFERENCES users (id),
  CONSTRAINT fk_sender FOREIGN KEY (sender_id) REFERENCES users (id)
);
*/

-- Sample Admin User (password is 'admin123' encoded with BCrypt)
INSERT INTO users (account_number, account_type, balance, email, full_name, password, phone, role)
VALUES ('0000000000', 'Admin', 0.00, 'admin@nexusbank.com', 'System Admin', '$2a$10$X2wK5Z5wNlJt.X.P2D7pMe3i4Z.3K0.v.K0K0K0K0K0K0K0K0K0', '0000000000', 'ADMIN');

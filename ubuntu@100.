CREATE USER IF NOT EXISTS 'ocms_user'@'localhost' IDENTIFIED BY 'ocms_pass';
CREATE USER IF NOT EXISTS 'ocms_user'@'127.0.0.1' IDENTIFIED BY 'ocms_pass';

GRANT ALL PRIVILEGES ON ocms_db.* TO 'ocms_user'@'localhost';
GRANT ALL PRIVILEGES ON ocms_db.* TO 'ocms_user'@'127.0.0.1';

FLUSH PRIVILEGES;

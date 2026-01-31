CREATE DATABASE AlkeWallet_dmv;
USE AlkeWallet_dmv;

SHOW DATABASES;
SELECT DATABASE();

CREATE TABLE usuario (
    user_id INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    contraseña VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    saldo DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    estado VARCHAR(20) NOT NULL DEFAULT 'activo',
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ultima_actualizacion DATETIME,
    PRIMARY KEY (user_id)
);

DESCRIBE usuario;

CREATE TABLE moneda (
    currency_id INT AUTO_INCREMENT,
    currency_name VARCHAR(50) NOT NULL,
    currency_symbol VARCHAR(10) NOT NULL,
    pais_origen VARCHAR(50),
    tipo_moneda VARCHAR(20) NOT NULL,
    tasa_cambio DECIMAL(15,4),
    activa BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_creacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    descripcion VARCHAR(255),
    PRIMARY KEY (currency_id)
);

DESCRIBE moneda;

CREATE TABLE transaccion (
    transaction_id INT AUTO_INCREMENT,
    sender_user_id INT NOT NULL,
    receiver_user_id INT NOT NULL,
    currency_id INT NOT NULL,
    importe DECIMAL(12,2) NOT NULL,
    tipo_transaccion VARCHAR(30) NOT NULL,
    estado_transaccion VARCHAR(20) NOT NULL DEFAULT 'completada',
    referencia VARCHAR(100),
    transaction_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    observaciones VARCHAR(255),
    PRIMARY KEY (transaction_id),
    FOREIGN KEY (sender_user_id) REFERENCES usuario(user_id),
    FOREIGN KEY (receiver_user_id) REFERENCES usuario(user_id),
    FOREIGN KEY (currency_id) REFERENCES moneda(currency_id)
);

DESCRIBE transaccion;

SHOW TABLES;

INSERT INTO usuario 
(nombre, apellido, email, contraseña, telefono, saldo, estado)
VALUES
('Juan', 'Perez', 'juan.perez@email.com', '1234', '111111111', 1500.00, 'activo'),
('Maria', 'Gomez', 'maria.gomez@email.com', '1234', '222222222', 2500.00, 'activo'),
('Carlos', 'Lopez', 'carlos.lopez@email.com', '1234', '333333333', 800.00, 'activo'),
('Ana', 'Martinez', 'ana.martinez@email.com', '1234', '444444444', 1200.00, 'activo'),
('Pedro', 'Sanchez', 'pedro.sanchez@email.com', '1234', '555555555', 3000.00, 'activo'),
('Laura', 'Diaz', 'laura.diaz@email.com', '1234', '666666666', 950.00, 'activo'),
('Diego', 'Rojas', 'diego.rojas@email.com', '1234', '777777777', 1800.00, 'activo'),
('Camila', 'Torres', 'camila.torres@email.com', '1234', '888888888', 2200.00, 'activo'),
('Felipe', 'Morales', 'felipe.morales@email.com', '1234', '999999999', 400.00, 'activo'),
('Valentina', 'Castro', 'valentina.castro@email.com', '1234', '101010101', 2700.00, 'activo');

SELECT * FROM usuario;

INSERT INTO moneda
(currency_name, currency_symbol, pais_origen, tipo_moneda, tasa_cambio, descripcion)
VALUES
('Peso Chileno', 'CLP', 'Chile', 'fiat', 1.0000, 'Moneda nacional de Chile'),
('Dólar Estadounidense', 'USD', 'Estados Unidos', 'fiat', 950.0000, 'Dólar estadounidense'),
('Euro', 'EUR', 'Unión Europea', 'fiat', 1020.0000, 'Euro'),
('Peso Argentino', 'ARS', 'Argentina', 'fiat', 1.1000, 'Peso argentino'),
('Real Brasileño', 'BRL', 'Brasil', 'fiat', 190.0000, 'Real brasileño'),
('Bitcoin', 'BTC', 'Global', 'cripto', 38000000.0000, 'Criptomoneda Bitcoin'),
('Ethereum', 'ETH', 'Global', 'cripto', 2500000.0000, 'Criptomoneda Ethereum'),
('Litecoin', 'LTC', 'Global', 'cripto', 80000.0000, 'Criptomoneda Litecoin'),
('Peso Mexicano', 'MXN', 'México', 'fiat', 55.0000, 'Peso mexicano'),
('Libra Esterlina', 'GBP', 'Reino Unido', 'fiat', 1200.0000, 'Libra esterlina');

SELECT * FROM moneda;

SELECT currency_id, currency_name FROM moneda;

INSERT INTO transaccion
(sender_user_id, receiver_user_id, currency_id, importe, tipo_transaccion, referencia)
VALUES
(1, 2, 1, 200.00, 'transferencia', 'TXN001'),
(2, 3, 2, 150.00, 'transferencia', 'TXN002'),
(3, 4, 3, 300.00, 'pago', 'TXN003'),
(4, 5, 1, 100.00, 'transferencia', 'TXN004'),
(5, 6, 4, 500.00, 'pago', 'TXN005'),
(6, 7, 5, 250.00, 'transferencia', 'TXN006'),
(7, 8, 6, 0.01, 'cripto', 'TXN007'),
(8, 9, 7, 0.05, 'cripto', 'TXN008'),
(9, 10, 8, 1.00, 'cripto', 'TXN009'),
(10, 1, 9, 400.00, 'transferencia', 'TXN010'),
(2, 1, 2, 350.00, 'transferencia', 'TXN011'),
(3, 2, 3, 120.00, 'pago', 'TXN012'),
(4, 3, 1, 80.00, 'transferencia', 'TXN013'),
(5, 4, 4, 600.00, 'pago', 'TXN014'),
(6, 5, 5, 200.00, 'transferencia', 'TXN015'),
(7, 6, 6, 0.02, 'cripto', 'TXN016'),
(8, 7, 7, 0.10, 'cripto', 'TXN017'),
(9, 8, 8, 2.00, 'cripto', 'TXN018'),
(10, 9, 9, 450.00, 'transferencia', 'TXN019'),
(1, 10, 10, 700.00, 'transferencia', 'TXN020');

SELECT * FROM transaccion;

SELECT user_id, nombre, apellido, email, saldo
FROM usuario;

SELECT user_id, nombre, apellido, saldo
FROM usuario
WHERE saldo > 2000;

SELECT 
    t.transaction_id,
    u1.nombre AS emisor,
    u2.nombre AS receptor,
    t.importe,
    m.currency_name,
    t.tipo_transaccion,
    t.transaction_date
FROM transaccion t
JOIN usuario u1 ON t.sender_user_id = u1.user_id
JOIN usuario u2 ON t.receiver_user_id = u2.user_id
JOIN moneda m ON t.currency_id = m.currency_id;

SELECT transaction_id, importe, transaction_date
FROM transaccion
ORDER BY transaction_date DESC;

SELECT 
    tipo_transaccion,
    COUNT(transaction_id) AS total_transacciones
FROM transaccion
GROUP BY tipo_transaccion;

SELECT 
    m.currency_name,
    SUM(t.importe) AS total_movido
FROM transaccion t
JOIN moneda m ON t.currency_id = m.currency_id
GROUP BY m.currency_name;

SELECT 
    u.nombre,
    COUNT(t.transaction_id) AS total_transacciones
FROM transaccion t
JOIN usuario u ON t.sender_user_id = u.user_id
GROUP BY u.nombre;

SELECT user_id, nombre, email
FROM usuario
WHERE user_id = 1;

UPDATE usuario
SET email = 'juan.perez.actualizado@email.com',
    ultima_actualizacion = NOW()
WHERE user_id = 1;

SELECT user_id, nombre, email, ultima_actualizacion
FROM usuario
WHERE user_id = 1;

SELECT *
FROM transaccion
WHERE transaction_id = 20;

DELETE FROM transaccion
WHERE transaction_id = 20;

SELECT *
FROM transaccion
WHERE transaction_id = 20;

SELECT user_id, nombre, saldo
FROM usuario
WHERE user_id IN (1, 2);

START TRANSACTION;

UPDATE usuario
SET saldo = saldo - 100
WHERE user_id = 1;

UPDATE usuario
SET saldo = saldo + 100
WHERE user_id = 2;

COMMIT;

SELECT user_id, nombre, saldo
FROM usuario
WHERE user_id IN (1, 2);

SELECT user_id, nombre, saldo
FROM usuario
WHERE user_id = 1;

START TRANSACTION;

UPDATE usuario
SET saldo = saldo - 1000
WHERE user_id = 1;

-- Error intencional (usuario inexistente)
UPDATE usuario
SET saldo = saldo + 1000
WHERE user_id = 999;

ROLLBACK;

SELECT user_id, nombre, saldo
FROM usuario
WHERE user_id = 1;






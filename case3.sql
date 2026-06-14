CREATE DATABASE IF NOT EXISTS tourism;
USE tourism;

-- Таблица клиентов (справочник)
CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100)
);

-- Таблица стран (справочник)
CREATE TABLE countries (
    country_id INT AUTO_INCREMENT PRIMARY KEY,
    country_name VARCHAR(100) NOT NULL
);

-- Таблица услуг (справочник)
CREATE TABLE services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    description TEXT
);

-- Таблица туров (справочник)
CREATE TABLE tours (
    tour_id INT AUTO_INCREMENT PRIMARY KEY,
    tour_name VARCHAR(100) NOT NULL,
    country_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    duration_days INT NOT NULL,

    FOREIGN KEY (country_id)
        REFERENCES countries(country_id)
);

-- Таблица заказов туров
-- (таблица переменной информации)
CREATE TABLE tour_orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    tour_id INT NOT NULL,
    service_id INT NOT NULL,
    order_date DATE NOT NULL,
    people_count INT NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (client_id)
        REFERENCES clients(client_id),

    FOREIGN KEY (tour_id)
        REFERENCES tours(tour_id),

    FOREIGN KEY (service_id)
        REFERENCES services(service_id)
);

-- Заполнение таблицы клиентов
INSERT INTO clients (full_name, phone, email)
VALUES
('Иванов Иван Иванович', '+79990000001', 'ivanov@example.com'),
('Петров Петр Петрович', '+79990000002', 'petrov@example.com'),
('Сидоров Сергей Алексеевич', '+79990000003', 'sidorov@example.com');

-- Заполнение таблицы стран
INSERT INTO countries (country_name)
VALUES
('Турция'),
('Египет'),
('Таиланд');

-- Заполнение таблицы услуг
INSERT INTO services (service_name, description)
VALUES
('Бронирование тура', 'Оформление туристической поездки'),
('Трансфер', 'Доставка туриста из аэропорта в отель'),
('Экскурсия', 'Организация экскурсионной программы');

-- Заполнение таблицы туров
INSERT INTO tours (tour_name, country_id, price, duration_days)
VALUES
('Отдых в Анталии', 1, 75000.00, 7),
('Пирамиды Египта', 2, 90000.00, 10),
('Пляжи Пхукета', 3, 120000.00, 14);

-- Заполнение таблицы заказов
INSERT INTO tour_orders (
    client_id,
    tour_id,
    service_id,
    order_date,
    people_count,
    total_price
)
VALUES
(1, 1, 1, '2026-06-14', 2, 150000.00),
(2, 2, 3, '2026-06-15', 1, 90000.00),
(3, 3, 2, '2026-06-16', 3, 360000.00);
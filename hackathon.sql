CREATE DATABASE review;
USE review;

CREATE TABLE Users(
    user_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    account_type ENUM("Standard","Premium","VIP") NOT NULL,
    budget_cap DATE NOT NULL
);

CREATE TABLE Auction_Items(
    item_id VARCHAR(5) PRIMARY KEY,
    item_name VARCHAR(100) UNIQUE NOT NULL,
    category VARCHAR(50) NOT NULL,
    start_price DECIMAL(15,2) NOT NULL,
    end_time DATETIME NOT NULL,
    status ENUM('Active', 'Closed', 'Canceled') NOT NULL
);

CREATE TABLE Bids(
    bid_id INT PRIMARY KEY AUTO_INCREMENT,
    item_id VARCHAR(5),
    user_id VARCHAR(5),
    bid_amount DECIMAL(15,2) NOT NULL,
    bid_time DATETIME NOT NULL,
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Winners(
    winner_id INT PRIMARY KEY AUTO_INCREMENT,
    item_id VARCHAR(5),
    user_id VARCHAR(5),
    final_price DECIMAL(15,2) NOT NULL,
    win_date DATE NOT NULL,
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

INSERT INTO Users(user_id, full_name, email, phone, account_type, budget_cap) VALUES
('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10'),
('U02', 'Trần Minh Tú', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');

INSERT INTO Auction_Items VALUES
('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');

INSERT INTO Bids(item_id, user_id, bid_amount, bid_time) VALUES
('I01', 'U01', 55000000, '2025-11-10 09:00:00'),
('I02', 'U02', 16000000, '2025-11-10 10:30:00'),
('I01', 'U03', 60000000, '2025-11-11 14:00:00'),
('I03', 'U04', 36000000, '2025-11-12 08:00:00'),
('I02', 'U01', 17500000, '2025-11-12 15:20:00');
-- c4
UPDATE Auction_Items
SET start_price = start_price * 1.15
WHERE item_id = "I01";
-- c5
UPDATE Users 
SET account_type = "VIP"
WHERE user_id= 'U02';
-- c6
DELETE FROM Bids
WHERE   bid_amount < 15000000;
-- c7
ALTER TABLE Bids 
ADD CONSTRAINT chk_bid_amount CHECK (bid_amount > 0);
-- c8
ALTER TABLE Auction_Items 
ALTER COLUMN status SET DEFAULT 'Active';
-- c9
ALTER TABLE Users 
ADD COLUMN location VARCHAR(100);
-- c10
SELECT * FROM Auction_Items 
WHERE category IN ('Tech', 'Jewelry');
-- c11
SELECT full_name, email FROM Users 
WHERE full_name LIKE '%a%';
-- c12
SELECT item_id, item_name, end_time FROM Auction_Items 
ORDER BY end_time ASC;
-- c13
SELECT * FROM Auction_Items 
ORDER BY start_price DESC LIMIT 3;
-- c14
SELECT item_name, category FROM Auction_Items 
LIMIT 2 OFFSET 1;
-- c15
UPDATE Auction_Items 
SET start_price = start_price * 0.9 
WHERE TIME(end_time) < '12:00:00';
-- c16
UPDATE Users 
SET full_name = LOWER(full_name);
-- c17
DELETE FROM Bids 
WHERE item_id IN (SELECT item_id FROM Auction_Items WHERE status = 'Canceled');
DELETE FROM Auction_Items 
WHERE status = 'Canceled';
-- c18
SELECT b.bid_id, u.full_name, i.item_name, b.bid_amount
FROM Bids b
JOIN Users u ON b.user_id = u.user_id
JOIN Auction_Items i ON b.item_id = i.item_id
WHERE i.status = 'Active';
-- c20
SELECT item_id, SUM(bid_amount) AS total_amount
FROM Bids 
GROUP BY item_id;
-- c22
SELECT * FROM Bids 
WHERE bid_amount < (SELECT AVG(bid_amount) FROM Bids);
-- c23
SELECT DISTINCT u.full_name, u.account_type
FROM Users u
JOIN Bids b ON u.user_id = b.user_id
JOIN Auction_Items i ON b.item_id = i.item_id
WHERE i.item_name = 'Rolex Datejust 1970';
-- c24
SELECT * FROM Auction_Items 
WHERE end_time BETWEEN '2025-11-01 00:00:00' AND '2025-11-30 23:59:59';


create database stockmarket;
use stockmarket;
-- 1. STOCK_EXCHANGES
CREATE TABLE stock_exchanges (
    exchange_id      INT PRIMARY KEY AUTO_INCREMENT,
    exchange_name    VARCHAR(100) NOT NULL,
    country          VARCHAR(100),
    timezone         VARCHAR(50)
);

-- 2. COMPANIES
CREATE TABLE companies (
    company_id       INT PRIMARY KEY AUTO_INCREMENT,
    company_name     VARCHAR(150) NOT NULL,
    industry         VARCHAR(100),
    headquarters     VARCHAR(150),
    founded_year     INT
);

-- 3. STOCKS
CREATE TABLE stocks (
    stock_id         INT PRIMARY KEY AUTO_INCREMENT,
    company_id       INT NOT NULL,
    exchange_id      INT NOT NULL,
    ticker_symbol    VARCHAR(20) NOT NULL UNIQUE,
    
    FOREIGN KEY (company_id) REFERENCES companies(company_id),
    FOREIGN KEY (exchange_id) REFERENCES stock_exchanges(exchange_id)
);

-- 4. DAILY_PRICES
CREATE TABLE daily_prices (
    price_id         INT PRIMARY KEY AUTO_INCREMENT,
    stock_id         INT NOT NULL,
    price_date       DATE NOT NULL,
    open_price       DECIMAL(12,4),
    close_price      DECIMAL(12,4),
    high_price       DECIMAL(12,4),
    low_price        DECIMAL(12,4),
    volume_traded    BIGINT,

    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);

-- 5. USERS
CREATE TABLE users (
    user_id          INT PRIMARY KEY AUTO_INCREMENT,
    full_name        VARCHAR(150),
    email            VARCHAR(150) UNIQUE NOT NULL,
    password_hash    VARCHAR(200),
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. PORTFOLIOS
CREATE TABLE portfolios (
    portfolio_id     INT PRIMARY KEY AUTO_INCREMENT,
    user_id          INT NOT NULL,
    portfolio_name   VARCHAR(100),
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 7. PORTFOLIO_HOLDINGS
CREATE TABLE portfolio_holdings (
    holding_id       INT PRIMARY KEY AUTO_INCREMENT,
    portfolio_id     INT NOT NULL,
    stock_id         INT NOT NULL,
    quantity         DECIMAL(18,4) NOT NULL,
    avg_buy_price    DECIMAL(12,4),

    FOREIGN KEY (portfolio_id) REFERENCES portfolios(portfolio_id),
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);

-- 8. TRADE_HISTORY
CREATE TABLE trade_history (
    trade_id         INT PRIMARY KEY AUTO_INCREMENT,
    user_id          INT NOT NULL,
    stock_id         INT NOT NULL,
    trade_type       ENUM('BUY', 'SELL') NOT NULL,
    trade_price      DECIMAL(12,4) NOT NULL,
    quantity         DECIMAL(18,4) NOT NULL,
    trade_timestamp  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);

INSERT INTO stock_exchanges (exchange_id, exchange_name, country, timezone) VALUES
(1,'NYSE','USA','EST'),(2,'NASDAQ','USA','EST'),(3,'LSE','UK','GMT'),(4,'NSE','India','IST'),
(5,'BSE','India','IST'),(6,'TSX','Canada','EST'),(7,'ASX','Australia','AEST'),
(8,'JPX','Japan','JST'),(9,'SSE','China','CST'),(10,'HKEX','Hong Kong','HKT'),
(11,'FWB','Germany','CET'),(12,'Euronext','EU','CET'),(13,'KRX','South Korea','KST'),
(14,'SIX','Switzerland','CET'),(15,'MOEX','Russia','MSK'),
(16,'BMV','Mexico','CST'),(17,'B3','Brazil','BRT'),(18,'JSE','South Africa','SAST'),
(19,'SGX','Singapore','SGT'),(20,'TASE','Israel','IST'),
(21,'ADX','UAE','GST'),(22,'KASE','Kazakhstan','ALMT'),
(23,'OSLO','Norway','CET'),(24,'BIST','Turkey','TRT'),(25,'VSE','Austria','CET');

INSERT INTO companies (company_id, company_name, industry, headquarters, founded_year) VALUES
(1,'Apple','Tech','USA',1976),(2,'Google','Tech','USA',1998),(3,'Microsoft','Tech','USA',1975),
(4,'Amazon','E-Commerce','USA',1994),(5,'Tesla','Automobile','USA',2003),
(6,'Tata','Conglomerate','India',1868),(7,'Reliance','Energy','India',1966),
(8,'Samsung','Electronics','South Korea',1938),(9,'Toyota','Automobile','Japan',1937),
(10,'Sony','Electronics','Japan',1946),(11,'IBM','Tech','USA',1911),
(12,'Intel','Semiconductors','USA',1968),(13,'Meta','Social Media','USA',2004),
(14,'Netflix','Streaming','USA',1997),(15,'Infosys','IT','India',1981),
(16,'Wipro','IT','India',1945),(17,'Oracle','Tech','USA',1977),
(18,'Cisco','Networking','USA',1984),(19,'BMW','Automobile','Germany',1916),
(20,'Siemens','Engineering','Germany',1847),(21,'Adobe','Software','USA',1982),
(22,'PayPal','Fintech','USA',1998),(23,'Uber','Transport','USA',2009),
(24,'Airbnb','Hospitality','USA',2008),(25,'Spotify','Media','Sweden',2006);

INSERT INTO stocks (stock_id, company_id, exchange_id, ticker_symbol) VALUES
(1,1,2,'AAPL'),(2,2,2,'GOOGL'),(3,3,2,'MSFT'),(4,4,1,'AMZN'),(5,5,1,'TSLA'),
(6,6,4,'TATA'),(7,7,4,'RIL'),(8,8,13,'SSNL'),(9,9,8,'TM'),
(10,10,8,'SNE'),(11,11,1,'IBM'),(12,12,1,'INTC'),
(13,13,2,'META'),(14,14,2,'NFLX'),(15,15,4,'INFY'),
(16,16,4,'WIPRO'),(17,17,1,'ORCL'),(18,18,1,'CSCO'),
(19,19,11,'BMW'),(20,20,11,'SIE'),
(21,21,2,'ADBE'),(22,22,2,'PYPL'),
(23,23,1,'UBER'),(24,24,1,'ABNB'),(25,25,3,'SPOT');

INSERT INTO daily_prices (price_id, stock_id, price_date, open_price, close_price, high_price, low_price, volume_traded) VALUES
(1,1,'2025-01-01',180,185,190,175,1000000),
(2,2,'2025-01-01',140,145,148,138,900000),
(3,3,'2025-01-01',300,305,310,295,850000),
(4,4,'2025-01-01',160,162,165,158,700000),
(5,5,'2025-01-01',250,252,260,245,950000),
(6,6,'2025-01-01',90,92,94,88,500000),
(7,7,'2025-01-01',110,111,115,109,600000),
(8,8,'2025-01-01',100,102,105,98,450000),
(9,9,'2025-01-01',170,172,175,168,300000),
(10,10,'2025-01-01',120,121,123,119,350000),
(11,11,'2025-01-01',135,136,138,134,280000),
(12,12,'2025-01-01',40,41,42,39,400000),
(13,13,'2025-01-01',280,282,285,275,500000),
(14,14,'2025-01-01',480,490,500,470,350000),
(15,15,'2025-01-01',20,21,22,19,600000),
(16,16,'2025-01-01',25,26,27,24,550000),
(17,17,'2025-01-01',90,91,92,88,450000),
(18,18,'2025-01-01',55,56,57,54,390000),
(19,19,'2025-01-01',85,86,90,84,250000),
(20,20,'2025-01-01',95,96,100,94,240000),
(21,21,'2025-01-01',600,610,620,590,310000),
(22,22,'2025-01-01',75,76,78,74,280000),
(23,23,'2025-01-01',45,46,48,44,600000),
(24,24,'2025-01-01',120,122,125,118,410000),
(25,25,'2025-01-01',200,205,208,195,350000);

INSERT INTO users (user_id, full_name, email, password_hash) VALUES
(1,'User1','user1@mail.com','pass'),(2,'User2','user2@mail.com','pass'),
(3,'User3','user3@mail.com','pass'),(4,'User4','user4@mail.com','pass'),
(5,'User5','user5@mail.com','pass'),(6,'User6','user6@mail.com','pass'),
(7,'User7','user7@mail.com','pass'),(8,'User8','user8@mail.com','pass'),
(9,'User9','user9@mail.com','pass'),(10,'User10','user10@mail.com','pass'),
(11,'User11','user11@mail.com','pass'),(12,'User12','user12@mail.com','pass'),
(13,'User13','user13@mail.com','pass'),(14,'User14','user14@mail.com','pass'),
(15,'User15','user15@mail.com','pass'),(16,'User16','user16@mail.com','pass'),
(17,'User17','user17@mail.com','pass'),(18,'User18','user18@mail.com','pass'),
(19,'User19','user19@mail.com','pass'),(20,'User20','user20@mail.com','pass'),
(21,'User21','user21@mail.com','pass'),(22,'User22','user22@mail.com','pass'),
(23,'User23','user23@mail.com','pass'),(24,'User24','user24@mail.com','pass'),
(25,'User25','user25@mail.com','pass');

INSERT INTO portfolios (portfolio_id, user_id, portfolio_name) VALUES
(1,1,'P1'),(2,2,'P2'),(3,3,'P3'),(4,4,'P4'),(5,5,'P5'),
(6,6,'P6'),(7,7,'P7'),(8,8,'P8'),(9,9,'P9'),(10,10,'P10'),
(11,11,'P11'),(12,12,'P12'),(13,13,'P13'),(14,14,'P14'),(15,15,'P15'),
(16,16,'P16'),(17,17,'P17'),(18,18,'P18'),(19,19,'P19'),(20,20,'P20'),
(21,21,'P21'),(22,22,'P22'),(23,23,'P23'),(24,24,'P24'),(25,25,'P25');

INSERT INTO portfolio_holdings (holding_id, portfolio_id, stock_id, quantity, avg_buy_price) VALUES
(1,1,1,10,180),(2,2,2,15,140),(3,3,3,20,300),(4,4,4,12,160),(5,5,5,8,250),
(6,6,6,50,90),(7,7,7,40,110),(8,8,8,25,100),(9,9,9,10,170),(10,10,10,18,120),
(11,11,11,22,135),(12,12,12,60,40),(13,13,13,9,280),(14,14,14,5,480),(15,15,15,100,20),
(16,16,16,80,25),(17,17,17,30,90),(18,18,18,45,55),(19,19,19,20,85),(20,20,20,25,95),
(21,21,21,4,600),(22,22,22,33,75),(23,23,23,40,45),(24,24,24,15,120),(25,25,25,10,200);

INSERT INTO trade_history (trade_id, user_id, stock_id, trade_type, trade_price, quantity) VALUES
(1,1,1,'BUY',180,10),(2,2,2,'BUY',140,15),(3,3,3,'BUY',300,20),(4,4,4,'BUY',160,12),
(5,5,5,'BUY',250,8),(6,6,6,'BUY',90,50),(7,7,7,'BUY',110,40),(8,8,8,'BUY',100,25),
(9,9,9,'BUY',170,10),(10,10,10,'BUY',120,18),(11,11,11,'BUY',135,22),(12,12,12,'BUY',40,60),
(13,13,13,'BUY',280,9),(14,14,14,'BUY',480,5),(15,15,15,'BUY',20,100),
(16,16,16,'BUY',25,80),(17,17,17,'BUY',90,30),(18,18,18,'BUY',55,45),
(19,19,19,'BUY',85,20),(20,20,20,'BUY',95,25),(21,21,21,'BUY',600,4),
(22,22,22,'BUY',75,33),(23,23,23,'BUY',45,40),(24,24,24,'BUY',120,15),(25,25,25,'BUY',200,10);

/*Get all stocks with their company names and exchange names*/
SELECT s.ticker_symbol, c.company_name, e.exchange_name
FROM stocks s
JOIN companies c ON s.company_id = c.company_id
JOIN stock_exchanges e ON s.exchange_id = e.exchange_id;

/*Show all daily prices with stock ticker and company name*/
SELECT d.price_date, s.ticker_symbol, c.company_name, d.close_price
FROM daily_prices d
JOIN stocks s ON d.stock_id = s.stock_id
JOIN companies c ON s.company_id = c.company_id;

/*List all users with their portfolio names*/
SELECT u.full_name, p.portfolio_name
FROM users u
JOIN portfolios p ON u.user_id = p.user_id;

/*Show portfolio holdings with stock ticker and quantity*/
SELECT p.portfolio_name, s.ticker_symbol, h.quantity
FROM portfolio_holdings h
JOIN portfolios p ON h.portfolio_id = p.portfolio_id
JOIN stocks s ON h.stock_id = s.stock_id;

/* Display all trades with user name and stock ticker*/
SELECT u.full_name, s.ticker_symbol, t.trade_type, t.trade_price
FROM trade_history t
JOIN users u ON t.user_id = u.user_id
JOIN stocks s ON t.stock_id = s.stock_id;

/*Get total number of trades per user*/
SELECT u.full_name, COUNT(t.trade_id) AS total_trades
FROM users u
JOIN trade_history t ON u.user_id = t.user_id
GROUP BY u.full_name;

/*Show all stocks listed on NASDAQ*/
SELECT s.ticker_symbol, c.company_name
FROM stocks s
JOIN companies c ON s.company_id = c.company_id
JOIN stock_exchanges e ON s.exchange_id = e.exchange_id
WHERE e.exchange_name = 'NASDAQ';

/*Get all Indian companies and their stock tickers*/
SELECT c.company_name, s.ticker_symbol
FROM companies c
JOIN stocks s ON c.company_id = s.company_id
WHERE c.headquarters = 'India';

/*Show portfolio value using latest closing prices*/
SELECT p.portfolio_name,
       SUM(h.quantity * d.close_price) AS portfolio_value
FROM portfolio_holdings h
JOIN portfolios p ON h.portfolio_id = p.portfolio_id
JOIN daily_prices d ON h.stock_id = d.stock_id
GROUP BY p.portfolio_name;

/*Show users who traded Tesla*/
SELECT DISTINCT u.full_name
FROM users u
JOIN trade_history t ON u.user_id = t.user_id
JOIN stocks s ON t.stock_id = s.stock_id
WHERE s.ticker_symbol = 'TSLA';

/*Display highest stock closing price*/
SELECT s.ticker_symbol, MAX(d.close_price) AS highest_price
FROM daily_prices d
JOIN stocks s ON d.stock_id = s.stock_id
GROUP BY s.ticker_symbol;

/*List users with their portfolio stocks*/
SELECT u.full_name, p.portfolio_name, s.ticker_symbol
FROM users u
JOIN portfolios p ON u.user_id = p.user_id
JOIN portfolio_holdings h ON p.portfolio_id = h.portfolio_id
JOIN stocks s ON h.stock_id = s.stock_id;

/*Show all stocks traded by each user*/
SELECT u.full_name, s.ticker_symbol
FROM trade_history t
JOIN users u ON t.user_id = u.user_id
JOIN stocks s ON t.stock_id = s.stock_id;

/*Show company-wise total volume traded*/
SELECT c.company_name, SUM(d.volume_traded) AS total_volume
FROM daily_prices d
JOIN stocks s ON d.stock_id = s.stock_id
JOIN companies c ON s.company_id = c.company_id
GROUP BY c.company_name;

/*Show exchange-wise stock count*/
SELECT e.exchange_name, COUNT(s.stock_id) AS total_stocks
FROM stock_exchanges e
JOIN stocks s ON e.exchange_id = s.exchange_id
GROUP BY e.exchange_name;

/*Show all BUY trades with company names*/
SELECT u.full_name, c.company_name, t.trade_price
FROM trade_history t
JOIN users u ON t.user_id = u.user_id
JOIN stocks s ON t.stock_id = s.stock_id
JOIN companies c ON s.company_id = c.company_id
WHERE t.trade_type = 'BUY';

/* Find user who owns the highest quantity of any stock*/
SELECT p.portfolio_name, s.ticker_symbol, h.quantity
FROM portfolio_holdings h
JOIN portfolios p ON h.portfolio_id = p.portfolio_id
JOIN stocks s ON h.stock_id = s.stock_id
ORDER BY h.quantity DESC
LIMIT 1;

/*Display stock prices with exchange name*/
SELECT s.ticker_symbol, e.exchange_name, d.close_price
FROM daily_prices d
JOIN stocks s ON d.stock_id = s.stock_id
JOIN stock_exchanges e ON s.exchange_id = e.exchange_id;

/*Show users who invested in IT companies*/
SELECT DISTINCT u.full_name
FROM users u
JOIN trade_history t ON u.user_id = t.user_id
JOIN stocks s ON t.stock_id = s.stock_id
JOIN companies c ON s.company_id = c.company_id
WHERE c.industry = 'IT';

/*Show portfolio profits using avg buy vs close price*/
SELECT p.portfolio_name,
       SUM((d.close_price - h.avg_buy_price) * h.quantity) AS profit
FROM portfolio_holdings h
JOIN portfolios p ON h.portfolio_id = p.portfolio_id
JOIN daily_prices d ON h.stock_id = d.stock_id
GROUP BY p.portfolio_name;

/*Show companies traded by each user*/
SELECT u.full_name, c.company_name
FROM trade_history t
JOIN users u ON t.user_id = u.user_id
JOIN stocks s ON t.stock_id = s.stock_id
JOIN companies c ON s.company_id = c.company_id;

/*Show exchange-wise daily traded volume*/
SELECT e.exchange_name, SUM(d.volume_traded) AS total_volume
FROM daily_prices d
JOIN stocks s ON d.stock_id = s.stock_id
JOIN stock_exchanges e ON s.exchange_id = e.exchange_id
GROUP BY e.exchange_name;

/*Display all stocks held in Portfolio P10*/
SELECT s.ticker_symbol, h.quantity
FROM portfolio_holdings h
JOIN portfolios p ON h.portfolio_id = p.portfolio_id
JOIN stocks s ON h.stock_id = s.stock_id
WHERE p.portfolio_name = 'P10';

/*Show users with total invested amount*/
SELECT u.full_name,
       SUM(h.quantity * h.avg_buy_price) AS total_invested
FROM users u
JOIN portfolios p ON u.user_id = p.user_id
JOIN portfolio_holdings h ON p.portfolio_id = h.portfolio_id
GROUP BY u.full_name;

/*Show stocks that were both traded and held*/
SELECT DISTINCT s.ticker_symbol
FROM stocks s
JOIN trade_history t ON s.stock_id = t.stock_id
JOIN portfolio_holdings h ON s.stock_id = h.stock_id;

/*Show company with highest stock price*/
SELECT c.company_name, MAX(d.close_price) AS highest_price
FROM daily_prices d
JOIN stocks s ON d.stock_id = s.stock_id
JOIN companies c ON s.company_id = c.company_id
GROUP BY c.company_name
ORDER BY highest_price DESC
LIMIT 1;

/*Show portfolio-wise stock count*/
SELECT p.portfolio_name, COUNT(h.stock_id) AS total_stocks
FROM portfolios p
JOIN portfolio_holdings h ON p.portfolio_id = h.portfolio_id
GROUP BY p.portfolio_name;

/*Show users who traded stocks on NYSE*/
SELECT DISTINCT u.full_name
FROM users u
JOIN trade_history t ON u.user_id = t.user_id
JOIN stocks s ON t.stock_id = s.stock_id
JOIN stock_exchanges e ON s.exchange_id = e.exchange_id
WHERE e.exchange_name = 'NYSE';

/*Show all companies with their exchange names*/
SELECT c.company_name, e.exchange_name
FROM companies c
JOIN stocks s ON c.company_id = s.company_id
JOIN stock_exchanges e ON s.exchange_id = e.exchange_id;

/*Show user-wise profit/loss*/
SELECT u.full_name,
       SUM((d.close_price - h.avg_buy_price) * h.quantity) AS total_profit
FROM users u
JOIN portfolios p ON u.user_id = p.user_id
JOIN portfolio_holdings h ON p.portfolio_id = h.portfolio_id
JOIN daily_prices d ON h.stock_id = d.stock_id
GROUP BY u.full_name;
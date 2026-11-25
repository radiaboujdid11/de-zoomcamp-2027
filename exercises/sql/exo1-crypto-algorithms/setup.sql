DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS coins;

CREATE TABLE coins (code VARCHAR(10), algorithm VARCHAR(30));
CREATE TABLE transactions (coin_code VARCHAR(10), dt DATE, volume NUMERIC(20,9));

INSERT INTO coins VALUES ('BTC','Scrypt'), ('ETH','Ethash'), ('XYZ','X11');

INSERT INTO transactions VALUES
('BTC','2020-01-15',10.5),
('BTC','2020-05-03',4.25),
('ETH','2020-02-20',3),
('ETH','2020-11-30',7.123456789),
('BTC','2019-12-31',99);

PRAGMA foreign_keys=ON;
BEGIN;
CREATE TABLE customers(id INTEGER PRIMARY KEY, name TEXT NOT NULL, city TEXT NOT NULL);
CREATE TABLE products(id INTEGER PRIMARY KEY, product TEXT NOT NULL, category TEXT NOT NULL);
CREATE TABLE orders(id INTEGER PRIMARY KEY, customer_id INTEGER NOT NULL REFERENCES customers(id), ordered_on TEXT NOT NULL, status TEXT NOT NULL CHECK(status IN ('Paid','Cancelled','Pending')));
CREATE TABLE items(order_id INTEGER REFERENCES orders(id), product_id INTEGER REFERENCES products(id), qty INTEGER NOT NULL CHECK(qty>0), price_inr INTEGER NOT NULL CHECK(price_inr>=0), PRIMARY KEY(order_id,product_id)) WITHOUT ROWID;
INSERT INTO customers VALUES (1,'Anu','Chennai'),(2,'Ravi','Pune'),(3,'Nila','Chennai'),(4,'Dev','Delhi'),(5,'Meera','Pune'),(6,'Sam','Kochi');
INSERT INTO products VALUES (1,'Keyboard','Electronics'),(2,'Mouse','Electronics'),(3,'Notebook','Stationery'),(4,'Pen set','Stationery'),(5,'Desk lamp','Home'),(6,'Clock','Home');
INSERT INTO orders VALUES
(101,1,'2026-01-04','Paid'),(102,2,'2026-01-12','Paid'),(103,3,'2026-01-18','Cancelled'),(104,4,'2026-01-20','Paid'),
(105,1,'2026-02-03','Paid'),(106,3,'2026-02-10','Paid'),(107,5,'2026-02-15','Pending'),(108,2,'2026-02-23','Paid'),
(109,4,'2026-03-02','Paid'),(110,1,'2026-03-11','Paid'),(111,3,'2026-03-19','Paid'),(112,2,'2026-03-24','Cancelled');
INSERT INTO items VALUES
(101,1,1,1200),(101,2,1,500),(102,3,3,100),(102,4,2,80),(103,6,1,650),(104,5,1,900),
(105,3,2,100),(106,1,1,1200),(106,4,1,80),(107,6,2,650),(108,2,2,500),
(109,5,2,900),(110,2,1,500),(110,3,4,100),(111,4,3,80),(112,1,1,1200);
COMMIT;

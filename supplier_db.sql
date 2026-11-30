CREATE DATABASE supplier_db;
USE supplier_db;

CREATE TABLE suppliers (
    sid INT PRIMARY KEY,
    sname VARCHAR(30),
    city VARCHAR(30)
);

CREATE TABLE parts (
    pid INT PRIMARY KEY,
    pname VARCHAR(30),
    color VARCHAR(20)
);

CREATE TABLE catalog (
    sid INT,
    pid INT,
    cost DECIMAL(10, 2),
    PRIMARY KEY (sid, pid),
    FOREIGN KEY (sid) REFERENCES suppliers(sid),
    FOREIGN KEY (pid) REFERENCES parts(pid)
);

-- SUPPLIERS
INSERT INTO suppliers VALUES
(10001, 'Acme Widget', 'Bangalore'),
(10002, 'Johns', 'Kolkata'),
(10003, 'Vimal', 'Mumbai'),
(10004, 'Reliance', 'Delhi');

-- PARTS
INSERT INTO parts VALUES
(20001, 'Book', 'Red'),
(20002, 'Pen', 'Red'),
(20003, 'Pencil', 'Green'),
(20004, 'Mobile', 'Green'),
(20005, 'Charger', 'Black');

-- CATALOG
INSERT INTO catalog VALUES
(10001, 20001, 10),
(10001, 20002, 10),
(10001, 20003, 30),
(10001, 20004, 10),
(10001, 20005, 10),
(10002, 20001, 10),
(10002, 20002, 20),
(10003, 20003, 30),
(10004, 20003, 40);


DESC suppliers;
DESC parts;
DESC catalog;

SELECT * FROM suppliers;
SELECT * FROM parts;
SELECT * FROM catalog;

SELECT DISTINCT p.pname
FROM parts p
JOIN catalog c ON p.pid = c.pid;

SELECT s.sname
FROM suppliers s
JOIN catalog c ON s.sid = c.sid
GROUP BY s.sid, s.sname
HAVING COUNT(DISTINCT c.pid) = (SELECT COUNT(*) FROM parts);


SELECT s.sname
FROM suppliers s
JOIN catalog c ON s.sid = c.sid
JOIN parts p ON c.pid = p.pid
WHERE p.color = 'Red'
GROUP BY s.sid, s.sname
HAVING COUNT(DISTINCT c.pid) = (SELECT COUNT(*) FROM parts WHERE color = 'Red');

SELECT DISTINCT p.pname
FROM parts p
JOIN catalog c ON p.pid = c.pid
JOIN suppliers s ON c.sid = s.sid
WHERE s.sname = 'Acme Widget'
  AND p.pid NOT IN (
      SELECT c2.pid
      FROM catalog c2
      JOIN suppliers s2 ON c2.sid = s2.sid
      WHERE s2.sname <> 'Acme Widget'
  );
  
  SELECT DISTINCT c.sid
FROM catalog c
WHERE c.cost > (
    SELECT AVG(c2.cost)
    FROM catalog c2
    WHERE c2.pid = c.pid
);

SELECT c.pid, s.sname
FROM catalog c
JOIN suppliers s ON c.sid = s.sid
WHERE c.cost = (
    SELECT MAX(c2.cost)
    FROM catalog c2
    WHERE c2.pid = c.pid
)
ORDER BY c.pid, s.sname;

CREATE TABLE equipment (
  id INTEGER PRIMARY KEY,
  name TEXT,
  location TEXT
);

CREATE TABLE technicians (
  id INTEGER PRIMARY KEY,
  name TEXT,
  specialty TEXT
);

CREATE TABLE requests (
  id INTEGER PRIMARY KEY,
  equipment_id INTEGER,
  technician_id INTEGER,
  issue TEXT,
  status TEXT,
  created_date TEXT,
  FOREIGN KEY (equipment_id) REFERENCES equipment(id),
  FOREIGN KEY (technician_id) REFERENCES technicians(id)
);

INSERT INTO equipment VALUES
(1,'Pump A1','Dhahran'),(2,'Compressor C2','Dhahran'),(3,'Generator G3','Abqaiq');

INSERT INTO technicians VALUES
(1,'Ahmed','Mechanical'),(2,'Khalid','Electrical');

INSERT INTO requests VALUES
(1,1,1,'Leak','Open','2026-12-01'),
(2,2,2,'Overheating','In Progress','2026-12-05'),
(3,1,1,'Noise','Closed','2026-11-20'),
(4,3,2,'Power failure','Open','2026-12-10'),
(5,1,2,'Vibration','Open','2026-12-15');


-- الطلبات المفتوحة مع اسم المعدة والفني
SELECT e.name, t.name, r.issue, r.status
FROM requests r
JOIN equipment e ON r.equipment_id = e.id
JOIN technicians t ON r.technician_id = t.id
WHERE r.status = 'Open';

-- أكثر معدة أعطالاً
SELECT e.name, COUNT(*) AS total
FROM requests r JOIN equipment e ON r.equipment_id = e.id
GROUP BY e.name ORDER BY total DESC;

-- عدد الطلبات لكل فني
SELECT t.name, COUNT(*) AS jobs
FROM requests r JOIN technicians t ON r.technician_id = t.id
GROUP BY t.name;

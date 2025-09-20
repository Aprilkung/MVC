CREATE TABLE Project (
    id CHAR(8) PRIMARY KEY,
    name VARCHAR(100),
    goal DECIMAL(12,2),
    deadline DATE,
    current_amount DECIMAL(12,2) DEFAULT 0,
    category VARCHAR(50)
);

CREATE TABLE RewardTier (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(100),
    min_amount DECIMAL(12,2),
    quota INTEGER,
    project_id CHAR(8),
    FOREIGN KEY(project_id) REFERENCES Project(id)
);

CREATE TABLE UserAccount (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(50),
    password VARCHAR(50)
);

CREATE TABLE Pledge (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    project_id CHAR(8),
    reward_id INTEGER,
    amount DECIMAL(12,2),
    status TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES UserAccount(id),
    FOREIGN KEY(project_id) REFERENCES Project(id),
    FOREIGN KEY(reward_id) REFERENCES RewardTier(id)
);

INSERT INTO Project VALUES
('10000001','A',50000,'2025-12-31',0,'Agriculture'),
('10000002','B',30000,'2025-11-30',0,'Education'),
('10000003','Cr',20000,'2025-10-15',0,'Technology'),
('10000004','D',40000,'2025-09-30',0,'Environment'),
('10000005','E',35000,'2025-12-20',0,'Education'),
('10000006','F',15000,'2025-11-10',0,'Agriculture'),
('10000007','G',60000,'2025-12-05',0,'Technology'),
('10000008','H',25000,'2025-11-25',0,'Environment');

INSERT INTO RewardTier VALUES
(NULL,'Sticker',5,100,'10000001'),
(NULL,'T-Shirt',20,50,'10000001'),
(NULL,'Cookie',10,30,'10000002'),
(NULL,'Poster',15,20,'10000002'),
(NULL,'Hongthai',5,50,'10000003'),
(NULL,'Umbrella',25,10,'10000003');

INSERT INTO UserAccount VALUES
(NULL,'user1','pass1'),
(NULL,'user2','pass2'),
(NULL,'user3','pass3'),
(NULL,'user4','pass4'),
(NULL,'user5','pass5'),
(NULL,'user6','pass6'),
(NULL,'user7','pass7'),
(NULL,'user8','pass8'),
(NULL,'user9','pass9'),
(NULL,'user10','pass10');

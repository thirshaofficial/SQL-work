USE MYDB;
DROP TABLE IF EXISTS TRAINS;

CREATE TABLE trains (
    trainid INT PRIMARY KEY,
    trainsname VARCHAR(100) NOT NULL,
    departure DATETIME NOT NULL,
    arrival DATETIME NOT NULL,
    male INT,
    female INT
);

INSERT INTO trains (trainid, trainsname, departure, arrival, male, female)
VALUES
(101, 'Chennai Express', '2026-03-03 06:30:00', '2026-03-03 11:45:00', 480, 520),
(102, 'Madurai Superfast', '2026-03-05 08:00:00', '2026-03-05 14:30:00', 510, 470),
(103, 'Coimbatore Intercity', '2026-03-06 07:15:00', '2026-03-06 13:40:00', 460, 540),
(104, 'Trichy Passenger', '2026-03-04 05:45:00', '2026-03-04 12:20:00', 495, 505),
(105, 'Coramandal Express', '2026-03-23 09:00:00', '2026-03-26 14:50:00', 520, 480),
(106, 'Mumbai Express', '2026-03-24 10:15:00', '2026-03-26 16:30:00', 470, 530),
(107, 'Villupuram Mail', '2026-03-16 11:00:00', '2026-03-16 16:20:00', 490, 510),
(108, 'Thanjavur Special', '2026-03-17 11:30:00', '2026-03-17 18:45:00', 505, 495),
(109, 'Kanyakumari Express', '2026-03-31 11:00:00', '2026-03-31 22:15:00', 480, 520),
(110, 'Tuticorin Passenger', '2026-03-22 14:20:00', '2026-03-22 21:00:00', 510, 490);


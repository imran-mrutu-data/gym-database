CREATE TABLE MembershipPlan (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(50) NOT NULL,
    monthly_price DECIMAL(8,2) NOT NULL,
    duration_months INT NOT NULL
);

CREATE TABLE Trainer (
    trainer_id INT PRIMARY KEY AUTO_INCREMENT,
    trainer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    specialty VARCHAR(50)
);

CREATE TABLE Member (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_id INT NOT NULL,
    member_name VARCHAR(100) NOT NULL,
    join_date DATE NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    FOREIGN KEY (plan_id) REFERENCES MembershipPlan(plan_id)
);

CREATE TABLE Class (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    trainer_id INT NOT NULL,
    class_name VARCHAR(50) NOT NULL,
    capacity INT NOT NULL,
    schedule VARCHAR(50),
    FOREIGN KEY (trainer_id) REFERENCES Trainer(trainer_id)
);

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    amount DECIMAL(8,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(30),
    FOREIGN KEY (member_id) REFERENCES Member(member_id)
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    class_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(10) NOT NULL,
    FOREIGN KEY (member_id) REFERENCES Member(member_id),
    FOREIGN KEY (class_id) REFERENCES Class(class_id)
);
INSERT INTO MembershipPlan (plan_name, monthly_price, duration_months) VALUES
('Basic', 300.00, 1),
('Standard', 450.00, 3),
('Premium', 600.00, 12);

INSERT INTO Trainer (trainer_name, phone, specialty) VALUES
('Thabo Nkosi', '0821234567', 'Yoga'),
('Aisha Patel', '0837654321', 'Spinning');

INSERT INTO Member (plan_id, member_name, join_date, phone, email) VALUES
(1, 'Sipho Dlamini', '2026-01-10', '0711111111', 'sipho@mail.com'),
(2, 'Lerato Moloi', '2026-02-05', '0722222222', 'lerato@mail.com'),
(3, 'John Smith', '2026-03-15', '0733333333', 'john@mail.com');

INSERT INTO Class (trainer_id, class_name, capacity, schedule) VALUES
(1, 'Morning Yoga', 15, 'Mon 06:00'),
(2, 'Spin Class', 20, 'Wed 18:00');

INSERT INTO Payment (member_id, amount, payment_date, payment_method) VALUES
(1, 300.00, '2026-12-01', 'Card'),
(2, 450.00, '2026-12-03', 'Cash');

INSERT INTO Attendance (member_id, class_id, attendance_date, status) VALUES
(1, 1, '2026-12-08', 'attended'),
(2, 1, '2026-12-08', 'attended'),
(3, 2, '2026-12-10', 'absent');
SELECT * FROM Trainer;
SELECT * FROM Member;
SELECT * FROM Attendance;
SELECT * FROM Class;
SELECT * FROM Payment;

SELECT m.member_name, p.plan_name
FROM Member m
JOIN MembershipPlan p ON m.plan_id = p.plan_id;

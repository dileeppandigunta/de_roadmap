SET search_path = day1;

ALTER TABLE employees ADD COLUMN manager_id INT;

UPDATE employees SET manager_id = CASE department
  WHEN 'IT' THEN 3 WHEN 'HR' THEN 10 WHEN 'Finance' THEN 8
  WHEN 'Sales' THEN 7 WHEN 'Admin' THEN 12 END;

UPDATE employees SET manager_id = NULL WHERE emp_id IN (3,7,8,10,12);

-- 11. Student grade program

DECLARE 
  student_name VARCHAR2(50) := '&Name';
  score NUMBER := &Score;
  grade CHAR(1);
BEGIN 
  IF score >= 90 THEN 
    grade := 'A';
  ELSIF score >= 80 THEN 
    grade := 'B';
  ELSIF score >= 70 THEN 
    grade := 'C';
  ELSIF score >= 60 THEN 
    grade := 'D';
  ELSIF score <= 54 THEN 
    grade := 'FAILED';
  ELSE 
    grade := 'F';
  END IF;

  DBMS_OUTPUT.PUT_LINE(student_name || ' has a grade of ' || grade);

END;
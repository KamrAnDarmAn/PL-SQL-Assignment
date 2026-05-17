-- 2. Find average of three numbers

DECLARE
  num1 NUMBER := &Number_1;
  num2 NUMBER := &Number_2;
  num3 NUMBER := &Number_3;
  average NUMBER;
BEGIN
  average := (num1 + num2 + num3) / 3;
  DBMS_OUTPUT.PUT_LINE('Average of the three numbers: ' || average);
END;

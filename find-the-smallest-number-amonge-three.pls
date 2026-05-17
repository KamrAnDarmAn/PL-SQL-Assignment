-- 5. Find the smallest number among three numbers

DECLARE 
  num1 NUMBER := &Number_1;
  num2 NUMBER := &Number_2;
  num3 NUMBER := &Number_3;
  smallest NUMBER;
BEGIN 
  IF num1 < num2 AND num1 < num3 THEN 
    smallest := num1;
  ELSIF num2 < num1 AND num2 < num3 THEN 
    smallest := num2;
  ELSE 
    smallest := num3;
  END IF;

  DBMS_OUTPUT.PUT_LINE('The smallest number is: ' || smallest);
END;

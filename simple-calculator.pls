
-- 9. Simple calculator program

DECLARE
  num1 NUMBER := &Number_1;
  num2 NUMBER := &Number_2;
  operation CHAR := '$Operator';
  result NUMBER;
BEGIN
  CASE operation
    WHEN '+' THEN 
      result := num1 + num2;
    WHEN '-' THEN 
      result := num1 - num2;
    WHEN '*' THEN 
      result := num1 * num2;
    WHEN '/' THEN 
      IF num2 != 0 THEN 
        result := num1 / num2;
      ELSE 
        DBMS_OUTPUT.PUT_LINE('Division by zero is not allowed.');
        RETURN;
      END IF;
    ELSE 
      DBMS_OUTPUT.PUT_LINE('Invalid operation.');
      RETURN;
  END CASE;
  
  DBMS_OUTPUT.PUT_LINE('Result: ' || result);

END;
-- Asssignment in PL/SQL
-- ------------------------------------------------------------
-- 1. Rectangle Area Program

DECLARE 
  length NUMBER := &Length;
  width NUMBER := &With;
  area NUMBER;
BEGIN 
  area := length * width;
  DBMS_OUTPUT.PUT_LINE('Area of the rectangle: ' || area);
END;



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


-- 3. Square area program

DECLARE
  side NUMBER := &Side;
  area NUMBER;
BEGIN
  area := side * side;
  DBMS_OUTPUT.PUT_LINE('Area of the square: ' || area);
END;


-- 4. Find the largest number among three numbers

DECLARE 
  num1 NUMBER := &Number_1;
  num2 NUMBER := &Number_2;
  num3 NUMBER := &Number_3;
  largest NUMBER;
BEGIN 
  IF num1 > num2 AND num1 > num3 THEN
    largest := num1;
  ELSIF num2 > num1 AND num2 > num3 THEN
    largest := num2;
  ELSE 
    largest := num3;
  END IF;

  DBMS_OUTPUT.PUT_LINE('The largest number is: ' || largest);
END;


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


-- 6. Even or Odd number program

DECLARE 
  num NUMBER := &Number;
BEGIN 
  IF MOD(num, 2) = 0 THEN 
    DBMS_OUTPUT.PUT_LINE(num || ' is an even number.');
  ELSE 
    DBMS_OUTPUT.PUT_LINE(num || ' is an odd number.');
  END IF;
END;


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


-- 10. Celcius to Fahrenheit conversion program
DECLARE 
  celsius NUMBER := &Celsius;
  fahrenheit NUMBER;
BEGIN
  fahrenheit := (celsius * 9 / 5) + 32;
  DBMS_OUTPUT.PUT_LINE(
    celsius || ' degrees Celsius is equal to ' || fahrenheit || ' degrees Fahrenheit.'
  );
END;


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


-- 12. Find the sum of numbers from 1 to N (100)

DECLARE
  n NUMBER := &N;
  sum NUMBER := 0;
BEGIN 
  FOR i IN 1..n LOOP 
    sum := sum + i;
  END LOOP;

  DBMS_OUTPUT.PUT_LINE(
      'The sum of numbers from 1 to ' || n || ' is: ' || sum
  );

  -- Mathmatically, the sum of the first N natural numbers can also be calculated using the formula: n * (n + 1) / 2
  -- DBMS_OUTPUT.PUT_LINE(
  --     'Using formula, the sum of numbers from 1 to ' || n || ' is: ' || (n * (n + 1) / 2)
  -- );
END;


-- 13. Find the factorial of a number

DECLARE 
  n NUMBER := &Number;
  factorial NUMBER := 1;
BEGIN 
  IF n < 0 THEN 
    DBMS_OUTPUT.PUT_LINE('Factorial is not defined for negative numbers.');
  ELSIF n = 0 THEN 
      DBMS_OUTPUT.PUT_LINE('Factorial of 0 is 1.');
  ELSE 
    FOR i IN 1..n LOOP 
      factorial := factorial * i;
    END LOOP;

  DBMS_OUTPUT.PUT_LINE('Factorial of ' || n || ' is: ' || factorial);

END;


-- 14. Electricity bill calculation program

DECLARE 
  units NUMBER := 350;
  bill_amount NUMBER;
BEGIN 
  IF units <= 100 THEN
    bill_amount := units * 0.5;
  ELSIF units <= 200 THEN 
    bill_amount := (100 * 0.5) + ((units - 100) * 0.75);
  ELSIF units <= 300 THEN 
    bill_amount := (100 * 0.5) + (200 * 0.75) + ((units - 300) * 1);
  ELSE 
    bill_amount := (100 * 0.5) + (200 * 0.75) + (100 * 1) + ((units - 400) * 1.25);
  END IF;

  DBMS_OUTPUT.PUT_LINE('The bill amount is: ' || bill_amount);
END;
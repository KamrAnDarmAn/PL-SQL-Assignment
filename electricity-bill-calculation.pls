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
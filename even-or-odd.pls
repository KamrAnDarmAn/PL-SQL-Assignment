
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

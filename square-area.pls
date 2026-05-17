
-- 3. Square area program

DECLARE
  side NUMBER := &Side;
  area NUMBER;
BEGIN
  area := side * side;
  DBMS_OUTPUT.PUT_LINE('Area of the square: ' || area);
END;

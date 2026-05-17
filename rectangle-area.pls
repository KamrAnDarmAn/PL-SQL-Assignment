-- 1. Rectangle Area Program

DECLARE 
  length NUMBER := &Length;
  width NUMBER := &With;
  area NUMBER;
BEGIN 
  area := length * width;
  DBMS_OUTPUT.PUT_LINE('Area of the rectangle: ' || area);
END;

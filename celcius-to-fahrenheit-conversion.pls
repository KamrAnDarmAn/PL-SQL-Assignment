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

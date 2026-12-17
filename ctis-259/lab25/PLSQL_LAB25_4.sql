CREATE OR REPLACE PROCEDURE compare_years(p_year1 IN NUMBER,p_year2 IN NUMBER)
IS
    totalSale1 NUMBER;
    totalSale2 NUMBER;
BEGIN
    totalSale1 := FIND_TOTAL_SALES(p_year1);
    totalSale2 := FIND_TOTAL_SALES(p_year2);
    dbms_output.put_line(p_year1||': '||totalSale1);
    dbms_output.put_line(p_year2||': '||totalSale2);
    
    IF totalSale1>totalSale2 THEN 
        dbms_output.put_line(p_year1||' is higher by '||to_number(totalSale1-totalSale2)||' TL');
    ELSIF totalSale2>totalSale1 THEN
        dbms_output.put_line(p_year2||' is higher by '||to_number(totalSale2-totalSale1)||' TL');
    ELSE
        dbms_output.put_line('Sales are equal');
    END IF;
END;
/


ACCEPT y1 NUMBER PROMPT 'Enter First Year'
ACCEPT y2 NUMBER PROMPT 'Enter Second Year'

DECLARE
    firstYear NUMBER := &y1;
    secondYear NUMBER := &y2;
BEGIN
    compare_years(firstYear,secondYear);
END;
/
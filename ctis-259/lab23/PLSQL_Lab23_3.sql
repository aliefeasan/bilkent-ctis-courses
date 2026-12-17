CREATE OR REPLACE FUNCTION find_total_sales(in_year IN NUMBER)
RETURN NUMBER
IS
    total_sales NUMBER := 0;
    year NUMBER;
BEGIN
    SELECT extract(year from purchaseDate),sum(amount) as total INTO year,total_sales
    FROM purchase
    WHERE extract(year from purchaseDate)=in_year
    GROUP BY extract(year from purchaseDate);
    
    RETURN total_sales;
    EXCEPTION WHEN NO_DATA_FOUND THEN 
        dbms_output.put_line('No Purchase Found In Year '||in_year);
        
    RETURN 0;
END;
/

ACCEPT year NUMBER PROMPT 'Enter year: '

DECLARE
    total NUMBER;
    y NUMBER:= &year;
BEGIN
    total := find_total_sales(y);
    dbms_output.put_line('Total Sales: '||total);
END;
/
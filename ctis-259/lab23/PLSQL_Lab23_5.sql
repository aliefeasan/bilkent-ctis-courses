CREATE OR REPLACE PROCEDURE search_phones(minimum_p IN NUMBER,maximum_p IN NUMBER)
IS
    CURSOR p_cursor IS
    SELECT * 
    FROM PHONEMODEL;
BEGIN
    FOR p IN  p_cursor LOOP 
        IF p.price>=minimum_p and p.price<=maximum_p THEN
            dbms_output.put_line(p.phoneID||' - '||p.modelName||' - Storage: '
            ||p.storageGB||' GB'||' - Price: '||p.price);
        END IF;
    END LOOP;
    
END;
/

ACCEPT min_price NUMBER PROMPT 'Enter minimum price'
ACCEPT max_price NUMBER PROMPT 'Enter maximum price'

DECLARE
    priceMin NUMBER:= &min_price;
    priceMax NUMBER:= &max_price;
BEGIN
    search_phones(priceMin,priceMax);
END;
/
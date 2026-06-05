CREATE TABLE inventory(
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    quantity INT
);

INSERT INTO inventory(product_name, quantity)  VALUES
('book', 100),
('pen', 5),
('bag', 2);
SELECT * FROM inventory;
CREATE OR REPLACE PROCEDURE check_stock(p_id INT, IN p_qty INT)
LANGUAGE plpgsql
AS $$
    DECLARE
    quantity INT;
    BEGIN
        SELECT i.quantity INTO quantity FROM inventory i WHERE i.product_id = p_id;
       IF (quantity >= p_qty) THEN
           RAISE NOTICE 'Đủ hàng trong kho';
       ELSE
           RAISE NOTICE 'Không đủ hàng trong kho';
       end if;
    end;
$$;

-- Đủ hàng
CALL check_stock(1, 5);

-- Không đủ hàng
CALL check_stock(3, 5);


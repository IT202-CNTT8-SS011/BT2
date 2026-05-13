-- =====================================================
-- PHẦN A: PHÂN TÍCH LỖI
-- =====================================================

-- item_id = 10 hiện có stock_quantity = 1000

-- Nhân viên nhập nhầm số lượng âm
CALL AddInventory(10, -500);

-- Kiểm tra tồn kho sau khi nhập
SELECT *
FROM Inventory
WHERE item_id = 10;

-- Kết quả sai:
-- stock_quantity bị giảm từ 1000 xuống 500

-- Nguyên nhân:
-- Procedure cộng trực tiếp p_quantity vào tồn kho
-- nên số âm sẽ làm giảm số lượng trong kho



-- =====================================================
-- PHẦN B: SỬA PROCEDURE
-- =====================================================

-- Xóa procedure cũ
DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN

    -- Chỉ cho nhập kho với số lượng > 0
    IF p_quantity <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Inventory quantity must be greater than 0';

    ELSE

        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;

    END IF;

END //

DELIMITER ;



-- =====================================================
-- KIỂM THỬ
-- =====================================================

-- Hợp lệ
CALL AddInventory(10, 200);

-- Không hợp lệ
CALL AddInventory(10, -500);
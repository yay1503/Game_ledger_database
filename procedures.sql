--This procedure for buying an item 
DELIMITER //
CREATE PROCEDURE buy_item(IN p_player_id INT,IN p_item_id int)

BEGIN
    DECLARE v_cost INT;
    DECLARE v_balance INT;

    SELECT item_cost INTO v_cost FROM items
    WHERE item_id = p_item_id;
    SELECT currency_balance INTO v_balance FROM players
    WHERE player_id = p_player_id;

    IF v_balance >= v_cost THEN

        START TRANSACTION;

        UPDATE players
        SET currency_balance = currency_balance - v_cost
        WHERE player_id = p_player_id;

        INSERT INTO player_inventory (player_id, item_id)
        VALUES (p_player_id, p_item_id);

        INSERT INTO transactions_ledger (player_id,item_id,amount,reason)
        VALUES (p_player_id,p_item_id,-v_cost,"Item Purchase");

        COMMIT;

    ELSE
       
       SELECT "Insufficient funds to complete the purchase." AS Result;
    END IF;

END //

    DELIMITER ;
-- Procedure ends

--Procedure for selling an item
DELIMITER //

CREATE PROCEDURE sell_item(IN p_player_id INT,IN p_item_id INT)

BEGIN
    DECLARE v_cost INT;
    DECLARE v_balance INT;

    SELECT item_cost INTO v_cost FROM items
    WHERE item_id = p_item_id;
    SELECT currency_balance INTO v_balance FROM players
    WHERE player_id = p_player_id;

    IF (p_item_id IN (SELECT item_id FROM player_inventory WHERE player_id = p_player_id)) THEN

        START TRANSACTION;
            UPDATE players
            SET currency_balance = currency_balance + v_cost
            WHERE player_id = p_player_id;

            DELETE FROM player_inventory
            WHERE player_id = p_player_id AND item_id = p_item_id;

            INSERT INTO transactions_ledger (player_id,item_id,amount,reason)
            VALUES (p_player_id,p_item_id,v_cost,"Item Sold");
        COMMIT;

    ELSE 
        
        SELECT `Player does not own this item.` AS Result;
    END IF;

    END//

DELIMITER ;

--Procedure ends





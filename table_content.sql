
USE game_ledger_db

INSERT INTO items (item_name, item_cost, item_category) VALUES 
('Rusty Iron Key', 15, 'key_item'),
('Heavy Duty Flashlight', 45, 'tool'),
('Advanced Medkit', 30, 'consumable'),
('Stun Baton', 120, 'weapon');

INSERT INTO players (username, currency_balance) VALUES 
('Jay_The_Engineer', 200),
('ShadowHunter', 50),
('PuzzleMaster', 100);

INSERT INTO matches (start_date_time, end_date_time, game_mode, status) VALUES 
('2026-06-16 14:00:00', '2026-06-16 14:45:00', 'coop_escape', 'completed');


INSERT INTO match_participants (match_id, player_id, score, survival_status) VALUES 
(1, 1, 4500, 'escaped'),
(1, 2, 1200, 'eliminated'),
(1, 3, 3800, 'escaped');
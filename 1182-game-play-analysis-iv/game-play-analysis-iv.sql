SELECT 
    ROUND(COUNT(DISTINCT a.player_id) / COUNT(DISTINCT t.player_id), 2) AS fraction
FROM 
    (SELECT player_id, MIN(event_date) AS fld 
     FROM Activity 
     GROUP BY player_id) t
LEFT JOIN Activity a 
    ON t.player_id = a.player_id 
    AND a.event_date = DATE_ADD(t.fld, INTERVAL 1 DAY);
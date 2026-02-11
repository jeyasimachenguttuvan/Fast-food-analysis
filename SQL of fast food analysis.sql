
----- FAST FOOD ANALYSIS -----

use project_food;
SHOW DATABASES;
SHOW TABLES;



-- A) Get all data from the fast food table
SELECT * FROM food_table;


-- B) Get all distinct restaurants available
SELECT DISTINCT restaurant FROM food_table;


-- C) Count total number of food items
SELECT COUNT(*) AS total_items FROM food_table;


--  D) Get all food items of a particular restaurant (example: McDonalds)
SELECT * FROM food_table WHERE restaurant = 'McDonalds';


-- E) Find average calories of all food items
SELECT AVG(calories) AS average_calories FROM food_table;


-- F) Find average calories restaurant-wise
SELECT restaurant, 
       AVG(calories) AS avg_calories FROM food_table GROUP BY restaurant;


-- G) Find top 5 highest calorie food items
SELECT item, calories FROM food_table ORDER BY calories DESC LIMIT 5;


-- H) Find top 5 lowest calorie food items
SELECT item, calories FROM food_table ORDER BY calories ASC LIMIT 5;

-- I) Find average total fat restaurant-wise
SELECT restaurant, AVG(total_fat) AS avg_total_fat FROM food_table GROUP BY restaurant;


-- J) Find items with high sugar (> 20g)
SELECT item, sugar FROM food_table WHERE sugar > 20 ORDER BY sugar DESC;


-- K) Find items with high sodium (> 1000 mg)
SELECT item, sodium FROM food_table WHERE sodium > 1000 ORDER BY sodium DESC;


-- L) Find protein-rich items (protein > 20g)
SELECT item, protein FROM food_table WHERE protein > 20 ORDER BY protein DESC;


-- M) Count number of salad items
SELECT COUNT(*) AS salad_count FROM food_table WHERE salad = 1;


-- N) Find average calories of salad vs non-salad items
SELECT salad, AVG(calories) AS avg_calories FROM food_table GROUP BY salad;


-- O) Find restaurant with highest average sodium
SELECT restaurant, AVG(sodium) AS avg_sodium FROM food_table GROUP BY restaurant ORDER BY avg_sodium DESC LIMIT 1;


-- P) Find restaurant with highest average protein
SELECT restaurant, AVG(protein) AS avg_protein FROM food_table GROUP BY restaurant ORDER BY avg_protein DESC LIMIT 1;
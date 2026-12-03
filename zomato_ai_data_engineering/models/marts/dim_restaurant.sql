SELECT 
restaurant_id,
restaurant_name,
city, cuisine,
ratings,
rating_count,
cost_for_two
FROM {{ ref('stg_restaurant') }}
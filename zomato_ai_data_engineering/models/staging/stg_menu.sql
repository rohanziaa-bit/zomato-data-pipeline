SELECT 
menu_id,
try_to_number(r_id) as restaurant_id,
f_id,
cuisine,
try_to_decimal(price,10,2) as price
FROM {{ source('raw','MENU')}}
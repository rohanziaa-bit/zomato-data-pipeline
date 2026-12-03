SELECT
  r.review_id,
  r.order_id,
  r.user_id:: number as customer_id,
  r.restaurant_id::string as restaurant_id,
  r.rating::number as ratings,
  r.comment::string as comment,
  r.review_date::DATE as review_date,
  res.city as city,
FROM {{ source('raw','REVIEWS') }} r
LEFT JOIN {{ ref('stg_restaurant') }} res on r.restaurant_id = res.restaurant_id
where r.comment is not null

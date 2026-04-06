WITH raw_reviews AS (
    SELECT
        *
    FROM
        {{ source('guest_sentiment_lunar_impact_analytics', 'reviews')  }}
)
SELECT
    listing_id,
    date AS review_date,
    reviewer_name,
    comments AS review_text,
    sentiment AS review_sentiment
FROM
    raw_reviews
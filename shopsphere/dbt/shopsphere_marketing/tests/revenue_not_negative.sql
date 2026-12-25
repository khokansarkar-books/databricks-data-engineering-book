-- A custom data test: returns rows that break the rule, so it passes when empty
SELECT * FROM {{ ref('campaign_performance') }} WHERE revenue < 0

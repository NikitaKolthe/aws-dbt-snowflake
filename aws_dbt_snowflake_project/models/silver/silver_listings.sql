{{config(materialized='incremental',unique_key='LISTING_ID')}}
SELECT
    LISTING_ID,
    HOST_ID,
    ACCOMMODATES,
    BEDROOMS,
    PRICE_PER_NIGHT,
    PROPERTY_TYPE,
    {{ tag('CAST(PRICE_PER_NIGHT AS INT)')}} AS PRICE_PER_NIGHT_TAG,
    CREATED_AT
FROM
    {{ref('bronze_listings')}}
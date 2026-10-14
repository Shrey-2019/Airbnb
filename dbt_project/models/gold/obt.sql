{% set configs = [{
        'table': "AIRBNB.DBT_SCHEMA_SILVER.SILVER_BOOKINGS",
        'columns': "SILVER_bookings.*",
        'alias': "SILVER_bookings"
    },
    {
        'table': "AIRBNB.DBT_SCHEMA_SILVER.SILVER_LISTINGS",
        'columns': "SILVER_listings.HOST_ID, SILVER_listings.PROPERTY_TYPE, SILVER_listings.ROOM_TYPE, SILVER_listings.CITY, SILVER_listings.COUNTRY, SILVER_listings.ACCOMMODATES, SILVER_listings.BEDROOMS, SILVER_listings.BATHROOMS, SILVER_listings.PRICE_PER_NIGHT, silver_listings.PRICE_PER_NIGHT_TAG, SILVER_listings.CREATED_AT AS LISTINGS_CREATED_AT",
        'alias': "SILVER_listings", 
        'join_condition': "SILVER_bookings.listing_id = SILVER_listings.listing_id"
    },
    {
        'table': "AIRBNB.DBT_SCHEMA_SILVER.SILVER_HOSTS",
        'columns': "SILVER_hosts.HOST_NAME, SILVER_hosts.HOST_SINCE, SILVER_hosts.IS_SUPERHOST, SILVER_hosts.RESPONSE_RATE, silver_hosts.RESPONSE_RATE_QUALITY, SILVER_hosts.CREATED_AT AS HOST_CREATED_AT",
        'alias': "SILVER_hosts",
        'join_condition': "SILVER_listings.host_id = SILVER_hosts.host_id"
    }
] %}

    SELECT 
        {% for con in configs %}
            {{con.columns}}{% if not loop.last %}
            ,
            {% endif %}
        
        {% endfor %}
    FROM
        {% for con in configs %}
            {% if loop.first %}
                {{con['table']}} AS {{con['alias']}}
            {% else %}
                LEFT JOIN {{con['table']}} AS {{ con['alias']}}
                ON {{ con['join_condition']}}
            {% endif %}
        {% endfor %}
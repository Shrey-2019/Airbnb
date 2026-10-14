{% set configs = [{
        'table': "AIRBNB.DBT_SCHEMA_GOLD.OBT",
        'columns': "GOLD_obt.BOOKING_ID, GOLD_obt.LISTING_ID, GOLD_obt.HOST_ID, GOLD_obt.TOTAL_AMOUNT, GOLD_obt.SERVICE_FEE, GOLD_obt.PRICE_PER_NIGHT, GOLD_obt.RESPONSE_RATE",
        'alias': "GOLD_obt"
    },
    {
        'table': "AIRBNB.DBT_SCHEMA_GOLD.DIM_LISTINGS",
        'columns': "",
        'alias': "DIM_listings", 
        'join_condition': "GOLD_obt.listing_id = DIM_listings.listing_id"
    },
    {
        'table': "AIRBNB.DBT_SCHEMA_GOLD.DIM_HOSTS",
        'columns': "",
        'alias': "DIM_hosts",
        'join_condition': "GOLD_obt.host_id = DIM_hosts.host_id"
    }
] %}

    SELECT 
        {{ configs[0]['columns']}}
    FROM
        {% for con in configs %}
            {% if loop.first %}
                {{con['table']}} AS {{con['alias']}}
            {% else %}
                LEFT JOIN {{con['table']}} AS {{ con['alias']}}
                ON {{ con['join_condition']}}
            {% endif %}
        {% endfor %}
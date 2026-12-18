with payments as
(
    select * from {{ ref('stg_stripe__payment') }}
    where payment_status = 'success'
)
, pivoted as
(
    select
        order_id
        {% set payments = ['credit_card', 'bank_transfer', 'coupon', 'gift_card']%}
        {% for payment in payments %}
        , sum(case when payment_method = '{{payment}}' then amount else 0 end) as {{payment}}_amount
            
        {% endfor %}
    from payments
    group by 1
)

select * from pivoted
with ProductSales as (
    -- เตรียมข้อมูลยอดขายรวมแต่ละหมวดหมู่
    select product_line, sum(total_amount) as total_revenue
    from sales_data
    group by product_line)
    --
select product_line, total_revenue,
    case 
        when total_revenue > 55000 then 'Best Seller ขายดีสุดๆ'
        when total_revenue > 50000 then 'Good Performer เป็นที่นิยมช่วงนี้'
        else  'Standard อยู่ในค่าปกติ'
    end as status
from ProductSales order by total_revenue desc;
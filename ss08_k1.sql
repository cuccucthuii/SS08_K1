create table order_detail (
    id serial primary key,
    order_id INT,
    product_name varchar(100),
    quantity INT,
    uni_price numeric
);

insert into order_detail( order_id, product_name, quantity, uni_price)
values (1,'Ao Khoac', 120, 200000),
       (3,'Ao Mua', 100, 150000),
       (2,'Ao Gio', 90, 120000);

create or replace procedure calculate_order_total(
    order_id_input INT,
    OUT total NUMERIC
)language plpgsql
as $$
    BEGIN
        select sum(uni_price) into total from order_detail where order_id = order_id_input;
    end;
    $$;


do $$
    declare
        result NUMERIC;
    BEGIN
        call calculate_order_total(1,result);
        raise notice 'Total: = %',result;
    end;
$$




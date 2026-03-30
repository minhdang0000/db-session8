create or replace procedure	calculate_order_total(
	order_id_input INT, 
	OUT total NUMERIC
)
language plpgsql
as $$
begin
	select unit_price*quantity
	into total
	from order_detail
	where order_id = order_id_input;
end;
$$;

select * from order_detail

call calculate_order_total(1,null);

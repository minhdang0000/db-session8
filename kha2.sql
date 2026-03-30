create or replace procedure check_stock(p_id int, p_qty int)
language plpgsql
as $$
declare
    v_current_qty int;
begin
    select quantity into v_current_qty
    from inventory
    where product_id = p_id;

    if v_current_qty < p_qty then
        raise exception 'Không đủ hàng trong kho';
    else
        raise notice 'Sản phẩm % đủ hàng. Số lượng hiện tại: %, Yêu cầu: %', p_id, v_current_qty, p_qty;
    end if;
end;
$$;

call check_stock(1, 20);
create table price_changes_log (
log_id int primary key auto_increment,
medicine_id int ,
old_price decimal(10,2) ,
new_price decimal (10,2),
status varchar(20),
difference_amount decimal(10,2),
changed_at_datetime datetime default current_timestamp
);

DELIMITER //
create trigger log_price_change_before
before update on Medicines
for each row
begin 
if new.price <= 0 then 
signal sqlstate '45000'
set message_text = 'lỗi: giá thuốc mới không hợp lệ ';
end if;

if old. proce <> new. price then 
	if new. price > old. price then 
		insert into price_changes_log( medicine_id, old_price, new_price, status, difference_amount)
        values 
        (old. medicine_id, old. price, new. price,'tăng giá', new.price - old. price);
        
	else 
    insert into price_changes_log( medicine_id, old_price, new_price, status, difference_amount)
        values 
        (old. medicine_id, old. price, new. price,'giảm giá', old.price - new. price);
	end if;
end if;

end //
DELIMITER ;


update Medicines
set price = 450000
where medicine_id = 1;

update Medicines 
set price = 15000
where medicine_id = 1;

update Medicines
set stock = 200
where medicine_id = 1;

update Medicines 
set price = -300
where medicine_id = 1 ;
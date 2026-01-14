use social_network;

drop trigger if exists trg_before_insert_users;
drop procedure if exists add_user;

delimiter //

create trigger trg_before_insert_users
before insert on users
for each row
begin
    if new.email not like '%@%.%' then
        signal sqlstate '45000'
        set message_text = 'email khong hop le';
    end if;

    if new.username not regexp '^[a-zA-Z0-9_]+$' then
        signal sqlstate '45000'
        set message_text = 'username khong hop le';
    end if;
end;
//

delimiter ;

delimiter //

create procedure add_user(
    in p_username varchar(50),
    in p_email varchar(100),
    in p_created_at date
)
begin
    insert into users (username, email, created_at)
    values (p_username, p_email, p_created_at);
end;
//

delimiter ;

call add_user('eva_123', 'eva123@example.com', '2025-01-16');
call add_user('frank_02', 'frank02@example.com', '2025-01-17');
call add_user('john_doe', 'john.doe@example.com', '2025-01-18');

select * from users;

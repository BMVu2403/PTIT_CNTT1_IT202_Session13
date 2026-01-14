use social_network;

drop trigger if exists trg_before_insert_likes;
drop trigger if exists trg_after_insert_likes;
drop trigger if exists trg_after_delete_likes;
drop trigger if exists trg_after_update_likes;

delimiter //

create trigger trg_before_insert_likes
before insert on likes
for each row
begin
    if new.user_id = (select user_id from posts where post_id = new.post_id) then
        signal sqlstate '45000'
        set message_text = 'khong duoc like bai viet cua chinh minh';
    end if;
end;
//

delimiter ;

delimiter //

create trigger trg_after_insert_likes
after insert on likes
for each row
begin
    update posts
    set like_count = like_count + 1
    where post_id = new.post_id;
end;
//

delimiter ;

delimiter //

create trigger trg_after_delete_likes
after delete on likes
for each row
begin
    update posts
    set like_count = like_count - 1
    where post_id = old.post_id;
end;
//

delimiter ;

delimiter //

create trigger trg_after_update_likes
after update on likes
for each row
begin
    if old.post_id <> new.post_id then
        update posts
        set like_count = like_count - 1
        where post_id = old.post_id;

        update posts
        set like_count = like_count + 1
        where post_id = new.post_id;
    end if;
end;
//

delimiter ;

insert into likes (user_id, post_id, liked_at)
values (2, 1, now());

select post_id, like_count from posts;

update likes
set post_id = 3
where user_id = 2 and post_id = 1;

select post_id, like_count from posts;

delete from likes
where user_id = 2 and post_id = 3;

select post_id, like_count from posts;

select * from user_statistics;

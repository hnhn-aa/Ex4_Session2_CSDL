create database session2_csdl;

use session2_csdl;

-- giải pháp 1: Trực tiếp, nhanh nhưng chạy lâu, tiềm ẩn nhiều rủi ro, chỉ phù hợp với những dữ liệu nhỏ
alter table Users
modify phone varchar(15);

-- giải pháp 2: Code dài hơn nhưng giúp chạy code nhanh, an toàn, phù hợp với tất cả các loại dữ liệu
alter table Users
add column new_phone varchar(15);

update users set new_phone = phone;

alter table users
drop column phone;

alter table users change new_phone phone varchar(15);
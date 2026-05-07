drop database if exists b5_ss10;
create database b5_ss10;
use b5_ss10;

create table Records_North (
	Records_id int primary key auto_increment,
    Patient_Name varchar(100) not null,
    Diagnosis varchar(100) not null,
    date timestamp default(current_timestamp())
);

create table Records_South (
	Records_id int primary key auto_increment,
    Patient_Name varchar(100) not null,
    Diagnosis varchar(100) not null,
    date timestamp default(current_timestamp())
);

insert into Records_North (Patient_Name, Diagnosis)
values
	('Nguyen Van An', 'Flu'),
	('Tran Thi Bich', 'Diabetes'),
	('Le Quang Huy', 'Hypertension'),
	('Pham Minh Duc', 'Asthma'),
	('Hoang Thi Lan', 'Migraine'),
	('Doan Van Kien', 'Pneumonia'),
	('Vu Thi Hoa', 'Allergy'),
	('Bui Thanh Nam', 'Gastritis'),
	('Dang Thu Trang', 'Arthritis'),
	('Ngo Quoc Bao', 'Bronchitis');

insert into Records_South (Patient_Name, Diagnosis)
values
	('Phan Gia Huy', 'Covid-19'),
	('Mai Thi Yen', 'Heart Disease'),
	('Nguyen Hoang Long', 'Kidney Stone'),
	('Tran Bao Chau', 'Food Poisoning'),
	('Le Minh Tuan', 'Dengue Fever'),
	('Vo Thanh Dat', 'Skin Infection'),
	('Huynh Ngoc Anh', 'Tuberculosis'),
	('Pham Gia Linh', 'Anemia'),
	('Nguyen Thanh Dat', 'Depression'),
	('Tran Kim Ngan', 'Sinusitis');
    
create or replace view National_Record_View as
select *, 'North' as Branch_Name
from Records_North
union all
select *, 'South' as Branch_Name
from Records_South;


select *
from National_Record_View;

-- Phân tích logic: Giải thích được sự khác biệt giữa UNION và UNION ALL trong trường hợp trùng mã bệnh án (Record_ID).
	-- Nếu trùng mã bệnh án:
		-- UNION: gộp 2 bảng lại thành 1 theo chiều dọc và loại bỏ những hồ sơ bệnh án bị trùng
        -- UNION ALL: gộp 2 bảng lại thành 1 theo chiều dọc và lấy tất cả các hồ sơ bệnh án kể cả trường hợp trùng mã bệnh án
create user IF NOT EXISTS 'springuser'@'localhost' identified by 'spring123';

create database IF NOT EXISTS git_recruitment;

grant all privileges on git_recruitment .* to 'springuser'@'localhost';

flush privileges;


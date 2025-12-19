CREATE TABLE user_info(userid int AUTO_INCREMENT PRIMARY KEY, name varchar(20),phoneNo varchar(20), address varchar(300));


CREATE TABLE order_info(orderid int AUTO_INCREMENT PRIMARY KEY, type varchar(20),flavour varchar(20), size varchar(30),price varchar(20),crust varchar(20),userid int,FOREIGN KEY (userid) REFERENCES user_info(userid) );
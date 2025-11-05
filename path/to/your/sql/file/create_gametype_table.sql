-- 创建 gametype 表
CREATE TABLE gametype (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL
);

-- 插入数据
INSERT INTO gametype (type_name) VALUES ('角色扮演');
INSERT INTO gametype (type_name) VALUES ('动作冒险');
INSERT INTO gametype (type_name) VALUES ('第一人称射击');
INSERT INTO gametype (type_name) VALUES ('即时策略');
INSERT INTO gametype (type_name) VALUES ('体育竞技');
INSERT INTO gametype (type_name) VALUES ('模拟经营');
INSERT INTO gametype (type_name) VALUES ('休闲益智');
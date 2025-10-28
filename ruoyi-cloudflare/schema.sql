DROP TABLE IF EXISTS sys_user;
CREATE TABLE sys_user (
    user_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    user_name   TEXT NOT NULL UNIQUE,
    nick_name   TEXT NOT NULL,
    password    TEXT,
    email       TEXT,
    status      TEXT     DEFAULT '0',
    del_flag    TEXT     DEFAULT '0',
    create_by   TEXT,
    create_time TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
    update_by   TEXT,
    update_time TIMESTAMP,
    remark      TEXT
);

-- 初始化用户数据
INSERT INTO sys_user (user_name, nick_name, password) VALUES ('admin', '管理员', 'admin123');
INSERT INTO sys_user (user_name, nick_name, password) VALUES ('ry', '若依', 'user123');

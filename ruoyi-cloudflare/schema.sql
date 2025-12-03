DROP TABLE IF EXISTS sys_dept;
CREATE TABLE sys_dept (
  dept_id           INTEGER PRIMARY KEY AUTOINCREMENT,
  parent_id         INTEGER      DEFAULT 0,
  ancestors         TEXT         DEFAULT '',
  dept_name         TEXT         DEFAULT '',
  order_num         INTEGER      DEFAULT 0,
  leader            TEXT         DEFAULT NULL,
  phone             TEXT         DEFAULT NULL,
  email             TEXT         DEFAULT NULL,
  status            TEXT         DEFAULT '0',
  del_flag          TEXT         DEFAULT '0',
  create_by         TEXT         DEFAULT '',
  create_time 	    TEXT,
  update_by         TEXT         DEFAULT '',
  update_time       TEXT
);

INSERT INTO sys_dept VALUES(100,  0,   '0',          '若依科技',   0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);
INSERT INTO sys_dept VALUES(101,  100, '0,100',      '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);
INSERT INTO sys_dept VALUES(102,  100, '0,100',      '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);
INSERT INTO sys_dept VALUES(103,  101, '0,100,101',  '研发部门',   1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);
INSERT INTO sys_dept VALUES(104,  101, '0,100,101',  '市场部门',   2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);
INSERT INTO sys_dept VALUES(105,  101, '0,100,101',  '测试部门',   3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);
INSERT INTO sys_dept VALUES(106,  101, '0,100,101',  '财务部门',   4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);
INSERT INTO sys_dept VALUES(107,  101, '0,100,101',  '运维部门',   5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);
INSERT INTO sys_dept VALUES(108,  102, '0,100,102',  '市场部门',   1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);
INSERT INTO sys_dept VALUES(109,  102, '0,100,102',  '财务部门',   2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', datetime('now'), '', null);

DROP TABLE IF EXISTS sys_user;
CREATE TABLE sys_user (
  user_id           INTEGER PRIMARY KEY AUTOINCREMENT,
  dept_id           INTEGER      DEFAULT NULL,
  user_name         TEXT         NOT NULL,
  nick_name         TEXT         NOT NULL,
  user_type         TEXT         DEFAULT '00',
  email             TEXT         DEFAULT '',
  phonenumber       TEXT         DEFAULT '',
  sex               TEXT         DEFAULT '0',
  avatar            TEXT         DEFAULT '',
  password          TEXT         DEFAULT '',
  status            TEXT         DEFAULT '0',
  del_flag          TEXT         DEFAULT '0',
  login_ip          TEXT         DEFAULT '',
  login_date        TEXT,
  pwd_update_date   TEXT,
  create_by         TEXT         DEFAULT '',
  create_time       TEXT,
  update_by         TEXT         DEFAULT '',
  update_time       TEXT,
  remark            TEXT         DEFAULT NULL
);

INSERT INTO sys_user VALUES(1,  103, 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', datetime('now'), datetime('now'), 'admin', datetime('now'), '', null, '管理员');
INSERT INTO sys_user VALUES(2,  105, 'ry',    '若依', '00', 'ry@qq.com',  '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', datetime('now'), datetime('now'), 'admin', datetime('now'), '', null, '测试员');

DROP TABLE IF EXISTS sys_role;
CREATE TABLE sys_role (
  role_id              INTEGER PRIMARY KEY AUTOINCREMENT,
  role_name            TEXT         NOT NULL,
  role_key             TEXT         NOT NULL,
  role_sort            INTEGER      NOT NULL,
  data_scope           TEXT         DEFAULT '1',
  menu_check_strictly  INTEGER      DEFAULT 1,
  dept_check_strictly  INTEGER      DEFAULT 1,
  status               TEXT         NOT NULL,
  del_flag             TEXT         DEFAULT '0',
  create_by            TEXT         DEFAULT '',
  create_time          TEXT,
  update_by            TEXT         DEFAULT '',
  update_time          TEXT,
  remark               TEXT         DEFAULT NULL
);

INSERT INTO sys_role VALUES(1, '超级管理员',  'admin',  1, 1, 1, 1, '0', '0', 'admin', datetime('now'), '', null, '超级管理员');
INSERT INTO sys_role VALUES(2, '普通角色',    'common', 2, 2, 1, 1, '0', '0', 'admin', datetime('now'), '', null, '普通角色');

DROP TABLE IF EXISTS sys_menu;
CREATE TABLE sys_menu (
  menu_id           INTEGER PRIMARY KEY AUTOINCREMENT,
  menu_name         TEXT         NOT NULL,
  parent_id         INTEGER      DEFAULT 0,
  order_num         INTEGER      DEFAULT 0,
  path              TEXT         DEFAULT '',
  component         TEXT         DEFAULT NULL,
  query             TEXT         DEFAULT NULL,
  route_name        TEXT         DEFAULT '',
  is_frame          INTEGER      DEFAULT 1,
  is_cache          INTEGER      DEFAULT 0,
  menu_type         TEXT         DEFAULT '',
  visible           TEXT         DEFAULT 0,
  status            TEXT         DEFAULT 0,
  perms             TEXT         DEFAULT NULL,
  icon              TEXT         DEFAULT '#',
  create_by         TEXT         DEFAULT '',
  create_time       TEXT,
  update_by         TEXT         DEFAULT '',
  update_time       TEXT,
  remark            TEXT         DEFAULT ''
);

-- 一级菜单
INSERT INTO sys_menu VALUES(1, '系统管理', 0, 1, 'system',           null, '', '', 1, 0, 'M', '0', '0', '', 'system',   'admin', datetime('now'), '', null, '系统管理目录');
INSERT INTO sys_menu VALUES(2, '系统监控', 0, 2, 'monitor',          null, '', '', 1, 0, 'M', '0', '0', '', 'monitor',  'admin', datetime('now'), '', null, '系统监控目录');
INSERT INTO sys_menu VALUES(3, '系统工具', 0, 3, 'tool',             null, '', '', 1, 0, 'M', '0', '0', '', 'tool',     'admin', datetime('now'), '', null, '系统工具目录');
INSERT INTO sys_menu VALUES(4, '若依官网', 0, 4, 'http://ruoyi.vip', null, '', '', 0, 0, 'M', '0', '0', '', 'guide',    'admin', datetime('now'), '', null, '若依官网地址');

-- 二级菜单 (Sample - limiting to key ones for now to save context space, can add more later if needed)
INSERT INTO sys_menu VALUES(100,  '用户管理',       1,   1, 'user',       'system/user/index',                 '', '', 1, 0, 'C', '0', '0', 'system:user:list',        'user',          'admin', datetime('now'), '', null, '用户管理菜单');
INSERT INTO sys_menu VALUES(101,  '角色管理',       1,   2, 'role',       'system/role/index',                 '', '', 1, 0, 'C', '0', '0', 'system:role:list',        'peoples',       'admin', datetime('now'), '', null, '角色管理菜单');
INSERT INTO sys_menu VALUES(102,  '菜单管理',       1,   3, 'menu',       'system/menu/index',                 '', '', 1, 0, 'C', '0', '0', 'system:menu:list',        'tree-table',    'admin', datetime('now'), '', null, '菜单管理菜单');
INSERT INTO sys_menu VALUES(103,  '部门管理',       1,   4, 'dept',       'system/dept/index',                 '', '', 1, 0, 'C', '0', '0', 'system:dept:list',        'tree',          'admin', datetime('now'), '', null, '部门管理菜单');


DROP TABLE IF EXISTS sys_user_role;
CREATE TABLE sys_user_role (
  user_id   INTEGER NOT NULL,
  role_id   INTEGER NOT NULL,
  PRIMARY KEY(user_id, role_id)
);

INSERT INTO sys_user_role VALUES (1, 1);
INSERT INTO sys_user_role VALUES (2, 2);

DROP TABLE IF EXISTS sys_role_menu;
CREATE TABLE sys_role_menu (
  role_id   INTEGER NOT NULL,
  menu_id   INTEGER NOT NULL,
  PRIMARY KEY(role_id, menu_id)
);

INSERT INTO sys_role_menu VALUES (2, 1);
INSERT INTO sys_role_menu VALUES (2, 2);
INSERT INTO sys_role_menu VALUES (2, 3);
INSERT INTO sys_role_menu VALUES (2, 4);
INSERT INTO sys_role_menu VALUES (2, 100);
INSERT INTO sys_role_menu VALUES (2, 101);
INSERT INTO sys_role_menu VALUES (2, 102);
INSERT INTO sys_role_menu VALUES (2, 103);

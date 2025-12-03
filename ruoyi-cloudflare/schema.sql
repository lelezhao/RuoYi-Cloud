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

DROP TABLE IF EXISTS sys_post;
CREATE TABLE sys_post (
  post_id       INTEGER PRIMARY KEY AUTOINCREMENT,
  post_code     TEXT     NOT NULL,
  post_name     TEXT     NOT NULL,
  post_sort     INTEGER  NOT NULL,
  status        TEXT     NOT NULL,
  create_by     TEXT     DEFAULT '',
  create_time   TEXT,
  update_by     TEXT     DEFAULT '',
  update_time   TEXT,
  remark        TEXT     DEFAULT NULL
);

INSERT INTO sys_post VALUES(1, 'ceo',  '董事长',    1, '0', 'admin', datetime('now'), '', null, '');
INSERT INTO sys_post VALUES(2, 'se',   '项目经理',  2, '0', 'admin', datetime('now'), '', null, '');
INSERT INTO sys_post VALUES(3, 'hr',   '人力资源',  3, '0', 'admin', datetime('now'), '', null, '');
INSERT INTO sys_post VALUES(4, 'user', '普通员工',  4, '0', 'admin', datetime('now'), '', null, '');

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

-- 二级菜单
INSERT INTO sys_menu VALUES(100,  '用户管理',       1,   1, 'user',       'system/user/index',                 '', '', 1, 0, 'C', '0', '0', 'system:user:list',        'user',          'admin', datetime('now'), '', null, '用户管理菜单');
INSERT INTO sys_menu VALUES(101,  '角色管理',       1,   2, 'role',       'system/role/index',                 '', '', 1, 0, 'C', '0', '0', 'system:role:list',        'peoples',       'admin', datetime('now'), '', null, '角色管理菜单');
INSERT INTO sys_menu VALUES(102,  '菜单管理',       1,   3, 'menu',       'system/menu/index',                 '', '', 1, 0, 'C', '0', '0', 'system:menu:list',        'tree-table',    'admin', datetime('now'), '', null, '菜单管理菜单');
INSERT INTO sys_menu VALUES(103,  '部门管理',       1,   4, 'dept',       'system/dept/index',                 '', '', 1, 0, 'C', '0', '0', 'system:dept:list',        'tree',          'admin', datetime('now'), '', null, '部门管理菜单');
INSERT INTO sys_menu VALUES(104,  '岗位管理',       1,   5, 'post',       'system/post/index',                 '', '', 1, 0, 'C', '0', '0', 'system:post:list',        'post',          'admin', datetime('now'), '', null, '岗位管理菜单');
INSERT INTO sys_menu VALUES(105,  '字典管理',       1,   6, 'dict',       'system/dict/index',                 '', '', 1, 0, 'C', '0', '0', 'system:dict:list',        'dict',          'admin', datetime('now'), '', null, '字典管理菜单');
INSERT INTO sys_menu VALUES(106,  '参数设置',       1,   7, 'config',     'system/config/index',               '', '', 1, 0, 'C', '0', '0', 'system:config:list',      'edit',          'admin', datetime('now'), '', null, '参数设置菜单');
INSERT INTO sys_menu VALUES(107,  '通知公告',       1,   8, 'notice',     'system/notice/index',               '', '', 1, 0, 'C', '0', '0', 'system:notice:list',      'message',       'admin', datetime('now'), '', null, '通知公告菜单');
INSERT INTO sys_menu VALUES(108,  '日志管理',       1,   9, 'log',        '',                                  '', '', 1, 0, 'M', '0', '0', '',                        'log',           'admin', datetime('now'), '', null, '日志管理菜单');

-- 三级菜单 (Logs)
INSERT INTO sys_menu VALUES(500,  '操作日志', 108, 1, 'operlog',    'system/operlog/index',    '', '', 1, 0, 'C', '0', '0', 'system:operlog:list',    'form',          'admin', datetime('now'), '', null, '操作日志菜单');
INSERT INTO sys_menu VALUES(501,  '登录日志', 108, 2, 'logininfor', 'system/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'system:logininfor:list', 'logininfor',    'admin', datetime('now'), '', null, '登录日志菜单');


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
INSERT INTO sys_role_menu VALUES (2, 104);
INSERT INTO sys_role_menu VALUES (2, 105);
INSERT INTO sys_role_menu VALUES (2, 106);
INSERT INTO sys_role_menu VALUES (2, 107);
INSERT INTO sys_role_menu VALUES (2, 108);

DROP TABLE IF EXISTS sys_role_dept;
CREATE TABLE sys_role_dept (
  role_id   INTEGER NOT NULL,
  dept_id   INTEGER NOT NULL,
  PRIMARY KEY(role_id, dept_id)
);

INSERT INTO sys_role_dept VALUES (2, 100);
INSERT INTO sys_role_dept VALUES (2, 101);
INSERT INTO sys_role_dept VALUES (2, 105);

DROP TABLE IF EXISTS sys_user_post;
CREATE TABLE sys_user_post (
  user_id   INTEGER NOT NULL,
  post_id   INTEGER NOT NULL,
  PRIMARY KEY (user_id, post_id)
);

INSERT INTO sys_user_post VALUES (1, 1);
INSERT INTO sys_user_post VALUES (2, 2);

DROP TABLE IF EXISTS sys_oper_log;
CREATE TABLE sys_oper_log (
  oper_id           INTEGER PRIMARY KEY AUTOINCREMENT,
  title             TEXT     DEFAULT '',
  business_type     INTEGER  DEFAULT 0,
  method            TEXT     DEFAULT '',
  request_method    TEXT     DEFAULT '',
  operator_type     INTEGER  DEFAULT 0,
  oper_name         TEXT     DEFAULT '',
  dept_name         TEXT     DEFAULT '',
  oper_url          TEXT     DEFAULT '',
  oper_ip           TEXT     DEFAULT '',
  oper_location     TEXT     DEFAULT '',
  oper_param        TEXT     DEFAULT '',
  json_result       TEXT     DEFAULT '',
  status            INTEGER  DEFAULT 0,
  error_msg         TEXT     DEFAULT '',
  oper_time         TEXT,
  cost_time         INTEGER  DEFAULT 0
);

DROP TABLE IF EXISTS sys_dict_type;
CREATE TABLE sys_dict_type (
  dict_id          INTEGER PRIMARY KEY AUTOINCREMENT,
  dict_name        TEXT     DEFAULT '',
  dict_type        TEXT     DEFAULT '',
  status           TEXT     DEFAULT '0',
  create_by        TEXT     DEFAULT '',
  create_time      TEXT,
  update_by        TEXT     DEFAULT '',
  update_time      TEXT,
  remark           TEXT     DEFAULT NULL
);
CREATE UNIQUE INDEX idx_sys_dict_type_type ON sys_dict_type (dict_type);

INSERT INTO sys_dict_type VALUES(1,  '用户性别', 'sys_user_sex',        '0', 'admin', datetime('now'), '', null, '用户性别列表');
INSERT INTO sys_dict_type VALUES(2,  '菜单状态', 'sys_show_hide',       '0', 'admin', datetime('now'), '', null, '菜单状态列表');
INSERT INTO sys_dict_type VALUES(3,  '系统开关', 'sys_normal_disable',  '0', 'admin', datetime('now'), '', null, '系统开关列表');
INSERT INTO sys_dict_type VALUES(4,  '任务状态', 'sys_job_status',      '0', 'admin', datetime('now'), '', null, '任务状态列表');
INSERT INTO sys_dict_type VALUES(5,  '任务分组', 'sys_job_group',       '0', 'admin', datetime('now'), '', null, '任务分组列表');
INSERT INTO sys_dict_type VALUES(6,  '系统是否', 'sys_yes_no',          '0', 'admin', datetime('now'), '', null, '系统是否列表');
INSERT INTO sys_dict_type VALUES(7,  '通知类型', 'sys_notice_type',     '0', 'admin', datetime('now'), '', null, '通知类型列表');
INSERT INTO sys_dict_type VALUES(8,  '通知状态', 'sys_notice_status',   '0', 'admin', datetime('now'), '', null, '通知状态列表');
INSERT INTO sys_dict_type VALUES(9,  '操作类型', 'sys_oper_type',       '0', 'admin', datetime('now'), '', null, '操作类型列表');
INSERT INTO sys_dict_type VALUES(10, '系统状态', 'sys_common_status',   '0', 'admin', datetime('now'), '', null, '登录状态列表');


DROP TABLE IF EXISTS sys_dict_data;
CREATE TABLE sys_dict_data (
  dict_code        INTEGER PRIMARY KEY AUTOINCREMENT,
  dict_sort        INTEGER  DEFAULT 0,
  dict_label       TEXT     DEFAULT '',
  dict_value       TEXT     DEFAULT '',
  dict_type        TEXT     DEFAULT '',
  css_class        TEXT     DEFAULT NULL,
  list_class       TEXT     DEFAULT NULL,
  is_default       TEXT     DEFAULT 'N',
  status           TEXT     DEFAULT '0',
  create_by        TEXT     DEFAULT '',
  create_time      TEXT,
  update_by        TEXT     DEFAULT '',
  update_time      TEXT,
  remark           TEXT     DEFAULT NULL
);

INSERT INTO sys_dict_data VALUES(1,  1,  '男',       '0',       'sys_user_sex',        '',   '',        'Y', '0', 'admin', datetime('now'), '', null, '性别男');
INSERT INTO sys_dict_data VALUES(2,  2,  '女',       '1',       'sys_user_sex',        '',   '',        'N', '0', 'admin', datetime('now'), '', null, '性别女');
INSERT INTO sys_dict_data VALUES(3,  3,  '未知',     '2',       'sys_user_sex',        '',   '',        'N', '0', 'admin', datetime('now'), '', null, '性别未知');
INSERT INTO sys_dict_data VALUES(4,  1,  '显示',     '0',       'sys_show_hide',       '',   'primary', 'Y', '0', 'admin', datetime('now'), '', null, '显示菜单');
INSERT INTO sys_dict_data VALUES(5,  2,  '隐藏',     '1',       'sys_show_hide',       '',   'danger',  'N', '0', 'admin', datetime('now'), '', null, '隐藏菜单');
INSERT INTO sys_dict_data VALUES(6,  1,  '正常',     '0',       'sys_normal_disable',  '',   'primary', 'Y', '0', 'admin', datetime('now'), '', null, '正常状态');
INSERT INTO sys_dict_data VALUES(7,  2,  '停用',     '1',       'sys_normal_disable',  '',   'danger',  'N', '0', 'admin', datetime('now'), '', null, '停用状态');
INSERT INTO sys_dict_data VALUES(8,  1,  '正常',     '0',       'sys_job_status',      '',   'primary', 'Y', '0', 'admin', datetime('now'), '', null, '正常状态');
INSERT INTO sys_dict_data VALUES(9,  2,  '暂停',     '1',       'sys_job_status',      '',   'danger',  'N', '0', 'admin', datetime('now'), '', null, '停用状态');
INSERT INTO sys_dict_data VALUES(10, 1,  '默认',     'DEFAULT', 'sys_job_group',       '',   '',        'Y', '0', 'admin', datetime('now'), '', null, '默认分组');
INSERT INTO sys_dict_data VALUES(11, 2,  '系统',     'SYSTEM',  'sys_job_group',       '',   '',        'N', '0', 'admin', datetime('now'), '', null, '系统分组');
INSERT INTO sys_dict_data VALUES(12, 1,  '是',       'Y',       'sys_yes_no',          '',   'primary', 'Y', '0', 'admin', datetime('now'), '', null, '系统默认是');
INSERT INTO sys_dict_data VALUES(13, 2,  '否',       'N',       'sys_yes_no',          '',   'danger',  'N', '0', 'admin', datetime('now'), '', null, '系统默认否');
INSERT INTO sys_dict_data VALUES(14, 1,  '通知',     '1',       'sys_notice_type',     '',   'warning', 'Y', '0', 'admin', datetime('now'), '', null, '通知');
INSERT INTO sys_dict_data VALUES(15, 2,  '公告',     '2',       'sys_notice_type',     '',   'success', 'N', '0', 'admin', datetime('now'), '', null, '公告');
INSERT INTO sys_dict_data VALUES(16, 1,  '正常',     '0',       'sys_notice_status',   '',   'primary', 'Y', '0', 'admin', datetime('now'), '', null, '正常状态');
INSERT INTO sys_dict_data VALUES(17, 2,  '关闭',     '1',       'sys_notice_status',   '',   'danger',  'N', '0', 'admin', datetime('now'), '', null, '关闭状态');
INSERT INTO sys_dict_data VALUES(18, 99, '其他',     '0',       'sys_oper_type',       '',   'info',    'N', '0', 'admin', datetime('now'), '', null, '其他操作');
INSERT INTO sys_dict_data VALUES(19, 1,  '新增',     '1',       'sys_oper_type',       '',   'info',    'N', '0', 'admin', datetime('now'), '', null, '新增操作');
INSERT INTO sys_dict_data VALUES(20, 2,  '修改',     '2',       'sys_oper_type',       '',   'info',    'N', '0', 'admin', datetime('now'), '', null, '修改操作');
INSERT INTO sys_dict_data VALUES(21, 3,  '删除',     '3',       'sys_oper_type',       '',   'danger',  'N', '0', 'admin', datetime('now'), '', null, '删除操作');
INSERT INTO sys_dict_data VALUES(22, 4,  '授权',     '4',       'sys_oper_type',       '',   'primary', 'N', '0', 'admin', datetime('now'), '', null, '授权操作');
INSERT INTO sys_dict_data VALUES(23, 5,  '导出',     '5',       'sys_oper_type',       '',   'warning', 'N', '0', 'admin', datetime('now'), '', null, '导出操作');
INSERT INTO sys_dict_data VALUES(24, 6,  '导入',     '6',       'sys_oper_type',       '',   'warning', 'N', '0', 'admin', datetime('now'), '', null, '导入操作');
INSERT INTO sys_dict_data VALUES(25, 7,  '强退',     '7',       'sys_oper_type',       '',   'danger',  'N', '0', 'admin', datetime('now'), '', null, '强退操作');
INSERT INTO sys_dict_data VALUES(26, 8,  '生成代码', '8',       'sys_oper_type',       '',   'warning', 'N', '0', 'admin', datetime('now'), '', null, '生成操作');
INSERT INTO sys_dict_data VALUES(27, 9,  '清空数据', '9',       'sys_oper_type',       '',   'danger',  'N', '0', 'admin', datetime('now'), '', null, '清空操作');
INSERT INTO sys_dict_data VALUES(28, 1,  '成功',     '0',       'sys_common_status',   '',   'primary', 'N', '0', 'admin', datetime('now'), '', null, '正常状态');
INSERT INTO sys_dict_data VALUES(29, 2,  '失败',     '1',       'sys_common_status',   '',   'danger',  'N', '0', 'admin', datetime('now'), '', null, '停用状态');

DROP TABLE IF EXISTS sys_config;
CREATE TABLE sys_config (
  config_id         INTEGER PRIMARY KEY AUTOINCREMENT,
  config_name       TEXT     DEFAULT '',
  config_key        TEXT     DEFAULT '',
  config_value      TEXT     DEFAULT '',
  config_type       TEXT     DEFAULT 'N',
  create_by         TEXT     DEFAULT '',
  create_time       TEXT,
  update_by         TEXT     DEFAULT '',
  update_time       TEXT,
  remark            TEXT     DEFAULT NULL
);

INSERT INTO sys_config VALUES(1, '主框架页-默认皮肤样式名称',     'sys.index.skinName',               'skin-blue',     'Y', 'admin', datetime('now'), '', null, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow' );
INSERT INTO sys_config VALUES(2, '用户管理-账号初始密码',         'sys.user.initPassword',            '123456',        'Y', 'admin', datetime('now'), '', null, '初始化密码 123456' );
INSERT INTO sys_config VALUES(3, '主框架页-侧边栏主题',           'sys.index.sideTheme',              'theme-dark',    'Y', 'admin', datetime('now'), '', null, '深色主题theme-dark，浅色主题theme-light' );
INSERT INTO sys_config VALUES(4, '账号自助-是否开启用户注册功能', 'sys.account.registerUser',         'false',         'Y', 'admin', datetime('now'), '', null, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO sys_config VALUES(5, '用户登录-黑名单列表',           'sys.login.blackIPList',            '',              'Y', 'admin', datetime('now'), '', null, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO sys_config VALUES(6, '用户管理-初始密码修改策略',     'sys.account.initPasswordModify',   '1',             'Y', 'admin', datetime('now'), '', null, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO sys_config VALUES(7, '用户管理-账号密码更新周期',     'sys.account.passwordValidateDays', '0',             'Y', 'admin', datetime('now'), '', null, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

DROP TABLE IF EXISTS sys_logininfor;
CREATE TABLE sys_logininfor (
  info_id        INTEGER PRIMARY KEY AUTOINCREMENT,
  user_name      TEXT     DEFAULT '',
  ipaddr         TEXT     DEFAULT '',
  status         TEXT     DEFAULT '0',
  msg            TEXT     DEFAULT '',
  access_time    TEXT
);

DROP TABLE IF EXISTS sys_notice;
CREATE TABLE sys_notice (
  notice_id         INTEGER PRIMARY KEY AUTOINCREMENT,
  notice_title      TEXT     NOT NULL,
  notice_type       TEXT     NOT NULL,
  notice_content    TEXT     DEFAULT NULL,
  status            TEXT     DEFAULT '0',
  create_by         TEXT     DEFAULT '',
  create_time       TEXT,
  update_by         TEXT     DEFAULT '',
  update_time       TEXT,
  remark            TEXT     DEFAULT NULL
);

INSERT INTO sys_notice VALUES(1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', '新版本内容', '0', 'admin', datetime('now'), '', null, '管理员');
INSERT INTO sys_notice VALUES(2, '维护通知：2018-07-01 若依系统凌晨维护', '1', '维护内容',   '0', 'admin', datetime('now'), '', null, '管理员');

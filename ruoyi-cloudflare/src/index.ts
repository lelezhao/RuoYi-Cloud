import { Hono } from 'hono';
import { cors } from 'hono/cors';
import { sign, verify } from 'hono/jwt';
import { compareSync } from 'bcryptjs';

import user from './controller/system/user';
import role from './controller/system/role';
import menu from './controller/system/menu';
import dept from './controller/system/dept';
import dict from './controller/system/dict';
import config from './controller/system/config';
import post from './controller/system/post';
import notice from './controller/system/notice';
import logininfor from './controller/monitor/logininfor';
import operlog from './controller/monitor/operlog';

type Bindings = {
  DB: D1Database;
  JWT_SECRET: string;
}

const app = new Hono<{ Bindings: Bindings }>();

// Add CORS
app.use('*', cors());

// Authentication Middleware
const authMiddleware = async (c: any, next: any) => {
    // Skip auth for login
    if (c.req.path === '/login') {
        await next();
        return;
    }

    const authHeader = c.req.header('Authorization');
    if (!authHeader) {
        return c.json({ code: 401, msg: "未授权" });
    }

    const token = authHeader.replace('Bearer ', '');
    const secret = c.env.JWT_SECRET || 'ruoyi-secret-key';

    try {
        const payload = await verify(token, secret);
        c.set('user', payload); // Store user info in context
        await next();
    } catch (e) {
        return c.json({ code: 401, msg: "Token无效" });
    }
};

// Apply auth middleware globally (except login)
// Note: Hono middleware matching can be specific.
// For now, let's just apply it to the routes that need it or assume global application
// but allow login to pass through or be defined before the middleware.
// Better: define login first, then middleware, then protected routes.

// Helper to wrap response in standard RuoYi format
const R = (code: number, msg: string, data?: any) => ({
  code,
  msg,
  data,
  rows: data, // Compatible with list responses
  total: Array.isArray(data) ? data.length : 0 // Simple total for now
});

// Login Endpoint (Public)
app.post('/login', async (c) => {
  const { username, password } = await c.req.json();

  // Query User
  const user = await c.env.DB.prepare(
    "SELECT * FROM sys_user WHERE user_name = ?"
  ).bind(username).first();

  if (!user) {
    return c.json(R(500, "用户不存在/密码错误"));
  }

  // Verify Password
  const isValid = compareSync(password, user.password as string);

  if (!isValid) {
    return c.json(R(500, "用户不存在/密码错误"));
  }

  // Generate Token
  const secret = c.env.JWT_SECRET || 'ruoyi-secret-key';
  const token = await sign({
    user_id: user.user_id,
    username: user.user_name,
    exp: Math.floor(Date.now() / 1000) + 60 * 60 * 24 // 24 hours
  }, secret);

  return c.json({
    code: 200,
    token: token,
    msg: "操作成功"
  });
});

// Protected Routes
app.use('*', authMiddleware);

// Get User Info
app.get('/getInfo', async (c) => {
  // User is already verified in middleware
  // @ts-ignore
  const userId = c.get('user').user_id;

  const user = await c.env.DB.prepare("SELECT * FROM sys_user WHERE user_id = ?").bind(userId).first();

  // Get Roles
  const rolesResult = await c.env.DB.prepare(`
    SELECT r.role_key
    FROM sys_role r
    JOIN sys_user_role ur ON r.role_id = ur.role_id
    WHERE ur.user_id = ?
  `).bind(userId).all();

  const roles = rolesResult.results.map((r: any) => r.role_key);

  // Get Permissions (simplification: admin gets *:*:*)
  const permissions = roles.includes('admin') ? ['*:*:*'] : ['system:user:list'];

  return c.json({
    code: 200,
    msg: "操作成功",
    user,
    roles,
    permissions
  });
});

// Get Routers
app.get('/getRouters', async (c) => {
  // Fetch Menus
  const { results } = await c.env.DB.prepare(`
    SELECT * FROM sys_menu
    WHERE menu_type IN ('M', 'C') AND status = '0'
    ORDER BY parent_id, order_num
  `).all();

  // Build Tree
  const buildTree = (items: any[], parentId: number) => {
    return items
      .filter(item => item.parent_id === parentId)
      .map(item => ({
        name: item.path.charAt(0).toUpperCase() + item.path.slice(1),
        path: item.path,
        hidden: item.visible === '1',
        redirect: item.menu_type === 'M' ? 'noRedirect' : undefined,
        component: item.component || 'Layout',
        alwaysShow: item.menu_type === 'M',
        meta: {
          title: item.menu_name,
          icon: item.icon,
          noCache: item.is_cache === 1,
          link: item.is_frame === 0 ? item.path : null
        },
        children: buildTree(items, item.menu_id)
      }));
  };

  const menuTree = buildTree(results, 0);

  return c.json({
    code: 200,
    msg: "操作成功",
    data: menuTree
  });
});

// Register Sub-Routes
app.route('/system/user', user);
app.route('/system/role', role);
app.route('/system/menu', menu);
app.route('/system/dept', dept);
app.route('/system/dict', dict);
app.route('/system/config', config);
app.route('/system/post', post);
app.route('/system/notice', notice);
app.route('/monitor/logininfor', logininfor);
app.route('/monitor/operlog', operlog);

export default app;

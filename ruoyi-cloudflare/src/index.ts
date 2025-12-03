import { Hono } from 'hono';
import { cors } from 'hono/cors';
import { sign, verify } from 'hono/jwt';
import { compareSync } from 'bcryptjs';

type Bindings = {
  DB: D1Database;
  JWT_SECRET: string;
}

const app = new Hono<{ Bindings: Bindings }>();

// Add CORS
app.use('*', cors());

// Helper to wrap response in standard RuoYi format
const R = (code: number, msg: string, data?: any) => ({
  code,
  msg,
  data,
  rows: data, // Compatible with list responses
  total: Array.isArray(data) ? data.length : 0 // Simple total for now
});

// Login Endpoint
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
  // Note: RuoYi uses BCrypt. The sample data has a hashed password.
  // '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2' matches 'admin123' usually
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

// Get User Info
app.get('/getInfo', async (c) => {
  const authHeader = c.req.header('Authorization');
  if (!authHeader) return c.json(R(401, "未授权"));

  const token = authHeader.replace('Bearer ', '');
  const secret = c.env.JWT_SECRET || 'ruoyi-secret-key';

  try {
    const payload = await verify(token, secret);
    const userId = payload.user_id;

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
    const permissions = roles.includes('admin') ? ['*:*:*'] : ['system:user:list']; // TODO: Implement real permission logic

    return c.json({
      code: 200,
      msg: "操作成功",
      user,
      roles,
      permissions
    });
  } catch (e) {
    return c.json(R(401, "Token无效"));
  }
});

// Get Routers
app.get('/getRouters', async (c) => {
  const authHeader = c.req.header('Authorization');
  if (!authHeader) return c.json(R(401, "未授权"));

  // In a real app, we verify token here too

  // Fetch Menus
  // Simplified logic: Fetch all visible menus (M and C) ordered by order_num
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
        name: item.path.charAt(0).toUpperCase() + item.path.slice(1), // Capitalize as route name often expects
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

export default app;

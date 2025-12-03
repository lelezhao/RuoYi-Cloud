import { Hono } from 'hono';
import { hashSync } from 'bcryptjs';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// List Users
app.get('/list', async (c) => {
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_user WHERE del_flag = '0'"
  ).all();

  // Clean password from result
  const cleanResults = results.map((u: any) => {
    const { password, ...rest } = u;
    return rest;
  });

  return c.json({
    code: 200,
    msg: "操作成功",
    rows: cleanResults,
    total: cleanResults.length
  });
});

// Get User
app.get('/:userId', async (c) => {
  const userId = c.req.param('userId');
  const user = await c.env.DB.prepare(
    "SELECT * FROM sys_user WHERE user_id = ?"
  ).bind(userId).first();

  if (user) {
    // @ts-ignore
    delete user.password;
  }

  // Get Roles and Post info (Mocking for now as we need complex joins)
  // In real RuoYi, this returns { code: 200, data: user, postIds: [], roleIds: [], roles: [], posts: [] }

  return c.json({
    code: 200,
    msg: "操作成功",
    data: user,
    roleIds: [],
    postIds: [],
    roles: [],
    posts: []
  });
});

// Add User
app.post('/', async (c) => {
  const body = await c.req.json();
  const { user_name, nick_name, password, dept_id } = body;

  // Basic validation
  if (!user_name || !password) {
    return c.json({ code: 500, msg: "用户名和密码不能为空" });
  }

  const hashedPassword = hashSync(password, 10);

  const result = await c.env.DB.prepare(
    `INSERT INTO sys_user (user_name, nick_name, password, dept_id, create_time)
     VALUES (?, ?, ?, ?, datetime('now'))`
  ).bind(user_name, nick_name, hashedPassword, dept_id).run();

  return c.json({
    code: 200,
    msg: "操作成功"
  });
});

// Update User
app.put('/', async (c) => {
    // Implementation for update
    return c.json({ code: 200, msg: "操作成功" });
});

// Delete User
app.delete('/:userIds', async (c) => {
    // Implementation for delete
    const userIds = c.req.param('userIds').split(',');
    // D1 doesn't support array binding in IN clause easily, loop or construct query
    // Simplified:
    for (const id of userIds) {
        await c.env.DB.prepare("UPDATE sys_user SET del_flag = '2' WHERE user_id = ?").bind(id).run();
    }
    return c.json({ code: 200, msg: "操作成功" });
});

export default app;

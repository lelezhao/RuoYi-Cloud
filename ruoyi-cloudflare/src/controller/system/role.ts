import { Hono } from 'hono';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// List Roles
app.get('/list', async (c) => {
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_role WHERE del_flag = '0'"
  ).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    rows: results,
    total: results.length
  });
});

// Get Role
app.get('/:roleId', async (c) => {
    const roleId = c.req.param('roleId');
    const role = await c.env.DB.prepare("SELECT * FROM sys_role WHERE role_id = ?").bind(roleId).first();
    return c.json({ code: 200, msg: "操作成功", data: role });
});

export default app;

import { Hono } from 'hono';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// List Depts
app.get('/list', async (c) => {
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_dept WHERE del_flag = '0' ORDER BY order_num"
  ).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    data: results
  });
});

// Get Dept
app.get('/:deptId', async (c) => {
    const deptId = c.req.param('deptId');
    const dept = await c.env.DB.prepare("SELECT * FROM sys_dept WHERE dept_id = ?").bind(deptId).first();
    return c.json({ code: 200, msg: "操作成功", data: dept });
});

// Exclude Child (for edit validation)
app.get('/list/exclude/:deptId', async (c) => {
    const deptId = c.req.param('deptId');
    const { results } = await c.env.DB.prepare(
        "SELECT * FROM sys_dept WHERE dept_id != ? AND parent_id != ? ORDER BY order_num"
    ).bind(deptId, deptId).all();
    return c.json({ code: 200, msg: "操作成功", data: results });
});

export default app;

import { Hono } from 'hono';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// List Oper Logs
app.get('/list', async (c) => {
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_oper_log ORDER BY oper_time DESC LIMIT 100"
  ).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    rows: results,
    total: results.length
  });
});

export default app;

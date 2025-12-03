import { Hono } from 'hono';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// List Login Logs
app.get('/list', async (c) => {
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_logininfor ORDER BY access_time DESC LIMIT 100"
  ).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    rows: results,
    total: results.length
  });
});

export default app;

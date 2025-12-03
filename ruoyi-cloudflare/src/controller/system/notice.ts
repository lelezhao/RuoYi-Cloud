import { Hono } from 'hono';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// List Notices
app.get('/list', async (c) => {
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_notice"
  ).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    rows: results,
    total: results.length
  });
});

// Get Notice
app.get('/:noticeId', async (c) => {
    const noticeId = c.req.param('noticeId');
    const notice = await c.env.DB.prepare("SELECT * FROM sys_notice WHERE notice_id = ?").bind(noticeId).first();
    return c.json({ code: 200, msg: "操作成功", data: notice });
});

export default app;

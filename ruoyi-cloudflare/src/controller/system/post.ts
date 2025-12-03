import { Hono } from 'hono';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// List Posts
app.get('/list', async (c) => {
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_post"
  ).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    rows: results,
    total: results.length
  });
});

// Get Post
app.get('/:postId', async (c) => {
    const postId = c.req.param('postId');
    const post = await c.env.DB.prepare("SELECT * FROM sys_post WHERE post_id = ?").bind(postId).first();
    return c.json({ code: 200, msg: "操作成功", data: post });
});

export default app;

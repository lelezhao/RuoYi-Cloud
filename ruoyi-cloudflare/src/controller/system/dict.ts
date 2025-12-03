import { Hono } from 'hono';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// Get Dict Type
app.get('/type/:dictType', async (c) => {
  const dictType = c.req.param('dictType');
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_dict_data WHERE dict_type = ? AND status = '0' ORDER BY dict_sort ASC"
  ).bind(dictType).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    data: results
  });
});

// List Dict Data (Admin view)
app.get('/data/list', async (c) => {
  // In a real app, handle pagination and filtering
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_dict_data ORDER BY dict_sort ASC"
  ).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    rows: results,
    total: results.length
  });
});

export default app;

import { Hono } from 'hono';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// Get Config by Key
app.get('/configKey/:configKey', async (c) => {
  const configKey = c.req.param('configKey');
  const config = await c.env.DB.prepare(
    "SELECT config_value FROM sys_config WHERE config_key = ?"
  ).bind(configKey).first();

  if (!config) {
     return c.json({
      code: 500,
      msg: "配置不存在"
    });
  }

  return c.json({
    code: 200,
    msg: "操作成功",
    msg: config.config_value // RuoYi sometimes puts value in msg or data depending on version, usually straight string response for this endpoint in some versions, but standard is JSON.
    // Check RuoYi Vue: getParamsConfig(configKey) returns string.
    // Wait, let's stick to standard R object.
    // If backend returns just the string, frontend might expect that.
    // But usually it is JSON. Let's return JSON with msg = value or data = value.
    // Actually, RuoYi-Vue controller returns `AjaxResult.success(configValue)`.
  });
});

// List Configs
app.get('/list', async (c) => {
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_config"
  ).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    rows: results,
    total: results.length
  });
});

export default app;

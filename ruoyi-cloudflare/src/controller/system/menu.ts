import { Hono } from 'hono';

type Bindings = {
  DB: D1Database;
}

const app = new Hono<{ Bindings: Bindings }>();

// List Menus
app.get('/list', async (c) => {
  const { results } = await c.env.DB.prepare(
    "SELECT * FROM sys_menu ORDER BY order_num"
  ).all();

  return c.json({
    code: 200,
    msg: "操作成功",
    data: results // Menu list usually returns just data, not rows/total in some RuoYi versions for tree structure
  });
});

// Get Menu
app.get('/:menuId', async (c) => {
    const menuId = c.req.param('menuId');
    const menu = await c.env.DB.prepare("SELECT * FROM sys_menu WHERE menu_id = ?").bind(menuId).first();
    return c.json({ code: 200, msg: "操作成功", data: menu });
});

// Treeselect (Used in Role mgmt)
app.get('/treeselect', async (c) => {
    const { results } = await c.env.DB.prepare(
        "SELECT * FROM sys_menu ORDER BY order_num"
    ).all();

    // Build tree simplified
    const buildTree = (items: any[], parentId: number) => {
        return items
          .filter(item => item.parent_id === parentId)
          .map(item => ({
            id: item.menu_id,
            label: item.menu_name,
            children: buildTree(items, item.menu_id)
          }));
      };

    return c.json({
        code: 200,
        msg: "操作成功",
        data: buildTree(results, 0)
    });
});


export default app;

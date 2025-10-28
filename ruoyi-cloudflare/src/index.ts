import { Hono } from "hono";
import { sign } from "hono/jwt";
import { jwt } from "hono/jwt";

// 定义用户类型
interface User {
  user_id: number;
  user_name: string;
  nick_name: string;
  email: string | null;
}

const app = new Hono<{ Bindings: CloudflareBindings }>();

// 根路由
app.get("/", (c) => {
  return c.text("Ruoyi Cloudflare API is running!");
});

// 登录API
app.post("/login", async (c) => {
  const { username, password } = await c.req.json();

  if (!username || !password) {
    return c.json({ error: "Username and password are required" }, 400);
  }

  // 从D1数据库查询用户
  const stmt = c.env.DB.prepare("SELECT * FROM sys_user WHERE user_name = ?");
  const { results } = await stmt.bind(username).all();

  if (!results || results.length === 0) {
    return c.json({ error: "Invalid credentials" }, 401);
  }

  const user = results[0] as unknown as User;

  // 安全提示: 生产环境中应使用哈希密码进行比较
  // @ts-ignore
  if (user.password !== password) {
    return c.json({ error: "Invalid credentials" }, 401);
  }

  // 生成JWT
  const payload = {
    sub: user.user_id,
    name: user.user_name,
    exp: Math.floor(Date.now() / 1000) + 60 * 60, // 1小时过期
  };
  // 安全提示: 生产环境中应从环境变量中读取密钥
  const secret = "your-secret-key";
  const token = await sign(payload, secret);

  return c.json({ token });
});

// 应用JWT中间件
const jwtMiddleware = jwt({
  secret: "your-secret-key",
});
app.use("/getInfo", jwtMiddleware);

// 获取用户信息API
app.get("/getInfo", async (c) => {
  const payload = c.get("jwtPayload");
  const userId = payload.sub;

  if (!userId) {
    return c.json({ error: "User ID not found in token" }, 400);
  }

  // 从D1数据库查询用户信息
  const stmt = c.env.DB.prepare("SELECT user_id, user_name, nick_name, email FROM sys_user WHERE user_id = ?");
  const user = await stmt.bind(userId).first();

  if (!user) {
    return c.json({ error: "User not found" }, 404);
  }

  return c.json(user);
});

export default app;

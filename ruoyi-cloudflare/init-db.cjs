const { execSync } = require('child_process');

try {
  console.log('Initializing D1 database...');
  execSync('npx wrangler d1 execute --local --file=schema.sql ruoyi-db', { stdio: 'inherit' });
  console.log('Database initialized successfully.');
} catch (error) {
  console.error('Failed to initialize database:', error);
  process.exit(1);
}

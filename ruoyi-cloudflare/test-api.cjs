const { spawn } = require('child_process');
const fetch = require('node-fetch');

const wrangler = spawn('npx', ['wrangler', 'dev'], {
    cwd: __dirname,
    stdio: 'inherit',
    detached: true,
});

wrangler.on('error', (err) => {
    console.error('Failed to start wrangler:', err);
    process.exit(1);
});

// Give wrangler some time to start
setTimeout(async () => {
    try {
        console.log('--- Testing /login endpoint ---');
        const response = await fetch('http://localhost:8787/login', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ username: 'admin', password: 'admin123' }),
        });

        const data = await response.json();
        console.log('Response Status:', response.status);
        console.log('Response Body:', data);

        if (response.ok && data.token) {
            console.log('Login test PASSED!');
            const token = data.token;

            console.log('\n--- Testing /getInfo endpoint ---');
            const infoResponse = await fetch('http://localhost:8787/getInfo', {
                headers: { 'Authorization': `Bearer ${token}` }
            });

            const infoData = await infoResponse.json();
            console.log('getInfo Status:', infoResponse.status);
            console.log('getInfo Body:', infoData);

            if (infoResponse.ok && infoData.user_name === 'admin') {
                console.log('getInfo test PASSED!');
            } else {
                console.error('getInfo test FAILED!');
                process.exit(1);
            }

        } else {
            console.error('Login test FAILED!');
            process.exit(1);
        }

    } catch (error) {
        console.error('Test failed:', error);
        process.exit(1);
    } finally {
        // Kill the wrangler process
        process.kill(-wrangler.pid);
    }
}, 8000); // 8 seconds timeout to be safe

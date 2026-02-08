'use strict';

const http = require('http');

function get(path) {
  return new Promise((resolve, reject) => {
    const req = http.request(
      { host: '127.0.0.1', port: process.env.PORT || 3000, path, method: 'GET' },
      (res) => {
        let data = '';
        res.on('data', (d) => (data += d));
        res.on('end', () => resolve({ status: res.statusCode, body: data }));
      }
    );
    req.on('error', reject);
    req.end();
  });
}

(async () => {
  // This test expects `node server.js` to already be running.
  const r = await get('/health');
  if (r.status !== 200) {
    console.error('Health test failed:', r);
    process.exit(1);
  }
  console.log('Health test OK:', r.body);
})().catch((e) => {
  console.error('Test error:', e);
  process.exit(1);
});

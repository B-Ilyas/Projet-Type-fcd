'use strict';

const express = require('express');
const helmet = require('helmet');
const morgan = require('morgan');

const app = express();
app.use(helmet());
app.use(express.json());
app.use(morgan('combined'));

const PORT = process.env.PORT || 3000;
const VERSION = process.env.APP_VERSION || 'dev';

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok', version: VERSION });
});

app.get('/api/echo', (req, res) => {
  res.status(200).json({
    message: 'hello from freelance platform',
    ts: new Date().toISOString(),
    query: req.query || {}
  });
});

let server;
function start() {
  server = app.listen(PORT, () => {
    console.log(`Listening on ${PORT}`);
  });
}

function stop(signal) {
  console.log(`Received ${signal}, shutting down...`);
  if (!server) process.exit(0);
  server.close(() => process.exit(0));
  setTimeout(() => process.exit(1), 10000).unref();
}

process.on('SIGTERM', () => stop('SIGTERM'));
process.on('SIGINT', () => stop('SIGINT'));

start();

const express = require('express');
const { calculateRemainingStock } = require('./stock');

const app = express();
app.use(express.json());

app.get('/health', (req, res) => {
  res.json({ status: 'ok', message: 'Inventory API is running' });
});

app.post('/stock', (req, res) => {
  const { quantity, sold } = req.body ?? {};
  try {
    res.json({ quantity, sold, remaining: calculateRemainingStock(quantity, sold) });
  } catch (err) {
    if (!(err instanceof RangeError)) throw err;
    res.status(400).json({ error: err.message });
  }
});

// Malformed JSON bodies also return 400 as JSON instead of an HTML page.
app.use((err, req, res, next) => {
  const status = err.status || 500;
  res.status(status).json({ error: status < 500 ? 'Invalid request body' : 'Internal server error' });
});

module.exports = app;

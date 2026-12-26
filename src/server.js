const app = require('./app');

const PORT = 3000;
const server = app.listen(PORT, () => {
  console.log(`Inventory API listening on port ${PORT}`);
});

// Lets "docker stop" finish quickly instead of waiting for the 10 s kill.
process.on('SIGTERM', () => {
  server.close(() => process.exit(0));
  server.closeAllConnections();
});

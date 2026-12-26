# Inventory API

Simple Node.js/Express API running on port 3000.

| Method | Path | Description |
|---|---|---|
| GET | `/health` | Reports that the application is running |
| POST | `/stock` | Body `{"quantity": 100, "sold": 30}`, returns the remaining stock |

```bash
npm ci
npm test
npm start
```

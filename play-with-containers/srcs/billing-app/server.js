require('dotenv').config();
const express = require('express');
const app = express();
const controller = require('./app/controllers/billing.controller');

app.use(express.json());
app.post('/billing', controller.handleBilling);

app.listen(8082, () => console.log('Billing service running on port 8082'));

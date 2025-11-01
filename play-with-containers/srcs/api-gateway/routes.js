const express = require('express');
const router = express.Router();
const proxy = require('./proxy');

router.use('/movies', proxy.inventory);
router.use('/billing', proxy.billing);

module.exports = router;

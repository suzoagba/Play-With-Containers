const express = require('express');
const router = express.Router();
const controller = require('../controllers/movie.controller');

router.post('/', controller.create);
router.get('/', controller.findAll);

module.exports = router;

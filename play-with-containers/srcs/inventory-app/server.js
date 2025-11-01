require('dotenv').config();
const express = require('express');
const app = express();
const movieRoutes = require('./app/routes/movie.routes');
const db = require('./app/config/db.config');

app.use(express.json());
db.sync();
app.use('/movies', movieRoutes);

app.listen(8081, () => console.log('Inventory service running on port 8081'));

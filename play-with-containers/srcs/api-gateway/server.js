const express = require('express');
const app = express();
const routes = require('./routes');

app.use(express.json());
app.use('/api', routes);

const PORT = 8080;
app.listen(PORT, () => console.log(`API Gateway running on port ${PORT}`));

const { Sequelize } = require('sequelize');

module.exports = new Sequelize(
  process.env.BILLING_DB_NAME,
  process.env.BILLING_DB_USER,
  process.env.BILLING_DB_PASSWORD,
  {
    host: process.env.BILLING_DB_HOST,
    port: process.env.BILLING_DB_PORT,
    dialect: 'postgres'
  }
);

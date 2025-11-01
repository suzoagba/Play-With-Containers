const { DataTypes } = require('sequelize');
const sequelize = require('../config/db.config');

const Order = sequelize.define('Order', {
  user_id: DataTypes.STRING,
  number_of_items: DataTypes.INTEGER,
  total_amount: DataTypes.FLOAT
});

module.exports = Order;

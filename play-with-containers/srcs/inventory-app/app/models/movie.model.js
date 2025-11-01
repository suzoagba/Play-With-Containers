const { DataTypes } = require('sequelize');
const sequelize = require('../config/db.config');

const Movie = sequelize.define('Movie', {
  title: DataTypes.STRING,
  description: DataTypes.TEXT
});

module.exports = Movie;

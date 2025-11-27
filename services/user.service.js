// services/user.service.js
const { Sequelize, DataTypes } = require('sequelize');
require('dotenv').config();

// services/user.service.js
const { AdminUser } = require('../models');

exports.getAll = async () => {
  return await AdminUser.findAll();
};

// Cria a conexão com o banco
const sequelize = new Sequelize(
  process.env.DB_NAME,
  process.env.DB_USER,
  process.env.DB_PASS || process.env.DB_PASSWORD,
  {
    host: process.env.DB_HOST,
    dialect: 'mysql',
    logging: false
  }
);

// Define o modelo User com base na tabela real 'admin_users'
const User = sequelize.define('User', {
  id: {
    type: DataTypes.INTEGER,
    autoIncrement: true,
    primaryKey: true
  },
  username: {
    type: DataTypes.STRING(50),
    allowNull: false
  },
  password_hash: {
    type: DataTypes.STRING(255),
    allowNull: false
  },
  email: {
    type: DataTypes.STRING(150),
    allowNull: false
  },
  is_active: {
    type: DataTypes.BOOLEAN,
    defaultValue: true
  },
  created_at: {
    type: DataTypes.DATE,
    allowNull: false
  },
  updated_at: {
    type: DataTypes.DATE,
    allowNull: false
  }
}, {
  tableName: 'admin_users', // garante que usemos a tabela correta
  timestamps: false          // desativa timestamps automáticos do Sequelize
});

// Função para buscar todos os usuários
const getAll = async () => {
  return await User.findAll({
    attributes: ['id', 'username', 'email', 'is_active', 'created_at', 'updated_at']
  });
};

module.exports = { getAll, User };

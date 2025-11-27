// services/auth.service.js
const AdminUser = require('../models/admin_user.model.js'); // ajuste conforme seu path
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
require('dotenv').config();

async function login(username, password) {
  const user = await AdminUser.findOne({ where: { username } });
  if (!user) {
    throw new Error('Usuário não encontrado');
  }

  const validPassword = await bcrypt.compare(password, user.password_hash);
  if (!validPassword) {
    throw new Error('Senha incorreta');
  }

  const token = jwt.sign(
    { id: user.id, username: user.username },
    process.env.JWT_SECRET,
    { expiresIn: '2h' }
  );

  return { token, user: { id: user.id, username: user.username, email: user.email } };
}

module.exports = { login };

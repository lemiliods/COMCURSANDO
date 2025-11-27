const express = require('express');
const router = express.Router();
const UserController = require('../controllers/user.controller');

router.get('/', UserController.getAllUsers);
// aqui depois adicionaremos POST, PUT e DELETE

module.exports = router;

const authenticateToken = require('../middlewares/auth.middleware');

router.get('/users', authenticateToken, async (req, res) => {
  const users = await User.findAll();
  res.json(users);
});

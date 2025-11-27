const express = require('express');
const router = express.Router();
const { login } = require('../services/auth.service');

router.post('/login', async (req, res) => {
  const { username, password } = req.body;

  try {
    const result = await login(username, password);
    res.json(result);
  } catch (err) {
    res.status(401).json({ error: err.message });
  }
});

module.exports = router;

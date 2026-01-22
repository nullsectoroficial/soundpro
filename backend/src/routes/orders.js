const express = require('express');
const router = express.Router();
const {
  createOrder,
  getMyOrders,
  getAllOrders,
  updateOrderStatus,
} = require('../controllers/orderController');
const authenticateToken = require('../middleware/auth');

router.post('/', authenticateToken, createOrder);
router.get('/my-orders', authenticateToken, getMyOrders);
router.get('/', authenticateToken, getAllOrders); // Admin
router.put('/:id', authenticateToken, updateOrderStatus); // Admin

module.exports = router;

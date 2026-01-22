const mongoose = require('mongoose');

const productSchema = new mongoose.Schema({
  name: {
    type: String,
    required: [true, 'Por favor adicione o nome do produto'],
    trim: true,
  },
  description: {
    type: String,
    required: [true, 'Por favor adicione a descrição'],
  },
  price: {
    type: Number,
    required: [true, 'Por favor adicione o preço'],
    min: 0,
  },
  image: {
    type: String,
  },
  stock: {
    type: Number,
    required: true,
    default: 0,
  },
  category: {
    type: String,
    required: true,
  },
  createdAt: {
    type: Date,
    default: Date.now,
  },
});

module.exports = mongoose.model('Product', productSchema);

require('dotenv').config();
const mongoose = require('mongoose');
const bcrypt = require('bcryptjs');
const User = require('../models/User');

const connectDB = async () => {
  try {
    await mongoose.connect(process.env.MONGODB_URI, {
      useNewUrlParser: true,
      useUnifiedTopology: true,
      connectTimeoutMS: 5000,
      serverSelectionTimeoutMS: 5000,
    });
    console.log('✅ MongoDB conectado com sucesso!');

    // Criar usuário admin padrão
    await criarAdminPadrao();

  } catch (error) {
    console.warn('⚠️  MongoDB não disponível. Usando modo sem banco de dados.');
    console.warn('   (Dados não serão persistidos entre reinicializações)');
    console.log('✅ Servidor funcionará em modo demo');
  }
};

async function criarAdminPadrao() {
  try {
    const emailAdmin = 'admin@soundpro.com.br';
    const adminExistente = await User.findOne({ email: emailAdmin });

    if (!adminExistente) {
      const adminUser = new User({
        name: 'Administrador SoundPro',
        email: emailAdmin,
        password: 'Admin@123456',
        role: 'admin'
      });

      await adminUser.save();
      console.log('✅ Usuário admin criado:');
      console.log('   📧 Email: admin@soundpro.com.br');
      console.log('   🔐 Senha: Admin@123456');
      console.log('   🌐 Acesso: http://localhost:5000/frontend/admin.html');
    } else {
      console.log('✅ Usuário admin já existe');
    }
  } catch (error) {
    console.error('Erro ao criar admin:', error);
  }
}

module.exports = connectDB;

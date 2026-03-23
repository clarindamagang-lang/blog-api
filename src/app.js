const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const morgan = require('morgan');
const dotenv = require('dotenv');
const sequelize = require('./config/database');
const articleRoutes = require('./routes/article.routes');

dotenv.config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(helmet());
app.use(cors());
app.use(morgan('dev'));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Routes
app.use('/api', articleRoutes);

// Route de base
app.get('/', (req, res) => {
  res.json({
    message: 'Bienvenue sur l\'API Blog',
    version: '1.0.0',
    endpoints: {
      create: 'POST /api/articles',
      getAll: 'GET /api/articles',
      getOne: 'GET /api/articles/:id',
      update: 'PUT /api/articles/:id',
      delete: 'DELETE /api/articles/:id',
      search: 'GET /api/articles/search?query=texte'
    }
  });
});

// Gestion des erreurs 404
app.use((req, res) => {
  res.status(404).json({ success: false, message: 'Route non trouvée' });
});

// Connexion DB et démarrage
sequelize.sync({ alter: true })
  .then(() => {
    console.log('✅ Base de données connectée');
    app.listen(PORT, () => {
      console.log(`🚀 Serveur démarré sur http://localhost:${PORT}`);
    });
  })
  .catch(error => {
    console.error('❌ Erreur DB:', error);
  });

module.exports = app;

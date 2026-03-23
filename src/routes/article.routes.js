const express = require('express');
const router = express.Router();
const articleController = require('../controllers/article.controller');
const { validateArticle } = require('../middleware/validation');

router.post('/articles', validateArticle, articleController.createArticle);
router.get('/articles', articleController.getAllArticles);
router.get('/articles/search', articleController.searchArticles);
router.get('/articles/:id', articleController.getArticleById);
router.put('/articles/:id', validateArticle, articleController.updateArticle);
router.delete('/articles/:id', articleController.deleteArticle);

module.exports = router;

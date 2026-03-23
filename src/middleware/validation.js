exports.validateArticle = (req, res, next) => {
  const { title, content, author, category } = req.body;
  const errors = [];

  if (!title || title.trim() === '') errors.push('Le titre est obligatoire');
  if (!content || content.trim() === '') errors.push('Le contenu est obligatoire');
  if (!author || author.trim() === '') errors.push("L'auteur est obligatoire");
  if (!category || category.trim() === '') errors.push('La catégorie est obligatoire');

  if (errors.length > 0) {
    return res.status(400).json({ success: false, errors });
  }
  next();
};

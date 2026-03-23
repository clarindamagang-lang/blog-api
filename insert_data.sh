#!/bin/bash

echo "📝 Insertion des articles dans la base de données..."

# Article 1: Technologie
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Introduction à l'Intelligence Artificielle",
    "content": "L'intelligence artificielle (IA) est un domaine en pleine expansion qui transforme notre société. Dans cet article, nous explorons les bases de l'IA, ses applications et son impact sur le futur du travail.",
    "author": "Dr. Ahmed Benali",
    "category": "Technologie",
    "tags": "IA,Intelligence Artificielle,Machine Learning"
  }'

echo ""
echo "✅ Article 1 ajouté"

# Article 2: Programmation
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Les meilleures pratiques en JavaScript",
    "content": "JavaScript est l'un des langages les plus populaires. Découvrez les bonnes pratiques pour écrire du code propre, maintenable et performant : utilisation de const/let, fonctions fléchées, destructuring, etc.",
    "author": "Marie Laurent",
    "category": "Programmation",
    "tags": "JavaScript,Node.js,Best Practices"
  }'

echo ""
echo "✅ Article 2 ajouté"

# Article 3: Science
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Les mystères de l'univers",
    "content": "L'univers recèle encore de nombreux mystères. Des trous noirs à la matière noire, en passant par l'énergie sombre, les scientifiques continuent d'explorer les frontières de la connaissance cosmique.",
    "author": "Prof. Claire Dubois",
    "category": "Science",
    "tags": "Univers,Astronomie,Cosmologie"
  }'

echo ""
echo "✅ Article 3 ajouté"

# Article 4: Développement Web
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Construire une API REST avec Node.js",
    "content": "Guide complet pour créer une API RESTful avec Node.js, Express et SQLite. Apprenez à structurer votre projet, gérer les routes, et interagir avec une base de données.",
    "author": "Thomas Martin",
    "category": "Développement Web",
    "tags": "API,REST,Node.js,Express"
  }'

echo ""
echo "✅ Article 4 ajouté"

# Article 5: Cybersécurité
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Les bases de la cybersécurité",
    "content": "La cybersécurité est essentielle dans le monde connecté d'aujourd'hui. Cet article couvre les fondamentaux : authentification, chiffrement, pare-feu, et bonnes pratiques pour protéger ses données.",
    "author": "Sophie Ngoma",
    "category": "Sécurité",
    "tags": "Cybersécurité,Sécurité,Protection"
  }'

echo ""
echo "✅ Article 5 ajouté"

# Article 6: Cloud Computing
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Introduction au Cloud Computing",
    "content": "Le cloud computing révolutionne la façon dont les entreprises gèrent leur infrastructure IT. Découvrez les différents modèles : IaaS, PaaS, SaaS, et les principaux acteurs du marché.",
    "author": "Jean-Paul Kouam",
    "category": "Technologie",
    "tags": "Cloud,AWS,Azure,Google Cloud"
  }'

echo ""
echo "✅ Article 6 ajouté"

# Article 7: Data Science
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Data Science pour débutants",
    "content": "La data science est au cœur de la transformation digitale. Apprenez les concepts clés : analyse de données, visualisation, machine learning, et les outils comme Python et pandas.",
    "author": "Dr. Amina Diallo",
    "category": "Data Science",
    "tags": "Data Science,Python,Machine Learning"
  }'

echo ""
echo "✅ Article 7 ajouté"

# Article 8: Développement Mobile
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Développement d'applications mobiles",
    "content": "Le développement mobile offre de nombreuses opportunités. Comparez les approches natives (iOS, Android) vs cross-platform (React Native, Flutter) pour choisir la meilleure stratégie.",
    "author": "William Tchoumi",
    "category": "Programmation",
    "tags": "Mobile,React Native,Flutter,iOS,Android"
  }'

echo ""
echo "✅ Article 8 ajouté"

# Article 9: DevOps
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Introduction à DevOps",
    "content": "DevOps est une culture qui vise à rapprocher le développement et les opérations. Découvrez les principes, outils (Docker, Kubernetes, Jenkins) et bénéfices de cette approche.",
    "author": "Éric Kamga",
    "category": "DevOps",
    "tags": "DevOps,Docker,Kubernetes,CI/CD"
  }'

echo ""
echo "✅ Article 9 ajouté"

# Article 10: Intelligence Artificielle
curl -X POST http://localhost:3000/api/articles \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Les réseaux de neurones expliqués",
    "content": "Les réseaux de neurones sont au cœur du deep learning. Cet article explique leur fonctionnement, de la couche d'entrée aux couches cachées, et comment ils apprennent à partir des données.",
    "author": "Prof. Samuel Fotsing",
    "category": "Technologie",
    "tags": "Réseaux de neurones,Deep Learning,IA"
  }'

echo ""
echo "✅ Article 10 ajouté"

echo ""
echo "🎉 Tous les articles ont été ajoutés avec succès !"
echo ""
echo "📊 Pour voir tous les articles : curl http://localhost:3000/api/articles"
echo "🔍 Pour filtrer par catégorie : curl 'http://localhost:3000/api/articles?category=Technologie'"
echo "🔎 Pour rechercher : curl 'http://localhost:3000/api/articles/search?query=JavaScript'"

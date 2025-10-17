<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hôpital Numérique</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes pulse-slow {
            0%, 100% {
                opacity: 1;
            }
            50% {
                opacity: 0.8;
            }
        }

        .animate-fadeInUp {
            animation: fadeInUp 0.8s ease-out;
        }

        .animate-fadeInDown {
            animation: fadeInDown 0.6s ease-out;
        }

        .animate-delay-200 {
            animation-delay: 0.2s;
            animation-fill-mode: both;
        }

        .animate-delay-400 {
            animation-delay: 0.4s;
            animation-fill-mode: both;
        }

        .animate-delay-600 {
            animation-delay: 0.6s;
            animation-fill-mode: both;
        }

        .gradient-bg {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .card-hover {
            transition: all 0.3s ease;
        }

        .card-hover:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }

        .btn-hover {
            transition: all 0.3s ease;
        }

        .btn-hover:hover {
            transform: scale(1.05);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
    </style>
</head>
<body class="bg-gray-50">
<!-- Navigation -->
<nav class="gradient-bg shadow-lg animate-fadeInDown">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center h-16">
            <a href="${pageContext.request.contextPath}/" class="flex items-center space-x-2 text-white font-bold text-xl hover:text-gray-100 transition">
                <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z"></path>
                </svg>
                <span>Hôpital Numérique</span>
            </a>
            <div class="flex space-x-4">
                <a href="${pageContext.request.contextPath}/login" class="text-white hover:bg-white hover:bg-opacity-20 px-4 py-2 rounded-lg transition duration-300">
                    Connexion
                </a>
                <a href="${pageContext.request.contextPath}/register" class="bg-white text-purple-600 hover:bg-gray-100 px-4 py-2 rounded-lg font-medium transition duration-300">
                    Inscription
                </a>
            </div>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<div class="gradient-bg text-white py-20">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="text-center animate-fadeInUp">
            <h1 class="text-5xl md:text-6xl font-bold mb-6">
                Bienvenue à l'Hôpital Numérique
            </h1>
            <p class="text-xl md:text-2xl mb-4 text-purple-100 animate-fadeInUp animate-delay-200">
                Gestion centralisée des consultations médicales
            </p>
            <div class="w-24 h-1 bg-white mx-auto mb-8 animate-fadeInUp animate-delay-400"></div>
            <p class="text-lg mb-10 text-purple-100 animate-fadeInUp animate-delay-400">
                Patients, docteurs et administration - tout en un seul endroit
            </p>
            <a href="${pageContext.request.contextPath}/login" class="inline-block bg-white text-purple-600 px-8 py-4 rounded-lg text-lg font-semibold btn-hover animate-fadeInUp animate-delay-600">
                Commencer maintenant
            </a>
        </div>
    </div>
</div>

<!-- Features Section -->
<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
    <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
        <!-- Card 1 -->
        <div class="bg-white rounded-xl shadow-lg p-8 card-hover animate-fadeInUp">
            <div class="bg-blue-100 w-16 h-16 rounded-full flex items-center justify-center mb-6">
                <svg class="w-8 h-8 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                </svg>
            </div>
            <h3 class="text-2xl font-bold mb-4 text-gray-800">Espace Patient</h3>
            <p class="text-gray-600 leading-relaxed">
                Consultez vos rendez-vous, accédez à votre dossier médical et communiquez avec vos médecins en toute simplicité.
            </p>
        </div>

        <!-- Card 2 -->
        <div class="bg-white rounded-xl shadow-lg p-8 card-hover animate-fadeInUp animate-delay-200">
            <div class="bg-green-100 w-16 h-16 rounded-full flex items-center justify-center mb-6">
                <svg class="w-8 h-8 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                </svg>
            </div>
            <h3 class="text-2xl font-bold mb-4 text-gray-800">Espace Médecin</h3>
            <p class="text-gray-600 leading-relaxed">
                Gérez vos consultations, accédez aux dossiers patients et optimisez votre planning médical efficacement.
            </p>
        </div>

        <!-- Card 3 -->
        <div class="bg-white rounded-xl shadow-lg p-8 card-hover animate-fadeInUp animate-delay-400">
            <div class="bg-purple-100 w-16 h-16 rounded-full flex items-center justify-center mb-6">
                <svg class="w-8 h-8 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"></path>
                </svg>
            </div>
            <h3 class="text-2xl font-bold mb-4 text-gray-800">Administration</h3>
            <p class="text-gray-600 leading-relaxed">
                Pilotez l'hôpital avec des outils de gestion avancés, statistiques et suivi en temps réel.
            </p>
        </div>
    </div>
</div>

<!-- Stats Section -->
<div class="bg-gradient-to-r from-purple-600 to-indigo-600 py-16">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-8 text-center text-white">
            <div class="animate-fadeInUp">
                <div class="text-5xl font-bold mb-2">24/7</div>
                <div class="text-xl text-purple-100">Disponibilité</div>
            </div>
            <div class="animate-fadeInUp animate-delay-200">
                <div class="text-5xl font-bold mb-2">100%</div>
                <div class="text-xl text-purple-100">Sécurisé</div>
            </div>
            <div class="animate-fadeInUp animate-delay-400">
                <div class="text-5xl font-bold mb-2">∞</div>
                <div class="text-xl text-purple-100">Simplicité</div>
            </div>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="bg-gray-800 text-white py-8">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
        <p class="text-gray-400">© 2024 Hôpital Numérique. Tous droits réservés.</p>
    </div>
</footer>
</body>
</html>
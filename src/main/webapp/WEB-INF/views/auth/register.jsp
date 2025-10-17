<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - Hôpital Numérique</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes slideInLeft {
            from {
                opacity: 0;
                transform: translateX(-50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .animate-slideInRight {
            animation: slideInRight 0.6s ease-out;
        }

        .animate-slideInLeft {
            animation: slideInLeft 0.6s ease-out;
        }

        .gradient-bg {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .input-focus {
            transition: all 0.3s ease;
        }

        .input-focus:focus {
            transform: translateY(-2px);
            box-shadow: 0 8px 16px rgba(102, 126, 234, 0.2);
        }

        .btn-gradient {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            transition: all 0.3s ease;
        }

        .btn-gradient:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }
    </style>
</head>
<body class="bg-gray-50 min-h-screen flex items-center justify-center py-12 px-4">
<div class="max-w-6xl w-full">
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-8 bg-white rounded-2xl shadow-2xl overflow-hidden">
        <!-- Left Side - Welcome Section -->
        <div class="gradient-bg p-12 text-white flex flex-col justify-center animate-slideInLeft hidden lg:flex">
            <div class="mb-8">
                <svg class="w-16 h-16 mb-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18 9v3m0 0v3m0-3h3m-3 0h-3m-2-5a4 4 0 11-8 0 4 4 0 018 0zM3 20a6 6 0 0112 0v1H3v-1z"></path>
                </svg>
                <h2 class="text-4xl font-bold mb-4">Rejoignez-nous</h2>
                <p class="text-purple-100 text-lg leading-relaxed">
                    Créez votre compte patient et accédez à tous nos services médicaux en ligne. Gérez vos rendez-vous facilement.
                </p>
            </div>

            <div class="space-y-4">
                <div class="flex items-center space-x-3">
                    <div class="bg-white bg-opacity-20 rounded-full p-2">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                        </svg>
                    </div>
                    <span>Accès rapide à vos consultations</span>
                </div>
                <div class="flex items-center space-x-3">
                    <div class="bg-white bg-opacity-20 rounded-full p-2">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                        </svg>
                    </div>
                    <span>Dossier médical sécurisé</span>
                </div>
                <div class="flex items-center space-x-3">
                    <div class="bg-white bg-opacity-20 rounded-full p-2">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                        </svg>
                    </div>
                    <span>Suivi personnalisé</span>
                </div>
            </div>
        </div>

        <!-- Right Side - Registration Form -->
        <div class="p-8 lg:p-12 animate-slideInRight">
            <div class="mb-8">
                <h3 class="text-3xl font-bold text-gray-800 mb-2">Inscription Patient</h3>
                <p class="text-gray-600">Complétez vos informations pour créer votre compte</p>
            </div>

            <c:if test="${not empty error}">
                <div class="bg-red-50 border-l-4 border-red-500 p-4 mb-6 rounded-r-lg">
                    <div class="flex items-center">
                        <svg class="w-5 h-5 text-red-500 mr-3" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"></path>
                        </svg>
                        <p class="text-red-700">${error}</p>
                    </div>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/register" method="post" class="space-y-5">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                    <div>
                        <label for="nom" class="block text-sm font-medium text-gray-700 mb-2">Nom</label>
                        <input type="text"
                               class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent input-focus outline-none"
                               id="nom"
                               name="nom"
                               value="${patient.nom}"
                               required>
                    </div>
                    <div>
                        <label for="prenom" class="block text-sm font-medium text-gray-700 mb-2">Prénom</label>
                        <input type="text"
                               class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent input-focus outline-none"
                               id="prenom"
                               name="prenom"
                               value="${patient.prenom}"
                               required>
                    </div>
                </div>

                <div>
                    <label for="email" class="block text-sm font-medium text-gray-700 mb-2">Email</label>
                    <input type="email"
                           class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent input-focus outline-none"
                           id="email"
                           name="email"
                           value="${patient.email}"
                           required>
                </div>

                <div>
                    <label for="motDePasse" class="block text-sm font-medium text-gray-700 mb-2">Mot de passe</label>
                    <input type="password"
                           class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent input-focus outline-none"
                           id="motDePasse"
                           name="motDePasse"
                           minlength="6"
                           required>
                    <p class="text-sm text-gray-500 mt-1">Minimum 6 caractères</p>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                    <div>
                        <label for="poids" class="block text-sm font-medium text-gray-700 mb-2">Poids (kg)</label>
                        <input type="number"
                               step="0.1"
                               class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent input-focus outline-none"
                               id="poids"
                               name="poids"
                               value="${patient.poids}"
                               required>
                    </div>
                    <div>
                        <label for="taille" class="block text-sm font-medium text-gray-700 mb-2">Taille (cm)</label>
                        <input type="number"
                               step="0.1"
                               class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent input-focus outline-none"
                               id="taille"
                               name="taille"
                               value="${patient.taille}"
                               required>
                    </div>
                </div>

                <button type="submit" class="w-full btn-gradient text-white font-semibold py-3 rounded-lg mt-6">
                    S'inscrire
                </button>
            </form>

            <div class="text-center mt-6">
                <p class="text-gray-600">
                    Déjà inscrit ?
                    <a href="${pageContext.request.contextPath}/login" class="text-purple-600 hover:text-purple-700 font-medium hover:underline transition">
                        Se connecter
                    </a>
                </p>
            </div>

            <div class="mt-8 pt-6 border-t border-gray-200">
                <a href="${pageContext.request.contextPath}/" class="flex items-center justify-center text-gray-600 hover:text-purple-600 transition">
                    <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
                    </svg>
                    Retour à l'accueil
                </a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
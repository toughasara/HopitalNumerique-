<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Consultations - Patient</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .animate-fadeIn {
            animation: fadeIn 0.5s ease-out;
        }

        .animate-slideIn {
            animation: slideIn 0.5s ease-out;
        }

        .animate-slideUp {
            animation: slideUp 0.6s ease-out;
        }

        .gradient-purple {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .consultation-card {
            transition: all 0.3s ease;
        }

        .consultation-card:hover {
            transform: translateX(5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        .consultation-card.reservee {
            border-left: 4px solid #3b82f6;
            background: linear-gradient(to right, #dbeafe 0%, white 10%);
        }

        .consultation-card.terminee {
            border-left: 4px solid #10b981;
            background: linear-gradient(to right, #d1fae5 0%, white 10%);
        }

        .consultation-card.annulee {
            border-left: 4px solid #ef4444;
            background: linear-gradient(to right, #fee2e2 0%, white 10%);
        }

        .stat-card {
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }
    </style>
</head>
<body class="bg-gray-50">
<!-- Navigation -->
<nav class="gradient-purple shadow-lg">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center h-16">
            <a href="${pageContext.request.contextPath}/patient/dashboard" class="flex items-center space-x-3 text-white font-bold text-xl hover:text-purple-50 transition">
                <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z"></path>
                </svg>
                <span>Hôpital Numérique</span>
            </a>
            <div class="flex items-center space-x-4">
                <div class="text-white text-right">
                    <p class="font-semibold">Bienvenue, ${sessionScope.user.prenom} ${sessionScope.user.nom}</p>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="bg-white bg-opacity-20 hover:bg-opacity-30 text-white px-4 py-2 rounded-lg transition">
                    Déconnexion
                </a>
            </div>
        </div>
    </div>
</nav>

<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    <div class="grid grid-cols-1 lg:grid-cols-4 gap-6">
        <!-- Menu Latéral -->
        <div class="lg:col-span-1">
            <div class="bg-white rounded-xl shadow-md p-4 animate-slideIn">
                <nav class="space-y-2">
                    <a href="${pageContext.request.contextPath}/patient/dashboard" class="flex items-center space-x-3 text-gray-700 hover:bg-gray-50 px-4 py-3 rounded-lg transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"></path>
                        </svg>
                        <span>Tableau de bord</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/patient/profile" class="flex items-center space-x-3 text-gray-700 hover:bg-gray-50 px-4 py-3 rounded-lg transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                        </svg>
                        <span>Mon profil</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/patient/docteurs" class="flex items-center space-x-3 text-gray-700 hover:bg-gray-50 px-4 py-3 rounded-lg transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
                        </svg>
                        <span>Docteurs disponibles</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/patient/consultations" class="flex items-center space-x-3 bg-purple-50 text-purple-600 px-4 py-3 rounded-lg font-medium transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4"></path>
                        </svg>
                        <span>Mes consultations</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/patient/historique" class="flex items-center space-x-3 text-gray-700 hover:bg-gray-50 px-4 py-3 rounded-lg transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                        </svg>
                        <span>Historique médical</span>
                    </a>
                </nav>
            </div>
        </div>

        <!-- Contenu Principal -->
        <div class="lg:col-span-3 space-y-6">
            <!-- En-tête -->
            <div class="flex justify-between items-center animate-fadeIn">
                <div>
                    <h1 class="text-3xl font-bold text-gray-800 mb-1 flex items-center">
                        <svg class="w-8 h-8 mr-3 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4"></path>
                        </svg>
                        Mes Consultations
                    </h1>
                    <p class="text-gray-600">Gérez vos rendez-vous médicaux</p>
                </div>
                <a href="${pageContext.request.contextPath}/patient/docteurs" class="bg-gradient-to-r from-purple-500 to-purple-600 hover:from-purple-600 hover:to-purple-700 text-white px-6 py-3 rounded-lg font-semibold transition transform hover:scale-105 flex items-center">
                    <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path>
                    </svg>
                    Nouveau RDV
                </a>
            </div>

            <!-- Messages -->
            <c:if test="${not empty successMessage}">
                <div class="bg-green-50 border-l-4 border-green-500 p-4 rounded-r-lg animate-fadeIn">
                    <div class="flex items-center">
                        <svg class="w-5 h-5 text-green-500 mr-3" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"></path>
                        </svg>
                        <p class="text-green-700 font-medium">${successMessage}</p>
                    </div>
                </div>
            </c:if>

            <c:if test="${not empty error}">
                <div class="bg-red-50 border-l-4 border-red-500 p-4 rounded-r-lg animate-fadeIn">
                    <div class="flex items-center">
                        <svg class="w-5 h-5 text-red-500 mr-3" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"></path>
                        </svg>
                        <p class="text-red-700 font-medium">${error}</p>
                    </div>
                </div>
            </c:if>

            <!-- Statistiques -->
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                <c:set var="countReservee" value="0" />
                <c:set var="countTerminee" value="0" />
                <c:set var="countAnnulee" value="0" />
                <c:forEach var="consultation" items="${consultations}">
                    <c:choose>
                        <c:when test="${consultation.statut == 'RESERVEE'}">
                            <c:set var="countReservee" value="${countReservee + 1}" />
                        </c:when>
                        <c:when test="${consultation.statut == 'TERMINEE'}">
                            <c:set var="countTerminee" value="${countTerminee + 1}" />
                        </c:when>
                        <c:when test="${consultation.statut == 'ANNULEE'}">
                            <c:set var="countAnnulee" value="${countAnnulee + 1}" />
                        </c:when>
                    </c:choose>
                </c:forEach>

                <div class="bg-gradient-to-br from-blue-500 to-blue-600 rounded-xl shadow-lg p-6 text-white stat-card">
                    <div class="flex items-center justify-between mb-2">
                        <svg class="w-10 h-10 opacity-80" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                        </svg>
                    </div>
                    <p class="text-4xl font-bold mb-1">${countReservee}</p>
                    <p class="text-blue-100">Réservées</p>
                </div>

                <div class="bg-gradient-to-br from-green-500 to-green-600 rounded-xl shadow-lg p-6 text-white stat-card">
                    <div class="flex items-center justify-between mb-2">
                        <svg class="w-10 h-10 opacity-80" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                        </svg>
                    </div>
                    <p class="text-4xl font-bold mb-1">${countTerminee}</p>
                    <p class="text-green-100">Terminées</p>
                </div>

                <div class="bg-gradient-to-br from-red-500 to-red-600 rounded-xl shadow-lg p-6 text-white stat-card">
                    <div class="flex items-center justify-between mb-2">
                        <svg class="w-10 h-10 opacity-80" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                        </svg>
                    </div>
                    <p class="text-4xl font-bold mb-1">${countAnnulee}</p>
                    <p class="text-red-100">Annulées</p>
                </div>
            </div>

            <!-- Liste des consultations -->
            <div class="bg-white rounded-xl shadow-md overflow-hidden">
                <div class="bg-gradient-to-r from-purple-500 to-purple-600 px-6 py-4">
                    <h3 class="text-xl font-semibold text-white flex items-center justify-between">
                            <span class="flex items-center">
                                <svg class="w-6 h-6 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
                                </svg>
                                Liste des consultations
                            </span>
                        <span class="bg-white bg-opacity-20 px-3 py-1 rounded-full text-sm">${consultations.size()} consultation(s)</span>
                    </h3>
                </div>

                <div class="p-6">
                    <c:choose>
                        <c:when test="${not empty consultations}">
                            <div class="space-y-4">
                                <c:forEach var="consultation" items="${consultations}">
                                    <div class="consultation-card bg-white rounded-xl shadow-md p-6
                                             <c:choose>
                                                 <c:when test="${consultation.statut == 'RESERVEE'}">reservee</c:when>
                                                 <c:when test="${consultation.statut == 'TERMINEE'}">terminee</c:when>
                                                 <c:when test="${consultation.statut == 'ANNULEE'}">annulee</c:when>
                                             </c:choose>">
                                        <div class="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
                                            <!-- Date et Heure -->
                                            <div class="md:col-span-3">
                                                <p class="text-lg font-bold text-gray-800 flex items-center">
                                                    <svg class="w-5 h-5 mr-2 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                                                    </svg>
                                                    <fmt:parseDate value="${consultation.date}" pattern="yyyy-MM-dd" var="parsedDate" />
                                                    <fmt:formatDate value="${parsedDate}" pattern="dd/MM/yyyy"/>
                                                </p>
                                                <p class="text-sm text-gray-600 flex items-center mt-1 ml-7">
                                                    <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                                    </svg>
                                                        ${consultation.heure}
                                                </p>
                                            </div>

                                            <!-- Docteur -->
                                            <div class="md:col-span-3">
                                                <p class="text-sm text-gray-500 mb-1">Docteur</p>
                                                <p class="font-semibold text-gray-800">Dr. ${consultation.docteur.prenom} ${consultation.docteur.nom}</p>
                                                <p class="text-sm text-gray-600">${consultation.docteur.specialite}</p>
                                            </div>

                                            <!-- Motif -->
                                            <div class="md:col-span-3">
                                                <p class="text-sm text-gray-500 mb-1">Motif</p>
                                                <p class="text-gray-700">${consultation.motif}</p>
                                                <c:if test="${not empty consultation.compte_rendu}">
                                                    <p class="text-sm text-green-600 flex items-center mt-1">
                                                        <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                                                        </svg>
                                                        CR disponible
                                                    </p>
                                                </c:if>
                                                <c:if test="${not empty consultation.salle}">
                                                    <p class="text-sm text-gray-500 flex items-center mt-1">
                                                        <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                                                        </svg>
                                                            ${consultation.salle.nomSalle}
                                                    </p>
                                                </c:if>
                                            </div>

                                            <!-- Statut et Actions -->
                                            <div class="md:col-span-3 text-right">
                                                    <span class="inline-block px-4 py-2 rounded-full text-sm font-semibold mb-3
                                                        <c:choose>
                                                            <c:when test="${consultation.statut == 'RESERVEE'}">bg-blue-100 text-blue-700</c:when>
                                                            <c:when test="${consultation.statut == 'TERMINEE'}">bg-green-100 text-green-700</c:when>
                                                            <c:when test="${consultation.statut == 'ANNULEE'}">bg-red-100 text-red-700</c:when>
                                                        </c:choose>">
                                                            ${consultation.statut}
                                                    </span>

                                                <c:if test="${consultation.statut == 'RESERVEE'}">
                                                    <button onclick="annulerConsultation(${consultation.id})"
                                                            class="block w-full bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-lg text-sm font-medium transition">
                                                        <svg class="w-4 h-4 inline mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                                                        </svg>
                                                        Annuler
                                                    </button>
                                                </c:if>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>

                        <c:otherwise>
                            <div class="text-center py-12">
                                <svg class="w-24 h-24 mx-auto text-gray-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                                </svg>
                                <h3 class="text-xl font-semibold text-gray-700 mb-2">Aucune consultation</h3>
                                <p class="text-gray-500 mb-6">Vous n'avez pas encore de rendez-vous programmé.</p>
                                <a href="${pageContext.request.contextPath}/patient/docteurs"
                                   class="inline-block bg-gradient-to-r from-purple-500 to-purple-600 hover:from-purple-600 hover:to-purple-700 text-white px-6 py-3 rounded-lg font-semibold transition">
                                    Prendre un rendez-vous
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Actions rapides -->
            <div class="bg-white rounded-xl shadow-md p-6">
                <h3 class="text-lg font-semibold text-gray-800 mb-4 flex items-center">
                    <svg class="w-5 h-5 mr-2 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path>
                    </svg>
                    Actions rapides
                </h3>
                <div class="flex space-x-4">
                    <a href="${pageContext.request.contextPath}/patient/dashboard"
                       class="flex-1 bg-gray-100 hover:bg-gray-200 text-gray-700 px-6 py-3 rounded-lg font-medium text-center transition">
                        Retour au tableau de bord
                    </a>
                    <a href="${pageContext.request.contextPath}/patient/docteurs"
                       class="flex-1 bg-gradient-to-r from-purple-500 to-purple-600 hover:from-purple-600 hover:to-purple-700 text-white px-6 py-3 rounded-lg font-medium text-center transition">
                        Nouveau rendez-vous
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function annulerConsultation(consultationId) {
        if (confirm('Êtes-vous sûr de vouloir annuler cette consultation ?\n\nCette action est irréversible.')) {
            const btn = event.target;
            const originalText = btn.innerHTML;
            btn.innerHTML = '<svg class="w-4 h-4 inline animate-spin mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path></svg> Annulation...';
            btn.disabled = true;

            fetch('${pageContext.request.contextPath}/patient/consultations', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'consultationId=' + consultationId
            })
                .then(response => {
                    if (response.redirected) {
                        window.location.href = response.url;
                    } else {
                        location.reload();
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('Erreur lors de l\'annulation : ' + error.message);
                    btn.innerHTML = originalText;
                    btn.disabled = false;
                });
        }
    }

    document.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const success = urlParams.get('success');
        const error = urlParams.get('error');

        if (success || error) {
            const newUrl = window.location.pathname;
            window.history.replaceState({}, '', newUrl);
        }

        setTimeout(() => {
            const alerts = document.querySelectorAll('.animate-fadeIn[class*="bg-green-50"], .animate-fadeIn[class*="bg-red-50"]');
            alerts.forEach(alert => {
                alert.style.opacity = '0';
                alert.style.transition = 'opacity 0.5s';
                setTimeout(() => alert.remove(), 500);
            });
        }, 5000);
    });
</script>
</body>
</html>
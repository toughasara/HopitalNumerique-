<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Planning - Docteur</title>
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

        .animate-fadeIn {
            animation: fadeIn 0.5s ease-out;
        }

        .animate-slideIn {
            animation: slideIn 0.5s ease-out;
        }

        .gradient-green {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        }

        .consultation-card {
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
        }

        .consultation-card:hover {
            transform: translateX(5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }

        .consultation-card.reservee {
            border-left-color: #f59e0b;
            background: linear-gradient(to right, #fef3c7 0%, white 10%);
        }

        .consultation-card.validee {
            border-left-color: #3b82f6;
            background: linear-gradient(to right, #dbeafe 0%, white 10%);
        }

        .consultation-card.terminee {
            border-left-color: #10b981;
            background: linear-gradient(to right, #d1fae5 0%, white 10%);
        }

        .filter-btn {
            transition: all 0.3s ease;
        }

        .filter-btn.active {
            transform: scale(1.05);
        }
    </style>
</head>
<body class="bg-gray-50">
<!-- Navigation -->
<nav class="gradient-green shadow-lg">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center h-16">
            <a href="${pageContext.request.contextPath}/docteur/dashboard" class="flex items-center space-x-3 text-white font-bold text-xl hover:text-green-50 transition">
                <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z"></path>
                </svg>
                <span>Hôpital Numérique</span>
            </a>
            <div class="flex items-center space-x-4">
                <div class="text-white">
                    <span class="font-semibold">Dr. ${sessionScope.user.prenom} ${sessionScope.user.nom}</span>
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
                    <a href="${pageContext.request.contextPath}/docteur/dashboard" class="flex items-center space-x-3 text-gray-700 hover:bg-gray-50 px-4 py-3 rounded-lg transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"></path>
                        </svg>
                        <span>Tableau de bord</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/docteur/planning" class="flex items-center space-x-3 bg-green-50 text-green-600 px-4 py-3 rounded-lg font-medium transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                        </svg>
                        <span>Mon planning</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/docteur/patients" class="flex items-center space-x-3 text-gray-700 hover:bg-gray-50 px-4 py-3 rounded-lg transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
                        </svg>
                        <span>Mes patients</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/docteur/historique" class="flex items-center space-x-3 text-gray-700 hover:bg-gray-50 px-4 py-3 rounded-lg transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                        </svg>
                        <span>Historique</span>
                    </a>
                </nav>
            </div>

            <!-- Statistiques rapides -->
            <div class="bg-white rounded-xl shadow-md p-4 mt-4">
                <h3 class="font-semibold text-gray-800 mb-4 flex items-center">
                    <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"></path>
                    </svg>
                    Aperçu
                </h3>

                <c:set var="countReservee" value="0" />
                <c:set var="countValidee" value="0" />
                <c:set var="countTerminee" value="0" />

                <c:forEach var="consultation" items="${consultations}">
                    <c:choose>
                        <c:when test="${consultation.statut == 'RESERVEE'}">
                            <c:set var="countReservee" value="${countReservee + 1}" />
                        </c:when>
                        <c:when test="${consultation.statut == 'VALIDEE'}">
                            <c:set var="countValidee" value="${countValidee + 1}" />
                        </c:when>
                        <c:when test="${consultation.statut == 'TERMINEE'}">
                            <c:set var="countTerminee" value="${countTerminee + 1}" />
                        </c:when>
                    </c:choose>
                </c:forEach>

                <div class="space-y-3">
                    <div class="flex items-center justify-between p-3 bg-yellow-50 rounded-lg">
                        <div class="flex items-center text-yellow-700">
                            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                            <span class="text-sm font-medium">En attente</span>
                        </div>
                        <span class="bg-yellow-500 text-white px-3 py-1 rounded-full text-sm font-bold">${countReservee}</span>
                    </div>
                    <div class="flex items-center justify-between p-3 bg-blue-50 rounded-lg">
                        <div class="flex items-center text-blue-700">
                            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                            <span class="text-sm font-medium">Validées</span>
                        </div>
                        <span class="bg-blue-500 text-white px-3 py-1 rounded-full text-sm font-bold">${countValidee}</span>
                    </div>
                    <div class="flex items-center justify-between p-3 bg-green-50 rounded-lg">
                        <div class="flex items-center text-green-700">
                            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                            </svg>
                            <span class="text-sm font-medium">Terminées</span>
                        </div>
                        <span class="bg-green-500 text-white px-3 py-1 rounded-full text-sm font-bold">${countTerminee}</span>
                    </div>
                    <div class="pt-3 border-t border-gray-200">
                        <p class="text-sm text-gray-600 text-center">
                            <span class="font-semibold text-gray-800">${consultations.size()}</span> consultations au total
                        </p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Contenu Principal -->
        <div class="lg:col-span-3 space-y-6">
            <!-- En-tête -->
            <div class="flex justify-between items-center">
                <div>
                    <h1 class="text-3xl font-bold text-gray-800 mb-1 flex items-center">
                        <svg class="w-8 h-8 mr-3 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                        </svg>
                        Mon Planning
                    </h1>
                    <p class="text-gray-600">Gérez vos consultations et rendez-vous</p>
                </div>
                <span class="bg-green-100 text-green-700 px-4 py-2 rounded-full font-semibold">
                        ${consultations.size()} consultations
                    </span>
            </div>

            <!-- Messages -->
            <c:if test="${not empty param.success}">
                <div class="bg-green-50 border-l-4 border-green-500 p-4 rounded-r-lg animate-fadeIn">
                    <div class="flex items-center">
                        <svg class="w-5 h-5 text-green-500 mr-3" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"></path>
                        </svg>
                        <p class="text-green-700 font-medium">${param.success}</p>
                    </div>
                </div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="bg-red-50 border-l-4 border-red-500 p-4 rounded-r-lg animate-fadeIn">
                    <div class="flex items-center">
                        <svg class="w-5 h-5 text-red-500 mr-3" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"></path>
                        </svg>
                        <p class="text-red-700 font-medium">${param.error}</p>
                    </div>
                </div>
            </c:if>

            <!-- Filtres -->
            <div class="bg-white rounded-xl shadow-md p-4">
                <div class="grid grid-cols-2 md:grid-cols-4 gap-3">
                    <button onclick="filtrerParStatut('all')" class="filter-btn active flex items-center justify-center space-x-2 bg-gray-100 hover:bg-gray-200 text-gray-700 px-4 py-3 rounded-lg font-medium transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
                        </svg>
                        <span>Toutes</span>
                    </button>
                    <button onclick="filtrerParStatut('RESERVEE')" class="filter-btn flex items-center justify-center space-x-2 bg-yellow-50 hover:bg-yellow-100 text-yellow-700 px-4 py-3 rounded-lg font-medium transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                        </svg>
                        <span>En attente</span>
                    </button>
                    <button onclick="filtrerParStatut('VALIDEE')" class="filter-btn flex items-center justify-center space-x-2 bg-blue-50 hover:bg-blue-100 text-blue-700 px-4 py-3 rounded-lg font-medium transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                        </svg>
                        <span>Validées</span>
                    </button>
                    <button onclick="filtrerParStatut('TERMINEE')" class="filter-btn flex items-center justify-center space-x-2 bg-green-50 hover:bg-green-100 text-green-700 px-4 py-3 rounded-lg font-medium transition">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                        </svg>
                        <span>Terminées</span>
                    </button>
                </div>
            </div>

            <!-- Liste des consultations -->
            <c:choose>
                <c:when test="${not empty consultations}">
                    <div class="space-y-4" id="consultationsList">
                        <c:forEach var="consultation" items="${consultations}">
                            <div class="consultation-item" data-statut="${consultation.statut}">
                                <div class="bg-white rounded-xl shadow-md consultation-card ${consultation.statut == 'RESERVEE' ? 'reservee' : consultation.statut == 'VALIDEE' ? 'validee' : 'terminee'}">
                                    <div class="p-6">
                                        <div class="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
                                            <!-- Date et Heure -->
                                            <div class="md:col-span-2">
                                                <div class="text-center md:text-left">
                                                    <p class="text-lg font-bold text-gray-800">
                                                        <fmt:parseDate value="${consultation.date}" pattern="yyyy-MM-dd" var="parsedDate" />
                                                        <fmt:formatDate value="${parsedDate}" pattern="dd/MM/yyyy"/>
                                                    </p>
                                                    <p class="text-sm text-gray-600 flex items-center justify-center md:justify-start mt-1">
                                                        <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                                        </svg>
                                                            ${consultation.heure}
                                                    </p>
                                                    <c:if test="${not empty consultation.salle}">
                                                        <p class="text-xs text-gray-500 flex items-center justify-center md:justify-start mt-1">
                                                            <svg class="w-3 h-3 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                                                            </svg>
                                                                ${consultation.salle.nomSalle}
                                                        </p>
                                                    </c:if>
                                                </div>
                                            </div>

                                            <!-- Patient -->
                                            <div class="md:col-span-3">
                                                <p class="text-sm text-gray-500 mb-1">Patient</p>
                                                <p class="font-semibold text-gray-800">${consultation.patient.prenom} ${consultation.patient.nom}</p>
                                                <p class="text-sm text-gray-600 flex items-center mt-1">
                                                    <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path>
                                                    </svg>
                                                        ${consultation.patient.email}
                                                </p>
                                            </div>

                                            <!-- Motif -->
                                            <div class="md:col-span-3">
                                                <p class="text-sm text-gray-500 mb-1">Motif de consultation</p>
                                                <p class="text-gray-700">${consultation.motif}</p>
                                                <c:if test="${not empty consultation.compte_rendu}">
                                                    <p class="text-sm text-green-600 flex items-center mt-2">
                                                        <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                                                        </svg>
                                                        Compte-rendu saisi
                                                    </p>
                                                </c:if>
                                            </div>

                                            <!-- Statut -->
                                            <div class="md:col-span-2 text-center">
                                                    <span class="inline-block px-4 py-2 rounded-full text-sm font-semibold
                                                        <c:choose>
                                                            <c:when test="${consultation.statut == 'RESERVEE'}">bg-yellow-100 text-yellow-700</c:when>
                                                            <c:when test="${consultation.statut == 'VALIDEE'}">bg-blue-100 text-blue-700</c:when>
                                                            <c:when test="${consultation.statut == 'TERMINEE'}">bg-green-100 text-green-700</c:when>
                                                        </c:choose>">
                                                            ${consultation.statut}
                                                    </span>
                                            </div>

                                            <!-- Actions -->
                                            <div class="md:col-span-2">
                                                <c:choose>
                                                    <c:when test="${consultation.statut == 'RESERVEE'}">
                                                        <div class="flex flex-col space-y-2">
                                                            <button onclick="accepterConsultation(${consultation.id})" class="bg-green-500 hover:bg-green-600 text-white px-4 py-2 rounded-lg text-sm font-medium transition flex items-center justify-center">
                                                                <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                                                                </svg>
                                                                Accepter
                                                            </button>
                                                            <button onclick="refuserConsultation(${consultation.id})" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-lg text-sm font-medium transition flex items-center justify-center">
                                                                <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                                                                </svg>
                                                                Refuser
                                                            </button>
                                                        </div>
                                                    </c:when>

                                                    <c:when test="${consultation.statut == 'VALIDEE'}">
                                                        <button onclick="ouvrirModalTerminer(${consultation.id})" class="w-full bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded-lg text-sm font-medium transition flex items-center justify-center">
                                                            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                                            </svg>
                                                            Terminer
                                                        </button>
                                                    </c:when>

                                                    <c:when test="${consultation.statut == 'TERMINEE'}">
                                                        <div class="text-center">
                                                            <p class="text-sm text-green-600 flex items-center justify-center mb-2">
                                                                <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                                                                </svg>
                                                                Terminée
                                                            </p>
                                                            <c:if test="${not empty consultation.compte_rendu}">
                                                                <button onclick="voirCompteRendu(${consultation.id})" class="bg-gray-100 hover:bg-gray-200 text-gray-700 px-4 py-2 rounded-lg text-sm font-medium transition flex items-center justify-center">
                                                                    <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                                                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                                                                    </svg>
                                                                    Voir CR
                                                                </button>
                                                            </c:if>
                                                        </div>
                                                    </c:when>
                                                </c:choose>
                                            </div>
                                        </div>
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
                        <p class="text-gray-500">Aucune consultation n'est planifiée pour le moment.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- Modal pour terminer une consultation -->
<div id="modalTerminer" class="hidden fixed inset-0 bg-gray-900 bg-opacity-50 flex items-center justify-center z-50">
    <div class="bg-white rounded-2xl shadow-2xl max-w-md w-full mx-4 animate-fadeIn">
        <div class="bg-gradient-to-r from-blue-500 to-blue-600 px-6 py-4 rounded-t-2xl">
            <div class="flex justify-between items-center">
                <h3 class="text-xl font-semibold text-white">Terminer la consultation</h3>
                <button onclick="fermerModalTerminer()" class="text-white hover:text-gray-200 transition">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
        </div>
        <form id="formTerminer" method="post" action="${pageContext.request.contextPath}/docteur/planning">
            <input type="hidden" name="action" value="terminer">
            <input type="hidden" name="consultationId" id="consultationId">

            <div class="p-6">
                <label class="block text-sm font-medium text-gray-700 mb-2">Compte rendu médical</label>
                <textarea class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent outline-none resize-none"
                          name="compteRendu"
                          rows="6"
                          placeholder="Diagnostic, traitement prescrit, observations..."
                          required></textarea>
                <p class="text-sm text-gray-500 mt-2">Décrivez le diagnostic et les prescriptions effectuées</p>
            </div>
            <div class="px-6 pb-6 flex space-x-3">
                <button type="button" onclick="fermerModalTerminer()" class="flex-1 bg-gray-100 hover:bg-gray-200 text-gray-700 px-6 py-3 rounded-lg font-medium transition">
                    Annuler
                </button>
                <button type="submit" class="flex-1 bg-blue-500 hover:bg-blue-600 text-white px-6 py-3 rounded-lg font-medium transition">
                    Terminer la consultation
                </button>
            </div>
        </form>
    </div>
</div>

<!-- Modal pour voir le compte rendu -->
<div id="modalVoirCR" class="hidden fixed inset-0 bg-gray-900 bg-opacity-50 flex items-center justify-center z-50">
    <div class="bg-white rounded-2xl shadow-2xl max-w-md w-full mx-4 animate-fadeIn">
        <div class="bg-gradient-to-r from-green-500 to-green-600 px-6 py-4 rounded-t-2xl">
            <div class="flex justify-between items-center">
                <h3 class="text-xl font-semibold text-white">Compte rendu médical</h3>
                <button onclick="fermerModalVoirCR()" class="text-white hover:text-gray-200 transition">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>
        </div>
        <div class="p-6">
            <div id="contenuCompteRendu" class="text-gray-700 whitespace-pre-wrap"></div>
        </div>
        <div class="px-6 pb-6">
            <button onclick="fermerModalVoirCR()" class="w-full bg-gray-100 hover:bg-gray-200 text-gray-700 px-6 py-3 rounded-lg font-medium transition">
                Fermer
            </button>
        </div>
    </div>
</div>

<script>
    function accepterConsultation(consultationId) {
        if (confirm('Accepter cette consultation ?')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = '${pageContext.request.contextPath}/docteur/planning';

            const actionInput = document.createElement('input');
            actionInput.name = 'action';
            actionInput.value = 'accepter';
            form.appendChild(actionInput);

            const idInput = document.createElement('input');
            idInput.name = 'consultationId';
            idInput.value = consultationId;
            form.appendChild(idInput);

            document.body.appendChild(form);
            form.submit();
        }
    }

    function refuserConsultation(consultationId) {
        if (confirm('Refuser cette consultation ?')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = '${pageContext.request.contextPath}/docteur/planning';

            const actionInput = document.createElement('input');
            actionInput.name = 'action';
            actionInput.value = 'refuser';
            form.appendChild(actionInput);

            const idInput = document.createElement('input');
            idInput.name = 'consultationId';
            idInput.value = consultationId;
            form.appendChild(idInput);

            document.body.appendChild(form);
            form.submit();
        }
    }

    function ouvrirModalTerminer(consultationId) {
        document.getElementById('consultationId').value = consultationId;
        document.getElementById('modalTerminer').classList.remove('hidden');
    }

    function fermerModalTerminer() {
        document.getElementById('modalTerminer').classList.add('hidden');
    }

    function voirCompteRendu(consultationId) {
        document.getElementById('contenuCompteRendu').innerHTML =
            '<p class="text-gray-500 italic">Fonctionnalité en cours de développement...</p>' +
            '<p class="mt-3">Cette fonctionnalité permettra de voir le compte rendu complet de la consultation #' + consultationId + '.</p>';

        document.getElementById('modalVoirCR').classList.remove('hidden');
    }

    function fermerModalVoirCR() {
        document.getElementById('modalVoirCR').classList.add('hidden');
    }

    function filtrerParStatut(statut) {
        const consultations = document.querySelectorAll('.consultation-item');
        const boutons = document.querySelectorAll('.filter-btn');

        boutons.forEach(btn => btn.classList.remove('active'));
        event.target.closest('.filter-btn').classList.add('active');

        consultations.forEach(consultation => {
            if (statut === 'all' || consultation.dataset.statut === statut) {
                consultation.style.display = 'block';
            } else {
                consultation.style.display = 'none';
            }
        });
    }

    setTimeout(() => {
        const alerts = document.querySelectorAll('.animate-fadeIn[class*="bg-green-50"], .animate-fadeIn[class*="bg-red-50"]');
        alerts.forEach(alert => {
            setTimeout(() => {
                alert.style.opacity = '0';
                alert.style.transition = 'opacity 0.5s';
                setTimeout(() => alert.remove(), 500);
            }, 5000);
        });
    }, 100);
</script>
</body>
</html>
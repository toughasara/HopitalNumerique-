<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prendre Rendez-vous - Hôpital Numérique</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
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

        @keyframes pulse {
            0%, 100% {
                opacity: 1;
            }
            50% {
                opacity: 0.7;
            }
        }

        .animate-fadeIn {
            animation: fadeIn 0.5s ease-out;
        }

        .animate-slideUp {
            animation: slideUp 0.6s ease-out;
        }

        .gradient-purple {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .jour-card {
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .jour-card:hover:not(.dimanche) {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.2);
        }

        .jour-card.selected {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            transform: scale(1.05);
        }

        .jour-card.dimanche {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .creneau-card {
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .creneau-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 20px rgba(16, 185, 129, 0.2);
        }

        .creneau-card.selected {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            transform: scale(1.05);
        }

        .pulse-animation {
            animation: pulse 2s ease-in-out infinite;
        }
    </style>
</head>
<body class="bg-gray-50">
<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    <!-- En-tête -->
    <div class="flex justify-between items-center mb-8 animate-fadeIn">
        <div>
            <h1 class="text-3xl font-bold text-gray-800 flex items-center">
                <svg class="w-10 h-10 mr-3 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                </svg>
                Prendre un Rendez-vous
            </h1>
            <p class="text-gray-600 mt-1">Choisissez une date et un créneau horaire</p>
        </div>
        <a href="${pageContext.request.contextPath}/patient/docteurs" class="bg-gray-100 hover:bg-gray-200 text-gray-700 px-6 py-3 rounded-lg font-medium transition flex items-center">
            <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
            </svg>
            Retour aux docteurs
        </a>
    </div>

    <!-- Messages d'erreur -->
    <c:if test="${not empty error}">
        <div class="bg-red-50 border-l-4 border-red-500 p-4 rounded-r-lg mb-6 animate-fadeIn">
            <div class="flex items-center">
                <svg class="w-5 h-5 text-red-500 mr-3" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"></path>
                </svg>
                <p class="text-red-700 font-medium">${error}</p>
            </div>
        </div>
    </c:if>

    <c:if test="${not empty calendrierData}">
        <!-- Carte Docteur -->
        <div class="bg-white rounded-xl shadow-lg overflow-hidden mb-8 animate-slideUp">
            <div class="gradient-purple px-8 py-6">
                <div class="flex items-center">
                    <div class="bg-white bg-opacity-20 rounded-full p-4 mr-4">
                        <svg class="w-10 h-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                        </svg>
                    </div>
                    <div class="text-white">
                        <h2 class="text-2xl font-bold">Dr. ${calendrierData.docteur.prenom} ${calendrierData.docteur.nom}</h2>
                        <div class="flex space-x-6 mt-2">
                            <p class="flex items-center">
                                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
                                </svg>
                                    ${calendrierData.docteur.specialite}
                            </p>
                            <p class="flex items-center">
                                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
                                </svg>
                                    ${calendrierData.docteur.departement.nom}
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
            <!-- Calendrier -->
            <div class="lg:col-span-1">
                <div class="bg-white rounded-xl shadow-lg p-6 sticky top-8">
                    <h3 class="text-xl font-bold text-gray-800 mb-6 flex items-center">
                        <svg class="w-6 h-6 mr-2 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                        </svg>
                        Sélectionnez une date
                    </h3>
                    <div class="space-y-3">
                        <c:forEach var="jour" items="${calendrierData.prochainsJours}">
                            <c:set var="estDimanche" value="${fn:contains(jour.value, '❌')}" />
                            <div class="jour-card border-2 border-gray-200 rounded-xl p-4
                                     ${calendrierData.dateSelected == jour.key ? 'selected' : ''}
                                     ${calendrierData.aujourdhui == jour.key ? 'border-green-400 bg-green-50' : ''}
                                     ${estDimanche ? 'dimanche bg-red-50 border-red-200' : ''}"
                                 onclick="${estDimanche ? '' : 'changerDate(\'' += jour.key += '\')'}">
                                <div class="flex justify-between items-center">
                                    <div class="font-bold text-lg">${jour.value}</div>
                                    <c:if test="${calendrierData.aujourdhui == jour.key}">
                                        <span class="bg-green-500 text-white text-xs px-2 py-1 rounded-full">Aujourd'hui</span>
                                    </c:if>
                                    <c:if test="${calendrierData.dateSelected == jour.key && !estDimanche}">
                                        <svg class="w-6 h-6 text-white pulse-animation" fill="currentColor" viewBox="0 0 20 20">
                                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"></path>
                                        </svg>
                                    </c:if>
                                    <c:if test="${estDimanche}">
                                        <span class="text-red-500 text-xs font-semibold">Fermé</span>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Créneaux horaires -->
            <div class="lg:col-span-2">
                <div class="bg-white rounded-xl shadow-lg p-8">
                    <h3 class="text-xl font-bold text-gray-800 mb-2 flex items-center">
                        <svg class="w-6 h-6 mr-2 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                        </svg>
                        Créneaux disponibles
                    </h3>
                    <p class="text-gray-600 mb-6">
                        <fmt:parseDate value="${calendrierData.dateSelected}" pattern="yyyy-MM-dd" var="parsedDate" />
                        <fmt:formatDate value="${parsedDate}" pattern="EEEE dd MMMM yyyy"/>
                    </p>

                    <form id="formRendezVous" action="${pageContext.request.contextPath}/patient/rendezvous/nouveau" method="post">
                        <input type="hidden" name="docteurId" value="${docteurId}">
                        <input type="hidden" name="dateSelected" value="${calendrierData.dateSelected}">

                        <!-- Motif -->
                        <div class="mb-6">
                            <label for="motif" class="block text-sm font-semibold text-gray-700 mb-3 flex items-center">
                                <svg class="w-5 h-5 mr-2 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 8h10M7 12h4m1 8l-4-4H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-3l-4 4z"></path>
                                </svg>
                                Motif de la consultation *
                            </label>
                            <textarea class="w-full px-4 py-3 border-2 border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent outline-none resize-none transition"
                                      id="motif"
                                      name="motif"
                                      rows="3"
                                      placeholder="Décrivez brièvement le motif de votre consultation..."
                                      required>${param.motif}</textarea>
                        </div>

                        <h4 class="text-lg font-semibold text-gray-800 mb-4">Sélectionnez un créneau horaire :</h4>

                        <c:choose>
                            <c:when test="${fn:contains(calendrierData.prochainsJours[calendrierData.dateSelected], '❌')}">
                                <div class="text-center py-12">
                                    <svg class="w-24 h-24 mx-auto text-red-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                                    </svg>
                                    <h5 class="text-xl font-bold text-red-600 mb-2">Fermé le dimanche</h5>
                                    <p class="text-gray-600">Aucun rendez-vous n'est possible le dimanche.</p>
                                    <p class="text-gray-600">Veuillez sélectionner un autre jour de la semaine.</p>
                                </div>
                            </c:when>

                            <c:when test="${not empty calendrierData.creneauxDisponibles}">
                                <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-3 mb-6">
                                    <c:forEach var="creneau" items="${calendrierData.creneauxDisponibles}">
                                        <div class="creneau-card border-2 border-green-200 bg-green-50 rounded-xl p-4 text-center"
                                             onclick="selectionnerCreneau('${creneau}', this)">
                                            <input type="radio"
                                                   name="creneauSelected"
                                                   value="${creneau}"
                                                   id="creneau_${fn:replace(creneau, ':', '')}"
                                                   class="hidden"
                                                ${param.creneauSelected == creneau ? 'checked' : ''}>
                                            <svg class="w-6 h-6 mx-auto mb-2 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                            </svg>
                                            <div class="font-bold text-lg text-gray-800">${creneau}</div>
                                            <div class="text-xs text-green-600 mt-1">Disponible</div>
                                        </div>
                                    </c:forEach>
                                </div>

                                <button type="submit"
                                        id="btnReserver"
                                        class="w-full bg-gradient-to-r from-purple-500 to-purple-600 hover:from-purple-600 hover:to-purple-700 text-white px-8 py-4 rounded-xl font-bold text-lg transition transform hover:scale-105 disabled:opacity-50 disabled:cursor-not-allowed disabled:transform-none"
                                        disabled>
                                    <svg class="w-6 h-6 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                    </svg>
                                    Confirmer le rendez-vous
                                </button>
                            </c:when>

                            <c:otherwise>
                                <div class="text-center py-12">
                                    <svg class="w-24 h-24 mx-auto text-gray-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                                    </svg>
                                    <h5 class="text-xl font-bold text-gray-700 mb-2">Aucun créneau disponible</h5>
                                    <p class="text-gray-600 mb-4">Aucun créneau n'est disponible pour cette date.</p>
                                    <a href="${pageContext.request.contextPath}/patient/docteurs"
                                       class="inline-block bg-purple-500 hover:bg-purple-600 text-white px-6 py-3 rounded-lg font-medium transition">
                                        Retour aux docteurs
                                    </a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </form>
                </div>
            </div>
        </div>
    </c:if>
</div>

<script>
    function changerDate(date) {
        window.location.href = '${pageContext.request.contextPath}/patient/rendezvous/nouveau?docteurId=${docteurId}&date=' + date;
    }

    function selectionnerCreneau(heure, element) {
        document.querySelectorAll('.creneau-card').forEach(function(card) {
            card.classList.remove('selected');
            card.classList.add('border-green-200', 'bg-green-50');
            card.classList.remove('border-green-500');
        });

        document.querySelectorAll('input[name="creneauSelected"]').forEach(function(radio) {
            radio.checked = false;
        });

        element.classList.add('selected');
        element.classList.remove('border-green-200', 'bg-green-50');
        element.classList.add('border-green-500');

        const radioId = 'creneau_' + heure.replace(/:/g, '');
        const radio = document.getElementById(radioId);
        if (radio) {
            radio.checked = true;
        }

        updateBoutonReservation();
    }

    function updateBoutonReservation() {
        const motif = document.getElementById('motif').value.trim();
        const creneauSelected = document.querySelector('input[name="creneauSelected"]:checked');
        const btnReserver = document.getElementById('btnReserver');

        if (btnReserver) {
            btnReserver.disabled = !(motif && creneauSelected);
        }
    }

    document.getElementById('formRendezVous')?.addEventListener('submit', function(e) {
        const motif = document.getElementById('motif').value.trim();
        const creneauSelected = document.querySelector('input[name="creneauSelected"]:checked');

        if (!motif) {
            e.preventDefault();
            alert('Veuillez saisir le motif de la consultation.');
            document.getElementById('motif').focus();
            return;
        }

        if (!creneauSelected) {
            e.preventDefault();
            alert('Veuillez sélectionner un créneau horaire.');
            return;
        }

        const dateText = document.querySelector('p.text-gray-600').textContent.trim();
        if (!confirm(`Confirmez-vous la réservation pour le ${dateText} à ${creneauSelected.value} ?`)) {
            e.preventDefault();
        }
    });

    document.getElementById('motif')?.addEventListener('input', updateBoutonReservation);
    document.getElementById('motif')?.addEventListener('change', updateBoutonReservation);

    document.addEventListener('DOMContentLoaded', function() {
        const creneauSelectionne = document.querySelector('input[name="creneauSelected"]:checked');
        if (creneauSelectionne) {
            const card = creneauSelectionne.closest('.creneau-card');
            if (card) {
                card.classList.add('selected');
                card.classList.remove('border-green-200', 'bg-green-50');
                card.classList.add('border-green-500');
            }
        }
        updateBoutonReservation();
    });

    setTimeout(() => {
        const alerts = document.querySelectorAll('.animate-fadeIn[class*="bg-red-50"]');
        alerts.forEach(alert => {
            alert.style.opacity = '0';
            alert.style.transition = 'opacity 0.5s';
            setTimeout(() => alert.remove(), 500);
        });
    }, 5000);
</script>
</body>
</html>
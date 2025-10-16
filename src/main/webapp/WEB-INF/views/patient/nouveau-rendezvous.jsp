<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
    <title>Prendre Rendez-vous - Hôpital Numérique</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .jour-calendrier {
            padding: 15px;
            border: 2px solid #dee2e6;
            border-radius: 10px;
            text-align: center;
            cursor: pointer;
            margin-bottom: 10px;
            transition: all 0.3s ease;
        }
        .jour-calendrier:hover {
            background-color: #f8f9fa;
            transform: translateY(-2px);
        }
        .jour-calendrier.selected {
            background-color: #007bff;
            color: white;
            border-color: #007bff;
        }
        .jour-calendrier.aujourdhui {
            border-color: #28a745;
            background-color: #e8f5e8;
        }
        .jour-calendrier.dimanche {
            border-color: #dc3545;
            background-color: #fff5f5;
            cursor: not-allowed;
            opacity: 0.7;
        }
        .creneau-horaire {
            padding: 12px;
            border: 2px solid #28a745;
            border-radius: 8px;
            text-align: center;
            cursor: pointer;
            margin: 5px;
            transition: all 0.3s ease;
            background-color: #f8fff9;
            width: 100%;
            border: none;
        }
        .creneau-horaire:hover {
            background-color: #e8f5e8;
            border-color: #218838;
            transform: translateY(-2px);
        }
        .creneau-horaire.selected {
            background-color: #28a745;
            color: white;
            border-color: #1e7e34;
        }
        .card-header {
            background-color: #f8f9fa;
            border-bottom: 1px solid #dee2e6;
        }
        .btn:disabled {
            cursor: not-allowed;
        }
        .creneau-radio {
            position: absolute;
            opacity: 0;
            pointer-events: none;
        }
        .creneau-container {
            position: relative;
        }
    </style>
</head>
<body>
<div class="container mt-4">
    <!-- En-tête -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="text-primary">
            <i class="bi bi-calendar-plus"></i> Prendre un Rendez-vous
        </h2>
        <a href="${pageContext.request.contextPath}/patient/docteurs" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Retour aux docteurs
        </a>
    </div>

    <!-- Messages d'erreur -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle"></i> ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty calendrierData}">
        <!-- Informations du docteur -->
        <div class="card shadow-sm mb-4">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">
                    <i class="bi bi-person-badge"></i>
                    Dr. ${calendrierData.docteur.prenom} ${calendrierData.docteur.nom}
                </h4>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <p class="mb-2">
                            <i class="bi bi-star text-warning"></i>
                            <strong>Spécialité:</strong> ${calendrierData.docteur.specialite}
                        </p>
                    </div>
                    <div class="col-md-6">
                        <p class="mb-2">
                            <i class="bi bi-building text-info"></i>
                            <strong>Département:</strong> ${calendrierData.docteur.departement.nom}
                        </p>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <!-- Calendrier - 7 prochains jours -->
            <div class="col-lg-4 mb-4">
                <div class="card shadow-sm">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="bi bi-calendar3"></i> Sélectionnez une date
                        </h5>
                    </div>
                    <div class="card-body">
                        <c:forEach var="jour" items="${calendrierData.prochainsJours}">
                            <c:set var="estDimanche" value="${fn:contains(jour.value, '❌')}" />
                            <div class="jour-calendrier
                                 ${calendrierData.dateSelected == jour.key ? 'selected' : ''}
                                 ${calendrierData.aujourdhui == jour.key ? 'aujourdhui' : ''}
                                 ${estDimanche ? 'dimanche' : ''}"
                                 onclick="${estDimanche ? '' : 'changerDate(\'' += jour.key += '\')'}">
                                <div class="fw-bold">${jour.value}</div>
                                <c:if test="${calendrierData.aujourdhui == jour.key}">
                                    <small class="text-success">(Aujourd'hui)</small>
                                </c:if>
                                <c:if test="${calendrierData.dateSelected == jour.key}">
                                    <small>✓ Sélectionné</small>
                                </c:if>
                                <c:if test="${estDimanche}">
                                    <small class="text-danger">Fermé</small>
                                </c:if>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Créneaux horaires -->
            <div class="col-lg-8">
                <div class="card shadow-sm">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="bi bi-clock"></i>
                            Créneaux disponibles -
                            <span class="text-primary">
                                <fmt:parseDate value="${calendrierData.dateSelected}" pattern="yyyy-MM-dd" var="parsedDate" />
                                <fmt:formatDate value="${parsedDate}" pattern="EEEE dd/MM/yyyy"/>
                            </span>
                        </h5>
                    </div>
                    <div class="card-body">
                        <!-- Formulaire pour la réservation -->
                        <form id="formRendezVous" action="${pageContext.request.contextPath}/patient/rendezvous/nouveau" method="post">
                            <input type="hidden" name="docteurId" value="${docteurId}">
                            <input type="hidden" name="dateSelected" value="${calendrierData.dateSelected}">                            <input type="hidden" name="dateSelected" value="${calendrierData.dateSelected}">

                            <!-- Input pour le motif -->
                            <div class="mb-4">
                                <label for="motif" class="form-label fw-bold">
                                    <i class="bi bi-chat-text"></i> Motif de la consultation
                                </label>
                                <textarea class="form-control" id="motif" name="motif" rows="3"
                                          placeholder="Décrivez brièvement le motif de votre consultation..."
                                          required>${param.motif}</textarea>
                            </div>

                            <h6 class="mb-3">Sélectionnez un créneau horaire :</h6>

                            <c:choose>
                                <c:when test="${fn:contains(calendrierData.prochainsJours[calendrierData.dateSelected], '❌')}">
                                    <div class="text-center py-5">
                                        <i class="bi bi-calendar-x text-danger" style="font-size: 3rem;"></i>
                                        <h5 class="text-danger mt-3">Fermé le dimanche</h5>
                                        <p class="text-muted">Aucun rendez-vous n'est possible le dimanche.</p>
                                        <p class="text-muted">Veuillez sélectionner un autre jour de la semaine.</p>
                                    </div>
                                </c:when>
                                <c:when test="${not empty calendrierData.creneauxDisponibles}">
                                    <div class="row">
                                        <c:forEach var="creneau" items="${calendrierData.creneauxDisponibles}">
                                            <div class="col-xl-3 col-lg-4 col-md-6 mb-3 creneau-container">
                                                <!-- Créneau disponible - VERSION CORRIGÉE -->
                                                <div class="creneau-horaire"
                                                     onclick="selectionnerCreneau('${creneau}', this)">
                                                    <input type="radio" name="creneauSelected" value="${creneau}"
                                                           id="creneau_${fn:replace(creneau, ':', '')}"
                                                           class="creneau-radio"
                                                        ${param.creneauSelected == creneau ? 'checked' : ''}>
                                                    <i class="bi bi-clock me-2 text-success"></i>
                                                    <strong>${creneau}</strong>
                                                    <small class="d-block text-success">Disponible</small>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>

                                    <!-- Bouton de soumission -->
                                    <div class="mt-4 text-center">
                                        <button type="submit" id="btnReserver" class="btn btn-primary btn-lg" disabled>
                                            <i class="bi bi-calendar-check"></i> Confirmer le rendez-vous
                                        </button>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="text-center py-5">
                                        <i class="bi bi-calendar-x text-muted" style="font-size: 3rem;"></i>
                                        <h5 class="text-muted mt-3">Aucun créneau disponible</h5>
                                        <p class="text-muted">Aucun créneau n'est disponible pour le docteur à cette date.</p>
                                        <a href="${pageContext.request.contextPath}/patient/docteurs" class="btn btn-outline-primary mt-3">
                                            <i class="bi bi-arrow-left"></i> Retour aux docteurs
                                        </a>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Debug: Afficher les créneaux disponibles
    console.log('Créneaux disponibles:', [
        <c:forEach var="creneau" items="${calendrierData.creneauxDisponibles}" varStatus="status">
        '${creneau}'<c:if test="${!status.last}">,</c:if>
        </c:forEach>
    ]);

    // Fonction pour changer de date
    function changerDate(date) {
        console.log('Changement de date:', date);
        window.location.href = '${pageContext.request.contextPath}/patient/rendezvous/nouveau?docteurId=${docteurId}&date=' + date;
    }

    // Fonction pour sélectionner un créneau - VERSION CORRIGÉE
    function selectionnerCreneau(heure, element) {
        console.log('Sélection créneau:', heure);

        // Désélectionner tous les créneaux visuellement
        document.querySelectorAll('.creneau-horaire').forEach(function(creneau) {
            creneau.classList.remove('selected');
        });

        // Décocher tous les radios
        document.querySelectorAll('.creneau-radio').forEach(function(radio) {
            radio.checked = false;
        });

        // Sélectionner le créneau cliqué visuellement
        element.classList.add('selected');

        // Cocher le radio button correspondant
        const radioId = 'creneau_' + heure.replace(/:/g, '');
        const radio = document.getElementById(radioId);
        if (radio) {
            radio.checked = true;
            console.log('Radio cochée:', radioId, 'Valeur:', radio.value);
        } else {
            console.error('Radio non trouvée:', radioId);
        }

        // Activer le bouton de réservation
        updateBoutonReservation();
    }

    // Fonction pour mettre à jour l'état du bouton de réservation
    function updateBoutonReservation() {
        const motif = document.getElementById('motif').value.trim();
        const creneauSelected = document.querySelector('.creneau-radio:checked');
        const btnReserver = document.getElementById('btnReserver');

        const estValide = motif && creneauSelected;
        btnReserver.disabled = !estValide;

        console.log('État bouton réservation:', {
            motif: motif,
            creneauSelected: creneauSelected ? creneauSelected.value : 'aucun',
            disabled: btnReserver.disabled
        });
    }

    // Validation du formulaire avant soumission
    document.getElementById('formRendezVous').addEventListener('submit', function(e) {
        const motif = document.getElementById('motif').value.trim();
        const creneauSelected = document.querySelector('.creneau-radio:checked');

        console.log('Validation avant soumission:', {
            motif: motif,
            creneauSelected: creneauSelected ? creneauSelected.value : 'aucun'
        });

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

        // Confirmation utilisateur
        const dateSelectionnee = document.querySelector('.text-primary').textContent;
        const messageConfirmation = `Confirmez-vous la réservation pour le ${dateSelectionnee} à ${creneauSelected.value} ?`;

        if (!confirm(messageConfirmation)) {
            e.preventDefault();
        } else {
            console.log('Formulaire soumis avec succès');
        }
    });

    // Écouteurs d'événements pour mettre à jour le bouton
    document.getElementById('motif').addEventListener('input', updateBoutonReservation);
    document.getElementById('motif').addEventListener('change', updateBoutonReservation);

    // Au chargement de la page, initialiser l'état
    document.addEventListener('DOMContentLoaded', function() {
        console.log('Page chargée - Initialisation...');

        // Vérifier si un créneau est déjà sélectionné (après erreur de validation)
        const creneauSelectionne = document.querySelector('.creneau-radio:checked');
        if (creneauSelectionne) {
            const elementCreneau = creneauSelectionne.closest('.creneau-horaire');
            if (elementCreneau) {
                elementCreneau.classList.add('selected');
                console.log('Créneau présélectionné:', creneauSelectionne.value);
            }
        }

        // Mettre à jour l'état initial du bouton
        updateBoutonReservation();

        // Debug: Afficher tous les radios
        const allRadios = document.querySelectorAll('.creneau-radio');
        console.log('Radios trouvés:', allRadios.length);
        allRadios.forEach(radio => {
            console.log('Radio:', radio.id, 'Valeur:', radio.value, 'Checked:', radio.checked);
        });
    });

    // Gestion des erreurs de sélection
    document.querySelectorAll('.creneau-radio').forEach(radio => {
        radio.addEventListener('change', function() {
            console.log('Radio changé:', this.id, this.value, this.checked);
            updateBoutonReservation();
        });
    });
</script>
</body>
</html>
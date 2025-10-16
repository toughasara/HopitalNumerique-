<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <title>Mes Consultations - Patient</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .consultation-card {
            border: 1px solid #dee2e6;
            border-radius: 10px;
            margin-bottom: 15px;
            transition: all 0.3s ease;
        }
        .consultation-card:hover {
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            transform: translateY(-2px);
        }
        .statut-reservee {
            background-color: #e7f3ff;
            color: #0066cc;
            border-left: 4px solid #0066cc;
        }
        .statut-terminee {
            background-color: #e8f5e8;
            color: #28a745;
            border-left: 4px solid #28a745;
        }
        .statut-annulee {
            background-color: #fff5f5;
            color: #dc3545;
            border-left: 4px solid #dc3545;
        }
        .badge-statut {
            font-size: 0.8rem;
            padding: 5px 10px;
            border-radius: 15px;
        }
        .stats-card {
            transition: transform 0.2s;
        }
        .stats-card:hover {
            transform: translateY(-5px);
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/patient/dashboard">
            Hôpital Numérique - Patient
        </a>
        <div class="navbar-nav ms-auto">
            <span class="navbar-text me-3">
                Bienvenue, ${sessionScope.user.prenom} ${sessionScope.user.nom}
            </span>
            <a class="nav-link" href="${pageContext.request.contextPath}/logout">Déconnexion</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row">
        <!-- Menu latéral -->
        <div class="col-md-3">
            <div class="list-group">
                <a href="${pageContext.request.contextPath}/patient/dashboard"
                   class="list-group-item list-group-item-action">
                    <i class="bi bi-speedometer2"></i> Tableau de bord
                </a>
                <a href="${pageContext.request.contextPath}/patient/profile"
                   class="list-group-item list-group-item-action">
                    <i class="bi bi-person"></i> Mon profil
                </a>
                <a href="${pageContext.request.contextPath}/patient/docteurs"
                   class="list-group-item list-group-item-action">
                    <i class="bi bi-people"></i> Docteurs disponibles
                </a>
                <a href="${pageContext.request.contextPath}/patient/consultations"
                   class="list-group-item list-group-item-action active">
                    <i class="bi bi-calendar-check"></i> Mes consultations
                </a>
                <a href="${pageContext.request.contextPath}/patient/historique"
                   class="list-group-item list-group-item-action">
                    <i class="bi bi-clock-history"></i> Historique médical
                </a>
            </div>
        </div>

        <!-- Contenu principal -->
        <div class="col-md-9">
            <!-- En-tête -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="text-primary">
                    <i class="bi bi-calendar-check"></i> Mes Consultations
                </h2>
                <a href="${pageContext.request.contextPath}/patient/docteurs" class="btn btn-primary">
                    <i class="bi bi-plus-circle"></i> Nouveau Rendez-vous
                </a>
            </div>

            <!-- Messages -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle"></i> ${successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle"></i> ${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Statistiques -->
            <div class="row mb-4">
                <div class="col-md-4">
                    <div class="card stats-card text-white bg-primary">
                        <div class="card-body text-center">
                            <h4>
                                <c:set var="countReservee" value="0" />
                                <c:forEach var="consultation" items="${consultations}">
                                    <c:if test="${consultation.statut == 'RESERVEE'}">
                                        <c:set var="countReservee" value="${countReservee + 1}" />
                                    </c:if>
                                </c:forEach>
                                ${countReservee}
                            </h4>
                            <p class="mb-0"><i class="bi bi-clock"></i> Réservées</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card stats-card text-white bg-success">
                        <div class="card-body text-center">
                            <h4>
                                <c:set var="countTerminee" value="0" />
                                <c:forEach var="consultation" items="${consultations}">
                                    <c:if test="${consultation.statut == 'TERMINEE'}">
                                        <c:set var="countTerminee" value="${countTerminee + 1}" />
                                    </c:if>
                                </c:forEach>
                                ${countTerminee}
                            </h4>
                            <p class="mb-0"><i class="bi bi-check-circle"></i> Terminées</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card stats-card text-white bg-warning">
                        <div class="card-body text-center">
                            <h4>
                                <c:set var="countAnnulee" value="0" />
                                <c:forEach var="consultation" items="${consultations}">
                                    <c:if test="${consultation.statut == 'ANNULEE'}">
                                        <c:set var="countAnnulee" value="${countAnnulee + 1}" />
                                    </c:if>
                                </c:forEach>
                                ${countAnnulee}
                            </h4>
                            <p class="mb-0"><i class="bi bi-x-circle"></i> Annulées</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Liste des consultations -->
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">
                        <i class="bi bi-list-ul"></i> Liste des consultations
                        <span class="badge bg-primary">${consultations.size()} consultation(s)</span>
                    </h5>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${not empty consultations}">
                            <div class="row">
                                <c:forEach var="consultation" items="${consultations}">
                                    <div class="col-12 mb-3">
                                        <div class="card consultation-card
                                            <c:choose>
                                                <c:when test="${consultation.statut == 'RESERVEE'}">statut-reservee</c:when>
                                                <c:when test="${consultation.statut == 'TERMINEE'}">statut-terminee</c:when>
                                                <c:when test="${consultation.statut == 'ANNULEE'}">statut-annulee</c:when>
                                            </c:choose>">
                                            <div class="card-body">
                                                <div class="row align-items-center">
                                                    <div class="col-md-3">
                                                        <h5 class="card-title mb-1">
                                                            <i class="bi bi-calendar-date text-primary"></i>
                                                            <fmt:parseDate value="${consultation.date}" pattern="yyyy-MM-dd" var="parsedDate" />
                                                            <fmt:formatDate value="${parsedDate}" pattern="EEEE dd/MM/yyyy"/>
                                                        </h5>
                                                        <p class="card-text mb-0">
                                                            <i class="bi bi-clock text-secondary"></i>
                                                                ${consultation.heure}
                                                        </p>
                                                    </div>

                                                    <div class="col-md-3">
                                                        <h6 class="mb-1">Docteur</h6>
                                                        <p class="mb-0">
                                                            <strong>Dr. ${consultation.docteur.prenom} ${consultation.docteur.nom}</strong>
                                                        </p>
                                                        <small class="text-muted">${consultation.docteur.specialite}</small>
                                                    </div>

                                                    <div class="col-md-3">
                                                        <h6 class="mb-1">Motif</h6>
                                                        <p class="mb-0">${consultation.motif}</p>
                                                        <c:if test="${not empty consultation.compte_rendu}">
                                                            <small class="text-muted">
                                                                <i class="bi bi-file-text"></i> Compte-rendu disponible
                                                            </small>
                                                        </c:if>
                                                    </div>

                                                    <div class="col-md-3">
                                                        <div class="d-flex justify-content-between align-items-center">
                                                            <span class="badge badge-statut
                                                                <c:choose>
                                                                    <c:when test="${consultation.statut == 'RESERVEE'}">bg-primary</c:when>
                                                                    <c:when test="${consultation.statut == 'TERMINEE'}">bg-success</c:when>
                                                                    <c:when test="${consultation.statut == 'ANNULEE'}">bg-danger</c:when>
                                                                </c:choose>">
                                                                    ${consultation.statut}
                                                            </span>

                                                            <!-- BOUTON ANNULER UNIQUEMENT POUR RESERVEE -->
                                                            <c:if test="${consultation.statut == 'RESERVEE'}">
                                                                <button class="btn btn-outline-danger btn-sm"
                                                                        onclick="annulerConsultation(${consultation.id})">
                                                                    <i class="bi bi-x-circle"></i> Annuler
                                                                </button>
                                                            </c:if>
                                                        </div>

                                                        <c:if test="${not empty consultation.salle}">
                                                            <small class="text-muted mt-2 d-block">
                                                                <i class="bi bi-geo-alt"></i> Salle ${consultation.salle.nomSalle}
                                                            </small>
                                                        </c:if>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>

                        <c:otherwise>
                            <div class="text-center py-5">
                                <i class="bi bi-calendar-x text-muted" style="font-size: 4rem;"></i>
                                <h3 class="text-muted mt-3">Aucune consultation</h3>
                                <p class="text-muted">Vous n'avez pas encore de rendez-vous programmé.</p>
                                <a href="${pageContext.request.contextPath}/patient/docteurs" class="btn btn-primary mt-3">
                                    <i class="bi bi-plus-circle"></i> Prendre un rendez-vous
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Actions rapides -->
            <div class="mt-4">
                <div class="card">
                    <div class="card-body">
                        <h5 class="card-title"><i class="bi bi-lightning"></i> Actions rapides</h5>
                        <a href="${pageContext.request.contextPath}/patient/dashboard"
                           class="btn btn-outline-secondary me-2">
                            <i class="bi bi-arrow-left"></i> Retour au tableau de bord
                        </a>
                        <a href="${pageContext.request.contextPath}/patient/docteurs"
                           class="btn btn-primary">
                            <i class="bi bi-plus-circle"></i> Nouveau rendez-vous
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function annulerConsultation(consultationId) {
        if (confirm('Êtes-vous sûr de vouloir annuler cette consultation ?\n\nCette action est irréversible.')) {
            // Afficher un indicateur de chargement
            const btn = event.target;
            const originalText = btn.innerHTML;
            btn.innerHTML = '<i class="bi bi-hourglass-split"></i> Annulation...';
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
                    // Restaurer le bouton
                    btn.innerHTML = originalText;
                    btn.disabled = false;
                });
        }
    }

    // Gérer les messages depuis l'URL
    document.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const success = urlParams.get('success');
        const error = urlParams.get('error');

        if (success) {
            // Supprimer les paramètres de l'URL sans recharger la page
            const newUrl = window.location.pathname;
            window.history.replaceState({}, '', newUrl);
        }
        if (error) {
            // Supprimer les paramètres de l'URL sans recharger la page
            const newUrl = window.location.pathname;
            window.history.replaceState({}, '', newUrl);
        }
    });
</script>
</body>
</html>
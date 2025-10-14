<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>Dashboard Docteur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/docteur/dashboard">
            Hôpital Numérique - Docteur
        </a>
        <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    Bienvenue, Dr. ${sessionScope.user.prenom} ${sessionScope.user.nom}
                    <br><small>${sessionScope.user.specialite}</small>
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
                <a href="${pageContext.request.contextPath}/docteur/dashboard"
                   class="list-group-item list-group-item-action active">
                    Tableau de bord
                </a>
                <a href="${pageContext.request.contextPath}/docteur/profile"
                   class="list-group-item list-group-item-action">
                    Mon profil
                </a>
                <a href="${pageContext.request.contextPath}/docteur/planning"
                   class="list-group-item list-group-item-action">
                    Mon planning
                </a>
                <a href="${pageContext.request.contextPath}/docteur/consultations"
                   class="list-group-item list-group-item-action">
                    Mes consultations
                </a>
                <a href="${pageContext.request.contextPath}/docteur/reservations"
                   class="list-group-item list-group-item-action">
                    Réservations à valider
                </a>
                <a href="${pageContext.request.contextPath}/docteur/historique"
                   class="list-group-item list-group-item-action">
                    Historique patients
                </a>
            </div>
        </div>

        <!-- Contenu principal -->
        <div class="col-md-9">
            <div class="card">
                <div class="card-header">
                    <h4>Tableau de bord Docteur</h4>
                </div>
                <div class="card-body">
                    <!-- Statistiques du docteur -->
                    <div class="row mb-4">
                        <div class="col-md-3">
                            <div class="card text-white bg-primary mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">RDV Aujourd'hui</h5>
                                    <p class="card-text display-6">${stats.rdvAujourdhui}</p>
                                    <small>Consultations prévues</small>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card text-white bg-warning mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">À valider</h5>
                                    <p class="card-text display-6">${stats.aValider}</p>
                                    <small>Réservations en attente</small>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card text-white bg-success mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">Ce mois</h5>
                                    <p class="card-text display-6">${stats.consultationsMois}</p>
                                    <small>Consultations réalisées</small>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card text-white bg-info mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">Patients</h5>
                                    <p class="card-text display-6">${stats.totalPatients}</p>
                                    <small>Patients suivis</small>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <!-- Prochaines consultations -->
                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-header bg-primary text-white">
                                    <h6>Prochaines consultations aujourd'hui</h6>
                                </div>
                                <div class="card-body">
                                    <c:if test="${not empty consultationsAujourdhui}">
                                        <div class="list-group">
                                            <c:forEach var="consultation" items="${consultationsAujourdhui}">
                                                <div class="list-group-item">
                                                    <div class="d-flex w-100 justify-content-between">
                                                        <h6 class="mb-1">${consultation.patient.prenom} ${consultation.patient.nom}</h6>
                                                        <small>
                                                            <fmt:formatDate value="${consultation.dateHeure}" pattern="HH:mm"/>
                                                        </small>
                                                    </div>
                                                    <p class="mb-1">${consultation.motif}</p>
                                                    <small class="text-muted">Salle: ${consultation.salle.nomSalle}</small>
                                                    <div class="mt-2">
                                                        <a href="${pageContext.request.contextPath}/docteur/consultation?id=${consultation.id}"
                                                           class="btn btn-sm btn-outline-primary">Démarrer</a>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </c:if>
                                    <c:if test="${empty consultationsAujourdhui}">
                                        <p class="text-muted">Aucune consultation prévue aujourd'hui</p>
                                    </c:if>
                                </div>
                            </div>
                        </div>

                        <!-- Réservations en attente -->
                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-header bg-warning text-dark">
                                    <h6>Réservations en attente de validation</h6>
                                </div>
                                <div class="card-body">
                                    <c:if test="${not empty reservationsAttente}">
                                        <div class="list-group">
                                            <c:forEach var="reservation" items="${reservationsAttente}">
                                                <div class="list-group-item">
                                                    <div class="d-flex w-100 justify-content-between">
                                                        <h6 class="mb-1">${reservation.patient.prenom} ${reservation.patient.nom}</h6>
                                                        <small>
                                                            <fmt:formatDate value="${reservation.dateHeure}" pattern="dd/MM HH:mm"/>
                                                        </small>
                                                    </div>
                                                    <p class="mb-1">${reservation.motif}</p>
                                                    <div class="mt-2">
                                                        <a href="${pageContext.request.contextPath}/docteur/valider-reservation?id=${reservation.id}&action=accepter"
                                                           class="btn btn-sm btn-success">Accepter</a>
                                                        <a href="${pageContext.request.contextPath}/docteur/valider-reservation?id=${reservation.id}&action=refuser"
                                                           class="btn btn-sm btn-danger">Refuser</a>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </c:if>
                                    <c:if test="${empty reservationsAttente}">
                                        <p class="text-muted">Aucune réservation en attente</p>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Actions rapides -->
                    <div class="mt-4">
                        <h5>Actions rapides</h5>
                        <div class="d-grid gap-2 d-md-flex">
                            <a href="${pageContext.request.contextPath}/docteur/planning"
                               class="btn btn-primary me-2">Voir mon planning complet</a>
                            <a href="${pageContext.request.contextPath}/docteur/reservations"
                               class="btn btn-warning me-2">Gérer les réservations</a>
                            <a href="${pageContext.request.contextPath}/docteur/consultations"
                               class="btn btn-success">Mes consultations</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
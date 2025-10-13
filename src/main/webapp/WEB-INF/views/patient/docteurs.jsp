<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Docteurs Disponibles - Patient</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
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
                    Tableau de bord
                </a>
                <a href="${pageContext.request.contextPath}/patient/profile"
                   class="list-group-item list-group-item-action">
                    Mon profil
                </a>
                <a href="${pageContext.request.contextPath}/patient/docteurs"
                   class="list-group-item list-group-item-action active">
                    Docteurs disponibles
                </a>
                <a href="${pageContext.request.contextPath}/patient/rendezvous"
                   class="list-group-item list-group-item-action">
                    Mes rendez-vous
                </a>
                <a href="${pageContext.request.contextPath}/patient/historique"
                   class="list-group-item list-group-item-action">
                    Historique médical
                </a>
            </div>
        </div>

        <!-- Contenu principal -->
        <div class="col-md-9">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h4>Docteurs Disponibles</h4>
                    <span class="badge bg-primary">${totalDocteurs} docteurs</span>
                </div>
                <div class="card-body">

                    <!-- Messages d'erreur/succès -->
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            ❌ ${error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <!-- Liste des docteurs groupés par département -->
                    <c:choose>
                        <c:when test="${not empty docteurs && !docteurs.isEmpty()}">
                            <c:forEach var="entry" items="${docteurs}" varStatus="loopStatus">
                                <c:set var="departement" value="${entry.key}"/>
                                <c:set var="docteursDuDepartement" value="${entry.value}"/>

                                <div class="department-section mb-4">
                                    <div class="department-header bg-light p-3 rounded">
                                        <h5 class="mb-0">
                                            📁 ${departement.nom}
                                            <span class="badge bg-secondary">${docteursDuDepartement.size()} docteur(s)</span>
                                        </h5>
                                    </div>

                                    <div class="row mt-3">
                                        <c:forEach var="docteur" items="${docteursDuDepartement}">
                                            <div class="col-md-6 mb-3">
                                                <div class="card h-100">
                                                    <div class="card-body">
                                                        <h6 class="card-title">
                                                            👨‍⚕️ Dr. ${docteur.prenom} ${docteur.nom}
                                                        </h6>
                                                        <p class="card-text mb-2">
                                                            <small class="text-muted">
                                                                <strong>Spécialité:</strong> ${docteur.specialite}<br>
                                                                <strong>Email:</strong> ${docteur.email}<br>
                                                                <strong>Département:</strong> ${departement.nom}
                                                            </small>
                                                        </p>
                                                    </div>
                                                    <div class="card-footer bg-transparent">
                                                        <a href="${pageContext.request.contextPath}/patient/rendezvous/nouveau?docteurId=${docteur.id}"
                                                           class="btn btn-primary btn-sm w-100">
                                                            📅 Prendre RDV
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>

                                <!-- Afficher la ligne de séparation sauf pour le dernier département -->
                                <c:if test="${!loopStatus.last}">
                                    <hr class="my-4">
                                </c:if>
                            </c:forEach>
                        </c:when>

                        <c:otherwise>
                            <div class="text-center py-5">
                                <div class="alert alert-info">
                                    <h5>📭 Aucun docteur disponible</h5>
                                    <p class="mb-0">Aucun docteur n'est actuellement disponible dans notre système.</p>
                                </div>
                            </div>
                        </c:otherwise>
                    </c:choose>

                    <div class="mt-4 pt-3 border-top">
                        <h5>Actions rapides</h5>
                        <a href="${pageContext.request.contextPath}/patient/dashboard"
                           class="btn btn-outline-secondary me-2">
                            ← Retour au tableau de bord
                        </a>
                        <a href="${pageContext.request.contextPath}/patient/rendezvous?action=new"
                           class="btn btn-primary">
                            Prendre un rendez-vous
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- JavaScript Bootstrap pour les alertes -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Dashboard Administrateur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-danger">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/dashboard">
            Hôpital Numérique - Administration
        </a>
        <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    Bienvenue, Administrateur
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
                <a href="${pageContext.request.contextPath}/admin/dashboard"
                   class="list-group-item list-group-item-action active">
                    Tableau de bord
                </a>
                <a href="${pageContext.request.contextPath}/admin/departements"
                   class="list-group-item list-group-item-action">
                    Gestion des départements
                </a>
                <a href="${pageContext.request.contextPath}/admin/docteurs"
                   class="list-group-item list-group-item-action">
                    Gestion des docteurs
                </a>
                <a href="${pageContext.request.contextPath}/admin/salles"
                   class="list-group-item list-group-item-action">
                    Gestion des salles
                </a>
                <a href="${pageContext.request.contextPath}/admin/consultations"
                   class="list-group-item list-group-item-action">
                    Supervision consultations
                </a>
                <a href="${pageContext.request.contextPath}/admin/statistiques"
                   class="list-group-item list-group-item-action">
                    Statistiques
                </a>
                <a href="${pageContext.request.contextPath}/admin/patients"
                   class="list-group-item list-group-item-action">
                    Gestion des patients
                </a>
            </div>
        </div>

        <!-- Contenu principal -->
        <div class="col-md-9">
            <div class="card">
                <div class="card-header">
                    <h4>Tableau de bord Administrateur</h4>
                </div>
                <div class="card-body">
                    <!-- Statistiques globales -->
                    <div class="row mb-4">
                        <div class="col-md-3">
                            <div class="card text-white bg-primary mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">Patients</h5>
                                    <p class="card-text display-6">${stats.totalPatients}</p>
                                    <small>Total inscrits</small>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card text-white bg-success mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">Docteurs</h5>
                                    <p class="card-text display-6">${stats.totalDocteurs}</p>
                                    <small>Actifs</small>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card text-white bg-warning mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">Consultations</h5>
                                    <p class="card-text display-6">${stats.consultationsAujourdhui}</p>
                                    <small>Aujourd'hui</small>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card text-white bg-info mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">Taux occupation</h5>
                                    <p class="card-text display-6">${stats.tauxOccupation}%</p>
                                    <small>Salles</small>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Alertes et actions rapides -->
                    <div class="row">
                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-header bg-warning text-dark">
                                    <h6>Alertes et notifications</h6>
                                </div>
                                <div class="card-body">
                                    <c:if test="${not empty alertes}">
                                        <div class="list-group">
                                            <c:forEach var="alerte" items="${alertes}">
                                                <a href="#" class="list-group-item list-group-item-action">
                                                    <div class="d-flex w-100 justify-content-between">
                                                        <small class="text-danger">${alerte.type}</small>
                                                    </div>
                                                    <p class="mb-1">${alerte.message}</p>
                                                </a>
                                            </c:forEach>
                                        </div>
                                    </c:if>
                                    <c:if test="${empty alertes}">
                                        <p class="text-muted">Aucune alerte pour le moment</p>
                                    </c:if>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-header bg-light">
                                    <h6>Actions rapides</h6>
                                </div>
                                <div class="card-body">
                                    <div class="d-grid gap-2">
                                        <a href="${pageContext.request.contextPath}/admin/docteurs?action=new"
                                           class="btn btn-outline-primary">Ajouter un docteur</a>
                                        <a href="${pageContext.request.contextPath}/admin/salles?action=new"
                                           class="btn btn-outline-success">Ajouter une salle</a>
                                        <a href="${pageContext.request.contextPath}/admin/departements?action=new"
                                           class="btn btn-outline-warning">Ajouter un département</a>
                                        <a href="${pageContext.request.contextPath}/admin/statistiques"
                                           class="btn btn-outline-info">Voir les statistiques</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Consultations récentes -->
                    <div class="mt-4">
                        <h5>Consultations récentes</h5>
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                <tr>
                                    <th>Patient</th>
                                    <th>Docteur</th>
                                    <th>Date</th>
                                    <th>Statut</th>
                                    <th>Actions</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="consultation" items="${consultationsRecentes}">
                                    <tr>
                                        <td>${consultation.patient.nom} ${consultation.patient.prenom}</td>
                                        <td>Dr. ${consultation.docteur.nom}</td>
                                        <td>${consultation.date}</td>
                                        <td>
                                                <span class="badge
                                                    <c:choose>
                                                        <c:when test="${consultation.statut == 'RESERVEE'}">bg-warning</c:when>
                                                        <c:when test="${consultation.statut == 'VALIDEE'}">bg-info</c:when>
                                                        <c:when test="${consultation.statut == 'TERMINEE'}">bg-success</c:when>
                                                        <c:when test="${consultation.statut == 'ANNULEE'}">bg-danger</c:when>
                                                    </c:choose>">
                                                        ${consultation.statut}
                                                </span>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/admin/consultations?id=${consultation.id}"
                                               class="btn btn-sm btn-outline-primary">Voir</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
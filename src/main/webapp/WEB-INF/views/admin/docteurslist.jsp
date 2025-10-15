<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Docteurs | Hôpital Numérique</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .card-hover:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
        }
        .doctor-icon {
            font-size: 2rem;
            color: #0d6efd;
        }
        .table th {
            background-color: #f8f9fa;
        }
    </style>
</head>
<body>
<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-dark bg-danger">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/dashboard">
            <i class="fas fa-hospital me-2"></i>Hôpital Numérique - Administration
        </a>
        <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    <i class="fas fa-user-shield me-1"></i>Administrateur
                </span>
            <a class="nav-link" href="${pageContext.request.contextPath}/logout">
                <i class="fas fa-sign-out-alt me-1"></i>Déconnexion
            </a>
        </div>
    </div>
</nav>

<div class="container-fluid mt-4">
    <div class="row">
        <!-- Menu latéral -->
        <div class="col-md-3">
            <div class="list-group">
                <a href="${pageContext.request.contextPath}/admin/dashboard"
                   class="list-group-item list-group-item-action">
                    <i class="fas fa-tachometer-alt me-2"></i>Tableau de bord
                </a>
                <a href="${pageContext.request.contextPath}/admin/departements"
                   class="list-group-item list-group-item-action">
                    <i class="fas fa-building me-2"></i>Gestion des départements
                </a>
                <a href="${pageContext.request.contextPath}/admin/docteurs"
                   class="list-group-item list-group-item-action active">
                    <i class="fas fa-user-md me-2"></i>Gestion des docteurs
                </a>
                <a href="${pageContext.request.contextPath}/admin/salles"
                   class="list-group-item list-group-item-action">
                    <i class="fas fa-door-closed me-2"></i>Gestion des salles
                </a>
                <a href="${pageContext.request.contextPath}/admin/consultations"
                   class="list-group-item list-group-item-action">
                    <i class="fas fa-stethoscope me-2"></i>Supervision consultations
                </a>
            </div>
        </div>

        <!-- Contenu principal -->
        <div class="col-md-9">
            <!-- En-tête de page -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="text-primary">
                        <i class="fas fa-user-md me-2"></i>Gestion des Docteurs
                    </h2>
                    <p class="text-muted">Administrez les docteurs et leur rattachement aux départements</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/docteurs/add"
                   class="btn btn-primary">
                    <i class="fas fa-plus me-1"></i>Nouveau Docteur
                </a>
            </div>

            <!-- Cartes de statistiques -->
            <div class="row mb-4">
                <div class="col-md-4">
                    <div class="card bg-primary text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h5>Total Docteurs</h5>
                                    <h3>${docteurs.size()}</h3>
                                </div>
                                <i class="fas fa-user-md fa-2x opacity-50"></i>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card bg-success text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h5>Docteurs Actifs</h5>
                                    <h3>${docteurs.size()}</h3>
                                </div>
                                <i class="fas fa-check-circle fa-2x opacity-50"></i>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card bg-info text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h5>Spécialités</h5>
                                    <h3>
                                        <c:set var="specialites" value="0" />
                                        <c:forEach var="docteur" items="${docteurs}">
                                            <c:if test="${not empty docteur.specialite}">
                                                <c:set var="specialites" value="${specialites + 1}" />
                                            </c:if>
                                        </c:forEach>
                                        ${specialites}
                                    </h3>
                                </div>
                                <i class="fas fa-stethoscope fa-2x opacity-50"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Liste des docteurs -->
            <div class="card">
                <div class="card-header bg-light">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-list me-2"></i>Liste des Docteurs
                    </h5>
                </div>
                <div class="card-body">
                    <c:if test="${not empty docteurs}">
                        <div class="table-responsive">
                            <table class="table table-striped table-hover">
                                <thead class="table-light">
                                <tr>
                                    <th>Nom & Prénom</th>
                                    <th>Email</th>
                                    <th>Spécialité</th>
                                    <th>Département</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="docteur" items="${docteurs}">
                                    <tr>
                                        <td>
                                            <strong>Dr. ${docteur.prenom} ${docteur.nom}</strong>
                                        </td>
                                        <td>
                                            <i class="fas fa-envelope text-muted me-1"></i>
                                                ${docteur.email}
                                        </td>
                                        <td>
                                                <span class="badge bg-info text-dark">
                                                    <i class="fas fa-stethoscope me-1"></i>
                                                    ${docteur.specialite}
                                                </span>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty docteur.departementNom}">
                                                        <span class="badge bg-success">
                                                            <i class="fas fa-building me-1"></i>
                                                            ${docteur.departementNom}
                                                        </span>
                                                </c:when>
                                                <c:otherwise>
                                                        <span class="badge bg-warning text-dark">
                                                            <i class="fas fa-times me-1"></i>
                                                            Non assigné
                                                        </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <div class="btn-group btn-group-sm">
                                                <a href="${pageContext.request.contextPath}/admin/docteurs/updat?id=${docteur.id}"
                                                   class="btn btn-outline-primary">
                                                    <i class="fas fa-edit me-1"></i>Modifier
                                                </a>
                                                <a href="${pageContext.request.contextPath}/admin/docteurs/delete?id=${docteur.id}"
                                                   class="btn btn-outline-danger"
                                                   onclick="return confirm('Êtes-vous sûr de vouloir supprimer le docteur ${docteur.prenom} ${docteur.nom} ?')">
                                                    <i class="fas fa-trash me-1"></i>Supprimer
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>

                    <c:if test="${empty docteurs}">
                        <div class="text-center py-5">
                            <i class="fas fa-user-md fa-4x text-muted mb-3"></i>
                            <h4 class="text-muted">Aucun docteur enregistré</h4>
                            <p class="text-muted">Commencez par créer votre premier docteur</p>
                            <a href="${pageContext.request.contextPath}/admin/docteurs/add"
                               class="btn btn-primary mt-2">
                                <i class="fas fa-plus me-1"></i>Ajouter un Docteur
                            </a>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
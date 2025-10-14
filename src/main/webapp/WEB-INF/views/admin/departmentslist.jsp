<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Départements | Hôpital Numérique</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .card-hover:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
        }
        .department-icon {
            font-size: 2rem;
            color: #dc3545;
        }
        .action-buttons .btn {
            margin: 2px;
        }
    </style>
</head>
<body>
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
        <div class="col-md-3">
            <div class="list-group">
                <a href="${pageContext.request.contextPath}/admin/dashboard"
                   class="list-group-item list-group-item-action">
                    <i class="fas fa-tachometer-alt me-2"></i>Tableau de bord
                </a>
                <a href="${pageContext.request.contextPath}/admin/departements"
                   class="list-group-item list-group-item-action active">
                    <i class="fas fa-building me-2"></i>Gestion des départements
                </a>
                <a href="${pageContext.request.contextPath}/admin/docteurs"
                   class="list-group-item list-group-item-action">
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
                <a href="${pageContext.request.contextPath}/admin/statistiques"
                   class="list-group-item list-group-item-action">
                    <i class="fas fa-chart-bar me-2"></i>Statistiques
                </a>
                <a href="${pageContext.request.contextPath}/admin/patients"
                   class="list-group-item list-group-item-action">
                    <i class="fas fa-user-injured me-2"></i>Gestion des patients
                </a>
            </div>
        </div>

        <div class="col-md-9">
            <!-- En-tête de page -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="text-danger">
                        <i class="fas fa-building me-2"></i>Gestion des Départements
                    </h2>
                    <p class="text-muted">Administrez les départements médicaux de l'hôpital</p>
                </div>
                <a href="${pageContext.request.contextPath}/admin/departements/add"
                   class="btn btn-danger">
                    <i class="fas fa-plus me-1"></i>Nouveau Département
                </a>
            </div>

            <div class="row mb-4">
                <div class="col-md-6">
                    <div class="card bg-primary text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h5>Total Départements</h5>
                                    <h3>${departements.size()}</h3>
                                </div>
                                <i class="fas fa-building fa-2x opacity-50"></i>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card bg-success text-white">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <div>
                                    <h5>Départements Actifs</h5>
                                    <h3>${departements.size()}</h3>
                                </div>
                                <i class="fas fa-check-circle fa-2x opacity-50"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header bg-light">
                    <h5 class="card-title mb-0">
                        <i class="fas fa-list me-2"></i>Liste des Départements
                    </h5>
                </div>
                <div class="card-body">
                    <c:if test="${not empty departements}">
                        <div class="row">
                            <c:forEach var="dept" items="${departements}">
                                <div class="col-md-6 col-lg-4 mb-4">
                                    <div class="card card-hover h-100">
                                        <div class="card-body">
                                            <div class="d-flex justify-content-between align-items-start mb-3">
                                                <div class="department-icon">
                                                    <i class="fas fa-hospital"></i>
                                                </div>
                                                <span class="badge bg-success">Actif</span>
                                            </div>
                                            <h5 class="card-title text-danger">${dept.nom}</h5>
                                        </div>
                                        <div class="card-footer bg-transparent action-buttons">
                                            <div class="btn-group w-100">
                                                <a href="${pageContext.request.contextPath}/admin/departements/updat?id=${dept.id}"
                                                   class="btn btn-outline-primary btn-sm">
                                                    <i class="fas fa-edit me-1"></i>Modifier
                                                </a>
                                                <a href="${pageContext.request.contextPath}/admin/departements/delete?id=${dept.id}"
                                                   class="btn btn-outline-danger btn-sm"
                                                   onclick="return confirm('Êtes-vous sûr de vouloir supprimer le département ${dept.nom} ?')">
                                                    <i class="fas fa-trash me-1"></i>Supprimer
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:if>

                    <c:if test="${empty departements}">
                        <div class="text-center py-5">
                            <i class="fas fa-building fa-4x text-muted mb-3"></i>
                            <h4 class="text-muted">Aucun département enregistré</h4>
                            <p class="text-muted">Commencez par créer votre premier département médical</p>
                            <a href="${pageContext.request.contextPath}/admin/departements/add"
                               class="btn btn-danger mt-2">
                                <i class="fas fa-plus me-1"></i>Ajouter un Département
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
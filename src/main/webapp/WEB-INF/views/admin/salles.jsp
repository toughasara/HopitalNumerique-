<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Gestion des Salles - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css" rel="stylesheet">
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
        <div class="col-md-3">
            <div class="list-group">
                <a href="${pageContext.request.contextPath}/admin/dashboard"
                   class="list-group-item list-group-item-action">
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
                   class="list-group-item list-group-item-action active">
                    Gestion des salles
                </a>
                <a href="${pageContext.request.contextPath}/admin/consultations"
                   class="list-group-item list-group-item-action">
                    Supervision consultations
                </a>
            </div>
        </div>

        <div class="col-md-9">
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h4><i class="bi bi-building"></i> Gestion des Salles</h4>
                    <a href="${pageContext.request.contextPath}/admin/salles/add"
                       class="btn btn-success">
                        <i class="bi bi-plus-circle"></i> Ajouter une salle
                    </a>
                </div>
                <div class="card-body">

                    <!-- Messages -->
                    <c:if test="${not empty param.success}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            <i class="bi bi-check-circle"></i> ${param.success}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <c:if test="${not empty param.error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            <i class="bi bi-exclamation-triangle"></i> ${param.error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <!-- Liste des salles -->
                    <c:choose>
                        <c:when test="${not empty salles}">
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead class="table-dark">
                                    <tr>
                                        <th>Nom de la salle</th>
                                        <th>Capacité</th>
                                        <th>Statut</th>
                                        <th>Actions</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <c:forEach var="salle" items="${salles}">
                                        <tr>
                                            <td>
                                                <strong>${salle.nomSalle}</strong>
                                            </td>
                                            <td>
                                                <span class="badge bg-info">${salle.capacite} personnes</span>
                                            </td>
                                            <td>
                                                    <span class="badge bg-success">
                                                        <i class="bi bi-check-circle"></i> Active
                                                    </span>
                                            </td>
                                            <td>
                                                <div class="btn-group" role="group">
                                                    <!-- Bouton Modifier -->
                                                    <a href="${pageContext.request.contextPath}/admin/salles/edit?id=${salle.id}"
                                                       class="btn btn-outline-primary btn-sm"
                                                       title="Modifier la salle">
                                                        <i class="bi bi-pencil"></i> Modifier
                                                    </a>

                                                    <!-- Bouton Désactiver -->
                                                    <a href="${pageContext.request.contextPath}/admin/salles/desactiver?id=${salle.id}"
                                                       class="btn btn-outline-warning btn-sm"
                                                       title="Désactiver la salle"
                                                       onclick="return confirm('Êtes-vous sûr de vouloir désactiver cette salle ?')">
                                                        <i class="bi bi-pause-circle"></i> Désactiver
                                                    </a>

                                                    <!-- Bouton Disponibilité -->
                                                    <a href="${pageContext.request.contextPath}/admin/salles/disponibilite?id=${salle.id}"
                                                       class="btn btn-outline-info btn-sm"
                                                       title="Voir la disponibilité">
                                                        <i class="bi bi-calendar-check"></i> Disponibilité
                                                    </a>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>

                        <c:otherwise>
                            <div class="text-center py-5">
                                <i class="bi bi-building text-muted" style="font-size: 4rem;"></i>
                                <h3 class="text-muted mt-3">Aucune salle active</h3>
                                <p class="text-muted">Aucune salle n'est actuellement active dans le système.</p>
                                <a href="${pageContext.request.contextPath}/admin/salles/add"
                                   class="btn btn-primary mt-3">
                                    <i class="bi bi-plus-circle"></i> Ajouter la première salle
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Auto-close alerts after 5 seconds
    setTimeout(() => {
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(alert => {
            const bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        });
    }, 5000);
</script>
</body>
</html>
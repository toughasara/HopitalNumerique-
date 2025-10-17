<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>${empty salle ? 'Ajouter' : 'Modifier'} une Salle - Admin</title>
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
                <a href="${pageContext.request.contextPath}/admin/salles"
                   class="list-group-item list-group-item-action active">
                    Gestion des salles
                </a>
            </div>
        </div>

        <div class="col-md-9">
            <div class="card">
                <div class="card-header">
                    <h4>
                        <i class="bi bi-building"></i>
                        ${empty salle ? 'Ajouter une nouvelle salle' : 'Modifier la salle'}
                    </h4>
                </div>
                <div class="card-body">
                    <form method="post" action="${pageContext.request.contextPath}/admin/salles">
                        <c:if test="${not empty salle}">
                            <input type="hidden" name="id" value="${salle.id}">
                        </c:if>

                        <div class="mb-3">
                            <label for="nomSalle" class="form-label">Nom de la salle *</label>
                            <input type="text" class="form-control" id="nomSalle" name="nomSalle"
                                   value="${salle.nomSalle}" required
                                   placeholder="Ex: Salle de consultation 1">
                        </div>

                        <div class="mb-3">
                            <label for="capacite" class="form-label">Capacité *</label>
                            <input type="number" class="form-control" id="capacite" name="capacite"
                                   value="${salle.capacite}" required min="1" max="20"
                                   placeholder="Nombre de personnes">
                            <div class="form-text">Capacité maximale d'accueil de la salle</div>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/admin/salles"
                               class="btn btn-secondary">
                                <i class="bi bi-arrow-left"></i> Retour à la liste
                            </a>
                            <button type="submit" class="btn btn-success">
                                <i class="bi bi-check-circle"></i>
                                ${empty salle ? 'Créer la salle' : 'Modifier la salle'}
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
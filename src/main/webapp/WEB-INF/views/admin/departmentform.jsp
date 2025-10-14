<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty department ? 'Ajouter' : 'Modifier'} Département | Hôpital Numérique</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .form-container {
            max-width: 600px;
            margin: 0 auto;
        }
        .card-header {
            background: linear-gradient(135deg, #dc3545, #c82333);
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
            </div>
        </div>

        <div class="col-md-9">
            <div class="form-container">
                <!-- En-tête -->
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h2 class="text-danger">
                            <i class="fas fa-building me-2"></i>
                            ${empty department ? 'Créer un Nouveau' : 'Modifier le'} Département
                        </h2>
                        <p class="text-muted">
                            ${empty department ?
                                    'Ajoutez un nouveau département médical à l\'hôpital' :
                                    'Modifiez les informations du département'}
                        </p>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin/departements"
                       class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-1"></i>Retour
                    </a>
                </div>

                <div class="card shadow">
                    <div class="card-header text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-info-circle me-2"></i>
                            Informations du Département
                        </h5>
                    </div>
                    <div class="card-body">
                        <form method="post" action="${pageContext.request.contextPath}/admin/departements">
                            <input type="hidden" name="id" value="${department.id}">

                            <div class="mb-4">
                                <label for="nom" class="form-label">
                                    <i class="fas fa-tag me-1 text-danger"></i>Nom du Département *
                                </label>
                                <input type="text"
                                       class="form-control form-control-lg"
                                       id="nom"
                                       name="nom"
                                       value="${department.nom}"
                                       placeholder="Ex: Cardiologie, Neurologie, Pédiatrie..."
                                       required>
                                <div class="form-text">
                                    Le nom doit être unique et descriptif du service médical
                                </div>
                            </div>

                            <div class="d-flex justify-content-between align-items-center mt-4">
                                <a href="${pageContext.request.contextPath}/admin/departements"
                                   class="btn btn-outline-secondary">
                                    <i class="fas fa-times me-1"></i>Annuler
                                </a>
                                <button type="submit" class="btn btn-danger btn-lg">
                                    <i class="fas fa-save me-1"></i>
                                    ${empty department ? 'Créer le Département' : 'Mettre à Jour'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="card mt-4 border-warning">
                    <div class="card-header bg-warning text-dark">
                        <h6 class="mb-0">
                            <i class="fas fa-lightbulb me-2"></i>Conseils
                        </h6>
                    </div>
                    <div class="card-body">
                        <ul class="list-unstyled mb-0">
                            <li><i class="fas fa-check text-success me-2"></i>Utilisez des noms clairs et descriptifs</li>
                            <li><i class="fas fa-check text-success me-2"></i>Vérifiez l'unicité du nom du département</li>
                            <li><i class="fas fa-check text-success me-2"></i>Exemples: Cardiologie, Neurologie, Pédiatrie</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.querySelector('form').addEventListener('submit', function(e) {
        const nom = document.getElementById('nom').value.trim();
        if (!nom) {
            e.preventDefault();
            alert('Le nom du département est obligatoire');
            document.getElementById('nom').focus();
        }
    });
</script>
</body>
</html>
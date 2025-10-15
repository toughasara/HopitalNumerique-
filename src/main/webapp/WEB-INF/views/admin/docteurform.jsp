<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty docteur ? 'Ajouter' : 'Modifier'} Docteur | Hôpital Numérique</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .form-container {
            max-width: 600px;
            margin: 0 auto;
        }
        .card-header {
            background: linear-gradient(135deg, #0d6efd, #0a58ca);
        }
        .required::after {
            content: " *";
            color: #dc3545;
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
            </div>
        </div>

        <!-- Contenu principal -->
        <div class="col-md-9">
            <div class="form-container">
                <!-- En-tête -->
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h2 class="text-primary">
                            <i class="fas fa-user-md me-2"></i>
                            ${empty docteur ? 'Créer un Nouveau' : 'Modifier le'} Docteur
                        </h2>
                        <p class="text-muted">
                            ${empty docteur ?
                                    'Ajoutez un nouveau docteur à l\'hôpital' :
                                    'Modifiez les informations du docteur'}
                        </p>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin/docteurs"
                       class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-1"></i>Retour à la liste
                    </a>
                </div>

                <!-- Formulaire -->
                <div class="card shadow">
                    <div class="card-header text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-info-circle me-2"></i>
                            Informations du Docteur
                        </h5>
                    </div>
                    <div class="card-body">
                        <form method="post" action="${pageContext.request.contextPath}/admin/docteurs">
                            <input type="hidden" name="id" value="${docteur.id}">

                            <!-- Informations personnelles -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="prenom" class="form-label required">
                                        <i class="fas fa-user me-1 text-primary"></i>Prénom
                                    </label>
                                    <input type="text"
                                           class="form-control"
                                           id="prenom"
                                           name="prenom"
                                           value="${docteur.prenom}"
                                           placeholder="Prénom du docteur"
                                           required>
                                </div>
                                <div class="col-md-6">
                                    <label for="nom" class="form-label required">
                                        <i class="fas fa-user me-1 text-primary"></i>Nom
                                    </label>
                                    <input type="text"
                                           class="form-control"
                                           id="nom"
                                           name="nom"
                                           value="${docteur.nom}"
                                           placeholder="Nom du docteur"
                                           required>
                                </div>
                            </div>

                            <!-- Email -->
                            <div class="mb-3">
                                <label for="email" class="form-label required">
                                    <i class="fas fa-envelope me-1 text-primary"></i>Email
                                </label>
                                <input type="email"
                                       class="form-control"
                                       id="email"
                                       name="email"
                                       value="${docteur.email}"
                                       placeholder="email@hopital.com"
                                       required>
                            </div>

                            <!-- password -->
                            <div class="mb-3">
                                <label for="password" class="form-label required">
                                    <i class="fas fa-envelope me-1 text-primary"></i>Mot de passe
                                </label>
                                <input type="password"
                                       class="form-control"
                                       id="password"
                                       name="password"
                                       value="${docteur.password}"
                                       placeholder="***********"
                                       required>
                            </div>

                            <!-- Spécialité -->
                            <div class="mb-3">
                                <label for="specialite" class="form-label required">
                                    <i class="fas fa-stethoscope me-1 text-primary"></i>Spécialité
                                </label>
                                <input type="text"
                                       class="form-control"
                                       id="specialite"
                                       name="specialite"
                                       value="${docteur.specialite}"
                                       placeholder="Ex: Cardiologie, Neurologie, Pédiatrie..."
                                       required>
                                <div class="form-text">
                                    Spécialité médicale principale du docteur
                                </div>
                            </div>

                            <!-- Département -->
                            <div class="mb-4">
                                <label for="departementId" class="form-label">
                                    <i class="fas fa-building me-1 text-primary"></i>Département
                                </label>
                                <select class="form-select" id="departementId" name="departementId">
                                    <option value="0">-- Non assigné --</option>
                                    <c:forEach var="dept" items="${departements}">
                                        <option value="${dept.id}"
                                            ${docteur.departementId == dept.id ? 'selected' : ''}>
                                                ${dept.nom}
                                        </option>
                                    </c:forEach>
                                </select>
                                <div class="form-text">
                                    Optionnel - Rattachez le docteur à un département médical
                                </div>
                            </div>

                            <!-- Boutons d'action -->
                            <div class="d-flex justify-content-between align-items-center mt-4 pt-3 border-top">
                                <a href="${pageContext.request.contextPath}/admin/docteurs"
                                   class="btn btn-outline-secondary">
                                    <i class="fas fa-times me-1"></i>Annuler
                                </a>
                                <button type="submit" class="btn btn-primary btn-lg">
                                    <i class="fas fa-save me-1"></i>
                                    ${empty docteur ? 'Créer le Docteur' : 'Mettre à Jour'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- Aide -->
                <div class="card mt-4 border-warning">
                    <div class="card-header bg-warning text-dark">
                        <h6 class="mb-0">
                            <i class="fas fa-lightbulb me-2"></i>Conseils
                        </h6>
                    </div>
                    <div class="card-body">
                        <ul class="list-unstyled mb-0">
                            <li><i class="fas fa-check text-success me-2"></i>Utilisez une adresse email professionnelle</li>
                            <li><i class="fas fa-check text-success me-2"></i>Spécifiez la spécialité médicale principale</li>
                            <li><i class="fas fa-check text-success me-2"></i>Le rattachement à un département est optionnel</li>
                            <li><i class="fas fa-check text-success me-2"></i>Exemples de spécialités: Cardiologie, Neurologie, Pédiatrie</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Validation basique du formulaire
    document.querySelector('form').addEventListener('submit', function(e) {
        const nom = document.getElementById('nom').value.trim();
        const prenom = document.getElementById('prenom').value.trim();
        const email = document.getElementById('email').value.trim();
        const specialite = document.getElementById('specialite').value.trim();

        if (!nom || !prenom || !email || !specialite) {
            e.preventDefault();
            alert('Tous les champs obligatoires (marqués d\'un *) doivent être remplis');
            return false;
        }

        // Validation basique d'email
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            e.preventDefault();
            alert('Veuillez entrer une adresse email valide');
            document.getElementById('email').focus();
            return false;
        }
    });
</script>
</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Mon Profil - Patient</title>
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
                   class="list-group-item list-group-item-action active">
                    Mon profil
                </a>
                <a href="${pageContext.request.contextPath}/patient/docteurs"
                   class="list-group-item list-group-item-action">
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

        <!-- Contenu profil -->
        <div class="col-md-9">
            <div class="card">
                <div class="card-header">
                    <h4>Mon Profil</h4>
                </div>
                <div class="card-body">

                    <!-- Messages de succès/erreur -->
                    <c:if test="${param.success != null}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            ✅ Profil mis à jour avec succès !
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            ❌ ${error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <!-- ✅ FORMULAIRE CORRIGÉ -->
                    <form action="${pageContext.request.contextPath}/patient/profile" method="post">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label class="form-label">Nom *</label>
                                <!-- ✅ SUPPRIMER "readonly" et ajouter "name" -->
                                <input type="text" class="form-control" name="nom"
                                       value="${sessionScope.user.nom}" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Prénom *</label>
                                <!-- ✅ SUPPRIMER "readonly" et ajouter "name" -->
                                <input type="text" class="form-control" name="prenom"
                                       value="${sessionScope.user.prenom}" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email *</label>
                            <!-- ✅ SUPPRIMER "readonly" et ajouter "name" -->
                            <input type="email" class="form-control" name="email"
                                   value="${sessionScope.user.email}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Nouveau mot de passe</label>
                            <!-- ✅ CHAMP MOT DE PASSE -->
                            <input type="password" class="form-control" name="motDePasse"
                                   placeholder="Laissez vide pour ne pas changer">
                            <div class="form-text">Minimum 6 caractères. Laissez vide pour conserver le mot de passe actuel.</div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label class="form-label">Poids (kg) *</label>
                                <!-- ✅ UTILISER LES VRAIES VALEURS DU PATIENT -->
                                <input type="number" step="0.1" class="form-control" name="poids"
                                       value="${sessionScope.user.poids}" min="1" max="300" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Taille (cm) *</label>
                                <!-- ✅ UTILISER LES VRAIES VALEURS DU PATIENT -->
                                <input type="number" step="0.1" class="form-control" name="taille"
                                       value="${sessionScope.user.taille}" min="50" max="250" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <button type="submit" class="btn btn-primary">Mettre à jour mon profil</button>
                            <a href="${pageContext.request.contextPath}/patient/dashboard" class="btn btn-outline-secondary">Annuler</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- ✅ AJOUTER JavaScript Bootstrap pour les alertes -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
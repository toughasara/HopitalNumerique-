<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Dashboard Patient</title>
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
                   class="list-group-item list-group-item-action active">
                    Tableau de bord
                </a>
                <a href="${pageContext.request.contextPath}/patient/profile"
                   class="list-group-item list-group-item-action">
                    Mon profil
                </a>
                <a href="${pageContext.request.contextPath}/patient/docteurs"
                   class="list-group-item list-group-item-action">
                    Docteurs disponibles
                </a>
                <a href="${pageContext.request.contextPath}/patient/consultations"
                   class="list-group-item list-group-item-action">
                    Mes Consultations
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
                <div class="card-header">
                    <h4>Tableau de bord Patient</h4>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-4">
                            <div class="card text-white bg-primary mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">Prochain RDV</h5>
                                    <p class="card-text">Aucun rendez-vous</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-white bg-success mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">Docteurs</h5>
                                    <p class="card-text">Consulter la liste</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card text-white bg-warning mb-3">
                                <div class="card-body">
                                    <h5 class="card-title">Historique</h5>
                                    <p class="card-text">Mes consultations</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="mt-4">
                        <h5>Actions rapides</h5>
                        <a href="${pageContext.request.contextPath}/patient/consultations?action=new"
                           class="btn btn-primary me-2">Prendre rendez-vous</a>
                        <a href="${pageContext.request.contextPath}/patient/docteurs"
                           class="btn btn-outline-primary">Voir les docteurs</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
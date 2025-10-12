<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Inscription - Hôpital Numérique</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card">
                <div class="card-header">
                    <h3 class="text-center">Inscription Patient</h3>
                </div>
                <div class="card-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/register" method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="nom" class="form-label">Nom</label>
                                <input type="text" class="form-control" id="nom" name="nom"
                                       value="${patient.nom}" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="prenom" class="form-label">Prénom</label>
                                <input type="text" class="form-control" id="prenom" name="prenom"
                                       value="${patient.prenom}" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="email" class="form-label">Email</label>
                            <input type="email" class="form-control" id="email" name="email"
                                   value="${patient.email}" required>
                        </div>

                        <div class="mb-3">
                            <label for="motDePasse" class="form-label">Mot de passe</label>
                            <input type="password" class="form-control" id="motDePasse" name="motDePasse"
                                   minlength="6" required>
                            <div class="form-text">Minimum 6 caractères</div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="poids" class="form-label">Poids (kg)</label>
                                <input type="number" step="0.1" class="form-control" id="poids" name="poids"
                                       value="${patient.poids}" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="taille" class="form-label">Taille (cm)</label>
                                <input type="number" step="0.1" class="form-control" id="taille" name="taille"
                                       value="${patient.taille}" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary w-100">S'inscrire</button>
                    </form>

                    <div class="text-center mt-3">
                        <p>Déjà inscrit ? <a href="${pageContext.request.contextPath}/login">Se connecter</a></p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
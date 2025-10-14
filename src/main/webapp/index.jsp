<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Hôpital Numérique</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">Hôpital Numérique</a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="${pageContext.request.contextPath}/login">Connexion</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/register">Inscription</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="jumbotron">
        <h1 class="display-4">Bienvenue à l'Hôpital Numérique</h1>
        <p class="lead">Gestion centralisée des consultations médicales</p>
        <hr class="my-4">
        <p>Patients, docteurs et administration - tout en un seul endroit</p>
        <a class="btn btn-primary btn-lg" href="${pageContext.request.contextPath}/login" role="button">Commencer</a>
    </div>
</div>
</body>
</html>
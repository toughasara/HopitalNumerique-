<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>Prendre Rendez-vous - Hôpital Numérique</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .jour-calendrier {
            padding: 15px;
            border: 2px solid #dee2e6;
            border-radius: 10px;
            text-align: center;
            cursor: pointer;
            margin-bottom: 10px;
            transition: all 0.3s ease;
        }
        .jour-calendrier:hover {
            background-color: #f8f9fa;
            transform: translateY(-2px);
        }
        .jour-calendrier.selected {
            background-color: #007bff;
            color: white;
            border-color: #007bff;
        }
        .jour-calendrier.aujourdhui {
            border-color: #28a745;
            background-color: #e8f5e8;
        }
        .creneau-horaire {
            padding: 12px;
            border: 2px solid #dee2e6;
            border-radius: 8px;
            text-align: center;
            cursor: pointer;
            margin: 5px;
            transition: all 0.3s ease;
            background-color: white;
        }
        .creneau-horaire:hover {
            background-color: #e9ecef;
            border-color: #007bff;
        }
        .card-header {
            background-color: #f8f9fa;
            border-bottom: 1px solid #dee2e6;
        }
    </style>
</head>
<body>
<div class="container mt-4">
    <!-- En-tête -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="text-primary">
            <i class="bi bi-calendar-plus"></i> Prendre un Rendez-vous
        </h2>
        <a href="${pageContext.request.contextPath}/patient/docteurs" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Retour aux docteurs
        </a>
    </div>

    <!-- Messages d'erreur -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-triangle"></i> ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty calendrierData}">
        <!-- Informations du docteur -->
        <div class="card shadow-sm mb-4">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0">
                    <i class="bi bi-person-badge"></i>
                    Dr. ${calendrierData.docteur.prenom} ${calendrierData.docteur.nom}
                </h4>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <p class="mb-2">
                            <i class="bi bi-star text-warning"></i>
                            <strong>Spécialité:</strong> ${calendrierData.docteur.specialite}
                        </p>
                    </div>
                    <div class="col-md-6">
                        <p class="mb-2">
                            <i class="bi bi-building text-info"></i>
                            <strong>Département:</strong> ${calendrierData.docteur.departement.nom}
                        </p>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <!-- Calendrier - 7 prochains jours -->
            <div class="col-lg-4 mb-4">
                <div class="card shadow-sm">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="bi bi-calendar3"></i> Sélectionnez une date
                        </h5>
                    </div>
                    <div class="card-body">
                        <c:forEach var="jour" items="${calendrierData.prochainsJours}">
                            <div class="jour-calendrier
                                 ${jour.key.equals(calendrierData.dateSelected) ? 'selected' : ''}
                                 ${jour.key.equals(calendrierData.aujourdhui) ? 'aujourdhui' : ''}"
                                 onclick="changerDate('${jour.key}')">
                                <div class="fw-bold">${jour.value}</div>
                                <c:if test="${jour.key.equals(calendrierData.aujourdhui)}">
                                    <small class="text-success">(Aujourd'hui)</small>
                                </c:if>
                                <c:if test="${jour.key.equals(calendrierData.dateSelected)}">
                                    <small>✓ Sélectionné</small>
                                </c:if>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Créneaux horaires -->
            <div class="col-lg-8">
                <div class="card shadow-sm">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="bi bi-clock"></i>
                            Créneaux disponibles -
                            <span class="text-primary">
                                <fmt:formatDate value="${calendrierData.dateSelected}" pattern="dd/MM/yyyy"/>
                            </span>
                        </h5>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${not empty calendrierData.creneauxDisponibles}">
                                <div class="row">
                                    <c:forEach var="creneau" items="${calendrierData.creneauxDisponibles}">
                                        <div class="col-xl-3 col-lg-4 col-md-6 mb-3">
                                            <div class="creneau-horaire">
                                                <i class="bi bi-clock me-2"></i>
                                                <strong>${creneau}</strong>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                                <div class="mt-3 text-center text-muted">
                                    <small>
                                        <i class="bi bi-info-circle"></i>
                                        Cliquez sur un créneau pour réserver (fonctionnalité à venir)
                                    </small>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="text-center py-5">
                                    <i class="bi bi-calendar-x text-muted" style="font-size: 3rem;"></i>
                                    <h5 class="text-muted mt-3">Aucun créneau disponible</h5>
                                    <p class="text-muted">Aucun créneau n'est disponible pour le docteur à cette date.</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Fonction pour changer de date
    function changerDate(date) {
        window.location.href = '${pageContext.request.contextPath}/patient/rendezvous/nouveau?docteurId=${docteurId}&date=' + date;
    }
</script>
</body>
</html>
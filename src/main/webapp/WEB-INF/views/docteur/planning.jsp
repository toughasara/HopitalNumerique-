<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <title>Planning - Docteur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .stats-card {
            transition: transform 0.2s;
        }
        .stats-card:hover {
            transform: translateY(-5px);
        }
        .consultation-card {
            border-left: 4px solid transparent;
            transition: all 0.3s ease;
        }
        .consultation-card.reservee {
            border-left-color: #ffc107;
        }
        .consultation-card.validee {
            border-left-color: #0d6efd;
        }
        .consultation-card.terminee {
            border-left-color: #198754;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/docteur/dashboard">
            Hôpital Numérique - Docteur
        </a>
        <div class="navbar-nav ms-auto">
            <span class="navbar-text me-3">
                Dr. ${sessionScope.user.prenom} ${sessionScope.user.nom}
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
                <a href="${pageContext.request.contextPath}/docteur/dashboard"
                   class="list-group-item list-group-item-action">
                    <i class="bi bi-speedometer2"></i> Tableau de bord
                </a>
                <a href="${pageContext.request.contextPath}/docteur/planning"
                   class="list-group-item list-group-item-action active">
                    <i class="bi bi-calendar-week"></i> Mon planning
                </a>
                <a href="${pageContext.request.contextPath}/docteur/patients"
                   class="list-group-item list-group-item-action">
                    <i class="bi bi-people"></i> Mes patients
                </a>
                <a href="${pageContext.request.contextPath}/docteur/historique"
                   class="list-group-item list-group-item-action">
                    <i class="bi bi-clock-history"></i> Historique
                </a>
            </div>

            <!-- Statistiques rapides -->
            <div class="card mt-4">
                <div class="card-header">
                    <h6 class="mb-0"><i class="bi bi-graph-up"></i> Aperçu</h6>
                </div>
                <div class="card-body">
                    <c:set var="countReservee" value="0" />
                    <c:set var="countValidee" value="0" />
                    <c:set var="countTerminee" value="0" />

                    <c:forEach var="consultation" items="${consultations}">
                        <c:choose>
                            <c:when test="${consultation.statut == 'RESERVEE'}">
                                <c:set var="countReservee" value="${countReservee + 1}" />
                            </c:when>
                            <c:when test="${consultation.statut == 'VALIDEE'}">
                                <c:set var="countValidee" value="${countValidee + 1}" />
                            </c:when>
                            <c:when test="${consultation.statut == 'TERMINEE'}">
                                <c:set var="countTerminee" value="${countTerminee + 1}" />
                            </c:when>
                        </c:choose>
                    </c:forEach>

                    <div class="mb-2">
                        <small class="text-warning"><i class="bi bi-clock"></i> En attente</small>
                        <span class="badge bg-warning float-end">${countReservee}</span>
                    </div>
                    <div class="mb-2">
                        <small class="text-primary"><i class="bi bi-check-circle"></i> Validées</small>
                        <span class="badge bg-primary float-end">${countValidee}</span>
                    </div>
                    <div class="mb-2">
                        <small class="text-success"><i class="bi bi-check2-all"></i> Terminées</small>
                        <span class="badge bg-success float-end">${countTerminee}</span>
                    </div>
                    <div class="mt-3">
                        <small class="text-muted">Total: ${consultations.size()} consultations</small>
                    </div>
                </div>
            </div>
        </div>

        <!-- Contenu principal -->
        <div class="col-md-9">
            <!-- En-tête -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2 class="text-primary">
                    <i class="bi bi-calendar-week"></i> Mon Planning
                </h2>
                <div>
                    <span class="badge bg-primary">${consultations.size()} consultations</span>
                </div>
            </div>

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

            <!-- Filtres par statut -->
            <div class="card mb-4">
                <div class="card-body">
                    <div class="btn-group w-100" role="group">
                        <button type="button" class="btn btn-outline-warning active" onclick="filtrerParStatut('all')">
                            <i class="bi bi-list-ul"></i> Toutes
                        </button>
                        <button type="button" class="btn btn-outline-warning" onclick="filtrerParStatut('RESERVEE')">
                            <i class="bi bi-clock"></i> En attente
                        </button>
                        <button type="button" class="btn btn-outline-primary" onclick="filtrerParStatut('VALIDEE')">
                            <i class="bi bi-check-circle"></i> Validées
                        </button>
                        <button type="button" class="btn btn-outline-success" onclick="filtrerParStatut('TERMINEE')">
                            <i class="bi bi-check2-all"></i> Terminées
                        </button>
                    </div>
                </div>
            </div>

            <!-- Liste des consultations -->
            <c:choose>
                <c:when test="${not empty consultations}">
                    <div class="row" id="consultationsList">
                        <c:forEach var="consultation" items="${consultations}">
                            <div class="col-12 mb-3 consultation-item" data-statut="${consultation.statut}">
                                <div class="card consultation-card ${consultation.statut == 'RESERVEE' ? 'reservee' : consultation.statut == 'VALIDEE' ? 'validee' : 'terminee'}">
                                    <div class="card-body">
                                        <div class="row align-items-center">
                                            <div class="col-md-2">
                                                <h6 class="mb-1">
                                                    <fmt:parseDate value="${consultation.date}" pattern="yyyy-MM-dd" var="parsedDate" />
                                                    <fmt:formatDate value="${parsedDate}" pattern="dd/MM/yyyy"/>
                                                </h6>
                                                <p class="mb-0 text-muted">
                                                    <i class="bi bi-clock"></i> ${consultation.heure}
                                                </p>
                                                <c:if test="${not empty consultation.salle}">
                                                    <small class="text-muted">
                                                        <i class="bi bi-geo-alt"></i> ${consultation.salle.nomSalle}
                                                    </small>
                                                </c:if>
                                            </div>

                                            <div class="col-md-3">
                                                <h6 class="mb-1">Patient</h6>
                                                <p class="mb-0">
                                                    <strong>${consultation.patient.prenom} ${consultation.patient.nom}</strong>
                                                </p>
                                                <small class="text-muted">
                                                    <i class="bi bi-envelope"></i> ${consultation.patient.email}
                                                </small>
                                            </div>

                                            <div class="col-md-3">
                                                <h6 class="mb-1">Motif</h6>
                                                <p class="mb-0">${consultation.motif}</p>
                                                <c:if test="${not empty consultation.compte_rendu}">
                                                    <small class="text-success">
                                                        <i class="bi bi-file-text"></i> Compte-rendu saisi
                                                    </small>
                                                </c:if>
                                            </div>

                                            <div class="col-md-2">
                                                <span class="badge
                                                    <c:choose>
                                                        <c:when test="${consultation.statut == 'RESERVEE'}">bg-warning</c:when>
                                                        <c:when test="${consultation.statut == 'VALIDEE'}">bg-primary</c:when>
                                                        <c:when test="${consultation.statut == 'TERMINEE'}">bg-success</c:when>
                                                    </c:choose>">
                                                        ${consultation.statut}
                                                </span>
                                            </div>

                                            <div class="col-md-2">
                                                <!-- Actions selon le statut -->
                                                <c:choose>
                                                    <c:when test="${consultation.statut == 'RESERVEE'}">
                                                        <button class="btn btn-success btn-sm mb-1"
                                                                onclick="accepterConsultation(${consultation.id})">
                                                            <i class="bi bi-check-lg"></i> Accepter
                                                        </button>
                                                        <button class="btn btn-danger btn-sm"
                                                                onclick="refuserConsultation(${consultation.id})">
                                                            <i class="bi bi-x-lg"></i> Refuser
                                                        </button>
                                                    </c:when>

                                                    <c:when test="${consultation.statut == 'VALIDEE'}">
                                                        <button class="btn btn-primary btn-sm"
                                                                onclick="ouvrirModalTerminer(${consultation.id})">
                                                            <i class="bi bi-check-circle"></i> Terminer
                                                        </button>
                                                    </c:when>

                                                    <c:when test="${consultation.statut == 'TERMINEE'}">
                                                        <small class="text-muted">
                                                            <i class="bi bi-check2-all"></i> Terminée
                                                        </small>
                                                        <c:if test="${not empty consultation.compte_rendu}">
                                                            <br>
                                                            <button class="btn btn-outline-info btn-sm mt-1"
                                                                    onclick="voirCompteRendu(${consultation.id})">
                                                                <i class="bi bi-eye"></i> Voir CR
                                                            </button>
                                                        </c:if>
                                                    </c:when>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="text-center py-5">
                        <i class="bi bi-calendar-x text-muted" style="font-size: 4rem;"></i>
                        <h3 class="text-muted mt-3">Aucune consultation</h3>
                        <p class="text-muted">Aucune consultation n'est planifiée pour le moment.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- Modal pour terminer une consultation -->
<div class="modal fade" id="modalTerminer" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Terminer la consultation</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form id="formTerminer" method="post" action="${pageContext.request.contextPath}/docteur/planning">
                <input type="hidden" name="action" value="terminer">
                <input type="hidden" name="consultationId" id="consultationId">

                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Compte rendu médical</label>
                        <textarea class="form-control" name="compteRendu" rows="5"
                                  placeholder="Diagnostic, traitement prescrit, observations..." required></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Annuler</button>
                    <button type="submit" class="btn btn-primary">Terminer la consultation</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal pour voir le compte rendu -->
<div class="modal fade" id="modalVoirCR" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Compte rendu médical</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div id="contenuCompteRendu"></div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Fermer</button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function accepterConsultation(consultationId) {
        if (confirm('Accepter cette consultation ?')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = '${pageContext.request.contextPath}/docteur/planning';

            const actionInput = document.createElement('input');
            actionInput.name = 'action';
            actionInput.value = 'accepter';
            form.appendChild(actionInput);

            const idInput = document.createElement('input');
            idInput.name = 'consultationId';
            idInput.value = consultationId;
            form.appendChild(idInput);

            document.body.appendChild(form);
            form.submit();
        }
    }

    function refuserConsultation(consultationId) {
        if (confirm('Refuser cette consultation ?')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = '${pageContext.request.contextPath}/docteur/planning';

            const actionInput = document.createElement('input');
            actionInput.name = 'action';
            actionInput.value = 'refuser';
            form.appendChild(actionInput);

            const idInput = document.createElement('input');
            idInput.name = 'consultationId';
            idInput.value = consultationId;
            form.appendChild(idInput);

            document.body.appendChild(form);
            form.submit();
        }
    }

    function ouvrirModalTerminer(consultationId) {
        document.getElementById('consultationId').value = consultationId;
        const modal = new bootstrap.Modal(document.getElementById('modalTerminer'));
        modal.show();
    }

    function voirCompteRendu(consultationId) {
        // Pour l'instant, on affiche un message simple
        // Plus tard, vous pourrez faire un appel AJAX pour récupérer le CR
        document.getElementById('contenuCompteRendu').innerHTML =
            '<p class="text-muted">Fonctionnalité en cours de développement...</p>' +
            '<p>Cette fonctionnalité permettra de voir le compte rendu complet de la consultation.</p>';

        const modal = new bootstrap.Modal(document.getElementById('modalVoirCR'));
        modal.show();
    }

    function filtrerParStatut(statut) {
        const consultations = document.querySelectorAll('.consultation-item');
        const boutons = document.querySelectorAll('.btn-group .btn');

        // Réinitialiser tous les boutons
        boutons.forEach(btn => {
            btn.classList.remove('active');
            btn.classList.add('btn-outline-' + (btn.classList.contains('btn-outline-warning') ? 'warning' :
                btn.classList.contains('btn-outline-primary') ? 'primary' : 'success'));
        });

        // Activer le bouton cliqué
        event.target.classList.remove('btn-outline-warning', 'btn-outline-primary', 'btn-outline-success');
        event.target.classList.add('btn-warning', 'btn-primary', 'btn-success'.includes(event.target.classList) ? 'btn-success' : 'active');
        event.target.classList.add('active');

        // Filtrer les consultations
        consultations.forEach(consultation => {
            if (statut === 'all' || consultation.dataset.statut === statut) {
                consultation.style.display = 'block';
            } else {
                consultation.style.display = 'none';
            }
        });
    }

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
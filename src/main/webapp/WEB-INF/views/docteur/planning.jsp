<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <title>Planning - Docteur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.7.2/font/bootstrap-icons.css" rel="stylesheet">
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
    <h2><i class="bi bi-calendar-week"></i> Mon Planning</h2>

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

    <!-- Liste des consultations -->
    <c:choose>
        <c:when test="${not empty consultations}">
            <div class="row">
                <c:forEach var="consultation" items="${consultations}">
                    <div class="col-12 mb-3">
                        <div class="card">
                            <div class="card-body">
                                <div class="row align-items-center">
                                    <div class="col-md-2">
                                        <h6 class="mb-1">
                                            <fmt:parseDate value="${consultation.date}" pattern="yyyy-MM-dd" var="parsedDate" />
                                            <fmt:formatDate value="${parsedDate}" pattern="dd/MM/yyyy"/>
                                        </h6>
                                        <p class="mb-0 text-muted">${consultation.heure}</p>
                                    </div>

                                    <div class="col-md-3">
                                        <h6 class="mb-1">Patient</h6>
                                        <p class="mb-0">${consultation.patient.prenom} ${consultation.patient.nom}</p>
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
                                                <button class="btn btn-success btn-sm"
                                                        onclick="accepterConsultation(${consultation.id})">
                                                    <i class="bi bi-check-lg"></i> Accepter
                                                </button>
                                                <button class="btn btn-danger btn-sm mt-1"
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
                                                <small class="text-muted">Terminée</small>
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

<!-- Modal pour terminer une consultation -->
<div class="modal fade" id="modalTerminer" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Terminer la consultation</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <!-- Corrigez le formulaire dans le modal -->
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
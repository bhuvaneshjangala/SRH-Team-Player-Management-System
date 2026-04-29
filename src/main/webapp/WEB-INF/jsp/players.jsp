<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="navbar.jsp" />

<div class="container my-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2><i class="bi bi-people text-srh-orange"></i> Player Roster</h2>
        <a href="/players/add" class="btn btn-srh-orange"><i class="bi bi-plus-circle"></i> Add New Player</a>
    </div>

    <!-- Success Message -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill"></i> ${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <!-- Search and Filter Form -->
    <div class="card mb-4">
        <div class="card-body bg-light">
            <form action="/players" method="get" class="row g-3 align-items-end">
                <div class="col-md-5">
                    <label for="searchName" class="form-label text-muted small mb-1">Search by Name</label>
                    <input type="text" class="form-control" id="searchName" name="searchName" value="${searchName}" placeholder="Enter player name...">
                </div>
                <div class="col-md-4">
                    <label for="roleFilter" class="form-label text-muted small mb-1">Filter by Role</label>
                    <select class="form-select" id="roleFilter" name="roleFilter">
                        <option value="">All Roles</option>
                        <option value="Batsman" ${roleFilter == 'Batsman' ? 'selected' : ''}>Batsman</option>
                        <option value="Bowler" ${roleFilter == 'Bowler' ? 'selected' : ''}>Bowler</option>
                        <option value="All-Rounder" ${roleFilter == 'All-Rounder' ? 'selected' : ''}>All-Rounder</option>
                        <option value="Wicket Keeper" ${roleFilter == 'Wicket Keeper' ? 'selected' : ''}>Wicket Keeper</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <button type="submit" class="btn btn-dark w-100"><i class="bi bi-search"></i> Search / Filter</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Players Table -->
    <div class="card">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover table-striped mb-0 text-center align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Jersey</th>
                            <th class="text-start">Name</th>
                            <th>Role</th>
                            <th>Nationality</th>
                            <th>Matches</th>
                            <th>Team</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty players}">
                                <c:forEach var="player" items="${players}">
                                    <tr>
                                        <td><span class="badge bg-srh-orange fs-6 px-3 rounded-pill">${player.jerseyNumber}</span></td>
                                        <td class="text-start fw-bold">${player.playerName}</td>
                                        <td>${player.role}</td>
                                        <td>${player.nationality}</td>
                                        <td>${player.matchesPlayed}</td>
                                        <td>
                                            <span class="badge bg-dark">${player.team.teamName}</span>
                                        </td>
                                        <td>
                                            <a href="/players/edit/${player.id}" class="btn btn-sm btn-outline-primary" title="Edit">
                                                <i class="bi bi-pencil-square"></i> Edit
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="7" class="text-center py-4 text-muted">No players found matching your criteria.</td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />

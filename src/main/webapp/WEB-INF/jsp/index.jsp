<jsp:include page="navbar.jsp" />

<div class="container my-5">
    <div class="row mb-4">
        <div class="col-12 text-center">
            <h1 class="display-4 fw-bold">Welcome to <span class="text-srh-orange">SRH Management</span></h1>
            <p class="lead text-muted">Manage your favorite Sunrisers Hyderabad squad</p>
        </div>
    </div>

    <div class="row justify-content-center">
        <!-- Team Info Card -->
        <div class="col-md-5 mb-4">
            <div class="card h-100">
                <div class="card-header text-center fs-5">
                    <i class="bi bi-info-circle"></i> Team Information
                </div>
                <div class="card-body">
                    <c:if test="${not empty team}">
                        <ul class="list-group list-group-flush">
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <strong>Team Name</strong>
                                <span>${team.teamName}</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <strong>Home Ground</strong>
                                <span>${team.homeGround}</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <strong>Coach</strong>
                                <span>${team.coach}</span>
                            </li>
                        </ul>
                    </c:if>
                    <c:if test="${empty team}">
                        <p class="text-muted text-center">Team data not found.</p>
                    </c:if>
                </div>
            </div>
        </div>

        <!-- Captain Card -->
        <div class="col-md-3 mb-4">
            <div class="card h-100 bg-srh-orange text-white text-center">
                <div class="card-body d-flex flex-column justify-content-center">
                    <i class="bi bi-star-fill display-1 mb-3 text-warning"></i>
                    <h3 class="card-title mb-0">Captain</h3>
                    <p class="display-6 fw-bold mt-2 mb-0">${team.captain}</p>
                </div>
            </div>
        </div>

        <!-- Total Players Card -->
        <div class="col-md-4 mb-4">
            <div class="card h-100 bg-dark text-white text-center border border-warning border-3" style="border-color: #FF6600 !important;">
                <div class="card-body d-flex flex-column justify-content-center">
                    <i class="bi bi-people-fill display-1 mb-3 text-srh-orange"></i>
                    <h3 class="card-title mb-0">Total Squad</h3>
                    <p class="display-3 fw-bold mt-2 mb-0 text-srh-orange">${totalPlayers}</p>
                    <a href="/players" class="btn btn-outline-light mt-3 stretched-link">View All</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />

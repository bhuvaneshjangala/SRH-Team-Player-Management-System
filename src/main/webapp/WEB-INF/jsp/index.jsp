<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="navbar.jsp" />

<div class="container my-5">

    <!-- Hero Section -->
    <div class="row mb-5">
        <div class="col-12 text-center">
            <img src="https://static.vecteezy.com/system/resources/previews/075/244/941/non_2x/sunrisers-hyderabad-logo-srh-logo-icon-on-transparent-background-free-png.png"
                 alt="SRH Logo" width="90" height="90" class="mb-3"
                 style="filter: drop-shadow(0 0 16px rgba(255,102,0,0.6));">
            <h1 class="display-4 fw-bold mb-2">
                Welcome to <span class="text-srh-orange">SRH Management</span>
            </h1>
            <p class="lead" style="color:#9ca3af;">Manage the official 2026 Sunrisers Hyderabad squad</p>
            <div class="mt-3">
                <a href="/players" class="btn btn-srh-orange me-2"><i class="bi bi-people-fill me-1"></i>View Squad</a>
                <a href="/players/add" class="btn btn-srh-outline"><i class="bi bi-person-plus me-1"></i>Add Player</a>
            </div>
        </div>
    </div>

    <!-- Team Info Row -->
    <div class="row justify-content-center g-4">
        <div class="col-md-5">
            <div class="card h-100">
                <div class="card-header"><i class="bi bi-shield-fill me-2"></i>Team Information</div>
                <div class="card-body p-0">
                    <c:if test="${not empty team}">
                        <ul class="list-group list-group-flush">
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <strong>Team Name</strong><span>${team.teamName}</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <strong>Home Ground</strong><span>${team.homeGround}</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <strong>Coach</strong><span>${team.coach}</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                <strong>Captain</strong><span class="text-srh-orange fw-bold">${team.captain}</span>
                            </li>
                        </ul>
                    </c:if>
                    <c:if test="${empty team}">
                        <div class="p-4 text-center" style="color:#9ca3af;">Team data not found.</div>
                    </c:if>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card h-100 text-center" style="background:linear-gradient(135deg,#1a1000,#2d1a00);border-color:rgba(255,102,0,0.4)!important;">
                <div class="card-body d-flex flex-column justify-content-center py-4">
                    <i class="bi bi-star-fill mb-3 text-warning" style="font-size:3rem;"></i>
                    <p class="mb-1" style="color:#9ca3af;font-size:0.85rem;text-transform:uppercase;letter-spacing:1px;">Captain</p>
                    <h3 class="fw-bold text-srh-orange mb-0">${team.captain}</h3>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card h-100 text-center" style="background:linear-gradient(135deg,#0d1a0d,#0a1a0a);border-color:rgba(255,102,0,0.4)!important;">
                <div class="card-body d-flex flex-column justify-content-center py-4">
                    <i class="bi bi-people-fill mb-3 text-srh-orange" style="font-size:3rem;"></i>
                    <p class="mb-1" style="color:#9ca3af;font-size:0.85rem;text-transform:uppercase;letter-spacing:1px;">Total Squad</p>
                    <p class="display-3 fw-bold text-srh-orange mb-3">${totalPlayers}</p>
                    <a href="/players" class="btn btn-srh-orange btn-sm mx-auto px-4">
                        <i class="bi bi-eye me-1"></i>View All Players
                    </a>
                </div>
            </div>
        </div>
    </div>

</div>

<jsp:include page="footer.jsp" />

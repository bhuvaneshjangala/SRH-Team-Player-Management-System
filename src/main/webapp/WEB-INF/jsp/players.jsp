<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="navbar.jsp" />

<style>
    /* ===== PLAYER CARD GRID ===== */
    .player-card {
        background: #1a2234;
        border: 1px solid rgba(255,102,0,0.15) !important;
        border-radius: 18px !important;
        overflow: hidden;
        transition: transform 0.28s cubic-bezier(.34,1.56,.64,1), box-shadow 0.28s, border-color 0.25s;
        position: relative;
        color: #ffffff !important;
    }
    .player-card:hover {
        transform: translateY(-8px) scale(1.01);
        box-shadow: 0 20px 50px rgba(255,102,0,0.22) !important;
        border-color: rgba(255,102,0,0.45) !important;
    }
    .player-card * { color: inherit; }

    /* Accent bar per role */
    .accent-batsman    { height: 5px; background: linear-gradient(90deg, #3b82f6, #60a5fa); }
    .accent-bowler     { height: 5px; background: linear-gradient(90deg, #ef4444, #f87171); }
    .accent-allrounder { height: 5px; background: linear-gradient(90deg, #22c55e, #4ade80); }
    .accent-keeper     { height: 5px; background: linear-gradient(90deg, #a855f7, #c084fc); }

    /* Jersey badge */
    .jersey-badge {
        width: 56px; height: 56px;
        border-radius: 14px;
        background: linear-gradient(135deg, #FF6600, #ff8c42);
        display: flex; align-items: center; justify-content: center;
        font-size: 1.2rem; font-weight: 900; color: #fff !important;
        box-shadow: 0 4px 14px rgba(255,102,0,0.45);
        flex-shrink: 0;
    }

    /* Player name */
    .player-name {
        font-size: 1rem;
        font-weight: 700;
        color: #ffffff !important;
        line-height: 1.3;
        margin-bottom: 6px;
    }

    /* Role badges */
    .role-badge {
        font-size: 0.68rem; font-weight: 700;
        padding: 3px 10px; border-radius: 20px;
        letter-spacing: 0.5px; text-transform: uppercase;
        display: inline-block;
    }
    .role-batsman    { background: rgba(59,130,246,0.15); color: #93c5fd !important; border: 1px solid rgba(59,130,246,0.35); }
    .role-bowler     { background: rgba(239,68,68,0.15);  color: #fca5a5 !important; border: 1px solid rgba(239,68,68,0.35); }
    .role-allrounder { background: rgba(34,197,94,0.15);  color: #86efac !important; border: 1px solid rgba(34,197,94,0.35); }
    .role-keeper     { background: rgba(168,85,247,0.15); color: #d8b4fe !important; border: 1px solid rgba(168,85,247,0.35); }
    .overseas-badge {
        font-size: 0.62rem; font-weight: 700; padding: 3px 8px; border-radius: 20px;
        background: rgba(251,191,36,0.12); color: #fcd34d !important;
        border: 1px solid rgba(251,191,36,0.3); letter-spacing: 0.5px; text-transform: uppercase;
    }

    /* Meta info */
    .player-meta { font-size: 0.82rem; color: #9ca3af !important; }
    .player-meta span { color: #d1d5db !important; }

    /* Stat boxes */
    .stat-box {
        background: rgba(255,255,255,0.05);
        border-radius: 10px; padding: 10px 8px; text-align: center; flex: 1;
        border: 1px solid rgba(255,255,255,0.06);
    }
    .stat-box .val { font-size: 1.1rem; font-weight: 800; color: #ffffff !important; display: block; }
    .stat-box .lbl { font-size: 0.62rem; color: #9ca3af !important; text-transform: uppercase; letter-spacing: 0.8px; margin-top: 2px; display: block; }

    /* Bowling style */
    .bowling-info { font-size: 0.78rem; color: #6b7280 !important; }
    .bowling-info span { color: #9ca3af !important; }

    /* Footer row */
    .card-footer-row { border-top: 1px solid rgba(255,255,255,0.07); padding-top: 14px; }
    .team-label { font-size: 0.78rem; color: #6b7280 !important; }
    .team-label span { color: #9ca3af !important; }

    /* Edit button */
    .edit-btn {
        background: rgba(255,102,0,0.1);
        border: 1px solid rgba(255,102,0,0.35);
        color: #FF6600 !important;
        border-radius: 8px;
        font-size: 0.78rem; font-weight: 600;
        padding: 5px 14px;
        transition: all 0.2s; text-decoration: none;
    }
    .edit-btn:hover {
        background: #FF6600; color: #fff !important;
        border-color: #FF6600; transform: translateY(-1px);
    }

    /* Filter card */
    .filter-card { background: rgba(255,255,255,0.03) !important; border: 1px solid rgba(255,255,255,0.08) !important; }
    .player-count-chip {
        background: rgba(255,102,0,0.15); color: #FF6600 !important;
        border: 1px solid rgba(255,102,0,0.3);
        border-radius: 20px; padding: 3px 14px;
        font-size: 0.82rem; font-weight: 700;
    }

    /* Empty state */
    .empty-state { padding: 80px 0; text-align: center; color: #9ca3af !important; }
    .empty-state i { font-size: 4rem; color: rgba(255,102,0,0.3) !important; margin-bottom: 16px; display: block; }
    .empty-state h5 { color: #ffffff !important; }
</style>

<div class="container my-5">

    <!-- Page Header -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1">
                <i class="bi bi-people-fill text-srh-orange me-2"></i>Player Roster
            </h2>
            <p class="mb-0" style="color:#9ca3af; font-size:0.875rem;">Sunrisers Hyderabad — IPL 2026 Squad</p>
        </div>
        <a href="/players/add" class="btn btn-srh-orange">
            <i class="bi bi-plus-circle me-1"></i>Add Player
        </a>
    </div>

    <!-- Success Message -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show mb-4" role="alert">
            <i class="bi bi-check-circle-fill me-2"></i>${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <!-- Search & Filter -->
    <div class="card filter-card mb-4">
        <div class="card-body py-3 px-4">
            <form action="/players" method="get" class="row g-3 align-items-end">
                <div class="col-md-5">
                    <label for="searchName" class="form-label">Search Player</label>
                    <div class="input-group">
                        <input type="text" class="form-control" id="searchName" name="searchName"
                               value="${searchName}" placeholder="e.g. Travis Head...">
                        <span class="input-group-text"
                              style="background:rgba(255,255,255,0.05);border:1px solid rgba(255,255,255,0.1);border-left:none;color:#9ca3af;">
                            <i class="bi bi-search"></i>
                        </span>
                    </div>
                </div>
                <div class="col-md-4">
                    <label for="roleFilter" class="form-label">Filter by Role</label>
                    <select class="form-select" id="roleFilter" name="roleFilter">
                        <option value="">All Roles</option>
                        <option value="Batsman"       ${roleFilter == 'Batsman'       ? 'selected' : ''}>🏏 Batsman</option>
                        <option value="Bowler"        ${roleFilter == 'Bowler'        ? 'selected' : ''}>⚡ Bowler</option>
                        <option value="All-Rounder"   ${roleFilter == 'All-Rounder'   ? 'selected' : ''}>🌟 All-Rounder</option>
                        <option value="Wicket Keeper" ${roleFilter == 'Wicket Keeper' ? 'selected' : ''}>🧤 Wicket Keeper</option>
                    </select>
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-srh-orange w-100">Apply</button>
                </div>
                <div class="col-md-1">
                    <a href="/players" class="btn btn-secondary w-100" title="Clear filters">
                        <i class="bi bi-x-lg"></i>
                    </a>
                </div>
            </form>
        </div>
    </div>

    <!-- Player Count -->
    <c:if test="${not empty players}">
        <div class="d-flex align-items-center gap-2 mb-4">
            <span class="player-count-chip">${players.size()} Players</span>
            <span style="color:#6b7280; font-size:0.82rem;">in current results</span>
        </div>
    </c:if>

    <!-- ===== PLAYER CARDS GRID ===== -->
    <c:choose>
        <c:when test="${not empty players}">
            <div class="row g-4">
                <c:forEach var="player" items="${players}">
                    <div class="col-xl-4 col-lg-6 col-md-6">
                        <div class="card player-card h-100">

                            <%-- Role-based top accent bar using CSS classes --%>
                            <c:choose>
                                <c:when test="${player.role == 'Batsman'}">
                                    <div class="accent-batsman"></div>
                                </c:when>
                                <c:when test="${player.role == 'Bowler'}">
                                    <div class="accent-bowler"></div>
                                </c:when>
                                <c:when test="${player.role == 'All-Rounder'}">
                                    <div class="accent-allrounder"></div>
                                </c:when>
                                <c:otherwise>
                                    <div class="accent-keeper"></div>
                                </c:otherwise>
                            </c:choose>

                            <div class="card-body p-4">

                                <%-- Header: jersey + name + role --%>
                                <div class="d-flex align-items-start gap-3 mb-3">
                                    <div class="jersey-badge">#${player.jerseyNumber}</div>
                                    <div class="flex-grow-1">
                                        <div class="player-name">${player.playerName}</div>
                                        <div class="d-flex align-items-center gap-2 flex-wrap mt-1">
                                            <c:choose>
                                                <c:when test="${player.role == 'Batsman'}">
                                                    <span class="role-badge role-batsman">🏏 Batsman</span>
                                                </c:when>
                                                <c:when test="${player.role == 'Bowler'}">
                                                    <span class="role-badge role-bowler">⚡ Bowler</span>
                                                </c:when>
                                                <c:when test="${player.role == 'All-Rounder'}">
                                                    <span class="role-badge role-allrounder">🌟 All-Rounder</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="role-badge role-keeper">🧤 Wicket Keeper</span>
                                                </c:otherwise>
                                            </c:choose>
                                            <c:if test="${player.nationality != 'India'}">
                                                <span class="overseas-badge">Overseas</span>
                                            </c:if>
                                        </div>
                                    </div>
                                </div>

                                <%-- Meta: nationality & age --%>
                                <div class="d-flex gap-4 mb-3 player-meta">
                                    <div><i class="bi bi-geo-alt me-1"></i><span>${player.nationality}</span></div>
                                    <div><i class="bi bi-person me-1"></i><span>Age ${player.age}</span></div>
                                </div>

                                <%-- Stat boxes --%>
                                <div class="d-flex gap-2 mb-3">
                                    <div class="stat-box">
                                        <span class="val">${player.matchesPlayed}</span>
                                        <span class="lbl">Matches</span>
                                    </div>
                                    <div class="stat-box">
                                        <span class="val" style="font-size:0.78rem;">${player.battingStyle}</span>
                                        <span class="lbl">Batting</span>
                                    </div>
                                </div>

                                <%-- Bowling style --%>
                                <c:if test="${player.bowlingStyle != 'None' && not empty player.bowlingStyle}">
                                    <div class="bowling-info mb-3">
                                        <i class="bi bi-arrow-clockwise me-1"></i>Bowling: <span>${player.bowlingStyle}</span>
                                    </div>
                                </c:if>

                                <%-- Footer row --%>
                                <div class="d-flex justify-content-between align-items-center card-footer-row">
                                    <div class="team-label">
                                        <i class="bi bi-shield me-1"></i><span>SRH</span>
                                    </div>
                                    <a href="/players/edit/${player.id}" class="edit-btn">
                                        <i class="bi bi-pencil me-1"></i>Edit
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card">
                <div class="card-body empty-state">
                    <i class="bi bi-person-x"></i>
                    <h5 class="fw-bold mb-2">No Players Found</h5>
                    <p class="mb-4">No players match your current search or filter criteria.</p>
                    <a href="/players" class="btn btn-srh-outline me-2">Clear Filters</a>
                    <a href="/players/add" class="btn btn-srh-orange">Add New Player</a>
                </div>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<jsp:include page="footer.jsp" />

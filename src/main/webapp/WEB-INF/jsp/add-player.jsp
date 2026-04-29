<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="navbar.jsp" />

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow">
                <div class="card-header fs-5">
                    <i class="bi bi-person-plus-fill"></i> Add New Player
                </div>
                <div class="card-body p-4">
                    
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger"><i class="bi bi-exclamation-triangle-fill"></i> ${errorMessage}</div>
                    </c:if>

                    <form:form action="/players/add" method="post" modelAttribute="player" class="row g-3">
                        
                        <div class="col-md-6">
                            <label class="form-label">Player Name</label>
                            <form:input path="playerName" class="form-control" placeholder="e.g. David Warner"/>
                            <form:errors path="playerName" cssClass="text-danger small" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Jersey Number</label>
                            <form:input path="jerseyNumber" type="number" class="form-control" placeholder="e.g. 31"/>
                            <form:errors path="jerseyNumber" cssClass="text-danger small" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Role</label>
                            <form:select path="role" class="form-select">
                                <form:option value="" label="-- Select Role --"/>
                                <form:option value="Batsman" label="Batsman"/>
                                <form:option value="Bowler" label="Bowler"/>
                                <form:option value="All-Rounder" label="All-Rounder"/>
                                <form:option value="Wicket Keeper" label="Wicket Keeper"/>
                            </form:select>
                            <form:errors path="role" cssClass="text-danger small" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Nationality</label>
                            <form:input path="nationality" class="form-control" placeholder="e.g. Australia"/>
                            <form:errors path="nationality" cssClass="text-danger small" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Age</label>
                            <form:input path="age" type="number" class="form-control" placeholder="e.g. 30"/>
                            <form:errors path="age" cssClass="text-danger small" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Matches Played</label>
                            <form:input path="matchesPlayed" type="number" class="form-control" placeholder="e.g. 100"/>
                            <form:errors path="matchesPlayed" cssClass="text-danger small" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Batting Style</label>
                            <form:select path="battingStyle" class="form-select">
                                <form:option value="" label="-- Select Batting Style --"/>
                                <form:option value="Right-hand bat" label="Right-hand bat"/>
                                <form:option value="Left-hand bat" label="Left-hand bat"/>
                            </form:select>
                            <form:errors path="battingStyle" cssClass="text-danger small" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">Bowling Style</label>
                            <form:input path="bowlingStyle" class="form-control" placeholder="e.g. Right-arm fast"/>
                            <form:errors path="bowlingStyle" cssClass="text-danger small" />
                        </div>

                        <div class="col-12">
                            <label class="form-label">Team</label>
                            <form:select path="team.id" class="form-select">
                                <form:options items="${teams}" itemValue="id" itemLabel="teamName" />
                            </form:select>
                            <form:errors path="team" cssClass="text-danger small" />
                        </div>

                        <div class="col-12 mt-4 d-flex gap-2 justify-content-end">
                            <a href="/players" class="btn btn-secondary">Cancel</a>
                            <button type="submit" class="btn btn-srh-orange">Save Player</button>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="footer.jsp" />

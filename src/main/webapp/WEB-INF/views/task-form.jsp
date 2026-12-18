<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>WorkZen | Create Task</title><link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/images/logo.svg">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>
<div class="app">

    <aside class="sidebar"><div class="logo"><img class="logo-mark" src="${pageContext.request.contextPath}/images/logo.svg" alt="WorkZen logo"><div class="logo-text"><span>Work<b>Zen</b></span><small>Task Tracker</small></div></div><div class="nav-label">WORKSPACE</div><nav class="nav"><a href="${pageContext.request.contextPath}/workzen/dashboard"><svg viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7" rx="1.5"/><rect x="14" y="3" width="7" height="7" rx="1.5"/><rect x="14" y="14" width="7" height="7" rx="1.5"/><rect x="3" y="14" width="7" height="7" rx="1.5"/></svg><span>Overview</span></a><a class="active" href="${pageContext.request.contextPath}/workzen/tasks"><svg viewBox="0 0 24 24"><path d="M9 11l3 3L22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></svg><span>Tasks</span></a><a href="${pageContext.request.contextPath}/workzen/projects"><svg viewBox="0 0 24 24"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"/></svg><span>Projects</span></a><c:if test="${sessionScope.role == 'ADMIN'}"><a href="${pageContext.request.contextPath}/workzen/team"><svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg><span>Team members</span></a></c:if></nav><div class="sidebar-bottom"><form action="${pageContext.request.contextPath}/logout" method="post"><button type="submit"><svg viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="M16 17l5-5-5-5"/><path d="M21 12H9"/></svg><span>Sign out</span></button></form></div></aside>

    <main class="main">

        <header class="topbar">
            <div>
                <h1>Create a task</h1>
                <p>Plan clearly. Work together. Deliver better.</p>
            </div>

            <div class="user-chip">
                ● &nbsp;
                <c:out value="${sessionScope.fullname}" />
                ·
                <c:out value="${sessionScope.role}" />
            </div>
        </header>

        <c:if test="${not empty error}">
            <div class="error">
                <c:out value="${error}" />
            </div>
        </c:if>

        <section class="panel">

            <form method="post"
                  action="${pageContext.request.contextPath}/workzen/tasks">

                <input type="hidden" name="action"
                       value="createTask">

                <div class="form-grid">

                    <div class="wide">
                        <label>Task title</label>
                        <input type="text"
                               name="title"
                               required
                               maxlength="150"
                               placeholder="e.g. Prepare product launch plan">
                    </div>

                    <div class="wide">
                        <label>Description</label>
                        <textarea name="description" rows="3" placeholder="Describe what needs to be done..."></textarea>
                    </div>

                    <div><label for="projectName">Project</label><input id="projectName" type="text" name="projectName" list="projectOptions" required maxlength="150" autocomplete="off" placeholder="Select or type a project name"><datalist id="projectOptions"><c:forEach var="p" items="${projects}"><option value="<c:out value='${p.name}' />"></option></c:forEach></datalist><p class="field-hint"><c:choose><c:when test="${empty projects}">No projects yet — type a name and it will be created automatically.</c:when><c:otherwise>Pick an existing project, or type a new name to create it.</c:otherwise></c:choose></p></div>

                    <div>
                        <label>Assign to</label>
                        <select name="assignedTo" required>
                            <c:forEach var="m" items="${users}">
                                <option value="${m.id}">
                                    <c:out value="${m.fullName}" />
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div>
                        <label>Priority</label>
                        <select name="priority">
                            <option value="LOW">LOW</option>
                            <option value="MEDIUM" selected>MEDIUM</option>
                            <option value="HIGH">HIGH</option>
                        </select>
                    </div>

                    <div>
                        <label>Due date</label>
                        <input type="date" name="dueDate" required>
                    </div>

                </div>

                <div class="form-actions">
                    <button class="btn primary" type="submit">
                        Assign task
                    </button>

                    <a class="btn secondary"
                       href="${pageContext.request.contextPath}/workzen/tasks">
                        Cancel
                    </a>
                </div>

            </form>

        </section>

    </main>
</div>
</body>
</html>

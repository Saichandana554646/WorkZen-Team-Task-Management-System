<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>WorkZen | Task Management</title><link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/images/logo.svg">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>
<div class="app">

    <aside class="sidebar"><div class="logo"><img class="logo-mark" src="${pageContext.request.contextPath}/images/logo.svg" alt="WorkZen logo"><div class="logo-text"><span>Work<b>Zen</b></span><small>Task Tracker</small></div></div><div class="nav-label">WORKSPACE</div><nav class="nav"><a href="${pageContext.request.contextPath}/workzen/dashboard"><svg viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7" rx="1.5"/><rect x="14" y="3" width="7" height="7" rx="1.5"/><rect x="14" y="14" width="7" height="7" rx="1.5"/><rect x="3" y="14" width="7" height="7" rx="1.5"/></svg><span>Overview</span></a><a class="active" href="${pageContext.request.contextPath}/workzen/tasks"><svg viewBox="0 0 24 24"><path d="M9 11l3 3L22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></svg><span>Tasks</span></a><a href="${pageContext.request.contextPath}/workzen/projects"><svg viewBox="0 0 24 24"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"/></svg><span>Projects</span></a><c:if test="${sessionScope.role == 'ADMIN'}"><a href="${pageContext.request.contextPath}/workzen/team"><svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg><span>Team members</span></a></c:if></nav><div class="sidebar-bottom"><form action="${pageContext.request.contextPath}/logout" method="post"><button type="submit"><svg viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="M16 17l5-5-5-5"/><path d="M21 12H9"/></svg><span>Sign out</span></button></form></div></aside>

    <main class="main">

        <header class="topbar">
            <div>
                <h1>Task management</h1>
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

        <div class="toolbar">
            <p class="muted-small">
                Track assignments, deadlines and progress.
            </p>

            <c:if test="${sessionScope.role == 'ADMIN'}">
                <a class="btn primary"
                   href="${pageContext.request.contextPath}/workzen/task-form">
                    + Create task
                </a>
            </c:if>
        </div>

        <section class="panel">

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Task</th>
                            <th>Project</th>
                            <th>Assigned to</th>
                            <th>Due date</th>
                            <th>Priority</th>
                            <th>Status / Progress</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach var="t" items="${tasks}">
                            <tr>

                                <td>
                                    <b><c:out value="${t.title}" /></b>
                                    <br>
                                    <span class="muted-small">
                                        <c:out value="${t.description}" />
                                    </span>
                                </td>

                                <td><c:out value="${t.projectName}" /></td>
                                <td><c:out value="${t.assigneeName}" /></td>
                                <td><c:out value="${t.dueDate}" /></td>

                                <td>
                                    <span class="pill ${t.priority == 'HIGH' ? 'red' : (t.priority == 'MEDIUM' ? 'orange' : 'green')}">
                                        <c:out value="${t.priority}" />
                                    </span>
                                </td>

                                <td>
                                    <c:choose>

                                        <c:when test="${sessionScope.role == 'ADMIN'}">
                                            <span class="pill ${t.status == 'DONE' ? 'green' : (t.status == 'IN_PROGRESS' ? 'cyan' : 'orange')}"><c:out value="${t.status}" /></span><div class="progress" style="margin-top:8px"><span style="width:${t.progress}%"></span></div><small class="muted-small">${t.progress}% complete</small>
                                        </c:when>

                                        <c:otherwise>
                                            <form method="post"
                                                  action="${pageContext.request.contextPath}/workzen/tasks">

                                                <input type="hidden"
                                                       name="action"
                                                       value="updateTask">

                                                <input type="hidden"
                                                       name="id"
                                                       value="${t.id}">

                                                <select name="status">
                                                    <option value="TODO"
                                                        ${t.status == 'TODO' ? 'selected' : ''}>
                                                        TODO
                                                    </option>

                                                    <option value="IN_PROGRESS"
                                                        ${t.status == 'IN_PROGRESS' ? 'selected' : ''}>
                                                        IN_PROGRESS
                                                    </option>

                                                    <option value="DONE"
                                                        ${t.status == 'DONE' ? 'selected' : ''}>
                                                        DONE
                                                    </option>
                                                </select>

                                                <input type="number"
                                                       name="progress"
                                                       min="0"
                                                       max="100"
                                                       value="${t.progress}"
                                                       style="margin-top: 5px;">

                                                <button class="btn secondary"
                                                        type="submit"
                                                        style="margin-top: 5px;">
                                                    Update
                                                </button>

                                            </form>
                                        </c:otherwise>

                                    </c:choose>
                                </td>

                                <td>
                                    <c:if test="${sessionScope.role == 'ADMIN'}">
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/workzen/tasks"
                                              onsubmit="return confirm('Delete this task?')">

                                            <input type="hidden"
                                                   name="action"
                                                   value="deleteTask">

                                            <input type="hidden"
                                                   name="id"
                                                   value="${t.id}">

                                            <button class="btn danger" type="submit">
                                                Delete
                                            </button>
                                        </form>
                                    </c:if>
                                </td>

                            </tr>
                        </c:forEach>

                        <c:if test="${empty tasks}">
                            <tr>
                                <td colspan="7" class="empty">
                                    No tasks found.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>

        </section>

    </main>
</div>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>WorkZen | Projects</title><link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/images/logo.svg">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>
<div class="app">

    <aside class="sidebar"><div class="logo"><img class="logo-mark" src="${pageContext.request.contextPath}/images/logo.svg" alt="WorkZen logo"><div class="logo-text"><span>Work<b>Zen</b></span><small>Task Tracker</small></div></div><div class="nav-label">WORKSPACE</div><nav class="nav"><a href="${pageContext.request.contextPath}/workzen/dashboard"><svg viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7" rx="1.5"/><rect x="14" y="3" width="7" height="7" rx="1.5"/><rect x="14" y="14" width="7" height="7" rx="1.5"/><rect x="3" y="14" width="7" height="7" rx="1.5"/></svg><span>Overview</span></a><a href="${pageContext.request.contextPath}/workzen/tasks"><svg viewBox="0 0 24 24"><path d="M9 11l3 3L22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></svg><span>Tasks</span></a><a class="active" href="${pageContext.request.contextPath}/workzen/projects"><svg viewBox="0 0 24 24"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"/></svg><span>Projects</span></a><c:if test="${sessionScope.role == 'ADMIN'}"><a href="${pageContext.request.contextPath}/workzen/team"><svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg><span>Team members</span></a></c:if></nav><div class="sidebar-bottom"><form action="${pageContext.request.contextPath}/logout" method="post"><button type="submit"><svg viewBox="0 0 24 24"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="M16 17l5-5-5-5"/><path d="M21 12H9"/></svg><span>Sign out</span></button></form></div></aside>

    <main class="main">

        <header class="topbar">
            <div>
                <h1>Projects</h1>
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

        <c:if test="${sessionScope.role == 'ADMIN'}">
            <section class="panel">

                <div class="panel-head">
                    <h2>Create project</h2>
                </div>

                <form method="post"
                      action="${pageContext.request.contextPath}/workzen/projects">

                    <input type="hidden" name="action"
                           value="createProject">

                    <div class="form-grid">

                        <div>
                            <label>Project name</label>
                            <input type="text" name="name" required>
                        </div>

                        <div>
                            <label>Target date</label>
                            <input type="date" name="dueDate" required>
                        </div>

                        <div class="wide">
                            <label>Description</label>
                            <textarea name="description" rows="2"></textarea>
                        </div>

                    </div>

                    <div class="form-actions">
                        <button class="btn primary" type="submit">
                            Create project
                        </button>
                    </div>

                </form>
            </section>
        </c:if>

        <section class="panel">

            <div class="panel-head">
                <h2>All projects</h2>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Project</th>
                            <th>Description</th>
                            <th>Owner</th>
                            <th>Due date</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach var="p" items="${projects}">
                            <tr>
                                <td>
                                    <b><c:out value="${p.name}" /></b>
                                </td>

                                <td><c:out value="${p.description}" /></td>
                                <td><c:out value="${p.ownerName}" /></td>
                                <td><c:out value="${p.dueDate}" /></td>

                                <td>
                                    <span class="pill green">
                                        <c:out value="${p.status}" />
                                    </span>
                                </td>

                                <td>
                                    <c:if test="${sessionScope.role == 'ADMIN'}">
                                        <form method="post"
                                              action="${pageContext.request.contextPath}/workzen/projects"
                                              onsubmit="return confirm('Delete this project?')">

                                            <input type="hidden" name="action"
                                                   value="deleteProject">

                                            <input type="hidden" name="id"
                                                   value="${p.id}">

                                            <button class="btn danger" type="submit">
                                                Delete
                                            </button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>

                        <c:if test="${empty projects}">
                            <tr>
                                <td colspan="6" class="empty">
                                    No projects created yet.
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

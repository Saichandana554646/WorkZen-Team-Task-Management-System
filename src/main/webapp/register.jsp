<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>WorkZen | Register</title><link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/images/logo.svg">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="auth-bg">
    <div class="auth-card">
        <div class="auth-logo"><img src="${pageContext.request.contextPath}/images/logo.svg" alt="WorkZen logo"><span>Work<b>Zen</b></span></div>

        <h1>Create your account</h1>
        <p class="muted">Join your team on WorkZen.</p>

        <c:if test="${not empty error}">
            <div class="error">
                <c:out value="${error}" />
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register"
              method="post">

            <label>Full name</label>
            <input type="text" name="fullName"
                   required minlength="3">

            <label>Work email</label>
            <input type="email" name="email" required>

            <label>Password</label>
            <input type="password" name="password"
                   required minlength="6">

            <label>Department</label>
            <input type="text" name="department"
                   placeholder="Engineering, Design, Marketing...">

            <button class="btn primary full" type="submit">
                Create account
            </button>
        </form>

        <p class="auth-foot">
            Already registered?
            <a href="${pageContext.request.contextPath}/login.jsp">
                Sign in
            </a>
        </p>
    </div>
</body>
</html>

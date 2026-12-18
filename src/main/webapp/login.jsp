<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>WorkZen | Login</title><link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/images/logo.svg">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
</head>

<body class="auth-bg">
    <div class="auth-card">
        <div class="auth-logo"><img src="${pageContext.request.contextPath}/images/logo.svg" alt="WorkZen logo"><span>Work<b>Zen</b></span></div>

        <h1>Welcome to WorkZen</h1>
        <p class="muted">Sign in to manage your team's work.</p>

        <c:if test="${param.registered == '1'}">
            <div class="success">
                Account created. Please sign in.
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="error">
                <c:out value="${error}" />
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login"
              method="post">

            <label>Email address</label>
            <input type="email" name="email"
                   required placeholder="you@company.com">

            <label>Password</label>
            <input type="password" name="password"
                   required placeholder="Enter your password">

            <button class="btn primary full" type="submit">
                Sign in
            </button>
        </form>

        <p class="auth-foot">
            New to WorkZen?
            <a href="${pageContext.request.contextPath}/register.jsp">
                Create an account
            </a>
        </p>

        <p class="hint">
            Demo administrator: admin@workzen.com / Admin@123
        </p>
    </div>
</body>
</html>

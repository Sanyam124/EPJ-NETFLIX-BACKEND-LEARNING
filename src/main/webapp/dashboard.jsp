<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    String username = (session != null) ? (String) session.getAttribute("username") : null;
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Netflix Dashboard</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body class="dashboard">
    <div class="navbar">
        <div class="netflix-logo">NETFLIX</div>
        <div class="nav-links">
            <a href="#">Home</a>
            <a href="#">TV Shows</a>
            <a href="#">Movies</a>
            <a href="#">My List</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>

    <div class="welcome">
        <h2>Welcome, <%= username %>!</h2>
        <p>Enjoy streaming your favorite shows and movies.</p>
    </div>
</body>
</html>

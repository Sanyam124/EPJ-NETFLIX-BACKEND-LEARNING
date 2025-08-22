<!DOCTYPE html>
<html>
<head>
    <title>Netflix Clone - Login</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body class="auth">
<%
    String error = request.getParameter("error");
    if (error != null) {
%>
    <p style="color: red; text-align:center;">Invalid login, try again!</p>
<%
    }
%>

    <div class="container">
        <h2>Sign In to Netflix</h2>
        <form action="LoginServlet" method="post">
            <label>Email</label><br>
            <input type="email" name="email" required><br>

            <label>Password</label><br>
            <input type="password" name="password" required><br>

            <input type="submit" value="Sign In">
        </form>
        <p>New to Netflix? <a href="signup.jsp">Sign Up now</a></p>
    </div>
</body>
</html>

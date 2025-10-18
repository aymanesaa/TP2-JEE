<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
<h2>Authentification</h2>

<form method="post" action="auth">
    <div>
        <label for="login">name:</label>
        <input type="text" id="login" name="login" required>
    </div>
    <div>
        <label for="password">pass:</label>
        <input type="text" id="password" name="password" required>
    </div>
    <div>
        <button type="submit">log in</button>
    </div>
</form>
</body>
</html>
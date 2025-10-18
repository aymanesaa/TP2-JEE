<%@ page contentType="text/html;charset=UTF-8" %>
<jsp:useBean id="agence" class="com.example.tp.ex3.Agence" scope="session" />

<!DOCTYPE html>
<html>
<head>
    <title>beanshow</title>
</head>
<body>
<h2>current stored attributes:</h2>
<ul>
    <li>Nom : <jsp:getProperty name="agence" property="nom" /></li>
    <li>Ville : <jsp:getProperty name="agence" property="ville" /></li>
    <li>Code Postal : <jsp:getProperty name="agence" property="codePostal" /></li>
</ul>

</body>
</html>

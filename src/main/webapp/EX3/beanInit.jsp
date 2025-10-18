<%@ page contentType="text/html;charset=UTF-8" %>
<jsp:useBean id="agence" class="com.example.tp.ex3.Agence" scope="session" />
<jsp:setProperty name="agence" property="*" />

<!DOCTYPE html>
<html>
<head>
    <title>beaninit</title>
</head>
<body>
<h2>Initialiser une Agence</h2>
<form method="post" action="beanInit.jsp">
    <div>
        <label>Nom :</label>
        <input type="text" name="nom" value="<jsp:getProperty name='agence' property='nom' />" required>
    </div>
    <div>
        <label>Ville :</label>
        <input type="text" name="ville" value="<jsp:getProperty name='agence' property='ville' />" required>
    </div>
    <div>
        <label>Code Postal :</label>
        <input type="text" name="codePostal" value="<jsp:getProperty name='agence' property='codePostal' />" required>
    </div>
    <div>
        <button type="submit">create or update the bean</button>
    </div>
</form>
<h3>current bean attributes :</h3>
<ul>
    <li>Nom : <jsp:getProperty name="agence" property="nom" /></li>
    <li>Ville : <jsp:getProperty name="agence" property="ville" /></li>
    <li>Code Postal : <jsp:getProperty name="agence" property="codePostal" /></li>
</ul>
<a href="beanShow.jsp">go to beanshow.jsp</a>
</body>
</html>

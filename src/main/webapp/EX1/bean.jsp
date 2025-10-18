<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>

<jsp:useBean id="visitorsbean" class="com.example.tp.ex1.VisitorsBean" scope="session" />
<jsp:setProperty name="visitorsbean" property="newName" param="name" />

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bean</title>
</head>
<body>
<h1>visitors</h1>
<p>visitors so far:</p>
<ul>
    <%
        List<String> visitors = visitorsbean.getVisitors();
        for (String v : visitors) {
    %>
    <li><%= v %></li>
    <%
        }
    %>
</ul>

</body>
</html>

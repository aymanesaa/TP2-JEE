<%@ page import="java.util.*" %>
<%
    String name = request.getParameter("name");
    List<String> visitors = (List<String>) application.getAttribute("visitors");
    if (visitors == null) {
        visitors = new ArrayList<>();
        application.setAttribute("visitors", visitors);
    }
    if (name != null && !name.trim().isEmpty()) {
            visitors.add(name.trim());
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Scriplet</title>
</head>
<body>
<h2>visitors</h2>
<p>visitors so far:</p>
<ul>
    <%
        for (String v : visitors) {
    %>
    <li><%= v %></li>
    <%
        }
    %>
</ul>
</body>
</html>

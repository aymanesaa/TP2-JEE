<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>forward</title>
</head>
<body>
<h2>Page Source (ForwardSource.jsp)</h2>
<%
    System.out.println("THIS IS BEFORE WE GO THROUGH WITH THE FORWARD");
%>
<p>before forwarding</p>
<jsp:forward page="ForwardTarget.jsp" />
<%
    System.out.println("THIS IS AFTER THE FORWARD");
%>

<p>THIS TEXT SHALL NOT APPEAR.</p>

</body>
</html>

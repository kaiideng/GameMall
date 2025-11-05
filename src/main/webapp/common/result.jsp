<%--
  Created by IntelliJ IDEA.
  User: 开灯
  Date: 2025/5/12
  Time: 11:37
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <jsp:include page="/common/head.jsp">
        <jsp:param name="title" value="通用结果页面"/>
    </jsp:include>
</head>
<body>
<h2>${requestScope.msg}</h2>
<a href="${requestScope.url}">${requestScope.text}</a>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>订单</title>
    <%@include file="./common/mall-common.jsp" %>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/order-pay.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/order-pay.js"
            type="text/javascript"></script>
    <style>
        .thanks {
            font-size: 80px;
            display: flex;
            justify-content: center;
            align-items: center;
            height: auto;
            margin-top: 150px;
        }
        .pay-complete-btn {
            background-color: #f43f5e; /* 粉色背景 */
            width: 140px; /* 宽度为40px */
            border-radius: 20px; /* 圆角矩形，值为宽度的一半 */
        }
    </style>
</head>
<body>
<div class="mall-body">
    <form class="pay-container"
          action="${pageContext.servletContext.contextPath}/payComplete.action?orderId=${order.id}" method="post">
        <input type="hidden" name="orderId" value="${order.id}"/>
        <div class="thanks">    谢谢！</div>
        <div class="tip-line">订单编号:${order.id}</div>
        <input type="hidden" name="orderId" value="${order.id}"/>
        <button type="submit" class="btn btn-success pay-complete-btn">继续</button>
    </form>
</div>
</body>
</html>

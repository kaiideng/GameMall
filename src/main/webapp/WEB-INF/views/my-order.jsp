
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>我的订单</title>
  <%@include file="./common/mall-common.jsp"%>
  <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/my-order.css">
  <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/my-order.js" type="text/javascript"></script>
</head>
<body>
<%@include file="./common/mall-header.jsp"%>
<div class="mall-body">
  <div class="title">我的订单</div>
  <div class="order-list">
    <c:forEach items="${orderPage.getList()}" var="item">
      <a class="order-item" href="${pageContext.servletContext.contextPath}/order-detail.action?orderId=${item.id}">
        <div class="top-line">
          <div class="order-at">订单时间：${item.createAt}</div>
          <div class="order-price">共消费： ${item.totalPrice} 元</div>
        </div>
        <c:if test="${item.orderItemList.size() > 1}">
          <div class="order-info">订单中包含了 ${item.orderItemList.get(0).gamesInfo.gameName} 等 ${item.totalCount} 件商品</div>
        </c:if>
        <c:if test="${item.orderItemList.size() == 1}">
          <div class="order-info">购买了 ${item.orderItemList.get(0).gamesInfo.gameName}</div>
        </c:if>
        <div class="'order-state order-state-' + ${item.state}">订单状态：${item.state == 0 ? '待支付' : '已完成'}</div>
      </a>
    </c:forEach>
  </div>
  <jsp:include page="./common/common_pager.jsp">
    <jsp:param value="${orderPage.totalPage }" name="totalPage"/>
  </jsp:include>
  <%@include file="./common/mall-footer.jsp"%>
</div>
</body>
</html>

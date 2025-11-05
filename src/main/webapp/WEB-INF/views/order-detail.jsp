<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>订单详情</title>
    <%@include file="./common/mall-common.jsp"%>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/order-detail.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/order-detail.js" type="text/javascript"></script>

    <style>
        /* 全局样式重置与基础设置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-color: #f4f4f4;
            font-family: "Microsoft YaHei", sans-serif;
        }

        /* mall-body 容器样式 */
        .mall-body {
            width: 90%;
            max-width: 1200px;
            margin: 80px auto 20px; /* 增加顶部边距，数值根据header高度调整 */
            background-color: #fff;
            border-radius: 8px;
            padding: 20px;
        }

        /* 表单样式，可根据实际需求调整 */
        form {
            width: 100%;
        }

        /* 购物车项目列表容器 */
        .cart-item-list {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        /* 单个购物车项目样式 */
        .cart-item {
            display: flex;
            align-items: center;
            background-color: #fff;
            border: 1px solid #eee;
            border-radius: 8px;
            padding: 15px;
            gap: 15px;
        }

        /* 复选框样式，可根据UI库调整 */
        .cart-item-checkbox {
            width: 20px;
            height: 20px;
            cursor: pointer;
        }

        /* 游戏封面图样式 */
        .games-img {
            width: 120px;
            height: 160px;
            object-fit: cover;
            border-radius: 4px;
        }

        /* 游戏信息容器 */
        .cart-info {
            display: flex;
            flex-direction: column;
            justify-content: center;
            gap: 5px;
            flex: 1;
        }

        /* 游戏名称样式 */
        .games-name {
            font-size: 16px;
            font-weight: bold;
            color: #333;
        }

        .game-price{
            font-size: 12px;
            font-weight: bold;
            color: #333;
        }

        .date {
            font-size: 12px;
            font-weight: bold;
            color: #333;
            opacity: 0.6;
        }
        /* 操作栏样式 */
        .actions-bar {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* 数量控制区域 */
        .count-control {
            display: flex;
            align-items: center;
            border: 1px solid #ddd;
            border-radius: 4px;
            overflow: hidden;
        }

        .count-control a {
            display: inline-block;
            width: 30px;
            height: 30px;
            line-height: 30px;
            text-align: center;
            background-color: #f9f9f9;
            color: #333;
            text-decoration: none;
            border: none;
            cursor: pointer;
        }

        .count-control a:hover {
            background-color: #eee;
        }

        .count {
            width: 140px;
            text-align: center;
            line-height: 30px;
            border-left: 1px solid #ddd;
            border-right: 1px solid #ddd;
        }

        /* 删除按钮样式 */
        .cart-item-remove-btn {
            text-decoration: none;
            color: #dc3545;
            border-color: #dc3545;
            padding: 4px 10px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }

        .cart-item-remove-btn:hover {
            background-color: #dc3545;
            color: #fff;
        }

        /* 总价相关样式 */
        .total-price {
            text-align: right;
            margin-top: 10px;
            color: #333;
            font-size: 16px;
        }

        /* 操作区域样式 */
        .actions-area {
            text-align: right;
            margin-top: 20px;
        }

        .buy-btn {
            padding: 10px 30px;
            font-size: 16px;
            border-radius: 4px;
            background-color: #28a745;
            color: #fff;
            border: none;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .buy-btn:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
<%@include file="./common/mall-header.jsp"%>
<div class="mall-body">
    <div class="title" th:text="">订单详情 (ID： ${order.id})</div>
    <div class="top-line">
        <div class="order-date">订单时间： ${order.createAt}</div>
        <div class="order-price">共支付 ${order.totalPrice} $</div>
    </div>
    <div class="order-state">收货地址：${order.address}</div>
    <div class="order-state">订单状态： ${order.state == 0 ? '待支付' : '已完成'}</div>
    <div class="items-title">当前订单包含了以下商品：</div>
    <div class="order-item-list">
        <c:forEach items="${order.orderItemList}" var="item">
            <div class="order-item">
                <img class="games-img"
                     src="${pageContext.servletContext.contextPath}/static/images/cover/${item.gamesInfo.gameImg.img}"/>
                <div class="sku-info">
                    <div class="goods-name"> ${item.gamesInfo.gameName}</div>
                    <div class="sku-remark"> ${item.gamesInfo.price}</div>
                </div>
                <div class="count">数量：${item.count}</div>
            </div>
        </c:forEach>
    </div>
</div>
<div class="action-line">
    <c:if test="${order.state == 0}">
        <a type="button" class="btn btn-success"
           href="${pageContext.servletContext.contextPath}/order-pay?orderId=${order.id}">去支付</a>
    </c:if>
</div>
</body>
</html>

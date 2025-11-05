<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>购物车</title>
    <%@include file="./common/mall-common.jsp" %>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/my-cart.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/my-cart.js"
            type="text/javascript"></script>

    <link
            rel="stylesheet"
            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
            integrity="sha512-iecdLmaskl7CVkqkXNQ/ZH/XLlvWZOJyj7Yy7tcenmpD1ypASozpmT/E0iPtmFIB46ZmdtAc9eNBvH0H/ZpiBw=="
            crossorigin="anonymous"
            referrerpolicy="no-referrer"
    />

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
            width: 40px;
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
<%@include file="./common/mall-header.jsp" %>
<div class="mall-body">
    <form action="${pageContext.servletContext.contextPath}/order-confirm.action">
        <div class="cart-item-list">
            <h1>购物车</h1>
            <c:set var="totalPrice" value="0"/>
            <c:forEach items="${CartList}" var="item">
                <c:set var="totalPrice" value="${totalPrice + item.gameInfo.price * item.gameCount}"/>
                <div class="cart-item">
                    <input type="checkbox" name="cartItems" value="${item.id}" class="cart-item-checkbox"/>
                    <img class="games-img"
                         src="${pageContext.servletContext.contextPath}/static/images/cover/${item.gameInfo.gameImg.img}"/>
                    <div class="cart-info">
                        <div class="games-name">${item.gameInfo.gameName}</div>
                        <c:set var="Price" value="${item.gameInfo.price * item.gameCount}"/>
                        <div class="game-price">${Price} $</div>
                        <div class="date">推出日期：${item.gameInfo.releaseDate}</div>
                    </div>
                    <div class="actions-bar">
                        <div class="count-control">

                            <a type="button" class="btn btn-primary btn-sm"
                               href="${pageContext.servletContext.contextPath}/updateCart.action?cartId=${item.id}&count=${(item.gameCount - 1)}"><i class="fa fa-minus"></i>-</a>
                            <div class="count">${item.gameCount}</div>

                            <a type="button" class="btn btn-primary btn-sm"
                               href="${pageContext.servletContext.contextPath}/updateCart.action?cartId=${item.id}&count=${(item.gameCount + 1)}"><i class="fa fa-plus"></i>+</a>
                        </div>

                        <a type="button" class="btn btn-outline-danger cart-item-remove-btn btn-sm"
                           href="${pageContext.servletContext.contextPath}/deleteCart.action?removeId=${item.id}">
                            <i class="fa-solid fa-trash"></i>
                        </a>
                    </div>
                </div>
            </c:forEach>
            <div class="total-price">
                合计：${totalPrice} $
            </div>
        </div>
        <div class="actions-area">
            <button type="submit" class="btn btn-success buy-btn">立即结账</button>
        </div>
    </form>
</div>
<%@include file="./common/mall-footer.jsp" %>
</body>
</html>

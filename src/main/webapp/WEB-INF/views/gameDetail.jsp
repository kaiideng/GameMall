<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <title>${games.gameName}</title>
    <%@ include file="common/mall-common.jsp" %>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/index.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/index.js"
            type="text/javascript"></script>

    <style>
        /* 复用轮播图中类似的全局盒模型设置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* 定义逐渐显现的动画 */
        @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }

        /* 游戏展示容器，模仿轮播图的banner-container思路，实现16:9比例 */
        .game-banner-container {
            width: 100%;
            position: relative;
            padding-top: 56.25%;
            overflow: hidden;
            /* 为容器本身设置动画延迟，让内部元素按顺序显现，可根据需求调整 */
            animation: fadeIn 1s ease-in-out forwards;
            opacity: 0;
        }

        /* 游戏背景图，模仿banner-bg */
        .game-banner-bg {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-size: cover;
            background-position: center;
            opacity: 0;
            animation: fadeIn 1s ease-in-out 0.3s forwards;
        }

        /* 文本容器，模仿banner-text，实现标题覆盖在图片左侧 */
        .game-banner-text {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            padding: 60px 80px;
            color: #fff;
            z-index: 2;
            width: 50%;
            font-family: Arial, sans-serif;
            text-shadow: 2px 2px 6px rgba(0, 0, 0, 0.7);
            left: 0;
            text-align: left;
            opacity: 0;
            animation: fadeIn 1s ease-in-out 0.6s forwards;
        }

        .game-banner-text h2 {
            font-size: 6rem;
            margin-bottom: 20px;
            font-weight: 300;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .developer {
            font-size: 1.5rem;
            color: #ffffff;
        }

        .price {
            font-size: 2.5rem;
            color: #ffffff;
            font-weight: 400;
        }

        .game-banner-container {
            width: 100%;
            position: relative;
            padding-top: 56.25%;
            overflow: hidden;
            animation: fadeIn 1s ease-in-out forwards;
            opacity: 0;
        }

        .game-banner-bg {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-size: cover;
            background-position: center;
            opacity: 0;
            animation: fadeIn 1s ease-in-out 0.3s forwards;
        }

        /* 新增渐变伪元素，实现黑色渐变覆盖 */
        .game-banner-container::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            /* 黑色到透明的线性渐变，从上方开始往下渐隐 */
            background: linear-gradient(to bottom, rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.2));
            z-index: 1; /* 保证在背景图之上、文本之下 */
        }

        .game-banner-text {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            padding: 60px 80px;
            color: #fff;
            z-index: 2; /* 文本层级最高，确保显示在渐变和背景图之上 */
            width: 50%;
            font-family: Arial, sans-serif;
            text-shadow: 2px 2px 6px rgba(0, 0, 0, 0.7);
            left: 0;
            text-align: left;
            opacity: 0;
            animation: fadeIn 1s ease-in-out 0.6s forwards;
        }

        .add-to-cart-btn {
            display: inline-block;
            background-color: #FF4500;
            color: #FFFFFF;
            font-size: 18px;
            padding: 10px 30px;
            border-radius: 30px;
            text-decoration: none;
            transition: background-color 0.3s ease;
        }

        .add-to-cart-btn:hover {
            background-color: #E63900; /* 鼠标悬停时稍微变暗 */
            color: #CCCCCC; /* 明确指定字体颜色为白色 */
        }

        .favorite-btn {
            display: inline-block;
            width: 40px;
            height: 40px;
            border: 1px solid #CCCCCC;
            border-radius: 50%;
            background-color: transparent;
            color: #CCCCCC;
            font-size: 18px;
            line-height: 40px;
            text-align: center;
            margin-left: 20px;
            transition: border-color 0.3s ease, color 0.3s ease;
        }

        .favorite-btn:hover {
            border-color: #FF4500;
            color: #E63900; /* 明确指定字体颜色为白色 */
        }

        .platform {
            font-size: 1rem;
            color: #ffffff;
            font-weight: 400;
            display: inline-block;
        }

        .platformvalue {
            font-size: 1rem;
            color: #ffffff;
            font-weight: 400;
            border: 1px solid #ffffff;
            padding: 3px 6px;
            display: inline-block;
            margin-left: 10px; /* 可选：两者之间留点间距 */
        }


    </style>
</head>
<body>
<%@ include file="common/mall-header.jsp" %>

<div class="mall-body" style="width: 100%; max-width: 100%; margin: 0; padding: 0;">
    <div class="game-banner-container">
        <!-- 游戏背景图，使用单个游戏的图片 -->
        <div class="game-banner-bg"
             style="background-image: url('${pageContext.servletContext.contextPath}/static/images/detail/${games.gameImg.img2}')"></div>
        <!-- 文本容器，展示游戏名称和类型等 -->
        <div class="game-banner-text">
            <h2>${games.chineseName}</h2>
            <p class="developer">${games.developer}</p>

            <c:set var="now" value="<%=new java.util.Date()%>"/>
            <fmt:parseDate value="${games.releaseDate}" pattern="yyyy-MM-dd" var="gameDate"/>

            <c:if test="${gameDate.compareTo(now) > 0}">
                <p class="developer">发布时间: ${games.releaseDate}</p>
            </c:if>

            <c:if test="${gameDate.compareTo(now) <= 0}">
                <p class="platform">现已登陆</p>
                <p class="platformvalue">${games.platform}</p>
                <p class="price">USD${games.price}$</p>
            </c:if>

            <div class="actions-area">
                <c:set var="now" value="<%=new java.util.Date()%>"/>
                <fmt:parseDate value="${games.releaseDate}" pattern="yyyy-MM-dd" var="gameDate"/>

                <c:if test="${gameDate.compareTo(now) > 0}">
                    <button class="add-to-cart-btn">敬请期待</button>
                </c:if>

                <c:if test="${gameDate.compareTo(now) <= 0}">
                    <button id="addToCartButton" class="add-to-cart-btn" data-game-id="${games.gameId}">添加到购物车
                    </button>
                    <button id="addToHeartButton" class="favorite-btn" data-game-id="${games.gameId}"><i class="fa fa-heart"></i></button>
                </c:if>
            </div>

            <script>$(document).ready(function () {
                $('#addToCartButton').on('click', function () {
                    var gameId = $(this).data('game-id');
                    $.ajax({
                        url: '${pageContext.servletContext.contextPath}/addCart.action',
                        type: 'POST',
                        data: {addCartGameId: gameId},
                        success: function (response) {
                            alert('商品已成功添加到购物车');
                            console.log(response);
                        },
                        error: function (xhr, status, error) {
                            alert('添加商品到购物车失败: ' + error);
                            console.error('AJAX Error:', xhr.status, xhr.statusText, error);
                        }
                    });
                });
            });
            </script>

            <script>$(document).ready(function () {
                $('#addToHeartButton').on('click', function () {
                    var gameId = $(this).data('game-id');
                    $.ajax({
                        url: '${pageContext.servletContext.contextPath}/addHeart.action',
                        type: 'POST',
                        data: {addHeartGameId: gameId},
                        success: function (response) {
                            alert('商品已成功添加到心愿单');
                            console.log(response);
                        },
                        error: function (xhr, status, error) {
                            alert('添加商品到心愿单失败: ' + error);
                            console.error('AJAX Error:', xhr.status, xhr.statusText, error);
                        }
                    });
                });
            });
            </script>

        </div>
    </div>
</div>
<%@ include file="common/mall-footer.jsp" %>
</body>
</html>
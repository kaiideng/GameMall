<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <%@ include file="common/mall-common.jsp" %>
    <!-- 引入公共样式 -->
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/index.css">
    <!-- 自定义交互样式 -->
    <style>
        .games-area1 {
            display: block;
            flex-wrap: wrap;
            gap: 20px; /* 游戏项间距 */
        }
        .games-area {
            display: flex;
            flex-direction: column; /* 纵向排列 */
            gap: 20px; /* 每个日期区段之间的间距 */
        }

        .date-section {
            display: flex;
            flex-direction: column; /* 日期和游戏项纵向排列 */
        }

        .games-month {
            display: flex;
            flex-wrap: wrap;
            gap: 20px; /* 游戏项之间的间距 */
        }
        .games-item {
            width: 200px; /* 游戏项宽度，可调整 */
            text-align: center;
            transition: all 0.3s ease; /* 动画过渡 */
            text-decoration: none;
            color: #000;
            opacity: 1; /* 默认不透明 */
        }
        .games-img {
            overflow: hidden; /* 防止图片溢出 */
            position: relative; /* 为遮罩层定位 */
        }
        .games-img img {
            width: 100%;
            height: auto;
            display: block;
            transition: all 0.3s ease; /* 图片过渡效果 */
        }

        /* 当前悬停项样式 */
        .games-item.active {
            transform: scale(1.05);
            z-index: 1;
            opacity: 1 !important; /* 确保当前项完全不透明 */
        }

        /* 其他项在有活跃项时的样式 */
        .games-area.has-active .games-item:not(.active) {
            opacity: 0.6; /* 非活跃项透明度降低 */
        }

        .games-gameName {
            margin-top: 8px;
            font-weight: bold;
        }
        .date-text {
            font-size: 24px;     /* 字体大小 */
            font-weight: bold;   /* 字体加粗 */
            color: #f43f5e;         /* 文字颜色（深灰色） */
        }

    </style>
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/index.js"
            type="text/javascript"></script>
</head>
<body>
<%@ include file="common/mall-header.jsp" %>

<div class="mall-body">
    <div class="games-area" id="gamesArea">
        <div class="date-section">
            <div class="date-text">2025-04</div>
            <div class="games-month">
                <c:forEach items="${games}" var="game">
                    <c:if test="${game.releaseDate > '2025-04-01' && game.releaseDate < '2025-05-01'}">

                        <a class="games-item" href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=${game.gameId}">
                            <div class="games-img">
                                <img src="${pageContext.servletContext.contextPath}/static/images/cover/${game.gameImg.img}">
                            </div>
                            <div class="games-gameName">${game.gameName}</div>
                        </a>
                    </c:if>
                </c:forEach>
            </div>
        </div>
        <!-- 第一个时间段 -->
        <div class="date-section">
            <div class="date-text">2025-05</div>
            <div class="games-month">
                <c:forEach items="${games}" var="game">
                    <c:if test="${game.releaseDate > '2025-05-01' && game.releaseDate < '2025-06-01'}">

                        <a class="games-item" href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=${game.gameId}">
                            <div class="games-img">
                                <img src="${pageContext.servletContext.contextPath}/static/images/cover/${game.gameImg.img}">
                            </div>
                            <div class="games-gameName">${game.gameName}</div>
                        </a>
                    </c:if>
                </c:forEach>
            </div>
        </div>

        <div class="date-section">
            <div class="date-text">2025-06</div>
            <div class="games-month">
                <c:forEach items="${games}" var="game">
                    <c:if test="${game.releaseDate > '2025-05-31' && game.releaseDate < '2025-07-01'}">
                        <a class="games-item" href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=${game.gameId}">
                            <div class="games-img">
                                <img src="${pageContext.servletContext.contextPath}/static/images/cover/${game.gameImg.img}">
                            </div>
                            <div class="games-gameName">${game.gameName}</div>
                        </a>
                    </c:if>
                </c:forEach>
            </div>
        </div>

        <div class="date-section">
            <div class="date-text">2025-07</div>
            <div class="games-month">
                <c:forEach items="${games}" var="game">
                    <c:if test="${game.releaseDate > '2025-06-31' && game.releaseDate < '2025-08-01'}">
                        <a class="games-item" href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=${game.gameId}">
                            <div class="games-img">
                                <img src="${pageContext.servletContext.contextPath}/static/images/cover/${game.gameImg.img}">
                            </div>
                            <div class="games-gameName">${game.gameName}</div>
                        </a>
                    </c:if>
                </c:forEach>
            </div>
        </div>
    </div>
</div>

    </div>
    <script type="text/javascript">
        $(function() {
            // 加载头部
            $("#header").load("../common/mall-header.html");

            // 获取游戏区域和所有游戏项
            const gamesArea = document.getElementById('gamesArea');
            const gameItems = document.querySelectorAll('.games-item');

            // 为每个游戏项添加事件监听
            gameItems.forEach(item => {
                item.addEventListener('mouseenter', () => {
                    // 移除所有游戏项的活跃状态
                    gameItems.forEach(i => i.classList.remove('active'));
                    // 为当前项添加活跃状态
                    item.classList.add('active');
                    // 为游戏区域添加有活跃项的标记
                    gamesArea.classList.add('has-active');
                });
            });

            // 鼠标离开游戏区域时，重置所有状态
            gamesArea.addEventListener('mouseleave', () => {
                gameItems.forEach(i => i.classList.remove('active'));
                gamesArea.classList.remove('has-active');
            });
        });
    </script>
</div>
<%@ include file="common/mall-footer.jsp" %>
</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>分类</title>
    <%@ include file="common/mall-common.jsp" %>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/index.css">
    <style>
        .filter-container {
            margin-bottom: 20px;
        }
        .filter-group {
            margin-bottom: 15px;
        }
        .filter-label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #333;
        }
        .filter-options {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }
        .filter-btn {
            padding: 6px 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
            background-color: #fff;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .filter-btn:hover {
            background-color: #f5f5f5;
            border-color: #999;
        }
        .filter-btn.active {
            background-color: #f43f5e;
            color: white;
            border-color: #f43f5e;
        }

        .games-area {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
        }
        .games-item {
            width: 200px;
            text-align: center;
            transition: all 0.3s ease;
            text-decoration: none;
            color: #000;
            opacity: 1;
        }
        .games-img {
            overflow: hidden;
            position: relative;
        }
        .games-img img {
            width: 100%;
            height: auto;
            display: block;
            transition: all 0.3s ease;
        }
        .games-item.active {
            transform: scale(1.05);
            z-index: 1;
            opacity: 1 !important;
        }
        .games-area.has-active .games-item:not(.active) {
            opacity: 0.6;
        }
        .games-gameName {
            margin-top: 8px;
            font-weight: bold;
        }
    </style>
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/index.js" type="text/javascript"></script>
</head>
<body>
<%@ include file="common/mall-header.jsp" %>

<div class="mall-body">
    <form id="filterForm" method="get">
        <div class="filter-container">
            <!-- 游戏类型组 -->
            <div class="filter-group">
                <label class="filter-label">游戏类型</label>
                <div class="filter-options" data-param="typeId">
                    <button type="button" class="filter-btn" data-value="">全部</button>
                    <button type="button" class="filter-btn" data-value="1">角色扮演</button>
                    <button type="button" class="filter-btn" data-value="2">动作冒险</button>
                    <button type="button" class="filter-btn" data-value="3">射击游戏</button>
                    <button type="button" class="filter-btn" data-value="4">策略游戏</button>
                    <button type="button" class="filter-btn" data-value="5">体育竞技</button>
                    <button type="button" class="filter-btn" data-value="6">模拟经营</button>
                    <button type="button" class="filter-btn" data-value="7">休闲益智</button>
                </div>
            </div>

            <!-- 发布时间组 -->
            <div class="filter-group">
                <label class="filter-label">发布时间</label>
                <div class="filter-options" data-param="yearId">
                    <button type="button" class="filter-btn" data-value="">全部</button>
                    <% for (int year = 2012; year <= 2026; year++) { %>
                    <button type="button" class="filter-btn" data-value="<%= year %>-01-01"><%= year %></button>
                    <% } %>
                </div>
            </div>

            <!-- 游戏平台组 -->
            <div class="filter-group">
                <label class="filter-label">游戏平台</label>
                <div class="filter-options" data-param="platformId">
                    <button type="button" class="filter-btn" data-value="">全部</button>
                    <button type="button" class="filter-btn" data-value="PS5">PS5</button>
                    <button type="button" class="filter-btn" data-value="PS4">PS4</button>
                    <button type="button" class="filter-btn" data-value="Xbox">Xbox</button>
                    <button type="button" class="filter-btn" data-value="Switch">Switch</button>
                </div>
            </div>
        </div>
    </form>

    <div class="games-area" id="gamesArea">
        <c:choose>
            <c:when test="${not empty typeGames}">
                <c:forEach items="${typeGames}" var="game">
                    <a class="games-item" href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=${game.gameId}">
                        <div class="games-img">
                            <img src="${pageContext.servletContext.contextPath}/static/images/cover/${game.gameImg.img}">
                        </div>
                        <div class="games-gameName">${game.gameName}</div>
                    </a>
                </c:forEach>
            </c:when>
            <c:when test="${not empty yearGames}">
                <c:forEach items="${yearGames}" var="game">
                    <a class="games-item" href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=${game.gameId}">
                        <div class="games-img">
                            <img src="${pageContext.servletContext.contextPath}/static/images/cover/${game.gameImg.img}">
                        </div>
                        <div class="games-gameName">${game.gameName}</div>
                    </a>
                </c:forEach>
            </c:when>
            <c:when test="${not empty platformGames}">
                <c:forEach items="${platformGames}" var="game">
                    <a class="games-item" href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=${game.gameId}">
                        <div class="games-img">
                            <img src="${pageContext.servletContext.contextPath}/static/images/cover/${game.gameImg.img}">
                        </div>
                        <div class="games-gameName">${game.gameName}</div>
                    </a>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <c:forEach items="${allGames}" var="game">
                    <a class="games-item" href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=${game.gameId}">
                        <div class="games-img">
                            <img src="${pageContext.servletContext.contextPath}/static/images/cover/${game.gameImg.img}">
                        </div>
                        <div class="games-gameName">${game.gameName}</div>
                    </a>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>

    <script type="text/javascript">
        $(function () {
            // 修复header加载路径问题
            $("#header").load("common/mall-header.html");

            // 游戏项交互
            const gamesArea = document.getElementById('gamesArea');
            const gameItems = document.querySelectorAll('.games-item');
            gameItems.forEach(item => {
                item.addEventListener('mouseenter', () => {
                    gameItems.forEach(i => i.classList.remove('active'));
                    item.classList.add('active');
                    gamesArea.classList.add('has-active');
                });
            });
            gamesArea.addEventListener('mouseleave', () => {
                gameItems.forEach(i => i.classList.remove('active'));
                gamesArea.classList.remove('has-active');
            });

            // 筛选按钮逻辑
            document.querySelectorAll('.filter-btn').forEach(btn => {
                btn.addEventListener('click', function () {
                    const param = this.closest('.filter-options').getAttribute('data-param');
                    const value = this.getAttribute('data-value');

                    // 重置当前组的选中状态
                    this.closest('.filter-options').querySelectorAll('.filter-btn').forEach(b => {
                        b.classList.remove('active');
                    });
                    this.classList.add('active');

                    // 提交筛选
                    submitFilter(param, value);
                });
            });

            // 筛选提交 - 保留其他参数
            function submitFilter(changedParam, changedValue) {
                const urlParams = new URLSearchParams(window.location.search);

                // 更新当前变更的参数
                if (changedValue === "") {
                    urlParams.delete(changedParam);
                } else {
                    urlParams.set(changedParam, changedValue);
                }

                // 构建新URL
                let url = "${pageContext.servletContext.contextPath}/filterGames.action";
                const params = urlParams.toString();
                if (params) {
                    url += "?" + params;
                }

                // 跳转
                window.location.href = url;
            }

            // 初始化筛选状态 - 关键修复
            function initFilterState() {
                const urlParams = new URLSearchParams(window.location.search);

                // 遍历所有筛选组
                document.querySelectorAll('.filter-options').forEach(options => {
                    const param = options.getAttribute('data-param');
                    const value = urlParams.get(param) || "";

                    // 查找匹配的按钮并激活
                    const buttons = options.querySelectorAll('.filter-btn');
                    buttons.forEach(btn => {
                        if (btn.getAttribute('data-value') === value) {
                            btn.classList.add('active');
                        }
                    });
                });
            }

            // 页面加载时初始化筛选状态
            initFilterState();
        });
    </script>
</div>
<%@ include file="common/mall-footer.jsp" %>
</body>
</html>
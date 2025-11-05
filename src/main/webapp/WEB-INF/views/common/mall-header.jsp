<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>iGame</title>
    <title>NeuMall</title>
    <link rel="stylesheet" href="../../../static/styles/mall/index.css">
    <script src="../common/head.js" type="text/javascript" charset="utf-8"></script>
    <script src="../../../static/javascript/mall/index.js" type="text/javascript"></script>
    <script src="../../../static/javascript/common/mall-common.js" type="text/javascript" charset="utf-8">

    </script>
    <!-- 引入Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" rel="stylesheet">
    <style>
        /* --------------------- 导航栏整体样式 --------------------- */
        .game-store-header {
            background: linear-gradient(135deg, #12122b 0%, #0f172a 50%, #020617 100%);
            color: #f8f9fa;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
            padding: 10px 0;
            width: 100%; /* 新增：宽度100% */
            max-width: 100%; /* 新增：最大宽度100% */
        }

        /* --------------------- Logo区域样式 --------------------- */
        .logo-area {
            display: flex;
            align-items: center;
        }

        .logo-img {
            height: 45px;
            margin-right: 10px;
            transition: transform 0.3s ease;
        }

        .logo-img:hover {
            transform: scale(1.05);
        }
        a {
            text-decoration: none;
        }

        .logo-text {
            text-decoration: none;
            font-family: 'Arial Black', sans-serif;
            font-size: 24px;
            font-weight: bold;
            color: #f43f5e;
            text-shadow: 0 0 10px rgba(244, 63, 94, 0.6);
        }

        /* --------------------- 菜单区域样式 --------------------- */
        .menu-area {
            display: flex;
            align-items: center;
            position: relative;
        }

        .menu-item {
            color: #f43f5e !important;
            font-weight: 500;
            margin: 0 15px; /* 拉大元素间距 */
            padding: 8px 10px;
            border-radius: 6px;
            transition: all 0.3s ease;
            position: relative;
            white-space: nowrap;
            overflow: hidden;
            min-width: 40px;
        }

        .menu-item i {
            margin-right: 5px; /* 图标与文字间距 */
            font-size: 22px; /* 图标大小 */
        }

        .menu-item span {
            opacity: 1; /* 始终显示文字 */
            width: auto; /* 文字宽度自动 */
        }

        .menu-item:hover {
            background-color: rgba(255, 255, 255, 0.1);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .menu-item::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: 0;
            left: 0;
            background-color: #f43f5e;
            transition: width 0.3s ease;
        }

        .menu-item:hover::after {
            width: 100%;
        }

        /* --------------------- 分类菜单样式 --------------------- */
        .category-menu .dropdown-toggle {
            background-color: rgba(255, 255, 255, 0.08);
            border: none;
            color: #e2e8f0;
            font-weight: 500;
            padding: 8px 16px;
            border-radius: 6px;
            transition: all 0.3s ease;
        }

        .category-menu .dropdown-toggle:hover {
            background-color: rgba(255, 255, 255, 0.15);
            transform: translateY(-2px);
        }

        .category-menu .dropdown-menu {
            background-color: #0f172a;
            border: none;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
        }

        .category-menu .dropdown-item {
            color: #e2e8f0;
            padding: 10px 16px;
            transition: all 0.3s ease;
        }

        .category-menu .dropdown-item:hover {
            background-color: rgba(255, 255, 255, 0.1);
            color: #f43f5e;
        }

        /* --------------------- 搜索栏样式 --------------------- */
        .game-search-bar {
            max-width: 300px;
            margin: 0 15px;
        }

        .game-search-bar .form-control {
            background-color: rgba(255, 255, 255, 0.08);
            border: none;
            color: #f43f5e;
            border-radius: 6px 0 0 6px;
            transition: all 0.3s ease;
        }

        .game-search-bar .form-control::placeholder {
            color: rgba(218, 32, 32, 0.5);
        }

        .game-search-bar .form-control:focus {
            background-color: rgba(227, 8, 8, 0.15);
            box-shadow: none;
        }

        .game-search-bar .btn-outline-secondary {
            background-color: #f43f5e;
            border: none;
            color: white;
            border-radius: 0 6px 6px 0;
            transition: all 0.3s ease;
        }

        .game-search-bar .btn-outline-secondary:hover {
            background-color: #ec4899;
            transform: scale(1.05);
        }

        /* --------------------- 用户区域样式 --------------------- */
        .user-area {
            display: flex;
            align-items: center;
        }

        .user-area-not-login .btn {
            margin: 0 5px;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .user-area-not-login .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            text-decoration: none;
        }

        .login-btn {
            background-color: rgba(255, 255, 255, 0.08);
            border-color: #f43f5e !important;
            color: #f43f5e !important;
            text-decoration: none;
        }

        .login-btn:hover {
            background-color: #f43f5e !important;
            color: white !important;
            text-decoration: none;
        }

        .avatar-img {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid rgba(255, 255, 255, 0.4);
            margin-right: 10px;
            transition: all 0.3s ease;
        }

        .avatar-img:hover {
            transform: scale(1.1);
            border-color: #f43f5e;
        }

        .dropdown-toggle {
            color: #f43f5e !important;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .dropdown-toggle:hover {
            color: #f43f5e !important;
        }

        .dropdown-menu {
            background-color: #0f172a;
            border: none;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.4);
        }

        .dropdown-item {
            color: #f43f5e;
            padding: 10px 16px;
            transition: all 0.3s ease;
        }

        .dropdown-item:hover {
            background-color: rgba(255, 255, 255, 0.1);
            color: #f43f5e;
        }

        /* --------------------- 购物车样式 --------------------- */
        .cart-area {
            margin-left: 15px;
        }

        .cart-btn {
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            background-color: rgba(255, 255, 255, 0.08);
            border-radius: 50%;
            color: #f43f5e;
            transition: all 0.3s ease;
        }

        .cart-btn:hover {
            background-color: #f43f5e;
            transform: scale(1.1);
            box-shadow: 0 4px 12px rgba(244, 63, 94, 0.5);
        }

        .cart-count {
            position: absolute;
            top: -5px;
            right: -5px;
            background-color: #f43f5e;
            color: white;
            font-size: 12px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* --------------------- 模态框样式 --------------------- */
        .modal-content {
            background-color: #0f172a;
            color: #e2e8f0;
            border-radius: 10px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.6);
        }

        .modal-header {
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .modal-footer {
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        .btn-danger {
            background-color: #f43f5e;
            border-color: #f43f5e;
            transition: all 0.3s ease;
        }

        .btn-danger:hover {
            background-color: #f43f5e;
            transform: translateY(-2px);
        }

        .user-area.user-area-not-login {
            text-decoration: none;
        }

        /* --------------------- 模态框样式 --------------------- */
        .modal-content {
            background-color: white; /* 背景颜色改为白色 */
            color: #f43f5e; /* 字体颜色改为粉色 */
            border-radius: 10px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.6);
        }

        .modal-header {
            border-bottom: none; /* 移除顶部横线 */
        }

        .modal-footer {
            border-top: none; /* 移除底部横线 */
        }

        /* 移除“退出登录”按钮的下划线 */
        .logout-btn a {
            text-decoration: none; /* 移除下划线 */
            color: inherit; /* 继承父元素颜色（粉色） */
        }

        .btn-pink-outline {
            color: #f43f5e; /* 粉色文字 */
            border-color: #f43f5e; /* 粉色边框 */
            background-color: transparent; /* 透明背景 */
            transition: all 0.3s ease;
        }

        /* 鼠标悬停效果 */
        .btn-pink-outline:hover {
            background-color: #f43f5e; /* 背景变为粉色 */
            color: white; /* 文字变为白色 */
            border-color: #f43f5e;
        }

        /* 在 mall-header.jsp 的 <style> 标签内 */
        #suggestions {
            display: none; /* 默认隐藏 */
            position: absolute;
            background-color: white;
            border: 1px solid #ddd; /* 更浅的边框颜色 */
            z-index: 1000;
            max-height: 200px;
            overflow-y: auto;
            width: calc(100% - 2px);
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1); /* 更柔和的阴影 */
            padding: 5px 0;
            margin-top: 5px; /* 与输入框的间距 */
            top: 100%; /* 确保从输入框底部开始 */
            left: 0; /* 与输入框左对齐 */
        }


        #suggestions div {
            padding: 8px 12px; /* 增加内边距 */
            cursor: pointer;
            font-size: 14px; /* 字体大小 */
            display: flex;
            align-items: center;
        }

        #suggestions div:before {
            content: ''; /* 搜索图标 */
            display: inline-block;
            width: 16px;
            height: 16px;
            background-image: url('data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNiAyNiI+CiAgPHBhdGggZD0iTTEyIDEwaDJNLjUgMTIuNUwxOS41IDkuNWwxLTExTDIgMi41IDIuNSAzTDIuNSA0bDEgLTFMMTIuNSAxMUwxMCAxMGwiIGZpbGw9IiM0NDQ0NDQiLz4KPC9zdmc+');
            background-size: cover;
            margin-right: 8px; /* 图标与文本间距 */
        }

        #suggestions div:hover {
            background-color: #f0f0f0; /* 鼠标悬停背景色 */
        }
    </style>
</head>
<body>
<div class="mall-header" style="width: 100%; max-width: 100%;"> <!-- 新增：宽度100% -->
    <div class="header-content">

        <a href="${pageContext.servletContext.contextPath}/index.action">
        <div class="logo-area">
            <span class="logo-text">IGAME</span>
        </div>
        </a>

        <div class="menu-area">

            <a href="${pageContext.servletContext.contextPath}/filterGames.action" class="menu-item">
                <i class="fa fa-calendar-plus-o"></i>
                <span>游戏</span>
            </a>

            <a href="${pageContext.servletContext.contextPath}/gameNew.action?releaseDate=2025-01-01" class="menu-item">
                <i class="fa fa-calendar-plus-o"></i>
                <span>新游戏</span>
            </a>

            <a href="${pageContext.servletContext.contextPath}/consoles.action" class="menu-item">
                <i class="fa fa-gamepad"></i>
                <span>游戏机</span>
            </a>

        </div>

        <form class="input-group game-search-bar" action="${pageContext.servletContext.contextPath}/search.action">
            <input id="searchInput" type="text" class="form-control" placeholder="搜索游戏、主机或周边..." name="keyword"
                   value="${keyword}">
            <div id="suggestions" class="suggestions"></div>
            <button class="btn btn-outline-secondary" type="submit" id="button-addon2">
                <i class="fa fa-search"></i>
            </button>
        </form>


        <!-- 用户区域 - 未登录状态 -->
        <c:if test="${empty sessionScope._LOGIN_USER_.number}">
            <a class="user-area user-area-not-login" href="${pageContext.servletContext.contextPath}/edge/login.action">
                <button type="button" class="btn btn-outline-success btn-sm login-btn">
                    <i class="fa fa-sign-in"></i> 登录
                </button>
            </a>
        </c:if>

        <c:if test="${not empty sessionScope._LOGIN_USER_.number}">
            <div class="user-area user-area-already-login">
                <div class="dropdown">
                    <button class="btn dropdown-toggle d-flex align-items-center" type="button" id="userDropdown"
                            data-bs-toggle="dropdown" aria-expanded="false">
                        <img class="avatar-img"
                             src="${pageContext.servletContext.contextPath}/static/images/avatar/${sessionScope._LOGIN_USER_.avatar}"
                             alt="用户头像"/>
                    </button>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.servletContext.contextPath}/myHeart.action">
                            <i class="fa fa-heart mr-2"></i> 心愿单
                        </a></li>
                        <li><a class="dropdown-item" href="${pageContext.servletContext.contextPath}/my-order.action">
                            <i class="fa fa-list-alt mr-2"></i> 订单历史
                        </a></li>
                        <li><a class="dropdown-item"
                               href="${pageContext.servletContext.contextPath}/address/getAddressList.action">
                            <i class="fa fa-map-marker mr-2"></i> 收货地址
                        </a>
                        </li>
                        <li><a class="dropdown-item" href="${pageContext.servletContext.contextPath}/myCart.action">
                            <i class="fa fa-shopping-cart"></i> 购物车
                        </a>
                        </li>
                        <li>
                            <a class="dropdown-item" data-bs-toggle="modal" data-bs-target="#logoutConfirmModal"
                               href="#">
                                <i class="fa fa-sign-out mr-2"></i> 退出登录
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
        </c:if>
        <div class="modal fade" id="logoutConfirmModal">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5">退出登录</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        您确认要退出当前已经登录的用户吗？
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-pink-outline" data-bs-dismiss="modal">取消</button>
                        <a href="${pageContext.servletContext.contextPath}/edge/logout.action" type="button"
                           class="btn btn-pink-outline">确认</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const input = document.getElementById('searchInput');
        const suggestionsContainer = document.getElementById('suggestions');

        if (!input || !suggestionsContainer) {
            console.error("DOM 元素未找到");
            return;
        }

        input.addEventListener('input', function () {
            const keyword = this.value.trim();
            if (keyword.length < 1) {
                suggestionsContainer.style.display = 'none';
                return;
            }

            fetch('${pageContext.servletContext.contextPath}/searchSuggestion.action?keyword=' + encodeURIComponent(keyword))
                .then(response => response.json())
                .then(data => {
                    console.log("收到建议：", data); // 调试信息
                    suggestionsContainer.innerHTML = '';

                    // 正确访问 body.suggestions
                    const suggestions = data.body?.suggestions;

                    if (suggestions && suggestions.length > 0) {
                        suggestionsContainer.style.display = 'block';
                        suggestions.forEach(game => {
                            const div = document.createElement('div');
                            div.textContent = game.gameName; // 使用 game.gameName
                            div.onclick = () => {
                                input.value = game.gameName; // 填充输入框
                                suggestionsContainer.style.display = 'none'; // 隐藏建议框
                            };
                            suggestionsContainer.appendChild(div);
                        });
                    } else {
                        suggestionsContainer.style.display = 'none';
                    }
                })
                .catch(err => {
                    console.error("请求失败：", err);
                    suggestionsContainer.style.display = 'none';
                });
        });

        // 点击外部关闭建议框
        document.addEventListener('click', function (e) {
            if (!input.contains(e.target) && !suggestionsContainer.contains(e.target)) {
                suggestionsContainer.style.display = 'none';
            }
        });
    });


</script>

</body>
</html>
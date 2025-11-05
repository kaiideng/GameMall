<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>首页</title>
    <%@ include file="common/mall-common.jsp" %>
    <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/index.css">
    <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/index.js"
            type="text/javascript"></script>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* 轮播容器：控制宽高比例，明确层级 */
        .banner-container {
            width: 100%;
            position: relative;
            padding-top: 56.25%;
            overflow: hidden;
            z-index: 0;
        }

        /* 轮播背景图：绝对定位铺满容器，控制过渡效果 */
        .banner-bg {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-size: cover;
            background-position: center;
            opacity: 0;
            transition: opacity 1s ease-in-out;
            z-index: 1;
        }

        /* 当前激活轮播图的背景图显隐控制 */
        .banner-bg.active {
            opacity: 1;
        }

        /* 文本及按钮容器：明确层级，确保在背景图之上 */
        .banner-text {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            padding: 60px 80px;
            color: #fff;
            z-index: 2;
            width: 50%;
            font-family: Arial, sans-serif;
            text-shadow: 2px 2px 6px rgba(0, 0, 0, 0.7);
            opacity: 0;
            transition: opacity 1s ease-in-out;
        }

        /* 右侧对齐的文本容器 */
        .banner-text.right {
            right: 0;
            text-align: right;
        }

        /* 左侧对齐的文本容器 */
        .banner-text.left {
            left: 0;
            text-align: left;
        }

        /* 标题样式 */
        .banner-text h2 {
            font-size: 3.5rem;
            margin-bottom: 20px;
            font-weight: bold;
            letter-spacing: -1px;
        }

        /* 描述文本样式 */
        .banner-text p {
            font-size: 1.6rem;
            line-height: 1.6;
            margin-bottom: 2rem; /* 增加底部间距，为按钮留出空间 */
        }

        /* 文本容器激活时显隐控制 */
        .banner-text.active {
            opacity: 1;
        }

        /* 了解更多按钮基础样式：明确层级，确保可交互 */
        .btn-more-info {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 32px;
            text-decoration: none;
            color: #fff;
            background-color: #ff2f00; /* 橙色背景 */
            border-radius: 9999px; /* 椭圆形 */
            transition: all 0.3s ease;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            z-index: 100; /* 提高按钮层级 */
            position: relative;
            outline: none; /* 移除聚焦时的轮廓 */
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
        }

        /* 鼠标悬停效果：统一所有按钮的交互反馈 */
        .btn-more-info:hover {
            background-color: #ffffff;
            transform: translateY(-3px);
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }

        /* 按钮点击状态 */
        .btn-more-info:active {
            transform: translateY(-1px);
        }

        /* 缩略图容器：确保在最上层 */
        .thumbnail-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            padding: 10px 0;
            width: 100%;
            background-color: white;
            z-index: 10;
            position: relative;
        }

        /* 缩略图项：默认半透、鼠标交互缩放 */
        .thumbnail-item {
            cursor: pointer;
            opacity: 0.4;
            transition: all 0.3s ease;
            width: 220px;
        }

        /* 缩略图图片样式 */
        .thumbnail-item img {
            width: 100%;
            height: auto;
            border-radius: 4px;
        }

        /* 激活的缩略图：高亮、微放大 */
        .thumbnail-item.active {
            opacity: 1;
            transform: scale(1.05);
        }

        /* 缩略图悬停效果：放大但不变亮 */
        .thumbnail-item:hover {
            transform: scale(1.1);
        }

        /* 非激活且非悬停的缩略图保持半透 */
        .thumbnail-item:not(.active):not(:hover) {
            opacity: 0.4;
        }
    </style>
</head>
<body>
<%@ include file="common/mall-header.jsp" %>
<div class="mall-body" style="width: 100%; max-width: 100%; margin: 0; padding: 0;">
    <div id="homeBanner" class="carousel slide home-banner" style="width: 100%; max-width: 100%;">
        <div class="banner-container">
            <!-- 轮播项 1：死亡搁浅 2 -->
            <div class="banner-bg active"
                 data-index="0"
                 data-game-id="PS011"
                 style="background-image: url('${pageContext.servletContext.contextPath}/static/images/index/DeadStranding2.png')"
                 data-text-pos="right"
                 data-title="死亡搁浅2：冥滩之上"
                 data-desc="你是我通往未来的桥。">
                <div class="banner-text">
                    <h2>死亡搁浅2：冥滩之上</h2>
                    <p>你是我通往未来的桥。</p>
                    <a href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=PS011" class="btn-more-info">了解更多</a>
                </div>
            </div>

            <!-- 轮播项 2：艾尔登法环 -->
            <div class="banner-bg"
                 data-index="1"
                 data-game-id="PS003"
                 style="background-image: url('${pageContext.servletContext.contextPath}/static/images/index/EldenRing.jpg')"
                 data-text-pos="left"
                 data-title="艾尔登法环"
                 data-desc="伴火同进者，终将遇到命定之死。">
                <div class="banner-text">
                    <h2>艾尔登法环</h2>
                    <p>伴火同进者，终将遇到命定之死。</p>
                    <a href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=PS003" class="btn-more-info">了解更多</a>
                </div>
            </div>

            <!-- 轮播项 3：最后生还者 2 -->
            <div class="banner-bg"
                 data-index="2"
                 data-game-id="PS002"
                 style="background-image: url('${pageContext.servletContext.contextPath}/static/images/index/TheLastOfUs.jpg')"
                 data-text-pos="right"
                 data-title="最后生还者2"
                 data-desc="如果上天给我第二次机会，我还是会那样做。">
                <div class="banner-text">
                    <h2>最后生还者2</h2>
                    <p>如果上天给我第二次机会，我还是会那样做。</p>
                    <a href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=PS002" class="btn-more-info">了解更多</a>
            </div>
    </div>
            <!-- 轮播项 4：GTA6 -->
            <div class="banner-bg"
                 data-index="3"
                 data-game-id="PS012"
                 style="background-image: url('${pageContext.servletContext.contextPath}/static/images/index/GrandTheftAutoVI.jpg')"
                 data-text-pos="left"
                 data-title="Grand Theft Auto VI"
                 data-desc="信任？ 信任。">
                <div class="banner-text">
                    <h2>Grand Theft Auto VI</h2>
                    <p>信任？ 信任。</p>
                    <a href="${pageContext.servletContext.contextPath}/gameDetail.action?gameId=PS015" class="btn-more-info">了解更多</a>
            </div>
    </div>

            <!-- 缩略图容器 -->
            <div class="thumbnail-container">
                <div class="thumbnail-item active" data-index="0">
                    <img src="${pageContext.servletContext.contextPath}/static/images/index/DeadStranding2.png"
                         alt="死亡搁浅2">
                </div>
                <div class="thumbnail-item" data-index="1">
                    <img src="${pageContext.servletContext.contextPath}/static/images/index/EldenRing.jpg"
                         alt="艾尔登法环">
                </div>
                <div class="thumbnail-item" data-index="2">
                    <img src="${pageContext.servletContext.contextPath}/static/images/index/TheLastOfUs.jpg"
                         alt="最后生还者2">
                </div>
                <div class="thumbnail-item" data-index="3">
                    <img src="${pageContext.servletContext.contextPath}/static/images/index/GrandTheftAutoVI.jpg"
                         alt="GTA6">
                </div>
            </div>

            <script>
                // 获取轮播背景、缩略图、轮播容器 DOM 元素
                const bgElements = document.querySelectorAll('.banner-bg');
                const thumbnailItems = document.querySelectorAll('.thumbnail-item');
                const bannerContainer = document.querySelector('.banner-container');
                let currentIndex = 0;
                let isTransitioning = false;
                let autoPlayInterval;

                /**
                 * 切换轮播图核心函数
                 * @param {number} targetIndex 目标轮播项索引，不传则自动切换下一个
                 */
                function switchBanner(targetIndex) {
                    if (isTransitioning) return;
                    isTransitioning = true;

                    const nextIndex = (targetIndex !== undefined)
                        ? targetIndex
                        : (currentIndex + 1) % bgElements.length;

                    // 移除当前激活项的样式
                    bgElements[currentIndex].querySelector('.banner-text').classList.remove('active');
                    bgElements[currentIndex].classList.remove('active');
                    thumbnailItems[currentIndex].classList.remove('active');

                    // 激活下一个轮播项背景
                    bgElements[nextIndex].classList.add('active');

                    // 找到目标轮播项内的文本容器、标题、描述
                    const textElement = bgElements[nextIndex].querySelector('.banner-text');
                    const titleEle = textElement.querySelector('h2');
                    const descEle = textElement.querySelector('p');
                    const btnEle = textElement.querySelector('.btn-more-info');

                    // 更新文本内容
                    titleEle.textContent = bgElements[nextIndex].getAttribute('data-title');
                    descEle.textContent = bgElements[nextIndex].getAttribute('data-desc');
                    textElement.className = `banner-text ${bgElements[nextIndex].getAttribute('data-text-pos')}`;

                    // 显示文本容器
                    setTimeout(() => {
                        textElement.classList.add('active');
                        isTransitioning = false;
                    }, 100); // 小延迟确保样式更新完成

                    // 激活对应的缩略图
                    thumbnailItems[nextIndex].classList.add('active');

                    // 更新当前索引
                    currentIndex = nextIndex;
                }

                document.querySelectorAll('.btn-more-info').forEach(btn => {
                    btn.addEventListener('click', function (e) {
                        const gameId = this.getAttribute('data-game-id');
                        const href = this.getAttribute('href');

                        console.log("即将跳转至:", href); // 控制台调试输出

                        if (href && href !== '#') {
                            window.location.href = href;
                        } else {
                            e.preventDefault();
                            alert("该游戏详情尚未配置");
                        }
                    });
                });

                /**
                 * 初始化轮播图：设置默认激活项、启动自动轮播、绑定按钮事件
                 */
                function initCarousel() {
                    // 确保第一张轮播图和文字正确显示
                    const firstBg = bgElements[0];
                    const firstText = firstBg.querySelector('.banner-text');
                    const firstTitle = firstText.querySelector('h2');
                    const firstDesc = firstText.querySelector('p');
                    const firstBtn = firstText.querySelector('.btn-more-info');

                    // 设置初始文本内容
                    firstTitle.textContent = firstBg.getAttribute('data-title');
                    firstDesc.textContent = firstBg.getAttribute('data-desc');
                    firstText.className = `banner-text ${firstBg.getAttribute('data-text-pos')} active`;


                    // 启动自动轮播
                    autoPlayInterval = setInterval(switchBanner, 5000);
                }


                // 给每个缩略图绑定点击事件
                thumbnailItems.forEach((item, index) => {
                    item.addEventListener('click', () => {
                        clearInterval(autoPlayInterval);
                        switchBanner(index);
                        autoPlayInterval = setInterval(switchBanner, 5000);
                    });
                });

                // 页面加载完成后初始化轮播
                document.addEventListener('DOMContentLoaded', initCarousel);
            </script>
        </div>
    </div>
</div>
<script type="text/javascript">
    $(function () {
        $("#header").load("../common/mall-header.html")
    })
</script>
</body>
</html>
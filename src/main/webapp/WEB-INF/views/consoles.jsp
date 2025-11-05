<%--
  Created by IntelliJ IDEA.
  User: 开灯
  Date: 2025/6/30
  Time: 21:49
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Title</title>
  <%@include file="common/mall-common.jsp" %>
  <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/mall/index.css">
  <script src="${pageContext.servletContext.contextPath}/static/javascript/mall/index.js"
          type="text/javascript"></script>

  <style>
    .games-area {
      display: flex;
      flex-wrap: wrap;
      gap: 5px; /* 游戏项间距 */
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
    .game-banner-bg {
      width: 100%; /* 图片容器宽度为视口宽度 */
      height: auto;
      overflow: hidden;
      z-index: 0;
    }

    .game-banner-bg img {
      top: 0;
      left: 0;
      width: 100%; /* 图片宽度占满容器 */
      height: auto;
      background-size: cover;
      background-position: center;/* 高度自动调整以保持宽高比 */
    }
  </style>
</head>
<body>
<%@ include file="common/mall-header.jsp" %>
<div class="mall-body">
  <div class="games-area" id="gamesArea">
    <c:forEach items="${consoles}" var="consoles">
      <a href="${pageContext.servletContext.contextPath}/consolesDetail.action?consolesId=${consoles.consolesId}">
      <div class="game-banner-bg">
        <img src="${pageContext.servletContext.contextPath}/static/images/cover/${consoles.consolesImg.img}">
      </div>
      </a>
    </c:forEach>
  </div>
</div>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>注册成功</title>
    <%@include file="../common/mall-common.jsp" %>
    <style>
        body, html {
            margin: 0;
            padding: 0;
            height: 100%;
            overflow: hidden;
        }

        .page-container {
            display: flex;
            height: 100vh;
        }

        .left-section {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url("${pageContext.servletContext.contextPath}/static/images/PlayStation.png") no-repeat center center;
            background-size: cover;
        }

        .logo-container {
            text-align: center;
        }

        .logo-img {
            width: 400px;
            height: auto;
        }

        .right-section {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
            overflow: hidden;
        }

        .right-section::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url("${pageContext.servletContext.contextPath}/static/images/PlayStation.png") no-repeat center center;
            background-size: cover;
            filter: blur(8px);
            transform: scale(1.1);
            z-index: -1;
        }

        .register-complete-panel {
            width: 80%;
            max-width: 450px;
            background: rgba(255, 255, 255, 0.9);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .success-icon {
            color: #22c55e;
            font-size: 60px;
            margin-bottom: 20px;
        }

        .success-title {
            font-size: 24px;
            font-weight: 700;
            color: #333;
            margin-bottom: 15px;
        }

        .auto-login-text {
            font-size: 18px;
            color: #555;
            margin-bottom: 30px;
        }

        .timer {
            color: #f43f5e;
            font-weight: bold;
        }

        .login-btn {
            padding: 12px 24px;
            background-color: #f43f5e;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .login-btn:hover {
            background-color: #005aab;
        }

        .copyright-container {
            margin-top: 30px;
            text-align: center;
            color: #666;
            font-size: 13px;
        }
    </style>
    <script>
        $(document).ready(function(){
            var timer = $('#timer');
            var seconds = 5;
            var countTimer = setInterval(function(){
                seconds--;
                // 更新计时器显示
                timer.text(seconds);
                // 如果时间到了 0 秒，跳转到登录页面
                if(seconds == 0){
                    clearInterval(countTimer);
                    location.href="${pageContext.servletContext.contextPath}/edge/login.action";
                }
            }, 1000); // 每秒更新一次
        });
    </script>
</head>
<body>
<div class="page-container">
    <div class="left-section">
        <div class="logo-container">
            <img src="https://my.account.sony.com/sonyacct/signin/dsb_signin_18881/assets/images/playstationfamilymark_light.svg"
                 class="logo-img" alt="PlayStation Logo" />
        </div>
    </div>
    <div class="right-section">
        <div class="register-complete-panel">
            <div class="success-info-container">
                <i class="bi bi-bookmark-check-fill success-icon"></i>
                <div class="success-title">注册成功</div>
                <div class="auto-login-text">
                    <span id="timer" class="timer">5</span>秒后跳转到登录页面。
                </div>
            </div>
            <div class="more-actions-container">
                <a href="${pageContext.servletContext.contextPath}/edge/login.action" class="login-btn">
                    去登录
                </a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
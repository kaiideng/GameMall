<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>登录</title>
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

        .login-panel {
            width: 80%;
            max-width: 450px;
            background: rgba(255, 255, 255, 0.9);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
        }

        .login-title {
            font-size: 24px;
            font-weight: 700;
            color: #333;
            margin-bottom: 30px;
            text-align: center;
        }

        .form-field {
            margin-bottom: 25px;
        }

        .field-title {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #333;
        }

        .field-input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
            transition: border-color 0.3s;
        }

        .field-input:focus {
            outline: none;
            border-color: #ffffff;
        }

        .login-btn {
            width: 100%;
            padding: 14px;
            background-color: #f43f5e;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .login-btn:hover {
            background-color: #005aab;
        }

        .more-actions-container {
            margin-top: 25px;
            text-align: center; /* 注册按钮居中 */
        }

        .register-link {
            color: #0072ce;
            text-decoration: none; /* 取消下划线 */
            font-size: 15px;
            font-weight: 500;
            display: inline-block;
            padding: 8px 0;
        }

        .register-link:hover {
            text-decoration: underline;
        }

        .copyright-container {
            margin-top: 30px;
            text-align: center;
            color: #666;
            font-size: 13px;
        }
    </style>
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
        <div class="login-panel">
            <div class="login-title">登录</div> <!-- 添加标题 -->
            <form class="form-container" action="${pageContext.servletContext.contextPath}/edge/login.action" method="post">
                <div class="form-field">
                    <div class="field-title">账号</div>
                    <input  id="form_login_input_number" type="text"
                           class="field-input form-control" name="number">
                </div>
                <div class="form-field form-field-password">
                    <div class="field-title">密码</div>
                    <input  id="form_login_input_password" type="password"
                           class="field-input form-control" name="password">
                </div>
                <button type="submit" class="btn btn-primary login-btn">登录</button>
            </form>
            <div class="more-actions-container">
                <a href="${pageContext.servletContext.contextPath}/edge/register.action" class="register-link"> <!-- 修改为链接样式 -->
                    立即注册
                </a>
            </div>
            <div class="copyright-container">
                <!-- 可补充版权文案等 -->
            </div>
        </div>
    </div>
</div>
</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>注册</title>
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

        .register-panel {
            width: 80%;
            max-width: 450px;
            background: rgba(255, 255, 255, 0.9);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
        }

        .register-title {
            font-size: 24px;
            font-weight: 700;
            color: #333;
            margin-bottom: 30px;
            text-align: center;
        }

        .form-field {
            margin-bottom: 20px;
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

        .register-btn {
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

        .register-btn:hover {
            background-color: #005aab;
        }

        .more-actions-container {
            margin-top: 25px;
            text-align: center;
        }

        .login-link {
            color: #0072ce;
            text-decoration: none;
            font-size: 15px;
            font-weight: 500;
            display: inline-block;
            padding: 8px 0;
        }

        .login-link:hover {
            text-decoration: underline;
        }

        .err-msg {
            color: red;
            margin-bottom: 15px;
            text-align: center;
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
        <div class="register-panel">
            <div class="register-title">注册</div>
            <form class="form-container" action="${pageContext.servletContext.contextPath}/edge/registerComplete.action" method="post">
                <div class="form-field">
                    <div class="field-title">账号</div>
                    <input  id="form_register_input_number" type="text"
                           class="field-input form-control" name="number">
                </div>
                <div class="form-field form-field-password">
                    <div class="field-title">密码</div>
                    <input id="form_register_input_password" type="password"
                           class="field-input form-control" name="password">
                </div>
                <div class="form-field form-field-password">
                    <div class="field-title">确认密码</div>
                    <input id="form_register_input_password_confirm" type="password"
                           class="field-input form-control" name="passwordConfirm">
                </div>
                <div class="form-field">
                    <div class="field-title">昵称</div>
                    <input id="form_register_input_nickname" type="text"
                           class="field-input form-control" name="nickname">
                </div>
<%--                <div class="form-field">--%>
<%--                    <div class="field-title">性别</div>--%>
<%--                    <select class="form-select field-input form_register_input_sex" id="form-item-sex" name="sex">--%>
<%--                        <option value="1">男</option>--%>
<%--                        <option value="0">女</option>--%>
<%--                        <option value="2">保密</option>--%>
<%--                    </select>--%>
<%--                </div>--%>
                <div class="form-field">
                    <div class="field-title">邮箱</div>
                    <input type="email" class="field-input form-control" id="email" name="email" placeholder="请输入您的邮箱">
                </div>
<%--                <div class="form-field">--%>
<%--                    <div class="field-title">手机号</div>--%>
<%--                    <input type="tel" class="field-input form-control" id="phone" name="phone" placeholder="请输入您的手机号">--%>
<%--                </div>--%>
<%--                <div class="form-field">--%>
<%--                    <div class="field-title">头像图片</div>--%>
<%--                    <input type="file" class="form-control" id="avatar" name="avatar">--%>
<%--                </div>--%>
                <button type="submit" class="btn btn-primary register-btn">注册</button>
            </form>
            <div class="more-actions-container">
                <a href="${pageContext.servletContext.contextPath}/edge/login.action" class="login-link">
                    去登录
                </a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
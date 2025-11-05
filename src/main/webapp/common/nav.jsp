<%--
  Created by IntelliJ IDEA.
  User: 开灯
  Date: 2025/4/28
  Time: 11:30
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="row col-2">
    <div class="mt-3">
        <!--            &#45;&#45; 左侧导航，第一行-->
        <div class="mt-3"><img src="${pageContext.request.contextPath}/res/assets_task_01jwt38ycyf2sbsbcxncr6165q_1748927576_src_0.png" class="img-fluid" alt="logo"></div>
        <!--            &#45;&#45; 左侧导航，第二行-->
        <div class="row border border-light-subtle rounded mt-3 ms-1 me-1 align-items-center">
<%--            <div class="col-4">--%>
<%--                <img src="${pageContext.request.contextPath}${sessionScope.userInfo.avatar}" class="img-fluid" alt="头像">--%>
<%--            </div>--%>


            <div class="col-6">
                <h6>${userInfo.name}</h6>
                <a type="button" class="btn btn-outline-danger btn-sm" href="${pageContext.request.contextPath}/logout.action">退出登录</a>
            </div>
            <div class="col-2">
                <i class="bi bi-arrow-right"></i>
            </div>
        </div>
        <!--左侧导航，第三行-->
        <div class="mt-3">
            <div class="accordion" id="accordionFlushExample">
                <%--如果登录用户是超级管理员，则显示平台管理--%>
                    <div class="accordion-item">
                    <h2 class="accordion-header" id="flush-headingOne">
                        <button class="accordion-button collapsed collapsed" type="button" data-bs-toggle="collapse"
                                data-bs-target="#flush-collapseOne" aria-expanded="false"
                                aria-controls="flush-collapseOne">
                            平台管理
                        </button>
                    </h2>
                    <div id="flush-collapseOne" class="accordion-collapse collapse ${param.active=='user' || param.active=='games'?'show':''}"
                         aria-labelledby="flush-headingOne" data-bs-parent="#accordionFlushExample">
                        <ul class="list-group">
                            <a href="${pageContext.request.contextPath}/user_list.action" class="list-group-item ${param.active=='user'?'active':''}}" class="list-group-item ${param.active=='user'?'active':''}"><i class="bi bi-person-workspace"></i>病人管理</a>
                            <a href="${pageContext.request.contextPath}/myuser_list.action" class="list-group-item ${param.active=='user'?'active':''}}" class="list-group-item ${param.active=='user'?'active':''}"><i class="bi bi-person-workspace"></i>我的病例管理</a>
                        </ul>
                    </div>
                </div>
                <div class="accordion-item">
                    <div id="flush-collapseTwo" class="accordion-collapse collapse"
                         aria-labelledby="flush-headingTwo" data-bs-parent="#accordionFlushExample">
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
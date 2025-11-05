<%@page pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="pager-container">
    <div class="page-info"></div>
    <nav class="pager-body">
        <ul class="pagination justify-content-center">
            <li class="page-item" onclick="gotoPage(${param.page&&param.page>=1?param.page-1:1})">
                <a class="page-link"  >上一页</a>
            </li>

            <c:forEach begin="1" end="${param.totalPage}" var="page">
                <li class="page-item ${param.page==page? 'active':'' }"
                    onclick="gotoPage(${page})">
                    <a class="page-link">${page }</a>
                </li>
            </c:forEach>
            <li class="page-item" onclick="gotoPage(${param.page<param.totalPage?param.page+1:param.totalPage})">
                <a class="page-link">下一页</a>
            </li>
        </ul>
    </nav>
</div>
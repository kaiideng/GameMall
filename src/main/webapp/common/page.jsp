<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav aria-label="Page navigation example">
    <ul class="pagination justify-content-center">
        <c:if test="${param.page > 1}">
            <li class="page-item"><a class="page-link" href="${param.url}&page=${param.page - 1}">上一页</a></li>
        </c:if>
        <c:forEach begin="1" end="${param.total}" var="i">
            <li class="page-item ${param.page == i ? 'active' : ''}"><a class="page-link" href="${param.url}&page=${i}">${i}</a></li>
        </c:forEach>
        <c:if test="${param.page < param.total}">
            <li class="page-item"><a class="page-link" href="${param.url}&page=${param.page + 1}">下一页</a></li>
        </c:if>
    </ul>
</nav>

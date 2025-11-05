<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
  <title>收货地址管理</title>
  <%@include file="../common/mall-common.jsp" %>
  <link rel="stylesheet" href="${pageContext.servletContext.contextPath}/static/styles/user-center/shipping-address-manage.css">
  <script src="${pageContext.servletContext.contextPath}/static/javascript/user-center/shipping-address-manage.js" type="text/javascript"></script>

  <style>
    .mall-body {
      width: 90%;
      max-width: 1200px;
      margin: 80px auto 20px; /* 增加顶部边距，数值根据header高度调整 */
      background-color: #fff;
      border-radius: 8px;
      padding: 20px;
    }

    .modal {
      z-index: 1050 !important; /* 确保模态框的 z-index 高于其他元素 */
    }

    .modal-backdrop {
      z-index: 1040 !important; /* 确保模态框背景的 z-index 也足够高 */
    }

  </style>

</head>
<%@include file="../common/mall-header.jsp" %>
<div id="header"></div>
<div class="mall-body">
  <div class="title-line">
    <div class="title">收货地址管理</div>
    <button type="button" class="btn btn-outline-primary" id="add-address-btn">添加收货地址</button>
  </div>
  <div class="shipping-address-list">
    <c:forEach items="${addressList.list}" var="item">
      <c:if test="${item.province!=null}">
      <div class="shipping-address-item">
        <div class="address-text">
          <tr>
            <td>${item.province }</td>
            <td>${item.city }</td>
            <td>${item.district }</td>
            <td>${item.detailAddress}</td>
          </tr>
        </div>
        <button type="button" class="btn btn-primary edit-btn"
                data-id="${item.id}"
                data-province="${item.province}"
                data-city="${item.city}"
                data-district="${item.district}"
                data-detail-address="${item.detailAddress}">编辑
        </button>
        <button type="button" class="btn btn-danger remove-btn"
                data-id="${item.id}"
                data-bs-toggle="modal"
                data-bs-target="#confirmDeleteModal">
          删除
        </button>
      </div>
        </c:if>
    </c:forEach>
    <jsp:include page="/WEB-INF/views/common/common_pager.jsp">
      <jsp:param value="${goodsList.totalPage }" name="totalPage"/>
    </jsp:include>
  </div>


<!-- 添加地址模态框 -->
<div class="modal fade" id="add-address-modal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h1 class="modal-title fs-5">添加收货地址</h1>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <form action="${pageContext.servletContext.contextPath}/address/addAddress.action" method="post">
        <div class="modal-body">
          <div class="mb-3 row">
            <label for="add-province" class="col-sm-2 col-form-label">省份</label>
            <div class="col-sm-10">
              <input type="text" class="form-control" id="add-province" name="province" required>
            </div>
          </div>
          <div class="mb-3 row">
            <label for="add-city" class="col-sm-2 col-form-label">城市</label>
            <div class="col-sm-10">
              <input type="text" class="form-control" id="add-city" name="city" required>
            </div>
          </div>
          <div class="mb-3 row">
            <label for="add-district" class="col-sm-2 col-form-label">区/县</label>
            <div class="col-sm-10">
              <input type="text" class="form-control" id="add-district" name="district" required>
            </div>
          </div>
          <div class="mb-3 row">
            <label for="add-detail" class="col-sm-2 col-form-label">详细地址</label>
            <div class="col-sm-10">
              <input type="text" class="form-control" id="add-detail" name="detailAddress" required>
            </div>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
          <button type="submit" class="btn btn-success">添加</button>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- 编辑地址模态框 -->
<div class="modal fade" id="edit-address-modal" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h1 class="modal-title fs-5">编辑收货地址</h1>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <form action="${pageContext.servletContext.contextPath}/address/editorAddress.action" method="post">
        <input type="hidden" id="edit-id" name="id">
        <div class="modal-body">
          <div class="mb-3 row">
            <label for="edit-province" class="col-sm-2 col-form-label">省份</label>
            <div class="col-sm-10">
              <input type="text" class="form-control" id="edit-province" name="province" required>
            </div>
          </div>
          <div class="mb-3 row">
            <label for="edit-city" class="col-sm-2 col-form-label">城市</label>
            <div class="col-sm-10">
              <input type="text" class="form-control" id="edit-city" name="city" required>
            </div>
          </div>
          <div class="mb-3 row">
            <label for="edit-district" class="col-sm-2 col-form-label">区/县</label>
            <div class="col-sm-10">
              <input type="text" class="form-control" id="edit-district" name="district" required>
            </div>
          </div>
          <div class="mb-3 row">
            <label for="edit-detail" class="col-sm-2 col-form-label">详细地址</label>
            <div class="col-sm-10">
              <input type="text" class="form-control" id="edit-detail" name="detailAddress" required>
            </div>
          </div>
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
          <button type="submit" class="btn btn-success">保存</button>
        </div>
      </form>
    </div>
  </div>
</div>

<!-- 删除确认模态框 -->
<div class="modal fade" id="confirmDeleteModal" tabindex="-1" aria-labelledby="confirmDeleteLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="confirmDeleteLabel">确认删除</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        您确定要删除这个收货地址吗？此操作不可撤销。
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
        <button type="button" class="btn btn-danger" id="confirmDeleteBtn">确认删除</button>
      </div>
    </div>
  </div>
</div>
</div>


<%@include file="../common/mall-footer.jsp" %>

<!-- 内联JavaScript代码 -->
<script>
  let currentDeleteId = null;
  // 等待DOM加载完成
  document.addEventListener('DOMContentLoaded', function() {
    // 添加地址按钮事件
    document.getElementById('add-address-btn').addEventListener('click', function() {
      // 重置表单
      document.querySelector('#add-address-modal form').reset();
      // 显示模态框
      new bootstrap.Modal(document.getElementById('add-address-modal')).show();
    });

    $('.remove-btn').on('click', function() {
      currentAddressId = $(this).data('id');
    });

    // 确认删除按钮点击事件
    $('#confirmDeleteBtn').on('click', function() {
      if (currentAddressId) {
        deleteAddress(currentAddressId);
        $('#confirmDeleteModal').modal('hide');
      }
    });

    // 编辑按钮事件（使用事件委托）
    document.querySelector('.shipping-address-list').addEventListener('click', function(e) {
      if (e.target.classList.contains('edit-btn')) {
        const btn = e.target;
        // 获取数据属性
        const id = btn.getAttribute('data-id');
        const province = btn.getAttribute('data-province');
        const city = btn.getAttribute('data-city');
        const district = btn.getAttribute('data-district');
        const detailAddress = btn.getAttribute('data-detail-address');

        // 填充表单
        document.getElementById('edit-id').value = id;
        document.getElementById('edit-province').value = province;
        document.getElementById('edit-city').value = city;
        document.getElementById('edit-district').value = district;
        document.getElementById('edit-detail').value = detailAddress;

        // 显示模态框
        new bootstrap.Modal(document.getElementById('edit-address-modal')).show();
      }
    });
  });

  // 删除地址函数
  function deleteAddress(addressId) {
    $.ajax({
      url: '${pageContext.servletContext.contextPath}/address/deleteAddress.action',
      method: 'POST',
      data: { id: addressId },
      success: function() {
          location.reload();
      },
      error: function() {
        alert('网络错误，请重试');
      }
    });
  }
</script>
</body>
</html>
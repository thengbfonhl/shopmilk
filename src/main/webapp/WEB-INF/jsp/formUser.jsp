<%@ page pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Thêm người dùng | ShopMilk Admin</title>
  <link rel="stylesheet" href="/static/admin/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.5.0/css/font-awesome.min.css">
  <link rel="stylesheet" href="/static/admin/css/AdminLTE.min.css">
  <link rel="stylesheet" href="/static/admin/css/skins/_all-skins.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <style>
    body,.main-header .logo,.main-sidebar{font-family:Inter,sans-serif}.skin-blue .main-header .logo,.skin-blue .main-header .navbar,.skin-blue .main-sidebar{background:#0c1a2e}.skin-blue .sidebar-menu>li.active>a,.skin-blue .sidebar-menu>li:hover>a{background:#1a73e8}.skin-blue .sidebar-menu>li>a{color:#b0bec5}.skin-blue .sidebar-menu>li>a:hover{color:#fff}.sidebar-menu .treeview-menu>li>a{color:#90a4ae!important}.main-header .logo span{color:#4fc3f7;font-weight:700}.main-header .navbar .sidebar-toggle{color:#90caf9}body{background:#f4f6fb}.form-card{border-radius:12px;box-shadow:0 4px 18px rgba(0,0,0,.08);border-top:3px solid #1a73e8}.form-control{height:42px;border-radius:7px;box-shadow:none}.control-label{font-weight:600;color:#344054}
  </style>
</head>
<body class="hold-transition skin-blue sidebar-mini">
<div class="wrapper">
  <jsp:include page="admin/header.jsp" />
  <jsp:include page="admin/sidebar.jsp"><jsp:param name="active" value="user"/></jsp:include>
  <div class="content-wrapper" style="background:#f4f6fb">
    <section class="content-header" style="background:#0c1a2e;padding:16px 24px">
      <h1 style="color:#fff;font-size:20px;font-weight:700;margin:0"><i class="fa fa-user-plus" style="color:#4fc3f7;margin-right:8px"></i>Thêm người dùng</h1>
      <ol class="breadcrumb" style="background:transparent;margin:4px 0 0;padding:0">
        <li><a href="/admin" style="color:#90caf9">Trang Chủ</a></li><li><a href="/admin/userManager" style="color:#90caf9">Người Dùng</a></li><li class="active" style="color:#fff">Thêm mới</li>
      </ol>
    </section>
    <section class="content">
      <div class="box form-card"><div class="box-header with-border"><h3 class="box-title"><i class="fa fa-id-card-o"></i> Thông tin tài khoản</h3></div>
        <div class="box-body" style="padding:28px">
          <c:if test="${not empty message}"><div class="alert alert-danger"><i class="fa fa-exclamation-circle"></i> ${message}</div></c:if>
          <form:form action="/admin/userManager/save" modelAttribute="userForm" method="post" cssClass="form-horizontal" autocomplete="off">
            <div class="form-group"><label class="col-sm-3 control-label" for="firstName">Họ</label><div class="col-sm-7"><form:input path="firstName" id="firstName" cssClass="form-control" maxlength="255" required="required" placeholder="Nhập họ"/></div></div>
            <div class="form-group"><label class="col-sm-3 control-label" for="lastName">Tên</label><div class="col-sm-7"><form:input path="lastName" id="lastName" cssClass="form-control" maxlength="255" required="required" placeholder="Nhập tên"/></div></div>
            <div class="form-group"><label class="col-sm-3 control-label" for="mail">Email</label><div class="col-sm-7"><form:input path="mail" id="mail" type="email" cssClass="form-control" maxlength="255" required="required" placeholder="name@example.com"/></div></div>
            <div class="form-group"><label class="col-sm-3 control-label" for="password">Mật khẩu</label><div class="col-sm-7"><form:password path="password" id="password" cssClass="form-control" minlength="8" maxlength="72" required="required" placeholder="Ít nhất 8 ký tự"/></div></div>
            <div class="form-group"><label class="col-sm-3 control-label" for="confirmPassword">Xác nhận mật khẩu</label><div class="col-sm-7"><input name="confirmPassword" id="confirmPassword" type="password" class="form-control" minlength="8" maxlength="72" required placeholder="Nhập lại mật khẩu" autocomplete="new-password"></div></div>
            <div class="form-group"><label class="col-sm-3 control-label" for="role">Vai trò</label><div class="col-sm-7"><select name="role" id="role" class="form-control"><option value="user">Người dùng</option><option value="admin">Quản trị viên</option></select><p class="help-block">Mật khẩu sẽ được mã hóa trước khi lưu.</p></div></div>
            <div class="form-group" style="margin-top:28px"><div class="col-sm-offset-3 col-sm-7"><button type="submit" class="btn btn-primary" style="border:0;border-radius:7px;padding:10px 22px;background:#1a73e8"><i class="fa fa-save"></i> Tạo tài khoản</button> <a href="/admin/userManager" class="btn btn-default" style="border-radius:7px;padding:10px 22px">Quay lại</a></div></div>
          </form:form>
        </div>
      </div>
    </section>
  </div>
  <footer class="main-footer"><strong>ShopMilk Admin</strong></footer>
</div>
<script src="/static/admin/jQuery/jQuery-2.2.0.min.js"></script><script src="/static/admin/js/bootstrap.min.js"></script><script src="/static/admin/js/app.min.js"></script>
</body>
</html>

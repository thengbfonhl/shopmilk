<%@ page pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <title>Hồ sơ của tôi | ShopMilk</title>
  <jsp:include page="website/head.jsp" />
</head>
<body>
  <jsp:include page="website/header.jsp" />
  <main class="min-h-[70vh] bg-milk px-4 py-12 sm:px-6">
    <div class="mx-auto max-w-3xl">
      <div class="mb-8">
        <p class="text-sm font-semibold uppercase tracking-[.18em] text-brand-DEFAULT">Tài khoản ShopMilk</p>
        <h1 class="mt-2 text-3xl font-bold text-dark">Hồ sơ của tôi</h1>
        <p class="mt-2 text-gray-500">Xem và cập nhật thông tin cá nhân của bạn.</p>
      </div>
      <div class="rounded-3xl border border-gray-100 bg-white p-6 shadow-sm sm:p-9">
        <c:if test="${not empty message}"><div class="mb-6 rounded-xl border border-green-200 bg-green-50 px-4 py-3 text-sm text-green-800"><i class="ph ph-check-circle mr-1"></i>${message}</div></c:if>
        <c:if test="${not empty error}"><div class="mb-6 rounded-xl border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-800"><i class="ph ph-warning-circle mr-1"></i>${error}</div></c:if>
        <div class="mb-8 flex items-center gap-4 rounded-2xl bg-blue-50 p-5">
          <div class="flex h-14 w-14 items-center justify-center rounded-full bg-brand-DEFAULT text-xl font-bold text-white"><c:out value="${empty profile.firstName ? 'U' : profile.firstName.substring(0,1).toUpperCase()}"/></div>
          <div><p class="font-semibold text-dark"><c:out value="${profile.firstName}"/> <c:out value="${profile.lastName}"/></p><p class="text-sm text-gray-500"><c:out value="${profile.mail}"/></p></div>
        </div>
        <form action="${pageContext.request.contextPath}/profile" method="post" class="space-y-5">
          <div class="grid grid-cols-1 gap-5 sm:grid-cols-2">
            <label class="block"><span class="mb-2 block text-sm font-semibold text-gray-700">Họ</span><input name="firstName" type="text" maxlength="255" required value="<c:out value='${profile.firstName}'/>" class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3 text-gray-800 outline-none transition focus:border-brand-DEFAULT focus:bg-white focus:ring-2 focus:ring-blue-100"></label>
            <label class="block"><span class="mb-2 block text-sm font-semibold text-gray-700">Tên</span><input name="lastName" type="text" maxlength="255" required value="<c:out value='${profile.lastName}'/>" class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3 text-gray-800 outline-none transition focus:border-brand-DEFAULT focus:bg-white focus:ring-2 focus:ring-blue-100"></label>
          </div>
          <label class="block"><span class="mb-2 block text-sm font-semibold text-gray-700">Email đăng nhập</span><input name="mail" type="email" maxlength="255" required value="<c:out value='${profile.mail}'/>" class="w-full rounded-xl border border-gray-200 bg-gray-50 px-4 py-3 text-gray-800 outline-none transition focus:border-brand-DEFAULT focus:bg-white focus:ring-2 focus:ring-blue-100"><span class="mt-2 block text-xs text-gray-500">Email này được dùng để đăng nhập và nhận thông báo.</span></label>
          <div class="flex flex-wrap items-center gap-3 pt-3"><button type="submit" class="inline-flex items-center gap-2 rounded-xl bg-brand-DEFAULT px-6 py-3 font-semibold text-white shadow-sm hover:bg-brand-dark"><i class="ph ph-floppy-disk text-lg"></i>Lưu thay đổi</button><a href="${pageContext.request.contextPath}/my-orders" class="rounded-xl border border-gray-200 px-6 py-3 font-semibold text-gray-600 hover:bg-gray-50">Đơn hàng của tôi</a></div>
        </form>
      </div>
    </div>
  </main>
  <jsp:include page="website/footer.jsp" />
</body>
</html>

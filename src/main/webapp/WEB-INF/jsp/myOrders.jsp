<%@ page pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
  <title>Đơn hàng của tôi | Shop Milk</title>
  <jsp:include page="website/head.jsp" />
</head>
<body>
  <jsp:include page="website/header.jsp" />
  <main class="min-h-[65vh] py-12 sm:py-16">
    <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="mb-8">
        <p class="text-sm font-semibold uppercase tracking-[0.18em] text-brand-DEFAULT">Tài khoản của bạn</p>
        <h1 class="mt-2 text-3xl sm:text-4xl font-bold text-dark">Đơn hàng của tôi</h1>
        <p class="mt-2 text-gray-500">Theo dõi trạng thái và xem lại các sản phẩm bạn đã đặt.</p>
      </div>

      <c:choose>
        <c:when test="${empty orders}">
          <section class="rounded-3xl border border-gray-100 bg-white p-10 sm:p-14 text-center shadow-sm">
            <div class="mx-auto flex h-16 w-16 items-center justify-center rounded-2xl bg-blue-50 text-brand-DEFAULT">
              <i class="ph ph-receipt text-3xl"></i>
            </div>
            <h2 class="mt-5 text-xl font-semibold text-dark">Bạn chưa có đơn hàng nào</h2>
            <p class="mt-2 text-gray-500">Các đơn đặt sau khi đăng nhập sẽ xuất hiện tại đây.</p>
            <a href="${pageContext.request.contextPath}/allProduct" class="mt-6 inline-flex items-center gap-2 rounded-xl bg-brand-DEFAULT px-5 py-3 font-semibold text-white hover:bg-brand-dark">
              Khám phá sản phẩm <i class="ph ph-arrow-right"></i>
            </a>
          </section>
        </c:when>
        <c:otherwise>
          <div class="space-y-5">
            <c:forEach items="${orders}" var="order">
              <article class="overflow-hidden rounded-2xl border border-gray-100 bg-white shadow-sm">
                <header class="flex flex-col gap-3 border-b border-gray-100 bg-gray-50/70 px-5 py-4 sm:flex-row sm:items-center sm:justify-between sm:px-6">
                  <div class="flex flex-wrap items-center gap-x-5 gap-y-2">
                    <div>
                      <span class="text-xs uppercase tracking-wide text-gray-400">Mã đơn</span>
                      <p class="font-bold text-dark">#${order.id}</p>
                    </div>
                    <div>
                      <span class="text-xs uppercase tracking-wide text-gray-400">Ngày đặt</span>
                      <p class="font-medium text-gray-700"><fmt:formatDate value="${order.date}" pattern="dd/MM/yyyy" /></p>
                    </div>
                  </div>
                  <c:choose>
                    <c:when test="${order.status == 0}"><c:set var="statusStyle" value="bg-amber-50 text-amber-700" /></c:when>
                    <c:when test="${order.status == 1}"><c:set var="statusStyle" value="bg-blue-50 text-blue-700" /></c:when>
                    <c:when test="${order.status == 2}"><c:set var="statusStyle" value="bg-emerald-50 text-emerald-700" /></c:when>
                    <c:otherwise><c:set var="statusStyle" value="bg-rose-50 text-rose-700" /></c:otherwise>
                  </c:choose>
                  <span class="inline-flex w-fit items-center rounded-full px-3 py-1.5 text-sm font-semibold ${statusStyle}">${order.statusLabel}</span>
                </header>

                <div class="divide-y divide-gray-100 px-5 sm:px-6">
                  <c:forEach items="${order.orderDetails}" var="item">
                    <div class="flex items-center justify-between gap-4 py-4">
                      <div class="min-w-0">
                        <p class="truncate font-semibold text-gray-800"><c:out value="${item.product.name}" /></p>
                        <p class="mt-1 text-sm text-gray-500">Số lượng: ${item.quantity}</p>
                      </div>
                      <p class="shrink-0 text-sm font-medium text-gray-700"><fmt:formatNumber value="${item.amount}" type="number" groupingUsed="true" /> đ</p>
                    </div>
                  </c:forEach>
                </div>

                <footer class="flex flex-col gap-2 border-t border-gray-100 px-5 py-4 sm:flex-row sm:items-center sm:justify-between sm:px-6">
                  <p class="text-sm text-gray-500"><i class="ph ph-map-pin mr-1"></i><c:out value="${order.address}" /></p>
                  <p class="text-right text-sm text-gray-500">Tổng thanh toán <strong class="ml-2 text-lg text-brand-DEFAULT"><fmt:formatNumber value="${order.total}" type="number" groupingUsed="true" /> đ</strong></p>
                </footer>
              </article>
            </c:forEach>
          </div>
        </c:otherwise>
      </c:choose>
    </div>
  </main>
  <jsp:include page="website/footer.jsp" />
  <script src="static/js/main.js"></script>
</body>
</html>

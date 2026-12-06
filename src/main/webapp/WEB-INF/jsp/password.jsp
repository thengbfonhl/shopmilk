<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <title>ShopMilk | Khôi phục mật khẩu</title>
    <jsp:include page="website/head.jsp" />
</head>
<body class="bg-gray-50 flex items-center justify-center min-h-screen relative overflow-hidden">
    <div class="relative z-10 w-full max-w-md p-8 m-4 bg-white/90 border border-gray-100 shadow-2xl rounded-3xl">
        <div class="text-center mb-8">
            <h1 class="text-3xl font-extrabold text-gray-900">Khôi phục mật khẩu</h1>
            <p class="text-gray-500 mt-2 text-sm">Nhập email tài khoản để nhận liên kết đặt lại mật khẩu.</p>
        </div>

        <c:if test="${not empty message}">
            <div class="mb-5 p-4 rounded-xl bg-blue-50 text-blue-700 text-sm" role="status">${message}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="mb-5 p-4 rounded-xl bg-red-50 text-red-700 text-sm" role="alert">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="mb-5 p-4 rounded-xl bg-green-50 text-green-700 text-sm" role="status">${success}</div>
        </c:if>

        <c:choose>
            <c:when test="${not empty token}">
                <c:choose>
                    <c:when test="${validToken}">
                        <form method="post" action="${pageContext.request.contextPath}/password/reset" class="space-y-5">
                            <input type="hidden" name="token" value="<c:out value='${token}'/>" />
                            <div>
                                <label class="block text-sm font-semibold text-gray-700 mb-2" for="newPassword">Mật khẩu mới</label>
                                <input class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-blue-200 outline-none" id="newPassword" type="password" name="newPassword" minlength="8" required />
                            </div>
                            <div>
                                <label class="block text-sm font-semibold text-gray-700 mb-2" for="confirmPassword">Nhập lại mật khẩu</label>
                                <input class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-blue-200 outline-none" id="confirmPassword" type="password" name="confirmPassword" minlength="8" required />
                            </div>
                            <button class="w-full py-3 rounded-xl bg-blue-600 hover:bg-blue-700 text-white font-bold" type="submit">Đặt lại mật khẩu</button>
                        </form>
                    </c:when>
                    <c:otherwise>
                        <p class="text-sm text-red-700">Liên kết không hợp lệ hoặc đã hết hạn. Hãy yêu cầu liên kết mới.</p>
                    </c:otherwise>
                </c:choose>
            </c:when>
            <c:otherwise>
                <form method="post" action="${pageContext.request.contextPath}/password" class="space-y-5">
                    <div>
                        <label class="block text-sm font-semibold text-gray-700 mb-2" for="email">Email tài khoản</label>
                        <input class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-blue-200 outline-none" id="email" type="email" name="email" autocomplete="email" required />
                    </div>
                    <button class="w-full py-3 rounded-xl bg-blue-600 hover:bg-blue-700 text-white font-bold" type="submit">Gửi liên kết đặt lại</button>
                </form>
            </c:otherwise>
        </c:choose>

        <div class="mt-7 text-center text-sm">
            <a class="font-bold text-blue-700 hover:underline" href="${pageContext.request.contextPath}/login">Quay lại đăng nhập</a>
        </div>
    </div>
</body>
</html>

package com.shopmilk.controller;

import java.io.IOException;
import java.util.Date;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.context.HttpSessionSecurityContextRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.shopmilk.test;
import com.shopmilk.DTOs.ResponseDTOs;
import com.shopmilk.entities.CartItem;
import com.shopmilk.entities.Order;
import com.shopmilk.entities.OrderDetail;
import com.shopmilk.entities.OrderDetailId;
import com.shopmilk.entities.Product;
import com.shopmilk.entities.User;
import com.shopmilk.service.CartItemService;
import com.shopmilk.service.CategoryService;
import com.shopmilk.service.OrderDetailService;
import com.shopmilk.service.OrderService;
import com.shopmilk.service.ProductService;
import com.shopmilk.service.UserService;
import com.shopmilk.service.PasswordResetService;

@Controller
public class mainController {

	@Autowired
	private CategoryService categoryService;

	@Autowired
	private ProductService productService;

	@Autowired
	private OrderService orderService;

	@Autowired
	private OrderDetailService detailService;

	@Autowired
	UserService userService;

	@Autowired
	private AuthenticationManager authenticationManager;

	@Autowired
	private PasswordResetService passwordResetService;

	@Autowired
	private CartItemService cartItemService;

	@RequestMapping(value = { "/", "/home" })
	public String index(ModelMap model) {
		model.addAttribute("categories", categoryService.findAll());
		model.addAttribute("bestSeller", productService.getTopSellingProducts(4));
		model.addAttribute("mostViews", productService.getByMostViews(8));
		return "index";
	}

	@RequestMapping("/allProduct")
	public String product(ModelMap model) {
		model.addAttribute("categories", categoryService.findAll());
		model.addAttribute("products", productService.findAll());
		return "product";
	}

	@GetMapping("/search")
	public String search(ModelMap model, @RequestParam("searchValue") String value) {
		model.addAttribute("categories", categoryService.findAll());
		if (productService.search(value).size() > 0) {
			model.addAttribute("products", productService.search(value));
		}
		return "product";
	}

	@GetMapping("/searchProduct")
	public String productFilter(ModelMap model, HttpServletRequest request) {

		String priceRange = request.getParameter("priceRange");
		String categoryID = request.getParameter("cateID");

		int id = 0;
		if (categoryID != null) {
			id = Integer.parseInt(categoryID);
		}
		model.addAttribute("categoryID", categoryID);
		model.addAttribute("categories", categoryService.findAll());

		long[] price = null;
		if (priceRange != null) {
			price = test.getPrice(priceRange);
		}
		try {
			if (categoryID == null) {
				model.addAttribute("priceValue1", price[0]);
				model.addAttribute("priceValue2", price[1]);
				if (productService.SearchByPriceRange(price[0], price[1]).size() > 0) {
					model.addAttribute("products", productService.SearchByPriceRange(price[0], price[1]));
				}
			} else if (priceRange == null) {
				if (productService.searchByCateID(id).size() > 0) {
					model.addAttribute("products", productService.searchByCateID(id));
				}
			} else if (categoryID != null && priceRange != null) {
				model.addAttribute("priceValue1", price[0]);
				model.addAttribute("priceValue2", price[1]);
				if (productService.SearchByCateAndPriceRange(id, price[0], price[1]).size() > 0) {
					model.addAttribute("products", productService.SearchByCateAndPriceRange(id, price[0], price[1]));
				}
			}
		} catch (NullPointerException e) {
			System.out.println(e.toString());
		}
		return "product";
	}

	@GetMapping("/productDetail")
	public String productDetail(ModelMap model, @RequestParam("cateID") int cateID,
			@RequestParam("productID") int productID) {
		model.addAttribute("product", productService.findById(productID));
		model.addAttribute("relatedProducts", productService.searchByCateID(cateID));
		return "productDetail";
	}

	@GetMapping("/order")
	public String testLoad(ModelMap model) {
		Order order = new Order();
		model.addAttribute("isLoggedInUser", false);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		if (authentication != null && authentication.isAuthenticated()
				&& authentication.getPrincipal() instanceof User) {
			User currentUser = (User) authentication.getPrincipal();
			model.addAttribute("isLoggedInUser", true);
			String firstName = currentUser.getFirstName() != null ? currentUser.getFirstName().trim() : "";
			String lastName = currentUser.getLastName() != null ? currentUser.getLastName().trim() : "";
			String fullName = (firstName + " " + lastName).trim();
			if (!fullName.isEmpty()) {
				order.setCustomerName(fullName);
			}
			model.addAttribute("loggedInUser", currentUser);
			model.addAttribute("cartItems", cartItemService.getCartByUserId(currentUser.getId()));
		}
		model.addAttribute("orderForm", order);
		model.addAttribute("orderDetailForm", new OrderDetail());
		return "checkout";
	}

	@GetMapping("/my-orders")
	public String myOrders(ModelMap model) {
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		if (authentication == null || !authentication.isAuthenticated()
				|| !(authentication.getPrincipal() instanceof User)) {
			return "redirect:/login";
		}

		User currentUser = (User) authentication.getPrincipal();
		model.addAttribute("orders", orderService.getOrdersForUser(currentUser.getId()));
		return "myOrders";
	}

	@GetMapping("/profile")
	public String profile(ModelMap model) {
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		if (authentication == null || !authentication.isAuthenticated()
				|| !(authentication.getPrincipal() instanceof User)) {
			return "redirect:/login";
		}
		User principal = (User) authentication.getPrincipal();
		model.addAttribute("profile", userService.findById(principal.getId()));
		return "profile";
	}

	@PostMapping("/profile")
	public String updateProfile(@RequestParam("firstName") String firstName,
			@RequestParam("lastName") String lastName, @RequestParam("mail") String mail, ModelMap model) {
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		if (authentication == null || !authentication.isAuthenticated()
				|| !(authentication.getPrincipal() instanceof User)) {
			return "redirect:/login";
		}
		User principal = (User) authentication.getPrincipal();
		String cleanFirstName = firstName == null ? "" : firstName.trim();
		String cleanLastName = lastName == null ? "" : lastName.trim();
		String cleanMail = mail == null ? "" : mail.trim();
		String error = null;
		if (cleanFirstName.isEmpty() || cleanLastName.isEmpty()) {
			error = "Vui lòng nhập đầy đủ họ và tên.";
		} else if (cleanFirstName.getBytes(java.nio.charset.StandardCharsets.UTF_8).length > 255
				|| cleanLastName.getBytes(java.nio.charset.StandardCharsets.UTF_8).length > 255) {
			error = "Họ và tên vượt quá giới hạn lưu trữ 255 byte.";
		} else if (!cleanMail.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
			error = "Vui lòng nhập email hợp lệ.";
		} else if (cleanMail.getBytes(java.nio.charset.StandardCharsets.UTF_8).length > 255) {
			error = "Email vượt quá giới hạn lưu trữ 255 byte.";
		}
		if (error == null && userService.updateProfile(principal.getId(), cleanFirstName, cleanLastName, cleanMail)) {
			User updated = userService.findById(principal.getId());
			SecurityContext context = SecurityContextHolder.getContext();
			context.setAuthentication(new org.springframework.security.authentication.UsernamePasswordAuthenticationToken(
					updated, authentication.getCredentials(), updated.getAuthorities()));
			model.addAttribute("profile", updated);
			model.addAttribute("message", "Hồ sơ đã được cập nhật.");
		} else {
			model.addAttribute("profile", userService.findById(principal.getId()));
			model.addAttribute("error", error != null ? error : "Email này đã được một tài khoản khác sử dụng.");
		}
		return "profile";
	}

	@PostMapping("/order")
	public org.springframework.http.ResponseEntity<String> addOrder(@ModelAttribute("orderForm") Order order,
			ModelMap model, HttpServletRequest request) {
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		User currentUser = (authentication != null && authentication.isAuthenticated()
				&& authentication.getPrincipal() instanceof User)
						? (User) authentication.getPrincipal()
						: null;

		String noProductParam = request.getParameter("noProductInCart");
		int noProduct = (noProductParam != null && !noProductParam.trim().isEmpty())
				? Integer.parseInt(noProductParam.trim())
				: 0;
		if (currentUser != null && cartItemService.getCartByUserId(currentUser.getId()).isEmpty()) {
			throw new org.springframework.web.server.ResponseStatusException(
					org.springframework.http.HttpStatus.BAD_REQUEST,
					"Giỏ hàng của bạn đang trống. Hãy chọn sản phẩm trước khi đặt hàng.");
		}

		if (noProduct > 0) {
			// Validate cart & stock BEFORE creating the order
			for (int i = 1; i <= noProduct; i++) {
				Product product = productService.findByName(request.getParameter("productName" + i));
				if (product == null) {
					throw new org.springframework.web.server.ResponseStatusException(
							org.springframework.http.HttpStatus.BAD_REQUEST,
							"Sản phẩm không tồn tại");
				}
				int noProductInCart = Integer.parseInt(request.getParameter("productQuantity" + i));
				if (product.getQuantity() < noProductInCart) {
					throw new org.springframework.web.server.ResponseStatusException(
							org.springframework.http.HttpStatus.BAD_REQUEST,
							"Số lượng sản phẩm trong kho không đủ");
				}
			}

			order.setDate(new Date());
			order.setUserId(currentUser != null ? currentUser.getId() : null);
			orderService.save(order);

			for (int i = 1; i <= noProduct; i++) {
				Product product = productService.findByName(request.getParameter("productName" + i));
				int noProductInCart = Integer.parseInt(request.getParameter("productQuantity" + i));

				product.setQuantity(product.getQuantity() - noProductInCart);
				productService.update(product);

				long total = product.getPrice() * noProductInCart;
				OrderDetail orderDetail = new OrderDetail();
				orderDetail.setId(new OrderDetailId(order.getId(), product.getId()));
				orderDetail.setOrder(order);
				orderDetail.setProduct(product);
				orderDetail.setQuantity(noProductInCart);
				orderDetail.setAmount(total);
				detailService.save(orderDetail);
			}
		} else if (currentUser != null) {
			java.util.List<CartItem> dbCart = cartItemService.getCartByUserId(currentUser.getId());
			if (dbCart.isEmpty()) {
				throw new org.springframework.web.server.ResponseStatusException(
						org.springframework.http.HttpStatus.BAD_REQUEST,
						"Giỏ hàng đang trống");
			}
			long calculatedTotal = 0L;
			for (CartItem ci : dbCart) {
				Product product = ci.getProduct();
				if (product.getQuantity() < ci.getQuantity()) {
					throw new org.springframework.web.server.ResponseStatusException(
							org.springframework.http.HttpStatus.BAD_REQUEST,
							"Số lượng sản phẩm " + product.getName() + " trong kho không đủ");
				}
				calculatedTotal += product.getPrice() * ci.getQuantity();
			}
			order.setTotal(calculatedTotal);
			order.setDate(new Date());
			order.setUserId(currentUser.getId());
			orderService.save(order);

			for (CartItem ci : dbCart) {
				Product product = ci.getProduct();
				int qty = ci.getQuantity();
				product.setQuantity(product.getQuantity() - qty);
				productService.update(product);

				OrderDetail orderDetail = new OrderDetail();
				orderDetail.setId(new OrderDetailId(order.getId(), product.getId()));
				orderDetail.setOrder(order);
				orderDetail.setProduct(product);
				orderDetail.setQuantity(qty);
				orderDetail.setAmount(product.getPrice() * qty);
				detailService.save(orderDetail);
			}
		} else {
			throw new org.springframework.web.server.ResponseStatusException(
					org.springframework.http.HttpStatus.BAD_REQUEST,
					"Giỏ hàng đang trống");
		}

		// Xóa giỏ hàng trong DB (CART_ITEM) của user sau khi đặt hàng thành công
		if (currentUser != null) {
			cartItemService.clearCart(currentUser.getId());
		}

		return org.springframework.http.ResponseEntity.ok("OK");
	}

	@GetMapping("/contact")
	public String contact() {
		return "contact";
	}

	@GetMapping("/khuyenmai")
	public String khuyenmai() {
		return "contact2";
	}

	@GetMapping("/dinhduong")
	public String dinhduong() {
		return "contact3";
	}

	@GetMapping("/login")
	public String login() {
		return "login";
	}

	// @PostMapping("/login")

	// phần controller xử lý đăng ký tài khoản.

	// controller này trả về view khi có request đến /register
	@RequestMapping(value = { "/register" }, method = RequestMethod.GET)
	public String index(final ModelMap model, final HttpServletRequest request, final HttpServletResponse response)
			throws IOException {
		// ResponseDTOs res = new ResponseDTOs("301","Email đã tồn tại");
		// model.addAttribute("res", res);
		User userEntity = new User();
		model.addAttribute("ac", userEntity);
		return "register";// tên của file jsp trong thư mục view }
	}

	// controller này xử lý khi người dùng bấm đăng ký. Nó sẽ post lên server 1
	// model, với các trường trùng với UserEntity dựa vào các past trong view. ex :
	// path="password"
	@RequestMapping(value = { "/save-ac" }, method = RequestMethod.POST)
	public String saveAc(@ModelAttribute("ac") User ac, final ModelMap model, final HttpServletRequest request,
			final HttpServletResponse response) throws IOException {
		String rawPassword = ac.getPassword();
		if (!userService.addUser(ac)) {
			ResponseDTOs res = new ResponseDTOs("301", "Email đã tồn tại");
			User userEntity = new User();
			model.addAttribute("ac", userEntity);
			model.addAttribute("res", res);
			model.addAttribute("message", "Email đã được sử dụng. Vui lòng đăng nhập hoặc dùng email khác.");

			return "register";
		}

		Authentication authentication = authenticationManager.authenticate(
				new UsernamePasswordAuthenticationToken(ac.getMail(), rawPassword));
		SecurityContext context = SecurityContextHolder.createEmptyContext();
		context.setAuthentication(authentication);
		SecurityContextHolder.setContext(context);
		request.getSession(true).setAttribute(HttpSessionSecurityContextRepository.SPRING_SECURITY_CONTEXT_KEY, context);
		return "redirect:/home";

	}

	@GetMapping("/password")
	public String passwordRecovery() {
		return "password";
	}

	@PostMapping("/password")
	public String requestPasswordReset(@RequestParam("email") String email, ModelMap model) {
		passwordResetService.sendResetLink(email);
		model.addAttribute("message", "Nếu email đã được đăng ký, bạn sẽ nhận được liên kết đặt lại mật khẩu.");
		return "password";
	}

	@GetMapping("/password/reset")
	public String resetPasswordPage(@RequestParam("token") String token, ModelMap model) {
		model.addAttribute("token", token);
		model.addAttribute("validToken", passwordResetService.isValidToken(token));
		return "password";
	}

	@PostMapping("/password/reset")
	public String resetPassword(@RequestParam("token") String token,
			@RequestParam("newPassword") String newPassword,
			@RequestParam("confirmPassword") String confirmPassword, ModelMap model) {
		model.addAttribute("token", token);
		if (!newPassword.equals(confirmPassword)) {
			model.addAttribute("validToken", passwordResetService.isValidToken(token));
			model.addAttribute("error", "Mật khẩu xác nhận không khớp.");
			return "password";
		}
		if (newPassword.length() < 8) {
			model.addAttribute("validToken", passwordResetService.isValidToken(token));
			model.addAttribute("error", "Mật khẩu cần có ít nhất 8 ký tự.");
			return "password";
		}
		if (!passwordResetService.resetPassword(token, newPassword)) {
			model.addAttribute("error", "Liên kết không hợp lệ hoặc đã hết hạn. Hãy yêu cầu liên kết mới.");
			return "password";
		}
		return "redirect:/login?password_reset=success";
	}

}

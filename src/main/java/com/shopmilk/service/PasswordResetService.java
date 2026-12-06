package com.shopmilk.service;

import java.time.Instant;
import java.io.UnsupportedEncodingException;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.MailException;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import com.shopmilk.entities.User;
import com.shopmilk.repository.UserRepo;

import javax.mail.MessagingException;
import javax.mail.internet.MimeMessage;

@Service
public class PasswordResetService {
	private static final Logger logger = LoggerFactory.getLogger(PasswordResetService.class);
	private static final long TOKEN_LIFETIME_SECONDS = 15 * 60;

	private final UserRepo userRepo;
	private final PasswordEncoder passwordEncoder;
	private final JavaMailSender mailSender;
	private final String mailFrom;
	private final String mailFromName;
	private final String baseUrl;
	private final Map<String, ResetToken> tokens = new ConcurrentHashMap<>();
	private final Map<String, String> emailTokens = new ConcurrentHashMap<>();

	public PasswordResetService(UserRepo userRepo, PasswordEncoder passwordEncoder, JavaMailSender mailSender,
			@Value("${shopmilk.mail.from:no-reply@shopmilk.local}") String mailFrom,
			@Value("${shopmilk.mail.from-name:ShopMilk}") String mailFromName,
			@Value("${shopmilk.base-url:http://localhost:9090}") String baseUrl) {
		this.userRepo = userRepo;
		this.passwordEncoder = passwordEncoder;
		this.mailSender = mailSender;
		this.mailFrom = mailFrom;
		this.mailFromName = mailFromName;
		this.baseUrl = baseUrl;
	}

	public void sendResetLink(String email) {
		if (!StringUtils.hasText(email)) {
			return;
		}
		String normalizedEmail = email.trim().toLowerCase(java.util.Locale.ROOT);
		User user = userRepo.findUserByEmail(normalizedEmail);
		if (user == null) {
			return;
		}

		String previousToken = emailTokens.remove(normalizedEmail);
		if (previousToken != null) {
			tokens.remove(previousToken);
		}
		String token = UUID.randomUUID().toString().replace("-", "");
		tokens.put(token, new ResetToken(normalizedEmail, Instant.now().plusSeconds(TOKEN_LIFETIME_SECONDS)));
		emailTokens.put(normalizedEmail, token);

		try {
			MimeMessage message = mailSender.createMimeMessage();
			MimeMessageHelper helper = new MimeMessageHelper(message, false, "UTF-8");
			helper.setFrom(mailFrom, mailFromName);
			helper.setTo(normalizedEmail);
			helper.setSubject("Đặt lại mật khẩu ShopMilk");
			helper.setText("Xin chào " + user.getFirstName() + ",\n\n"
					+ "Dùng liên kết sau để đặt lại mật khẩu trong vòng 15 phút:\n"
					+ baseUrl.replaceAll("/+$", "") + "/password/reset?token=" + token + "\n\n"
					+ "Nếu bạn không yêu cầu đổi mật khẩu, hãy bỏ qua email này.");
			mailSender.send(message);
		} catch (MailException | MessagingException | UnsupportedEncodingException ex) {
			tokens.remove(token);
			emailTokens.remove(normalizedEmail, token);
			logger.warn("Unable to send a password reset email.", ex);
		}
	}

	public boolean isValidToken(String token) {
		ResetToken resetToken = tokens.get(token);
		if (resetToken == null) {
			return false;
		}
		if (resetToken.expiresAt.isBefore(Instant.now())) {
			removeToken(token, resetToken);
			return false;
		}
		return true;
	}

	public boolean resetPassword(String token, String newPassword) {
		if (!isValidToken(token)) {
			return false;
		}
		ResetToken resetToken = tokens.get(token);
		User user = userRepo.findUserByEmail(resetToken.email);
		if (user == null) {
			removeToken(token, resetToken);
			return false;
		}
		user.setPassword(passwordEncoder.encode(newPassword));
		userRepo.save(user);
		removeToken(token, resetToken);
		return true;
	}

	private void removeToken(String token, ResetToken resetToken) {
		tokens.remove(token, resetToken);
		emailTokens.remove(resetToken.email, token);
	}

	private static final class ResetToken {
		private final String email;
		private final Instant expiresAt;

		private ResetToken(String email, Instant expiresAt) {
			this.email = email;
			this.expiresAt = expiresAt;
		}
	}
}

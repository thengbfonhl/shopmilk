package com.shopmilk.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.shopmilk.entities.User;
import com.shopmilk.repository.UserRepo;

@Service
public class UserServiceImpl implements UserService {
	@Autowired
	UserRepo userRepo;

	@Autowired
	PasswordEncoder passwordEncoder;

	@Override
	public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
		User user = userRepo.findUserByEmail(email == null ? null : email.trim().toLowerCase(java.util.Locale.ROOT));
		if (user == null) {
			throw new UsernameNotFoundException("Không tìm thấy tài khoản với email đã nhập");
		}
		return user;
	}

	@Override
	public boolean addUser(User user) {
		user.setMail(user.getMail().trim().toLowerCase(java.util.Locale.ROOT));
		if (userRepo.findUserByEmail(user.getMail()) != null) {
			return false;
		}
		user.setPassword(passwordEncoder.encode(user.getPassword()));
		user.setRole("user");
		userRepo.save(user);
		return true;
	}

	@Override
	public boolean createUser(User user, String role) {
		String normalizedMail = user.getMail().trim().toLowerCase(java.util.Locale.ROOT);
		if (userRepo.findUserByEmail(normalizedMail) != null) {
			return false;
		}
		user.setMail(normalizedMail);
		user.setPassword(passwordEncoder.encode(user.getPassword()));
		user.setRole("admin".equalsIgnoreCase(role) ? "admin" : "user");
		userRepo.save(user);
		return true;
	}

	@Override
	public boolean updateProfile(int id, String firstName, String lastName, String mail) {
		User user = userRepo.findById(id).orElse(null);
		if (user == null) {
			return false;
		}
		String normalizedMail = mail.trim().toLowerCase(java.util.Locale.ROOT);
		User existingWithMail = userRepo.findUserByEmail(normalizedMail);
		if (existingWithMail != null && !existingWithMail.getId().equals(id)) {
			return false;
		}
		user.setFirstName(firstName.trim());
		user.setLastName(lastName.trim());
		user.setMail(normalizedMail);
		userRepo.save(user);
		return true;
	}

	@Override
	public List<User> findAll() {
		return userRepo.findAll();
	}

	@Override
	public User findById(int id) {
		return userRepo.findById(id).orElse(null);
	}

	@Override
	public void updateRole(int id, String role) {
		User user = userRepo.findById(id).orElse(null);
		if (user != null) {
			user.setRole(role);
			userRepo.save(user);
		}
	}

	@Override
	public void deleteUser(int id) {
		userRepo.deleteById(id);
	}

	@Override
	public long countUsers() {
		return userRepo.countAllUsers();
	}

}


package com.deloitte.service;

import com.deloitte.model.User;

public interface UserService {
	int register(User user);

	User login(String email, String password);
}

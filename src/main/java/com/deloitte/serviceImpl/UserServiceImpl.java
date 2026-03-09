package com.deloitte.serviceImpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.UserDao;
import com.deloitte.exception.EmailNotExistsException;
import com.deloitte.model.User;
import com.deloitte.service.UserService;

@Service
public class UserServiceImpl implements UserService {

	@Autowired
	private UserDao userDao;

	@Override
	public int register(User user) {
		// TODO Auto-generated method stub
		if(userDao.existsByEmail(user.getEmail())) {
			throw new RuntimeException("email already exists");
		}
		return userDao.saveUser(user);
	}

	@Override
	public User login(String email, String password) {
		// TODO Auto-generated method stub
		User user = userDao.findByEmail(email);
		if(user==null) {
			throw new EmailNotExistsException("Email does not exist.Please signup first");
		}
		if (user != null && user.getPassword().equals(password)) {
			return user;
		}
		return null;
	}

}

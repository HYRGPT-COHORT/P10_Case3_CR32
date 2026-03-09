package com.deloitte.dao;

import com.deloitte.model.User;

public interface UserDao {
    int saveUser(User user);
    User findByEmail(String email);
    boolean existsByEmail(String email);
}

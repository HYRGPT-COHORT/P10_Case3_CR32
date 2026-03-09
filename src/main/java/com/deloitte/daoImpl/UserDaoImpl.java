package com.deloitte.daoImpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.dao.UserDao;
import com.deloitte.model.User;

@Repository
public class UserDaoImpl implements UserDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public int saveUser(User user) {
		// TODO Auto-generated method stub
		String sql = "insert into user(email,password)values(?,?)";
		return jdbcTemplate.update(sql, user.getEmail(), user.getPassword());
	}

	@Override
	public User findByEmail(String email) {
		// TODO Auto-generated method stub
		String sql = "SELECT * FROM user WHERE email=?";
		try {
		return jdbcTemplate.queryForObject(sql, new Object[] { email }, (rs, rowNum) -> {
			User u = new User();
			u.setUserId(rs.getLong("user_id"));
			u.setEmail(rs.getString("email"));
			u.setPassword(rs.getString("password"));
			u.setRole(rs.getString("role"));
			
			return u;
		
		});
		}catch(EmptyResultDataAccessException e) {
			return null;
		}
	}

	@Override
	public boolean existsByEmail(String email) {
		// TODO Auto-generated method stub
		String sql="select count(*) from user where email=?";
		Integer count=jdbcTemplate.queryForObject(sql,  Integer.class,email);
		return count!=null&& count>0;
		
	}

}

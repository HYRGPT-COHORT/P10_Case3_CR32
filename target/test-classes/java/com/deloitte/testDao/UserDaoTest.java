package com.deloitte.testDao;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.context.support.AbstractApplicationContext;

import com.deloitte.config.AppConfig;
import com.deloitte.config.TestConfig;
import com.deloitte.dao.UserDao;
import com.deloitte.model.User;

public class UserDaoTest {
  
	 static ApplicationContext context;
	    static UserDao userDao;

	    @BeforeAll
	    static void setup() {

	        context = new AnnotationConfigApplicationContext(TestConfig.class);
	        userDao = context.getBean(UserDao.class);

	    }

	    @Test
	    void testInsertUser() {

	        User user = new User();
	        user.setEmail("test@gmail.com");
	        user.setPassword("123456");
	        user.setRole("User");

	        int rec = userDao.saveUser(user);

	        assertTrue(rec > 0);
	    }

	    @Test
	    void testFindUserByEmail() {

	        User user = userDao.findByEmail("test@gmail.com");

	        assertNotNull(user);

	    }

	    @AfterAll
	    static void tearDown() {

	        ((AbstractApplicationContext) context).close();

	    }
	
}

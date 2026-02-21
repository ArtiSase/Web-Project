package com.servlet.service;

import java.sql.ResultSet;
import java.util.ArrayList;

import com.servlet.dao.UserDao;
import com.servlet.entity.User;

public class UserService {

	 UserDao userDao=new UserDao();
	
	public String saveUser(User user)
	{
		return userDao.saveUser(user);
	}
	
	public ResultSet loginUser(String email,String password)
	{
		return userDao.loginUser(email, password);
	}
	
//	public ArrayList<User> getAll()
//	{
//		return userDao.getAllUsers();
//	}
	
	public ArrayList<User> getAll()
	{
		ArrayList<User> users=userDao.getAllUsers();
		
		return users;
	}
	
	
}

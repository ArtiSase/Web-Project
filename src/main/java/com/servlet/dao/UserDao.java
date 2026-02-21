package com.servlet.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

import javax.lang.model.element.ModuleElement.UsesDirective;

import com.servlet.entity.User;
import com.servlet.utility.JDBCConnection;

public class UserDao {

	Connection con = JDBCConnection.getConnection();

	public String saveUser(User user) {
		try {
			PreparedStatement pst = con.prepareStatement("insert into users values(?,?,?,?,?)");

			pst.setString(1, user.getName());
			pst.setString(2, user.getEmail());
			pst.setString(3, user.getPassword());
			pst.setString(4, user.getCity());
			pst.setString(5, user.getGender());

			pst.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return "User Registered Successfully";
	}

	public ResultSet loginUser(String email,String password)
	{
		ResultSet rs=null;
		try {
		 PreparedStatement pst= con.prepareStatement("select * from users where email=? and password=?");
		 
		 pst.setString(1, email);
		 pst.setString(2, password);
		 
		  rs= pst.executeQuery();
		 
		 
		}catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return rs;
	}
	
	public ArrayList<User> getAllUsers()
	{
		ArrayList<User> users=new ArrayList<User>();
		try {
		Statement st= con.createStatement();
		ResultSet rs= st.executeQuery("select * from users");
		
		while(rs.next())
		{
			String name=rs.getString("name");
			String email=rs.getString("email");
			String password=rs.getString("password");
			String gender=rs.getString("gender");
			String city=rs.getString("city");
			
			User user=new User(name, email, password, city, gender);
			
			users.add(user);
		}
		
		}catch (Exception e) {
			e.printStackTrace();
		}
		
		return users;
	}
	
	
	
	
	
	
	

}
package com.servlet;

import java.io.IOException;
import java.sql.ResultSet;

import com.servlet.entity.User;
import com.servlet.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/do-login")
public class LoginServlet extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse arg1) throws ServletException, IOException {
		
		String email=req.getParameter("email");
		
		String password=req.getParameter("password");
		
		UserService service=new UserService();
		
		ResultSet rs= service.loginUser(email, password);
		
		try {
		if(rs.next())
		{
			String name=rs.getString("name");
			
			String userEmail=rs.getString("email");
			String userPassword=rs.getString("password");
			String gender=rs.getString("gender");
			String city=rs.getString("city");
			
			User user = new User(name, userEmail, userPassword, city, gender);
			
			req.setAttribute("user", user);
			req.getRequestDispatcher("profile.jsp").forward(req, arg1);
		}
		
		else
		{
			req.setAttribute("msg", "Invalid Email or Password...");
			req.getRequestDispatcher("login.jsp").include(req, arg1);
		}
		
		}catch (Exception e) {
			e.printStackTrace();
		}
		
		
	}
}

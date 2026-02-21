package com.servlet;

import java.io.IOException;

import com.servlet.entity.User;
import com.servlet.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/do-registration")
public class RegistrationServlet extends HttpServlet {

	//below method 
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		resp.setContentType("text/html");
		//browser response
//		resp.getWriter().println("Registration Successful");
		
		String name=req.getParameter("name");
		String email=req.getParameter("email");
		String password=req.getParameter("password");
		String city=req.getParameter("city");
		String gender=req.getParameter("gender");
		
		User user=new  User(name, email, password, city, gender);
		
		UserService userService=new UserService();
		
		String msg=userService.saveUser(user);
		
		req.setAttribute("msg", msg);
		
		req.getRequestDispatcher("register.jsp").include(req, resp);
//		resp.getWriter().println("<h2 style='color:green'>"+msg +"</h2>");
//		req.getRequestDispatcher("register.html").include(req, resp);
		
		
	}
}

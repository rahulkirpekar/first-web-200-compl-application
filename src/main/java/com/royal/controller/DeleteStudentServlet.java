package com.royal.controller;

import java.io.IOException;

import com.royal.dao.StudentDao;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DeleteStudentServlet extends HttpServlet
{
	@Override
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		int id = Integer.parseInt(request.getParameter("id"));
		
		System.out.println("DeleteStudentServlet Rno : " + id);
		
		StudentDao dao = new StudentDao();
		
		int rowsAffected = dao.deleteStudentById(id);
		
		RequestDispatcher rd = null;
		if (rowsAffected > 0) 
		{
			rd = request.getRequestDispatcher("ListStudentServlet");
		} 
		else 
		{
			rd = request.getRequestDispatcher("student-registration.jsp");
		}
		rd.forward(request, response);
	}
}

package com.activity;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import detailsregister.InsertInfo;
import detailsregister.User_details;
import com.connection.Dbconn;

@WebServlet("/Registration")
public class Registration extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public Registration() {
		super();
		//
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		//
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		//

		response.setContentType("text/html;charset=UTF-8");
		PrintWriter pw = response.getWriter();
		int id = 0;
        String temp_id = "CH202425";
        
        try {
        Connection con = Dbconn.conn();
        PreparedStatement ps=con.prepareStatement("SELECT * FROM tblregister ORDER BY ID_Patient DESC LIMIT 1");
			ResultSet rs=ps.executeQuery();
			System.out.println("User Query: "+ps);
			 if(rs.next())
			 {
			    id=rs.getInt("ID_Patient");
				System.out.println("User id: "+id);
			 }
			 int a = id+1;
			 System.out.println("Max Id: "+a);
			 String SmartCardNo = temp_id + a;
			 System.out.println("SmartCardNo. is ="+SmartCardNo);
        } catch (Exception e) { e.getMessage();
        e.printStackTrace();
        }
		String name = request.getParameter("txtname"), emailid = request.getParameter("email"),
				mobile = request.getParameter("txtmobile"), password = request.getParameter("txtpwd"),
				address = request.getParameter("txtaddress"), gender = request.getParameter("gender");
		String roll = request.getParameter("roll");
		System.out.println("Roll= "+roll);
		User_details uid = new User_details();
		uid.setUsername(name);
		uid.setAddr(address);
		uid.setemail(emailid);
		uid.setpwd(password);
		uid.setgender(gender);
		uid.setMonbileNo(mobile);
		int i = 0;
		if (roll.equals("Patient")) {
			String hospital_name = request.getParameter("hospital_name");
			String SmartCardNo = request.getParameter("SmartCardNo");

			i = InsertInfo.insertPatient(uid, hospital_name, SmartCardNo);
		} else if (roll.equals("Admin")) {
			i = InsertInfo.inserthospital(uid);

		} else {

			i = InsertInfo.insertInsurance(uid);
		}

		if (i != 0) {
			System.out.println("OK ");
			pw.println("<script> alert(' Register Successfuly');</script>");
			RequestDispatcher rd = request.getRequestDispatcher("/LoginPage.jsp");
			rd.include(request, response);
		} else {

			RequestDispatcher rd = request.getRequestDispatcher("/RegisterPage.jsp");
			rd.include(request, response);
			// System.out.print(" Wrong ID and Password");

		}

	}

}

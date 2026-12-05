	package com.Controller;
	
	import java.io.IOException;
	import javax.servlet.ServletException;
	import javax.servlet.annotation.WebServlet;
	import javax.servlet.http.HttpServlet;
	import javax.servlet.http.HttpServletRequest;
	import javax.servlet.http.HttpServletResponse;
	
	import com.Dao.CertificateDB;
	import com.Model.CertificateData;
	
	/**
	 * Servlet implementation class ApplyCertificateData
	 */
	@WebServlet("/ApplyCertif")
	public class ApplyCertif extends HttpServlet {
		private static final long serialVersionUID = 1L;
	       
	    /**
	     * @see HttpServlet#HttpServlet()
	     */
	    public ApplyCertif() {
	        super();
	        // TODO Auto-generated constructor stub
	    }
	
		/**
		 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
		 */
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			// TODO Auto-generated method stub
			
		}
	
		/**
		 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
		 */
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
			request.setCharacterEncoding("UTF-8");
			String username = request.getParameter("username");
			String fname = request.getParameter("fname");
			String lname = request.getParameter("lname");
			String email = request.getParameter("email");
			String phone = request.getParameter("phone");
			String center = request.getParameter("center");
			String course = request.getParameter("course");
			String sdate = request.getParameter("sdate");
			String edate = request.getParameter("edate");
			
			if (isBlank(username) || isBlank(fname) || isBlank(lname) || isBlank(email)
					|| isBlank(phone) || isBlank(center) || isBlank(course) || isBlank(sdate) || isBlank(edate)) {
				response.sendRedirect("Student/ApplyCertificate.jsp?error=Please+complete+every+field");
				return;
			}
			CertificateData cerData = new CertificateData();
			cerData.setUsername(username);
			cerData.setFname(fname);
			cerData.setLname(lname);
			cerData.setEmail(email);
			cerData.setPhone(phone);
			cerData.setCenter(center);
			cerData.setCourse(course);
			cerData.setSdate(sdate);
			cerData.setEdate(edate);
			
			CertificateDB cerDB = new CertificateDB();
			try {
				int i = cerDB.insertData(cerData);
				response.sendRedirect("Student/ApplyCertificate.jsp?success=" + (i > 0));
			} catch (IllegalStateException e) {
				getServletContext().log("Certificate request could not be saved", e);
				response.sendRedirect("Student/ApplyCertificate.jsp?error=Unable+to+save+your+request");
			}
		}
	
		private boolean isBlank(String value) {
			return value == null || value.trim().isEmpty();
		}
	
	}

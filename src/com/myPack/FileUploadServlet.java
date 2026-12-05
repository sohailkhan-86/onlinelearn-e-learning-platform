package com.myPack;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.databases.Conn;

/**
 * Servlet implementation class FileUploadServlet
 */
@WebServlet("/FileUploadServlet")
@MultipartConfig(
	    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
	    maxFileSize = 1024 * 1024 * 10,       // 10MB
	    maxRequestSize = 1024 * 1024 * 50     // 50MB
	)
public class FileUploadServlet extends HttpServlet {
	public static final String UPLOAD_DIR = "images";
       
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		request.setCharacterEncoding("UTF-8");
		response.setContentType("text/html;charset=UTF-8");
		String instructorName = request.getParameter("instructorName");
		String technicalSkill = request.getParameter("technicalSkill");
		String experience = request.getParameter("experience");
		Part part = request.getPart("file");
		if (part == null || part.getSize() == 0) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Please select an image.");
			return;
		}
		String originalFileName = extractFileName(part);
		String contentType = part.getContentType();
		
		// allow only image file
		if(contentType == null || !contentType.startsWith("image/") || !originalFileName.contains("."))
		{
			response.getWriter().println("Error: Only image file are allowed.");
			return;
		}
		// generate unique file name
		String fileExtension = originalFileName.substring(originalFileName.lastIndexOf(".")).toLowerCase();
		if (!fileExtension.matches("\\.(jpg|jpeg|png|gif|webp)")) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Only JPG, PNG, GIF and WEBP files are allowed.");
			return;
		}
		String newFileName = System.currentTimeMillis()+fileExtension;
		
		// build upload path
		String applicationPath = getServletContext().getRealPath("");
		String uploadPath = applicationPath + File.separator + UPLOAD_DIR;
		
		File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String fullSavePath = uploadPath + File.separator + newFileName;
        part.write(fullSavePath);  // Save file to disk

        String dbFilePath = UPLOAD_DIR + File.separator + newFileName;

        // Save metadata to DB
		try (Connection dbs = Conn.getConn(); PreparedStatement pst = dbs.prepareStatement(
                "insert into instructordata(name, skill, experience, filename, path) VALUES (?, ?, ?, ?, ?)"
			)) {
            pst.setString(1, instructorName);
            pst.setString(2, technicalSkill);
            pst.setString(3, experience);
            pst.setString(4, dbFilePath);
            pst.setString(5, fullSavePath);

            pst.executeUpdate();
           

            // Redirect to view page
            response.sendRedirect("Admin/AddInstructorPage.jsp");

		} catch (Exception e) {
			getServletContext().log("Could not save instructor", e);
			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Could not save instructor details.");
        }
    }

    // Extract filename from HTTP header
    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String token : contentDisp.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }
}

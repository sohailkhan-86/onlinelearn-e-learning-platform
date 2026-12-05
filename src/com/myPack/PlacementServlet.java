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
 * Servlet implementation class PlacementServlet
 */
@WebServlet("/PlacementServlet")
@MultipartConfig(
	    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
	    maxFileSize = 1024 * 1024 * 10,       // 10MB
	    maxRequestSize = 1024 * 1024 * 50     // 50MB
	)
public class PlacementServlet extends HttpServlet {
	public static final String UPLOAD_DIR = "images";
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public PlacementServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		response.setContentType("text/html;charset=UTF-8");
		String name = request.getParameter("name");
		String company = request.getParameter("company");
		String packages = request.getParameter("packages");
		String placementDetails = request.getParameter("placementDetails");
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
                "insert into placement(name, company, packages, placementDetails, filename, path) values (?, ?, ?, ?, ?, ?)"
			)) {
            pst.setString(1, name);
            pst.setString(2, company);
            pst.setString(3, packages);
            pst.setString(4, placementDetails);
            pst.setString(5, dbFilePath);
            pst.setString(6, fullSavePath);

            pst.executeUpdate();
           

            // Redirect to view page
            response.sendRedirect("Admin/StudentPlacementPage.jsp");

		} catch (Exception e) {
			getServletContext().log("Could not save placement", e);
			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Could not save placement details.");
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

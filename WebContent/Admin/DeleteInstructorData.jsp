<%@page import="java.nio.file.Path"%>
<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
if (!"POST".equalsIgnoreCase(request.getMethod())) {
    response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
    return;
}
String adminEmail = (String) session.getAttribute("email");
if (adminEmail == null || !"admin@gmail.com".equalsIgnoreCase(adminEmail.trim())) {
    response.sendRedirect("../Login.jsp");
    return;
}
String id = request.getParameter("id");
if (id == null || !id.matches("\\d+")) {
    response.sendRedirect("AdminHome.jsp?error=invalid_instructor");
    return;
}

String filename = null;
try (Connection connection = Conn.getConn()) {
    try (PreparedStatement find = connection.prepareStatement(
            "select filename from instructordata where id = ?")) {
        find.setLong(1, Long.parseLong(id));
        try (ResultSet result = find.executeQuery()) {
            if (result.next()) {
                filename = result.getString("filename");
            }
        }
    }
    try (PreparedStatement delete = connection.prepareStatement(
            "delete from instructordata where id = ?")) {
        delete.setLong(1, Long.parseLong(id));
        if (delete.executeUpdate() == 0) {
            response.sendRedirect("AdminHome.jsp?error=instructor_not_found");
            return;
        }
    }

    // Remove only a file inside this deployment's images directory.
    if (filename != null && !filename.trim().isEmpty()) {
        String imagesRoot = application.getRealPath("/images");
        if (imagesRoot != null) {
            Path root = new java.io.File(imagesRoot).getCanonicalFile().toPath();
            String basename = filename.replace('\\', '/');
            basename = basename.substring(basename.lastIndexOf('/') + 1);
            Path candidate = root.resolve(basename).normalize();
            if (candidate.startsWith(root) && candidate.toFile().isFile()) {
                candidate.toFile().delete();
            }
        }
    }
    response.sendRedirect("AdminHome.jsp?success=instructor_deleted");
} catch (Exception e) {
    application.log("Could not delete instructor", e);
    response.sendRedirect("AdminHome.jsp?error=delete_instructor_failed");
}
%>

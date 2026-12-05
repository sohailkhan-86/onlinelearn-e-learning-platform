<%@page import="com.databases.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String id = request.getParameter("id");
if (id == null || !id.matches("\\d+")) {
    response.sendRedirect("ShowCourses.jsp");
    return;
}
try (Connection connection = Conn.getConn();
     PreparedStatement statement = connection.prepareStatement("delete from registercourse where id = ?")) {
    statement.setLong(1, Long.parseLong(id));
    statement.executeUpdate();
    response.sendRedirect("ShowCourses.jsp?success=deleted");
} catch (SQLException e) {
    getServletContext().log("Could not delete course", e);
    response.sendRedirect("ShowCourses.jsp?error=delete_failed");
}
%>

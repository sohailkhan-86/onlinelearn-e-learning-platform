package com.databases;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conn {
	private static final String DEFAULT_URL =
			"jdbc:mysql://localhost:3306/Online learn?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";

	private Conn() { }

	/**
	 * Gets a new MySQL connection. Configure credentials without editing source:
	 * -Donlinelearn.db.user=root -Donlinelearn.db.password=yourPassword
	 * Environment alternatives: ONLINELEARN_DB_USER and ONLINELEARN_DB_PASSWORD.
	 */
	public static Connection getConn() throws SQLException {
		String url = value("onlinelearn.db.url", "ONLINELEARN_DB_URL", DEFAULT_URL);
		String username = value("onlinelearn.db.user", "ONLINELEARN_DB_USER", null);
        String password = value("onlinelearn.db.password", "ONLINELEARN_DB_PASSWORD", null);
        if (username == null || password == null) {
            throw new SQLException("Configure ONLINELEARN_DB_USER and ONLINELEARN_DB_PASSWORD (or the matching JVM properties) before starting the application.");
        }
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new SQLException("MySQL Connector/J is missing from WEB-INF/lib", e);
		}
		return DriverManager.getConnection(url, username, password);
	}

	private static String value(String property, String environment, String defaultValue) {
		String configured = System.getProperty(property);
		if (configured == null || configured.trim().isEmpty()) {
			configured = System.getenv(environment);
		}
		return configured == null || configured.trim().isEmpty() ? defaultValue : configured.trim();
	}
}

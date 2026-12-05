package com.Dao;

import java.sql.*;

import com.Model.CertificateData;
import com.databases.*;

public class CertificateDB {

	public int insertData(CertificateData cerData)
	{
		String sql = "insert into certificate (username,fname,lname,email,phone,center,course,sdate,edate) values (?,?,?,?,?,?,?,?,?)";
		try (Connection dbs = Conn.getConn(); PreparedStatement ps = dbs.prepareStatement(sql)) {
			ps.setString(1, cerData.getUsername());
			ps.setString(2, cerData.getFname());
			ps.setString(3, cerData.getLname());
			ps.setString(4, cerData.getEmail());
			ps.setString(5, cerData.getPhone());
			ps.setString(6, cerData.getCenter());
			ps.setString(7, cerData.getCourse());
			ps.setString(8, cerData.getSdate());
			ps.setString(9, cerData.getEdate());
			return ps.executeUpdate();
		}catch(SQLException e) {
			throw new IllegalStateException("Could not save the certificate request.", e);
		}
	}
}

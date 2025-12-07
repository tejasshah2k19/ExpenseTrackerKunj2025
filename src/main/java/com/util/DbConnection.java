package com.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnection {

	public static Connection getConnection() {

		try {
			String driverName = "com.mysql.cj.jdbc.Driver";
			String dbUrl = "jdbc:mysql://localhost:3306/exptrackerkunj2025";
			String userName = "root";
			String password = "root";

			Class.forName(driverName);

			Connection con = DriverManager.getConnection(dbUrl, userName, password);
			return con;
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

}

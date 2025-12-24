package com.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnection {

	public static Connection getConnection() {

		String driverName = "com.mysql.cj.jdbc.Driver";
		String dbUrl = "jdbc:mysql://localhost:3306/kunj";
		String userName = "root";
		String password = "root";

		// type1 ->
		// type2 ->
		// type3 -> must load driver
		// type4 -> no need to load driver
		try {
			// step 1:
//			 load driver
			Class.forName(driverName);

			// step 2:
			// open connection
			Connection con = DriverManager.getConnection(dbUrl, userName, password);
			System.out.println(con);

			//
			return con;

		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;

	}

	public static void main(String[] args) {

		
		
		
	}
}

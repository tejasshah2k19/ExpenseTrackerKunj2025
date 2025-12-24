package com.util;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class DBUserOp {

	static void addUser(String firstName, String lastName, String email, String password) {

		try {
			// open db connection
			Connection con = DbConnection.getConnection();

			// query -> PreparedStatement -> any query
			String insertQuery = "insert into users (firstName,lastName,email,password) values (?,?,?,?)";

			PreparedStatement pstmt = con.prepareStatement(insertQuery);//compile , parse , optimizing -> cache  v3 
			
			pstmt.setString(1, firstName);
			pstmt.setString(2, lastName);
			pstmt.setString(3, email);
			pstmt.setString(4, password);
			int count = pstmt.executeUpdate(); //insert delet update 
			System.out.println(count+" record inserted");
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	static void listUser() {

	}

	static void deleteUser() {

	}

	public static void main(String[] args) {
		addUser("ram", "patel", "ram@gmail.com", "ram12345");
	}
}

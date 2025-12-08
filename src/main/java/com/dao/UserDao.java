package com.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.time.LocalDate;

import com.bean.UserBean;
import com.util.DbConnection;

public class UserDao {

	public void addUser(UserBean userBean) {
		// insert
		try {
			// db connection
			Connection con = DbConnection.getConnection();
			PreparedStatement pstmt = con.prepareStatement(
					"insert into users (firstName,lastName,email,password,role,active,bornYear,createdAt,gender) values (?,?,?,?,?,?,?,?,?)");

			pstmt.setString(1, userBean.getFirstName());
			pstmt.setString(2, userBean.getLastName());
			pstmt.setString(3, userBean.getEmail());
			pstmt.setString(4, userBean.getPassword());
			pstmt.setString(5, userBean.getRole());
			pstmt.setBoolean(6, userBean.getActive());
			pstmt.setString(7, userBean.getBornYear());
			pstmt.setDate(8, userBean.getCreatedAt());
			pstmt.setString(9, userBean.getGender());

			pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

	}

	public UserBean authenticate(String email, String password) {
		return null;
	}
	
	
}

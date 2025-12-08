package com.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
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
		String query = "select * from users where email = ? and password = ? ";

		try {
			Connection con = DbConnection.getConnection(); 
			PreparedStatement pstmt = con.prepareStatement(query);
			pstmt.setString(1, email);
			pstmt.setString(2, password);
			
			ResultSet rs =  pstmt.executeQuery();
			
			if(rs.next()) {
				UserBean userBean = new UserBean();
				userBean.setFirstName(rs.getString("firstName"));
				userBean.setLastName(rs.getString("lastName"));
				userBean.setRole(rs.getString("role"));
				userBean.setEmail(rs.getString("email"));
				userBean.setUserId(rs.getInt("userId"));
				return userBean;
			}
			
		
		} catch (Exception e) {
			e.printStackTrace();
		}

		return null;
	}

}

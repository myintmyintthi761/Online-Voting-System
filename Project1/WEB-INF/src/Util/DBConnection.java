package Util;

import java.sql.*;

public class DBConnection {
	public static Connection openConnection(){
		Connection connection=null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			System.out.println("Load Driver");
			connection=DriverManager.getConnection("jdbc:mysql://localhost/project","root","root");
			System.out.println("Get Connection");

		} catch (Exception e) {
			e.printStackTrace();
		}
		return connection;
	}
}

package com.workzen.util;
import java.sql.*;
public class DBConnection {
 private static final String URL="jdbc:mysql://localhost:3306/workzen_db?useSSL=false&serverTimezone=UTC";
 private static final String USER="root";
 private static final String PASSWORD="Chand@01";
 static { try { Class.forName("com.mysql.cj.jdbc.Driver"); } catch(ClassNotFoundException e){ throw new ExceptionInInitializerError(e); } }
 public static Connection getConnection() throws SQLException { return DriverManager.getConnection(URL,USER,PASSWORD); }
}
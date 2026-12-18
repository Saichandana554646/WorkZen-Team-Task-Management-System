package com.workzen.dao;
import java.sql.*; import java.util.*;

import com.workzen.model.User;
import com.workzen.util.DBConnection;
public class UserDao {
 public User login(String email,String password)throws Exception{String q="SELECT * FROM users WHERE email=? AND password=?";
 try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(q)){p.setString(1,email);p.setString(2,password);try(ResultSet r=p.executeQuery()){if(r.next())return map(r);}}return null;}
 public boolean register(User u)throws Exception{String q="INSERT INTO users(full_name,email,password,role,department) VALUES(?,?,?,'MEMBER',?)";
 try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(q)){p.setString(1,u.getFullName());p.setString(2,u.getEmail());p.setString(3,u.getPassword());p.setString(4,u.getDepartment());return p.executeUpdate()>0;}}
 public List<User> all()throws Exception{List<User>a=new ArrayList<>();try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement("SELECT * FROM users ORDER BY full_name");ResultSet r=p.executeQuery()){while(r.next())a.add(map(r));}return a;}
 public int count()throws Exception{try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement("SELECT COUNT(*) FROM users");ResultSet r=p.executeQuery()){r.next();return r.getInt(1);}}
 public boolean emailExists(String e)throws Exception{try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement("SELECT id FROM users WHERE email=?")){p.setString(1,e);try(ResultSet r=p.executeQuery()){return r.next();}}}
 private User map(ResultSet r)throws Exception{User u=new User();u.setId(r.getInt("id"));u.setFullName(r.getString("full_name"));u.setEmail(r.getString("email"));u.setRole(r.getString("role"));u.setDepartment(r.getString("department"));return u;}
}
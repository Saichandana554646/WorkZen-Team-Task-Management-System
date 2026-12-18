package com.workzen.dao;
import java.sql.*;import java.util.*;

import com.workzen.model.Project;
import com.workzen.util.DBConnection;
public class ProjectDao{
 public List<Project> all()throws Exception{List<Project>a=new ArrayList<>();String q="SELECT p.*,u.full_name owner_name FROM projects p LEFT JOIN users u ON p.owner_id=u.id ORDER BY p.created_at DESC";
 try(Connection c=DBConnection.getConnection();PreparedStatement s=c.prepareStatement(q);ResultSet r=s.executeQuery()){while(r.next()){Project p=new Project();p.setId(r.getInt("id"));p.setName(r.getString("name"));p.setDescription(r.getString("description"));p.setStatus(r.getString("status"));p.setDueDate(r.getDate("due_date"));p.setOwnerId(r.getInt("owner_id"));p.setOwnerName(r.getString("owner_name"));a.add(p);}}return a;}
 public boolean save(Project p)throws Exception{String q="INSERT INTO projects(name,description,status,due_date,owner_id) VALUES(?,?,?,?,?)";try(Connection c=DBConnection.getConnection();PreparedStatement s=c.prepareStatement(q)){s.setString(1,p.getName());s.setString(2,p.getDescription());s.setString(3,p.getStatus());s.setDate(4,p.getDueDate());s.setInt(5,p.getOwnerId());return s.executeUpdate()>0;}}
 public boolean delete(int id)throws Exception{try(Connection c=DBConnection.getConnection();PreparedStatement s=c.prepareStatement("DELETE FROM projects WHERE id=?")){s.setInt(1,id);return s.executeUpdate()>0;}}
 public int count()throws Exception{try(Connection c=DBConnection.getConnection();PreparedStatement s=c.prepareStatement("SELECT COUNT(*) FROM projects");ResultSet r=s.executeQuery()){r.next();return r.getInt(1);}}
 /** Finds a project by name (case-insensitive). Returns null when it does not exist. */
 public Project findByName(String name)throws Exception{
  String q="SELECT id,name,description,status,due_date,owner_id FROM projects WHERE LOWER(name)=LOWER(?) LIMIT 1";
  try(Connection c=DBConnection.getConnection();PreparedStatement s=c.prepareStatement(q)){
   s.setString(1,name.trim());
   try(ResultSet r=s.executeQuery()){
    if(r.next()){Project p=new Project();p.setId(r.getInt("id"));p.setName(r.getString("name"));p.setDescription(r.getString("description"));p.setStatus(r.getString("status"));p.setDueDate(r.getDate("due_date"));p.setOwnerId(r.getInt("owner_id"));return p;}
   }
  }
  return null;
 }
 /** Inserts a project and returns its generated id. */
 public int saveAndGetId(Project p)throws Exception{
  String q="INSERT INTO projects(name,description,status,due_date,owner_id) VALUES(?,?,?,?,?)";
  try(Connection c=DBConnection.getConnection();PreparedStatement s=c.prepareStatement(q,Statement.RETURN_GENERATED_KEYS)){
   s.setString(1,p.getName());s.setString(2,p.getDescription());s.setString(3,p.getStatus());s.setDate(4,p.getDueDate());s.setInt(5,p.getOwnerId());
   s.executeUpdate();
   try(ResultSet k=s.getGeneratedKeys()){if(k.next())return k.getInt(1);}
  }
  throw new Exception("Could not create the project.");
 }
}
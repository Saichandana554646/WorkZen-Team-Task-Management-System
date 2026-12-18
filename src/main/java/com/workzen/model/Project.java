package com.workzen.model;
import java.sql.Date;
public class Project {
 private int id,ownerId; private String name,description,status,ownerName; private Date dueDate;
 public int getId(){return id;} public void setId(int v){id=v;}
 public int getOwnerId(){return ownerId;} public void setOwnerId(int v){ownerId=v;}
 public String getName(){return name;} public void setName(String v){name=v;}
 public String getDescription(){return description;} public void setDescription(String v){description=v;}
 public String getStatus(){return status;} public void setStatus(String v){status=v;}
 public String getOwnerName(){return ownerName;} public void setOwnerName(String v){ownerName=v;}
 public Date getDueDate(){return dueDate;} public void setDueDate(Date v){dueDate=v;}
}
package com.workzen.model;
public class User {
 private int id; private String fullName,email,password,role,department;
 public User(){} public User(String n,String e,String p,String r,String d){fullName=n;email=e;password=p;role=r;department=d;}
 public int getId(){return id;} public void setId(int v){id=v;}
 public String getFullName(){return fullName;} public void setFullName(String v){fullName=v;}
 public String getEmail(){return email;} public void setEmail(String v){email=v;}
 public String getPassword(){return password;} public void setPassword(String v){password=v;}
 public String getRole(){return role;} public void setRole(String v){role=v;}
 public String getDepartment(){return department;} public void setDepartment(String v){department=v;}
}
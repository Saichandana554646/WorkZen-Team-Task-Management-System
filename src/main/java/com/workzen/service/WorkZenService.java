package com.workzen.service;
import java.util.*;

import com.workzen.dao.*;
import com.workzen.model.*;
public class WorkZenService{
 public final UserDao users=new UserDao();public final ProjectDao projects=new ProjectDao();public final TaskDao tasks=new TaskDao();
 public void register(User u)throws Exception{if(u.getFullName()==null||u.getFullName().trim().length()<3)throw new Exception("Name must contain at least 3 characters.");if(users.emailExists(u.getEmail()))throw new Exception("An account with this email already exists.");if(u.getPassword()==null||u.getPassword().length()<6)throw new Exception("Password must contain at least 6 characters.");users.register(u);}
 public List<Task> tasks(int id,boolean admin)throws Exception{return tasks.all(id,admin);}
 public int todo(int id,boolean a)throws Exception{return tasks.count(id,a,"TODO");}public int progress(int id,boolean a)throws Exception{return tasks.count(id,a,"IN_PROGRESS");}public int done(int id,boolean a)throws Exception{return tasks.count(id,a,"DONE");}
}
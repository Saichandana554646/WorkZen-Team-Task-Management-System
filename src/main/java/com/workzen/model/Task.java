package com.workzen.model;
import java.sql.Date;
public class Task {
 private int id,projectId,assignedTo,createdBy,progress; private String title,description,status,priority,projectName,assigneeName; private Date dueDate;
 public int getId(){return id;} public void setId(int v){id=v;}
 public int getProjectId(){return projectId;} public void setProjectId(int v){projectId=v;}
 public int getAssignedTo(){return assignedTo;} public void setAssignedTo(int v){assignedTo=v;}
 public int getCreatedBy(){return createdBy;} public void setCreatedBy(int v){createdBy=v;}
 public int getProgress(){return progress;} public void setProgress(int v){progress=v;}
 public String getTitle(){return title;} public void setTitle(String v){title=v;}
 public String getDescription(){return description;} public void setDescription(String v){description=v;}
 public String getStatus(){return status;} public void setStatus(String v){status=v;}
 public String getPriority(){return priority;} public void setPriority(String v){priority=v;}
 public String getProjectName(){return projectName;} public void setProjectName(String v){projectName=v;}
 public String getAssigneeName(){return assigneeName;} public void setAssigneeName(String v){assigneeName=v;}
 public Date getDueDate(){return dueDate;} public void setDueDate(Date v){dueDate=v;}
}
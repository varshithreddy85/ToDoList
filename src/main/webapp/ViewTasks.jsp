<%@page import="beans.Task"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Tasks</title>
<style>
    body {
        background: #f3f6fd;
        min-height: 100vh;
        margin: 0;
        font-family: 'Segoe UI', Arial, sans-serif;
    }
    .container {
        max-width: 850px;
        margin: 40px auto 0 auto;
        background: rgba(255,255,255,0.98);
        border-radius: 12px;
        box-shadow: 0 4px 32px rgba(0,0,0,0.15);
        padding: 32px 30px;
    }
    .top-bar {
        text-align: right;
        font-size: 1rem;
        margin-bottom: 18px;
    }
    .top-bar a {
        color: #d9480f;
        font-weight: 700;
        text-decoration: none;
        margin-left: 18px;
        transition: color 0.2s;
    }
    .top-bar a:hover {
        color: #871400;
    }
    h2 {
        text-align: center;
        color: #fa6400;
        margin-top: 0;
        margin-bottom: 28px;
        letter-spacing: 1px;
    }
    .add-task-table th {
        text-align: right;
        padding-right: 12px;
        color: #222;
        border: none;
        background: transparent;
    }
    .add-task-table td {
        border: none;
        background: transparent;
    }
    input[type=text], input[type=date], select {
        padding: 8px 10px;
        width: 92%;
        border-radius: 6px;
        border: 1px solid #aaa;
    }
    input[type=submit], input[type=reset] {
        background: #fa6400;
        color: white;
        border: none;
        border-radius: 6px;
        padding: 8px 18px;
        font-size: 1rem;
        font-weight: 500;
        margin-right: 5px;
        cursor: pointer;
        transition: background 0.2s;
    }
    input[type=submit]:hover {
        background: #ff854c;
    }
    input[type=reset]:hover {
        background: #888;
    }
    table.tasks {
        width: 100%;
        border-collapse: collapse;
        margin-top: 32px;
        background: #fff;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 2px 16px rgba(0,0,0,0.04);
    }
    table.tasks th, table.tasks td {
        padding: 10px 12px;
        text-align: center;
    }
    table.tasks th {
        background: #fb8c00;
        color: white;
        font-weight: 600;
        border: none;
    }
    table.tasks tr {
        border-bottom: 1px solid #f2f2f2;
    }
    table.tasks tr:last-child {
        border-bottom: none;
    }
    table.tasks tr.completed td {
        text-decoration: line-through;
        color: #bbb;
    }
    .status-badge {
        display: inline-block;
        min-width: 110px;
        background: #eee;
        color: #fff;
        font-weight: 500;
        border-radius: 18px;
        padding: 5px 14px;
        font-size: 0.98rem;
    }
    .status-notyet { background: #f9d923; color: #222; }
    .status-progress { background: #009ffd; }
    .status-completed { background: #28a745; }
    .complete-link {
        color: #218838;
        font-weight: 500;
        text-decoration: none;
        transition: color 0.2s;
    }
    .complete-link:hover {
        color: #0b5f2a;
        text-decoration: underline;
    }
    @media (max-width: 700px) {
        .container {padding: 12px;}
        table, th, td { font-size: 13px;}
    }
</style>
</head>
<body>
<%
    Object obj = session.getAttribute("regId");
    Integer in = (Integer)obj;
    int regId = in != null ? in.intValue() : 0;
    dao.ToDoDAO dao1 = dao.ToDoDAOimpl.getInstance();
    String flname = dao1.getFLNameByRegID(regId);
%>
<div class="container">
<div class="top-bar">
    Welcome <%=flname%>, <a href="./LogoutServlet">Logout</a>
</div>
<h2>My Task List</h2>
<form method="post" action="./AddTaskServlet">
  <table class="add-task-table" align="center">
    <tr>
      <th>Task Name</th>
      <td><input type="text" name="taskName" required></td>
    </tr>
    <tr>
      <th>Task Date</th>
      <td><input type="date" name="taskDate" required></td>
    </tr>
    <tr>
      <th>Status</th>
      <td>
        <select name="taskStatus">
          <option value="1">Not Yet Started</option>
          <option value="2">In Progress</option>
          <option value="3">Completed</option>
        </select>
      </td>
    </tr>
    <tr>
      <th colspan="2">
        <input type="submit" value="Add Task">
        <input type="reset" value="Clear">
      </th>
    </tr>
  </table>
</form>
<%
    List<Task> tasks = dao1.findAllTasksByRegId(regId);
%>
<table class="tasks">
  <tr>
    <th>ID</th>
    <th>Name</th>
    <th>Date</th>
    <th>Status</th>
    <th>Action</th>
  </tr>
  <%
    for(Task task : tasks) {
      int taskId = task.getTaskid();
      String taskName = task.getTaskName();
      String taskDate = task.getTaskDate();
      int taskStatus = task.getTaskStatus();
      String badgeClass = (taskStatus == 1) ? "status-notyet" : (taskStatus == 2) ? "status-progress" : "status-completed";
      String statusLabel = (taskStatus == 1) ? "Not Yet Started" : (taskStatus == 2) ? "In Progress" : "Completed";
  %>
    <tr class="<%= (taskStatus == 3) ? "completed" : "" %>">
      <td><%=taskId%></td>
      <td><%=taskName%></td>
      <td><%=taskDate%></td>
      <td><span class="status-badge <%=badgeClass%>"><%=statusLabel%></span></td>
      <td>
        <% if(taskStatus == 3){ %>
          Completed
        <% }else{ %>
          <a class="complete-link" href="./MarkTaskCompletedServlet?regId=<%=regId%>&taskId=<%=taskId%>">Mark as Complete</a>
        <% } %>
      </td>
    </tr>
  <%
    }
  %>
</table>
</div>
</body>
</html>

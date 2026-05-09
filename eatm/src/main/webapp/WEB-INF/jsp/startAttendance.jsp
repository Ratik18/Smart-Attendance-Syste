<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.util.*" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Get Attendance</title>
            <link rel="stylesheet" href="/css/style.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
           <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
            <jsp:include page="navigationTeacher.jsp"></jsp:include>
        </head>

        <body>
            <!-- <a href="/teacherDashboard">Home</a> -->
            <!-- <a href="/startAttendance">Start Attendance</a> -->
            <!-- <a href="/checkAttendance">Check Attendance</a> -->
            <!-- <a href="/home">Logout</a><br> -->

            <section class="wrapper">
                <div class="container">
                    <div class="col-sm-8 offset-sm-2 col-lg-6 offset-lg-3 col-xl-4 offset-xl-4 text-center">
                        <div class="logo">
                            <img src="/images/logo.png" class="img-fluid" alt="logo">
                        </div>
                        <div class="shadow p-3 mb-5 bg-body rounded">
                            <form action="/getCurrentAttendance">
                                <input type="hidden" value="${slno}" name="slno">
                                <button type="submit" class="btn btn-info">Get List</button>
                            </form>
            
                            <% int no=0; %>
            
                                </h1>
            
                                <table class="table">
                                    <tr>
                                        <th>Name</th>
                                        <th>Regd</th>
                                        <th>Dept</th>
                                        <th>Sem</th>
                                        <th>Period</th>
                                    </tr>
            
                                    <c:forEach var="entry" items="${studentAttendance}">
                                        <% no=no+1; %>
                                            <tr>
                                                <td>${entry.student}</td>
                                                <td>${entry.regd}</td>
                                                <td>${entry.dept}</td>
                                                <td>${entry.sem}</td>
                                                <td>${entry.period}</td>            
                                            </tr>
                                    </c:forEach>        
                                </table>
                                <h4>No of Students<%=no %> </h4>
                                        <form method="post" action="/submitAttendance">
                                            <input type="hidden" name="slno" value="${slno}">
                                            <button type="submit" class="btn btn-success">Submit Attendance</button>
                                        </form>
                                        <h2>${msg}</h2>
                        </div>
                    </div>
                </div>
            </section>

            <div>
                


            </div>


        </body>

        </html>
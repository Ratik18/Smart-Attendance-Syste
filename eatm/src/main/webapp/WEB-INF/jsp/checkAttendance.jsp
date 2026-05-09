<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.util.*" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Check Attendance</title>
            <link rel="stylesheet" href="/css/style.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
           <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
            <jsp:include page="navigation.jsp"></jsp:include>
        </head>

        <body>
            <section class="wrapper">
                <div class="container">
                    <div class="col-sm-8 offset-sm-2 col-lg-6 offset-lg-3 col-xl-4 offset-xl-4 text-center">
                        <div class="logo">
                            <img src="/images/logo.png" class="img-fluid" alt="logo">
                        </div>
                        <div class="shadow p-3 mb-5 bg-body rounded">
                            <% int a=0; %>
                            <form method="post" action="/getMyAttendance">
                                <input type="hidden" value="${regd}" name="regd">
                                <input type="hidden" value="${sem}" name="sem">
                                <input type="text" name="sub" placeholder="Enter Subject" style="border: 1px solid black; width: 100px;">
                                <button type="submit" class="btn btn-success">Check</button>
                                
                            </form>
                            <table class="table">
                                <tr>
                                    <th>Teacher</th>
                                    <th>Subject</th>
                                    <th>Period</th>
                                    <th>Date</th>
                                </tr>
                                <c:forEach var="item" items="${li}">
                                    <% a=a+1; %>
                                        <tr>
                                            <td>${item.teacher}</td>
                                            <td>${item.sub}</td>
                                            <td>${item.period}</td>
                                            <td>${item.date}</td>
                                        </tr>
                                </c:forEach>          
                            </table>
                            <h3>Total Attendance : <%=a %></h3>
                        </div>
                    </div>
                </div>
            </section>
           

           
        </body>

        </html>
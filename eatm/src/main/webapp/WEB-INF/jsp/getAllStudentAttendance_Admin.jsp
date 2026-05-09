<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.util.*" %>

        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Get All Attendance</title>
            <link rel="stylesheet" href="/css/style.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
            <jsp:include page="adminDashboardHeader.jsp"></jsp:include>
        </head>

        <body>

            <section class="wrapper">
                <div class="container">
                    <div class="col-sm-8 offset-sm-2 col-lg-6 offset-lg-3 col-xl-4 offset-xl-4 text-center">
                        <div class="logo">
                            <img src="/images/logo.png" class="img-fluid" alt="logo">
                        </div>
                        <div class="shadow p-3 mb-5 bg-body rounded">
                            <form method="post" action="/getAllStudentAttendance_Admin">
                                Date:<input type="date" name="date"
                                    style="border: 1px solid black; width: 70%;"><br><br>
                                <select name="sem" class="form-select" aria-label="Default select example">
                                    <option selected>Choose Semester</option>
                                    <option value="1st">1st sem</option>
                                    <option value="2nd">2nd sem</option>
                                    <option value="3rd">3rd sem</option>
                                    <option value="4th">4th sem</option>
                                    <option value="5th">5th sem</option>
                                    <option value="6th">6th sem</option>
                                    <option value="7th">7th sem</option>
                                </select><br>

                                <select name="period" class="form-select" aria-label="Default select example">
                                    <option selected>Choose Period</option>
                                    <option value="1">1st period</option>
                                    <option value="2">2nd period</option>
                                    <option value="3">3rd period</option>
                                    <option value="4">4th period</option>
                                    <option value="5">5th period</option>
                                    <option value="6">6th period</option>
                                    <option value="7">7th period</option>
                                </select><br>

                                <br>
                                <button type="submit" class="btn btn-success">Ok</button>
                            </form>
                            <% int a=0;%>
                                <table>
                                    <thead>
                                        <tr>
                                            <th>${arr[0]}</th>
                                            <th>${arr[1]}</th>
                                            <th>${arr[2]}</th>
                                            <th>${arr[3]}</th>
                                            <th>${arr[4]}</th>
                                            <th>${arr[5]}</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="entry" items="${list}">
                                            <%a=a+1;%>
                                                <tr>
                                                    <td>${entry.student}</td>
                                                    <td>${entry.regd}</td>
                                                    <td>${entry.sub}</td>
                                                    <td>${entry.period}</td>
                                                    <td>${entry.date}</td>
                                                    <td>${entry.teacher}</td>
                                                </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                                <h2>Total attendance: <%=a%>
                                </h2>
                        </div>
                    </div>
                </div>
            </section>

        </body>

        </html>
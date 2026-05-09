<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.util.*" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Admin Dashboard</title>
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
                        <!-- <div class="shadow p-3 mb-5 bg-body rounded"> -->
                        <div>
                            <a href="/getNewTeacher"><button type="button">NewTeachers</button></a>
                        </div>
                        <div class="table-responsive">
                            <table class="table table-bordered">
                                <thead>
                                    <tr>
                                        <th>SlNo</th>
                                        <th>Name</th>
                                        <th>Teacher_id</th>
                                        <th>Email</th>
                                        <th>Mobile</th>
                                        <th>Gender</th>
                                        <th>Dept</th>
                                        <th>Subject</th>
                                        <th>Allow</th>
                                        <th>Delete</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="teachers" items="${teachers}">
                                        <tr>
                                            <td>${teachers.slno}</td>
                                            <td>${teachers.name}</td>
                                            <td>${teachers.teacher_id}</td>
                                            <td>${teachers.email}</td>
                                            <td>${teachers.mobile}</td>
                                            <td>${teachers.gender}</td>
                                            <td>${teachers.dept}</td>
                                            <td>${teachers.sub}</td>
                                            <td>
                                                <form method="post" action="allowTeacher">
                                                    <input type="hidden" name="email" value=${teachers.email}>
                                                    <input type="hidden" name="slno" value="${teachers.slno}">
                                                    <button type="submit" value="allow">allow</button>
                                                </form>
                                            </td>
                                            <td>
                                                <form method="post" action="deleteTeacher">
                                                    <input type="hidden" name="email" value=${teachers.email}>
                                                    <button type="submit" value="delete">delete</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                        <!-- </div> -->
                    </div>
                </div>
            </section>


            <section class="wrapper">
                <div class="container">
                    <div class="col-sm-8 offset-sm-2 col-lg-6 offset-lg-3 col-xl-4 offset-xl-4 text-center">
                        <div>
                            <a href="/getNewStudent"><button type="button">NewStudents</button></a>
                        </div>
                        <div class="table-responsive ">
                            <table class="table table-bordered">
                                <thead>
                                    <tr>
                                        <th>SlNo</th>
                                        <th>Name</th>
                                        <th>Regd</th>
                                        <th>Email</th>
                                        <th>Mobile</th>
                                        <th>Gender</th>
                                        <th>Dept</th>
                                        <th>Sem</th>
                                        <th>Allow</th>
                                        <th>Delete</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="students" items="${students}">
                                        <tr>
                                            <td>${students.slno}</td>
                                            <td>${students.name}</td>
                                            <td>${students.regd}</td>
                                            <td>${students.email}</td>
                                            <td>${students.mobile}</td>
                                            <td>${students.gender}</td>
                                            <td>${students.dept}</td>
                                            <td>${students.sem}</td>
                                            <td>
                                                <form method="post" action="/allowStudent">
                                                    <input type="hidden" name="email" value=${students.email}>
                                                    <button type="submit" value="allow">allow</button>

                                                </form>
                                            </td>
                                            <td>
                                                <form method="post" action="/deleteStudent">
                                                    <input type="hidden" name="email" value=${students.email}>
                                                    <button type="submit" value="delete">delete</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>


                    </div>

                </div>

            </section>


        </body>

        </html>
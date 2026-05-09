<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.util.*" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Teacher Dashboard</title>
            <link rel="stylesheet" href="/css/style.css">
             <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
            <jsp:include page="navigationTeacher.jsp"></jsp:include>
        </head>

        <body>
            <section class="wrapper">
                <div class="container">
                    <div class="col-sm-8 offset-sm-2 col-lg-6 offset-lg-3 col-xl-4 offset-xl-4 text-center">
                        <div class="logo">
                            <img src="/images/logo.png" class="img-fluid" alt="logo">
                        </div>
                        <div class="shadow p-3 mb-5 bg-body rounded">
                         <c:forEach var="entry" items="${teacher}">
                        <p>Sl NO - ${entry.slno}</p>
                        <h3>Name - ${entry.name}</h3>
                        <p>Id - ${entry.teacher_id}</p>
                        <p>Email - ${entry.email}</p>
                        <p>Mobile No - ${entry.mobile}</p>
                        <!-- <p>${entry.gender}</p> -->
                        <p>Department - ${entry.dept}</p>
                        <p>Subject - ${entry.sub}</p>
                    </div>
                        <form class="p-3 mb-5 bg-body rounded" method="post" action="/startAttendance">

                            <input type="hidden" value="${entry.slno}" name="slno">
                            <input type="hidden" value="${entry.name}" name="name">
                            <input type="hidden" value="${entry.sub}" name="sub">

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
                                <option value="1">1 period</option>
                                <option value="2">2 period</option>
                                <option value="3">3 period</option>
                                <option value="4">4 period</option>
                                <option value="5">5 period</option>
                                <option value="6">6 period</option>
                                <option value="7">7 period</option>

                            </select><br>
                            <button type="submit" class="btn btn-primary main-btn w-100 my-4">Start</button>
                        
                        </form>
                </c:forEach>
                        
                    </div>
                </div>
            </section>


            

            <div class="container-fluid px-3 text-bg-light mb-5">

                

            </div>

        </body>

        </html>
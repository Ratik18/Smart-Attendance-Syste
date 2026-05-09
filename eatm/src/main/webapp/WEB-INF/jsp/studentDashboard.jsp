<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.util.*" %>

        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            
            <title>Student Dashboard</title>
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
                            <c:forEach var="entry" items="${students}">
                                <!-- <p>${entry.slno}</p> -->
                                <h2>Name - ${entry.name}</h2>
                                <p>Registration No - ${entry.regd}</p>
                                <p>Email - ${entry.email}</p>
                                <p>Mobile No - ${entry.mobile}</p>
                                <!-- <p>${entry.gender}</p> -->
                                <p>Branch - ${entry.dept}</p>
                                <p>Sem - ${entry.sem}</p><br><br>
                        </div>
                       
        
                            <form class="p-3 mb-5 bg-body rounded" method="post" action="/giveAttendancepage">
                                <input type="hidden" value="${entry.name}" name="name">
                                <input type="hidden" value="${entry.regd}" name="regd">
                                <input type="hidden" value="${entry.dept}" name="dept">
                                <input type="text"  name="slno" style="border: 1px solid black; width: 100px;">
                                <button type="submit" class="btn btn-secondary">Give Attendance</button>
        
                            </form>
        
                        </c:forEach>
                    </div>

                   
                    <!-- <h2>${msg} Teacher= ${name}: Subject= ${sub}: Period= ${period}</h2> -->
    
                </div>
            </section>


            
            

           
        </body>

        </html>
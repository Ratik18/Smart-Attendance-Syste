<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.util.*" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Give Attendance</title>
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
                            <p>Slno: ${slno}</p>
                            <p>Teacher: ${Tname}</p>
                            <p>Sub: ${sub}</p>
                            <p>Sem: ${sem}</p>
                            <p>Period: ${period}</p>
                            <p>Dept: ${dept}</p>
                            <p>Student name: ${Sname}</p>
                            <p>Regd: ${regd}</p>
                            <p>Date: ${date}</p>
                            <p>Time: ${time}</p>
                        </div>
                        <form class="p-3 mb-5 bg-body rounded" method="post" action="/giveAttendance">
                            <input type="hidden" name="slno" value="${slno}">
                            <input type="hidden" name="Tname" value="${Tname}">
                            <input type="hidden" name="sub" value="${sub}">
                            <input type="hidden" name="sem" value="${sem}">
                            <input type="hidden" name="period" value="${period}">
                            <input type="hidden" name="dept" value="${dept}">
                            <input type="hidden" name="Sname" value="${Sname}">
                            <input type="hidden" name="regd" value="${regd}">
                            <input type="hidden" name="date" value="${date}">
                            <input type="hidden" name="time" value="${time}">
                            <button type="submit" class="btn btn-success">Submit</button>
                        </form>
                        <h5>${msg}</h5>
                    </div>
                </div>
                
            </section>
                

            




             <!-- <form action="/giveAttendance" method="post">
            <input type="file" capture="user" required><br><br>
            <input type="checkbox" name="check" id="check" value="1" title="present" required />
            <label for="check">Present</label>

            <button>Submit</button>
        </form> -->
        </body>

        </html>


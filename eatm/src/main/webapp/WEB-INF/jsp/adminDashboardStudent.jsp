<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.util.*" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Document</title>
        </head>

        <body>
            <jsp:include page="adminDashboardHeader.jsp"></jsp:include>

            <div>
                <table>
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

                            <th>Delete</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="entry" items="${students}">
                            <tr>
                                <td>${entry.slno}</td>
                                <td>${entry.name}</td>
                                <td>${entry.regd}</td>
                                <td>${entry.email}</td>
                                <td>${entry.mobile}</td>
                                <td>${entry.gender}</td>
                                <td>${entry.dept}</td>
                                <td>${entry.sem}</td>

                                <td>

                                    <form method="post" action="deleteEatmStudent">
                                        <input type="hidden" name="email" value=${entry.email}>
                                        <button type="submit" value="allow">delete</button>

                                    </form>

                                </td>

                            </tr>

                        </c:forEach>
                    </tbody>

                </table>

            </div>

        </body>

        </html>
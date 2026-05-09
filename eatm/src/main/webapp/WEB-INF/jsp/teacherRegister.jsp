<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Teacher Registration</title>
    <link rel="stylesheet" href="/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

    <section class="wrapper">
        <div class="container" >
            <div class="col-sm-8 offset-sm-2 col-lg-6 offset-lg-3 col-xl-4 offset-xl-4 text-center">
                <div class="logo">
                    <img src="images/logo.png" class="img-fluid" alt="logo">
                </div>
                <form class="shadow p-3 mb-5 bg-body rounded" method="post" action="/teacherRegister">
                    <h2 class="text-dark fw-bolder fs-4 mb-2">Teacher Registration</h2>

                    <div class="form-floating mb-3"> 
                        <input type="text" class="form-control" id="floatingInput" placeholder="Enter Full Name" name="name" required>
                        <label for="floatingInput">Enter Full Name</label>
                    </div>
                    <div class="form-floating mb-3"> 
                        <input type="text" class="form-control" id="floatingInput" placeholder="Enter teacher id" name="teacher_id">
                        <label for="floatingInput">Enter teacher id</label>
                    </div>
                    <div class="form-floating mb-3"> 
                        <input type="text" class="form-control" id="floatingInput" placeholder="Enter email" name="email">
                        <label for="floatingInput">Enter email</label>
                    </div>
                    <div class="form-floating mb-3"> 
                        <input type="text" class="form-control" id="floatingInput" placeholder="Enter Mobile Number" name="mobile">
                        <label for="floatingInput">Enter Mobile Number</label>
                    </div>
                    <div class="form-floating mb-3"> 
                        <input type="text" class="form-control" id="floatingInput" placeholder="Set Password" name="password">
                        <label for="floatingInput">Set Password</label>
                    </div>
        
                    <select name="gender" id="" class="form-select" aria-label="Default select example">
                        <option selected>Choose gender</option>
                        <option value="female">Female</option>
                        <option value="male">Male</option>
                    </select><br>
        
                    <select name="dept" class="form-select" aria-label="Default select example">
                        <option selected>Choose Department</option>
                        <option value="cse">CSE</option>
                        <option value="ece">ECE</option>
                        <option value="mech">MECH</option>
                        <option value="mech">ELE</option>
                        <option value="mech">CIVIL</option>
        
                    </select><br>
                    <select name="sub" class="form-select" aria-label="Default select example">
                        <option selected>Choose Subject</option>
                        <option value="sub1">sub1</option>
                        <option value="sub2">sub2</option>
                        <option value="sub3">sub3</option>
                        <option value="sub4">sub4</option>
                        <option value="sub5">sub5</option>
                        <option value="sub6">sub6</option>
        
                    </select><br>
                    <button type="submit" class="btn btn-primary main-btn w-100 my-4">Sign Up</button>
                    <div class="fw-normal text-muted mb-4">Already have an account <a href="/teacherLogin" class="text-primary fw-bold text-decoration-none">sign In Here</a></div>
                    
                </form>
            </div>
        </div>
    </section>

    <span>${result}</span>
</body>

</html>
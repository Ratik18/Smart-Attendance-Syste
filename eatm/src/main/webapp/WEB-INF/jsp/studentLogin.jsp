<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Login</title>
    <link rel="stylesheet" href="/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body>
    <section class="wrapper">
        <div class="container">
            <div class="col-sm-8 offset-sm-2 col-lg-6 offset-lg-3 col-xl-4 offset-xl-4 text-center">
                <div class="logo">
                    <img src="/images/logo.png" class="img-fluid" alt="logo">
                </div>
                <form class="shadow p-3 mb-5 bg-body rounded" method="post" action="/studentLogin">
                    <h3 class="text-dark fw-bolder fs-4 mb-2">Sign In</h3>

                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="floatingInput" placeholder="Enter Registration No"
                            name="regd">
                        <label for="floatingInput">Enter Registration No</label>
                    </div>

                    <div class="form-floating mb-3">
                        <input type="text" class="form-control" id="floatingPassword" name="pass"
                            placeholder="Enter Password">
                        <label for="floatingPassword">Enter Password</label>
                    </div>

                    <button type="submit" class="btn btn-primary main-btn w-100 my-4">Sign In</button>

                    <div class="fw-normal text-muted mb-4">
                        Forget Password?<a href="/forgetPassword"
                            class="text-primary fw-bold text-decoration-none">Click here</a>
                    </div>


                    <div class="fw-normal text-muted mb-4">
                        New here?<a href="/studentRegister" class="text-primary fw-bold text-decoration-none">Sign Up
                            Here</a>
                    </div>
                </form>
            </div>
        </div>
    </section>

    <span>${msg}</span>
</body>

</html>
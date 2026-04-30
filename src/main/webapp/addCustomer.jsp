<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Customer</title>
    <!-- Google Fonts for sleek look -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Roboto', sans-serif;
        }

        body {
            background: linear-gradient(to right, #ff7e5f, #feb47b);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            background-color: #fff;
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.2);
            width: 400px;
            text-align: center;
        }

        h2 {
            margin-bottom: 25px;
            color: #333;
        }

        .form-group {
            position: relative;
            margin-bottom: 25px;
            text-align: left;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        input:focus {
            border-color: #ff7e5f;
            box-shadow: 0 0 5px rgba(255,126,95,0.5);
            outline: none;
        }

        label {
            position: absolute;
            top: 12px;
            left: 15px;
            color: #aaa;
            font-size: 16px;
            pointer-events: none;
            transition: 0.3s ease all;
        }

        input:focus + label,
        input:not(:placeholder-shown) + label {
            top: -10px;
            left: 10px;
            font-size: 12px;
            color: #ff7e5f;
            background-color: #fff;
            padding: 0 5px;
        }

        .error {
            color: red;
            font-size: 14px;
            margin-top: 5px;
        }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: #ff7e5f;
            color: #fff;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        button:hover {
            background: #ff6a3d;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255,126,95,0.4);
        }

        a {
            display: inline-block;
            margin-top: 15px;
            color: #ff7e5f;
            text-decoration: none;
            transition: 0.3s;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Add Customer</h2>
        <form id="customerForm" action="customer" method="post">
            <input type="hidden" name="action" value="add">

            <div class="form-group">
                <input type="text" name="name" id="name" placeholder=" " required>
                <label for="name">Username</label>
                <div id="nameError" class="error"></div>
            </div>

            <div class="form-group">
                <input type="password" name="password" id="password" placeholder=" " required>
                <label for="password">Password</label>
                <div id="passwordError" class="error"></div>
            </div>

            <button type="submit">Add Customer</button>
        </form>
        <a href="staff.jsp">Back</a>
    </div>

    <script>
        const form = document.getElementById('customerForm');

        form.addEventListener('submit', function(e) {
            let valid = true;

            const name = document.getElementById('name').value.trim();
            const password = document.getElementById('password').value.trim();

            // Reset errors
            document.getElementById('nameError').textContent = '';
            document.getElementById('passwordError').textContent = '';

            if(name === '') {
                document.getElementById('nameError').textContent = 'Username is required';
                valid = false;
            }

            if(password === '') {
                document.getElementById('passwordError').textContent = 'Password is required';
                valid = false;
            }

            if(!valid) e.preventDefault();
        });
    </script>
</body>
</html>

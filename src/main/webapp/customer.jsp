<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Roboto', sans-serif;
        }

        body {
            background: linear-gradient(to right, #36d1dc, #5b86e5);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .dashboard {
            background-color: #fff;
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.2);
            width: 400px;
            text-align: center;
        }

        h2 {
            margin-bottom: 30px;
            color: #333;
        }

        ul {
            list-style: none;
        }

        li {
            margin: 15px 0;
        }

        a {
            display: block;
            padding: 15px;
            text-decoration: none;
            color: #fff;
            background: #36d1dc;
            border-radius: 10px;
            font-size: 18px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        a:hover {
            background: #2bb0c5;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(54,209,220,0.4);
        }

        a.logout {
            background: #ff6b6b;
        }

        a.logout:hover {
            background: #e55a5a;
        }
    </style>
</head>
<body>
    <div class="dashboard">
        <h2>Welcome Customer</h2>
        <ul>
            <li><a href="viewBooks.jsp">View Books</a></li>
            <li><a href="searchBook.jsp">Search Book</a></li>
            <li><a href="issueBook.jsp">Issue Book</a></li>
            <li><a href="returnBook.jsp">Return Book</a></li>
            <li><a href="login.jsp" class="logout">Logout</a></li>
        </ul>
    </div>
</body>
</html>

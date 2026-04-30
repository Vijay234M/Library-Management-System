<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manager Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Roboto', sans-serif; }
        body {
            background: linear-gradient(to right, #667eea, #764ba2);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .dashboard {
            background: #fff;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.2);
            width: 400px;
            text-align: center;
        }
        h2 {
            margin-bottom: 30px;
            color: #333;
        }
        a {
            display: block;
            padding: 12px;
            margin: 10px 0;
            background: #28a745;
            color: #fff;
            text-decoration: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        a:hover {
            background: #218838;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40,167,69,0.4);
        }
        a.logout {
            background: #dc3545;
        }
        a.logout:hover {
            background: #c82333;
        }
    </style>
</head>
<body>
    <div class="dashboard">
        <h2>Welcome Manager</h2>

        <!-- Book Operations -->
        <a href="viewBooks.jsp">View Books</a>
        <a href="addBook.jsp">Add Book</a>
        <a href="updateBook.jsp">Update Book</a>
        <a href="deleteBook.jsp">Delete Book</a>

        <!-- Staff Operations -->
        <a href="addStaff.jsp">Add Staff</a>
        <a href="viewStaff.jsp">View Staff</a>
        <a href="deleteStaff.jsp">Delete Staff</a>

        <!-- Issue Book -->
        <a href="issueBook.jsp">Issued Books</a>

        <!-- Logout -->
        <a href="logout.jsp" class="logout">Logout</a>
    </div>
</body>
</html>

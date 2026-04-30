<%@ page import="java.sql.*" %>
<%@ page import="com.library.db.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Return Book</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Roboto', sans-serif; }
        body {
            background: linear-gradient(to right, #f7971e, #ffd200);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .container {
            background: #fff;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.2);
            width: 400px;
            text-align: center;
        }
        h2 {
            margin-bottom: 25px;
            color: #333;
        }
        input[type="number"] {
            width: 100%;
            padding: 12px 15px;
            margin: 15px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
        }
        input[type="number"]:focus {
            border-color: #f7971e;
            box-shadow: 0 0 5px rgba(247,151,30,0.5);
            outline: none;
        }
        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: #f7971e;
            color: #fff;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        button:hover {
            background: #e6861b;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(247,151,30,0.4);
        }
        a {
            display: inline-block;
            margin-top: 20px;
            color: #f7971e;
            text-decoration: none;
            font-weight: 500;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Return Book</h2>
        <form id="returnForm" action="issue" method="post">
            <input type="hidden" name="action" value="return">
            <input type="number" name="bookId" id="bookId" placeholder="Enter Book ID" required>
            <button type="submit">Return Book</button>
        </form>
        <a href="customer.jsp">Back</a>
    </div>

    <script>
        const form = document.getElementById('returnForm');
        form.addEventListener('submit', function(e){
            const bookId = document.getElementById('bookId').value.trim();
            if(bookId === ''){
                alert('Please enter a Book ID!');
                e.preventDefault();
            }
        });
    </script>
</body>
</html>

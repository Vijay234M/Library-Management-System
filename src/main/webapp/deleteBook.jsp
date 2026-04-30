<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Book</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Roboto', sans-serif;
        }

        body {
            background: linear-gradient(to right, #ff5858, #f09819);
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

        input[type="number"] {
            width: 100%;
            padding: 12px 15px;
            margin: 15px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
        }

        input[type="number"]:focus {
            border-color: #ff5858;
            box-shadow: 0 0 5px rgba(255,88,88,0.5);
            outline: none;
        }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: #ff5858;
            color: #fff;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        button:hover {
            background: #e64c4c;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255,88,88,0.4);
        }

        a {
            display: inline-block;
            margin-top: 15px;
            color: #ff5858;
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
        <h2>Delete Book</h2>
        <form id="deleteBookForm" action="book" method="post">
            <input type="hidden" name="action" value="delete">

            <input type="number" name="id" id="bookId" placeholder="Enter Book ID" required>

            <button type="submit">Delete Book</button>
        </form>
        <a href="staff.jsp">Back</a>
    </div>

    <script>
        const form = document.getElementById('deleteBookForm');
        form.addEventListener('submit', function(e) {
            const bookId = document.getElementById('bookId').value.trim();
            if(bookId === '') {
                alert('Please enter a Book ID!');
                e.preventDefault();
            } else {
                const confirmDelete = confirm(`Are you sure you want to delete Book ID ${bookId}?`);
                if(!confirmDelete) e.preventDefault();
            }
        });
    </script>
</body>
</html>

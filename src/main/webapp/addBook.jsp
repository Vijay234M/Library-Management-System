<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Book</title>
    <!-- Google Fonts for a sleek look -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        /* Reset and base styling */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Roboto', sans-serif;
        }

        body {
            background: linear-gradient(to right, #667eea, #764ba2);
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
            color: #333;
            margin-bottom: 25px;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px 15px;
            margin: 10px 0 20px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus {
            border-color: #667eea;
            box-shadow: 0 0 5px rgba(102,126,234,0.5);
            outline: none;
        }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: #667eea;
            color: #fff;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        button:hover {
            background: #5a67d8;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102,126,234,0.4);
        }

        /* Error messages */
        .error {
            color: red;
            font-size: 14px;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Add a New Book</h2>
        <form id="bookForm" action="book" method="post">
            <input type="hidden" name="action" value="add">

            <input type="text" name="name" id="name" placeholder="Book Name">
            <div id="nameError" class="error"></div>

            <input type="text" name="author" id="author" placeholder="Author Name">
            <div id="authorError" class="error"></div>

            <button type="submit">Add Book</button>
        </form>
    </div>

    <script>
        // Form validation before submitting
        const form = document.getElementById('bookForm');
        form.addEventListener('submit', function(e) {
            let valid = true;

            const name = document.getElementById('name').value.trim();
            const author = document.getElementById('author').value.trim();

            // Reset errors
            document.getElementById('nameError').textContent = '';
            document.getElementById('authorError').textContent = '';

            if(name === '') {
                document.getElementById('nameError').textContent = 'Book name is required';
                valid = false;
            }

            if(author === '') {
                document.getElementById('authorError').textContent = 'Author name is required';
                valid = false;
            }

            if(!valid) e.preventDefault();
        });
    </script>
</body>
</html>

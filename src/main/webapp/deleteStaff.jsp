<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Staff</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Roboto', sans-serif;
        }

        body {
            background: linear-gradient(to right, #ff6b6b, #f06595);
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
            border-color: #ff6b6b;
            box-shadow: 0 0 5px rgba(255,107,107,0.5);
            outline: none;
        }

        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: #ff6b6b;
            color: #fff;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        button:hover {
            background: #e55a5a;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255,107,107,0.4);
        }

        a {
            display: inline-block;
            margin-top: 15px;
            color: #ff6b6b;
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
        <h2>Delete Staff</h2>
        <form id="deleteStaffForm" action="staff" method="post">
            <input type="hidden" name="action" value="delete">

            <input type="number" name="id" id="staffId" placeholder="Enter Staff ID" required>

            <button type="submit">Delete Staff</button>
        </form>
        <a href="manager.jsp">Back</a>
    </div>

    <script>
        const form = document.getElementById('deleteStaffForm');
        form.addEventListener('submit', function(e) {
            const staffId = document.getElementById('staffId').value.trim();
            if(staffId === '') {
                alert('Please enter a Staff ID!');
                e.preventDefault();
            } else {
                const confirmDelete = confirm(`Are you sure you want to delete Staff ID ${staffId}?`);
                if(!confirmDelete) e.preventDefault();
            }
        });
    </script>
</body>
</html>

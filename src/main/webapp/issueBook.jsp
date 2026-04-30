<%@ page import="java.sql.*" %>
<%@ page import="com.library.db.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Issue Book</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Roboto', sans-serif; }
        body {
            background: linear-gradient(to right, #36d1dc, #5b86e5);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            padding: 20px;
        }
        .container {
            background: #fff;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.2);
            width: 800px;
        }
        h2, h3 { margin-bottom: 20px; color:#333; }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }
        table th, table td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }
        table th {
            background-color: #36d1dc;
            color: #fff;
        }
        table tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        form input[type="number"], form input[type="text"] {
            width: 100%;
            padding: 12px 15px;
            margin: 10px 0 20px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
        }
        form input:focus {
            border-color: #36d1dc;
            box-shadow: 0 0 5px rgba(54,209,220,0.5);
            outline: none;
        }
        button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            background: #36d1dc;
            color: #fff;
            font-size: 18px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        button:hover {
            background: #2bb0c5;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(54,209,220,0.4);
        }
        a {
            display: inline-block;
            margin-top: 20px;
            color: #36d1dc;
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
        <h2>Issue Book</h2>

        <!-- ===== Already Issued Books ===== -->
        <h3>Already Issued Books</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Book ID</th>
                <th>Issued To</th>
                <th>Issue Date</th>
            </tr>
            <%
                try {
                    Connection con = DBConnection.getConnection();
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM issued_books");
                    while(rs.next()){
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getInt("book_id") %></td>
                <td><%= rs.getString("user") %></td>
                <td><%= rs.getDate("issue_date") %></td>
            </tr>
            <%
                    }
                } catch(Exception e){ e.printStackTrace(); }
            %>
        </table>

        <!-- ===== Issue Book Form ===== -->
        <form id="issueForm" action="issue" method="post">
            <input type="hidden" name="action" value="issue">

            <input type="number" name="bookId" id="bookId" placeholder="Enter Book ID" required>
            <input type="text" name="username" id="username" placeholder="Enter Username" required>

            <button type="submit">Issue Book</button>
        </form>

        <a href="staff.jsp">Back</a>
    </div>

    <script>
        const form = document.getElementById('issueForm');
        form.addEventListener('submit', function(e){
            const bookId = document.getElementById('bookId').value.trim();
            const username = document.getElementById('username').value.trim();
            if(bookId === '' || username === ''){
                alert('Please fill all fields!');
                e.preventDefault();
            }
        });
    </script>
</body>
</html>

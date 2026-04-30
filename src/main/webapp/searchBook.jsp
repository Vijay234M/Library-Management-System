<%@ page import="java.sql.*" %>
<%@ page import="com.library.db.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Book</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Roboto', sans-serif; }
        body {
            background: linear-gradient(to right, #43cea2, #185a9d);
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
        h2 {
            margin-bottom: 25px;
            color: #333;
            text-align: center;
        }
        form {
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        input[type="text"] {
            flex: 1;
            padding: 12px 15px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
        }
        input[type="text"]:focus {
            border-color: #43cea2;
            box-shadow: 0 0 5px rgba(67,206,162,0.5);
            outline: none;
        }
        button {
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            background: #43cea2;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        button:hover {
            background: #37b78f;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67,206,162,0.4);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table th, table td {
            border: 1px solid #ccc;
            padding: 12px;
            text-align: center;
        }
        table th {
            background: #43cea2;
            color: #fff;
        }
        table tr:nth-child(even) {
            background: #f2f2f2;
        }
        table tr:hover {
            background: #d1f2eb;
        }
        a {
            display: inline-block;
            margin-top: 20px;
            color: #43cea2;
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
        <h2>Search Book</h2>

        <form method="get">
            <input type="text" name="name" placeholder="Enter book name">
            <button type="submit">Search</button>
        </form>

        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Author</th>
                <th>Status</th>
            </tr>

            <%
                String name = request.getParameter("name");
                try {
                    Connection con = DBConnection.getConnection();
                    PreparedStatement ps;

                    if (name != null && !name.trim().isEmpty()) {
                        ps = con.prepareStatement("SELECT * FROM books WHERE name LIKE ?");
                        ps.setString(1, "%" + name + "%");
                    } else {
                        ps = con.prepareStatement("SELECT * FROM books");
                    }

                    ResultSet rs = ps.executeQuery();
                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("author") %></td>
                <td><%= rs.getString("status") %></td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>
        </table>

        <a href="customer.jsp">Back</a>
    </div>
</body>
</html>

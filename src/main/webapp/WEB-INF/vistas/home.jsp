<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employment System | Home</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Tahoma, Arial, sans-serif;
            background: #f4f6f9;
            color: #333;
        }

        .header {
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: white;
            padding: 25px 40px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }

        .header h1 {
            margin: 0;
            font-size: 28px;
            font-weight: 600;
        }

        .header p {
            margin: 6px 0 0;
            font-size: 14px;
            opacity: 0.9;
        }

        .container {
            display: flex;
            padding: 40px;
            gap: 30px;
        }

        .functions {
            width: 25%;
            background: #ffffff;
            border-radius: 10px;
            padding: 25px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }

        .functions h2 {
            font-size: 18px;
            margin-bottom: 20px;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }

        .function-item {
            background: #f1f5fb;
            border-radius: 8px;
            padding: 12px;
            margin-bottom: 12px;
            text-align: center;
            transition: all 0.3s ease;
        }

        .function-item a {
            text-decoration: none;
            color: #1e3c72;
            font-weight: 500;
            display: block;
        }

        .function-item:hover {
            background: #2a5298;
            transform: translateX(5px);
        }

        .function-item:hover a {
            color: white;
        }

        .views {
            width: 75%;
            background: #ffffff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            min-height: 400px;
            position: relative;
            text-align: center;
        }

        .views h2 {
            font-size: 20px;
            margin-bottom: 20px;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
            text-align: left;
        }

        .dashboard-content {
            margin-top: 40px;
        }

        .dashboard-content img {
            width: 350px;
            max-width: 100%;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            transition: transform 0.4s ease;
        }

        .dashboard-content img:hover {
            transform: scale(1.05);
        }

        .welcome-text {
            margin-top: 25px;
            font-size: 16px;
            color: #555;
        }

        .footer {
            text-align: center;
            padding: 20px;
            font-size: 13px;
            color: #777;
            background: #ffffff;
            margin-top: 30px;
            border-top: 1px solid #eee;
        }

        @media (max-width: 900px) {
            .container {
                flex-direction: column;
            }

            .functions, .views {
                width: 100%;
            }

            .dashboard-content img {
                width: 250px;
            }
        }
    </style>
</head>

<body>

<div class="header">
    <h1>Employment System</h1>
    <p>HR Management Application</p>
</div>

<div class="container">

    <div class="functions">
        <h2>Functions</h2>

        <div class="function-item">
            <a href="/casestudy/employee/">Add Employee</a>
        </div>

        <div class="function-item">
            <a href="/casestudy/employee/search">Search Employee</a>
        </div>

        <div class="function-item">
            <a href="/casestudy/compensation/searchcompensation">Compensation Management</a>
        </div>
    </div>

    <div class="views">
        <h2>Dashboard</h2>

        <div class="dashboard-content">
            <img src="https://media1.tenor.com/m/wXT-ow3dRlcAAAAC/website.gif" alt="Dashboard Animation">

            <div class="welcome-text">
                Welcome to the Employment System.<br/>
                Select a function from the left to begin.
            </div>
        </div>
    </div>

</div>

<div class="footer">
    © Made with love by IBmers!!
</div>

</body>
</html>

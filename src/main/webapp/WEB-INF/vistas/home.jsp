<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employment System | Home</title>

    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Tahoma, Arial, sans-serif;
            background-color: #f4f6f8;
            color: #333;
        }

        /* Header */
        .header {
            background-color: #003366;
            color: white;
            padding: 20px 40px;
        }

        .header h1 {
            margin: 0;
            font-size: 26px;
            font-weight: 500;
        }

        .header p {
            margin: 5px 0 0;
            font-size: 14px;
            opacity: 0.9;
        }
   

        /* Layout */
        .container {
            display: flex;
            padding: 30px;
            gap: 30px;
        }

        /* Left panel - Functions */
        .functions {
            width: 25%;
            background-color: #ffffff;
            border-radius: 6px;
            padding: 20px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.08);
        }

        .functions h2 {
            font-size: 18px;
            margin-bottom: 15px;
            border-bottom: 1px solid #ddd;
            padding-bottom: 8px;
        }

        .placeholder {
            background-color: #eef2f6;
            border: 1px dashed #b0bec5;
            border-radius: 4px;
            padding: 12px;
            margin-bottom: 10px;
            text-align: center;
            font-size: 14px;
            color: #607d8b;
        }

        /* Right panel - Default Views */
        .views {
            width: 75%;
            background-color: #ffffff;
            border-radius: 6px;
            padding: 20px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.08);
            min-height: 300px;
        }

        .views h2 {
            font-size: 18px;
            margin-bottom: 15px;
            border-bottom: 1px solid #ddd;
            padding-bottom: 8px;
        }

        .empty-view {
            text-align: center;
            color: #999;
            font-style: italic;
            margin-top: 60px;
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 15px;
            font-size: 13px;
            color: #777;
        }
    </style>
</head>

<body>

<!-- Header -->
<div class="header">
    <h1>Employment System</h1>
    <p>HR Management Application</p>
</div>

<!-- Main Content -->
<div class="container">

    <!-- Reserved Functions Area -->
    <div class="functions">
        <h2>Functions</h2>

        <div class="placeholder"><a href="/casestudy/user">Add Employee</a></div>
        <div class="placeholder"><a href="/casestudy/search">Search Employee</a></div>  
        <div class="placeholder"><a href="/casestudy/searchcompensation">Compensation Management</a></div>
        <div class="placeholder">Reports</div>
        <div class="placeholder">Administration</div>

        <!-- Placeholders only — links added in future stories -->
    </div>

    <!-- Reserved Default Views Area -->
    <div class="views">
        <h2>Default Views</h2>

        <div class="empty-view">
            No views available yet.<br/>
            Content will be added in upcoming user stories.
        </div>
    </div>

</div>

<!-- Footer -->
<div class="footer">
    © 2026 Employment System | Java Case Study
</div>

</body>
</html>

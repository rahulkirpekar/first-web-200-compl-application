
<%@page import="com.royal.bean.StudentBean"%>
<%@page import="java.util.ArrayList"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>List of Student Records</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f1f5f9;
            color: #333;
            padding: 30px;
        }

        /* Main Container */

        .container {
            max-width: 1450px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }

        /* Heading */

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 15px;
        }

        .header h1 {
            color: #1e40af;
            font-size: 27px;
        }

        .header p {
            color: #64748b;
            font-size: 14px;
            margin-top: 5px;
        }

        .total-records {
            background: #dbeafe;
            color: #1d4ed8;
            padding: 10px 18px;
            border-radius: 7px;
            font-weight: bold;
            font-size: 14px;
        }

        /* Table Wrapper */

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
        }

        /* Table */

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1100px;
        }

        thead {
            background: linear-gradient(90deg, #2563eb, #4f46e5);
            color: white;
        }

        th {
            padding: 15px 12px;
            text-align: left;
            font-size: 13px;
            font-weight: 600;
            white-space: nowrap;
        }

        td {
            padding: 13px 12px;
            font-size: 13px;
            border-bottom: 1px solid #e5e7eb;
            color: #475569;
        }

        tbody tr:nth-child(even) {
            background: #f8fafc;
        }

        tbody tr:hover {
            background: #eff6ff;
            transition: 0.2s;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        /* Roll Number */

        .rno {
            font-weight: bold;
            color: #2563eb;
        }

        /* Action Buttons */

        .action-buttons {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn {
            display: inline-block;
            padding: 7px 13px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 12px;
            font-weight: bold;
            transition: 0.3s;
        }

        .edit-btn {
            background: #dbeafe;
            color: #1d4ed8;
        }

        .edit-btn:hover {
            background: #2563eb;
            color: white;
        }

        .delete-btn {
            background: #fee2e2;
            color: #dc2626;
        }

        .delete-btn:hover {
            background: #dc2626;
            color: white;
        }

        /* Empty Records */

        .no-records {
            text-align: center;
            padding: 35px;
            color: #64748b;
            font-size: 16px;
        }

        /* Footer */

        .footer {
            text-align: center;
            margin-top: 20px;
            font-size: 12px;
            color: #94a3b8;
        }

        /* Responsive */

        @media(max-width: 768px) {

            body {
                padding: 12px;
            }

            .container {
                padding: 15px;
            }

            .header h1 {
                font-size: 22px;
            }

        }

    </style>

</head>

<body>

<%

    ArrayList<StudentBean> list =
        (ArrayList<StudentBean>)request.getAttribute("list");

    if(list == null) {
        list = new ArrayList<StudentBean>();
    }

%>

<div class="container">

    <!-- Page Header -->

    <div class="header">

        <div>
            <h1>Student Records</h1>
            <p>Manage and view all registered student information</p>
        </div>

        <div class="total-records">
            Total Students: <%=list.size()%>
        </div>

    </div>

    <!-- Student Table -->

    <div class="table-wrapper">

        <table>

            <thead>

                <tr>
                    <th>Rno</th>
                    <th>Full Name</th>
                    <th>Age</th>
                    <th>Course</th>
                    <th>Gender</th>
                    <th>Hobbies</th>
                    <th>DOB</th>
                    <th>Email</th>
                    <th>Mobile</th>
                    <th>Address</th>
                    <th>Actions</th>
                </tr>

            </thead>

            <tbody>

                <%

                    if(list.size() > 0) {

                        for(int i = 0; i < list.size(); i++) {

                            StudentBean s = list.get(i);

                %>

                <tr>

                    <td class="rno">
                        <%=s.getRno()%>
                    </td>

                    <td>
                        <%=s.getFullName()%>
                    </td>

                    <td>
                        <%=s.getAge()%>
                    </td>

                    <td>
                        <%=s.getCourse()%>
                    </td>

                    <td>
                        <%=s.getGender()%>
                    </td>

                    <td>
                        <%=s.getHobbiesStr()%>
                    </td>

                    <td>
                        <%=s.getDob()%>
                    </td>

                    <td>
                        <%=s.getEmail()%>
                    </td>

                    <td>
                        <%=s.getMobile()%>
                    </td>

                    <td>
                        <%=s.getAddress()%>
                    </td>

                    <td>

                        <div class="action-buttons">

                            <a href="EditStudentServlet?id=<%=s.getRno()%>"
                               class="btn edit-btn">
                                EDIT
                            </a>

                            <a href="DeleteStudentServlet?id=<%=s.getRno()%>"
                               class="btn delete-btn"
                               onclick="return confirm('Are you sure you want to delete this student?');">
                                DELETE
                            </a>
                        </div>
                    </td>
                </tr>
                <%
                        }
                    } 
                    else 
                    {
                %>
                <tr>
                    <td colspan="11" class="no-records">
                        No Student Records Found!
                    </td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>

    <!-- Footer -->

    <div class="footer">
        Student Management System | Royal Technosoft
    </div>

</div>

</body>
</html>

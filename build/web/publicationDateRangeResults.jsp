<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <script>
        function toggleMenu() 
        {
            const navList = document.querySelector(".nav-list");
            navList.classList.toggle("active");
        }
    </script>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Publication Search Results</title>
    <link rel="stylesheet" href="style.css"/>
    
    <style>
        /* Reset and Body Styles */
       

        h1 {
            text-align: center;
            margin-top: 113px;
            font-size: 2.5em;
            color: #333;
        }

        /* Container Styling */
        .container {
            max-width: 1100px;
            margin: 20px auto;
            padding: 20px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        /* Faculty Section Styling */
        .faculty-section {
            margin-bottom: 30px;
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            overflow: hidden;
            background: #D0D0D0;        }

        .faculty-header {
            background: #585858;
            color: #fff;
            padding: 15px;
            font-size: 18px;
            font-weight: bold;
        }

        .faculty-header span {
            display: block;
            font-size: 14px;
            margin-top: 5px;
            color: #dcdcdc;
        }

        /* Publication Details Styling */
        .publication-details {
            padding: 15px 20px;
            border-bottom: 1px solid #282828;
        }

        .publication-details:last-child {
            border-bottom: none;
        }

        .publication-details p {
            margin: 5px 0;
            font-size: 15px;
        }

        .publication-details strong {
            color: #34495e;
        }

        .publication-details a {
            text-decoration: none;
            color: #3498db;
            font-weight: bold;
        }

        .publication-details a:hover {
            text-decoration: underline;
            color: #2980b9;
        }

        /* Error Message */
        .error-message {
            text-align: center;
            color: #e74c3c;
            font-size: 1.2em;
            margin-top: 20px;
        }

          body {
            
            background-color: #f9f9f9;
            
            color: #333;
            
        }

        * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Times New Roman , sans-serif;
}

.navbar {
    background-color: #003366;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px 20px;
    position: fixed;
    top: 0;
    width: 100%;
    z-index: 1000;
}

.logo img {
    max-height: 70px;
}

.menu-icon {
    display: none;
    font-size: 30px;
    color: white;
    cursor: pointer;
}

.nav-list {
    list-style: none;
    display: flex;
}

.nav-list li {
   position: relative;
    margin: 0 15px;
}

.nav-list a {
    text-decoration: none;
    color: white;
    font-weight: bold;
    font-size: 19px; /* All nav items at 25px */
    transition: color 0.3s ease-in-out;
}

.nav-list .dropdown {
    display: none;
    position: absolute;
    background: #444;
    top: 100%;
    left: 0;
    min-width: 150px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
}
.nav-list .dropdown a {
    display: block;
    padding: 10px;
    color: white;
    font-size: 19px; /* Dropdown items at 19px */
}
.nav-list li:hover .dropdown {
    display: block;
}


/* Responsive Design */
@media screen and (max-width: 768px) {
    .menu-icon {
        display: block;
    }
    
    .nav-list {
        display: none;
        flex-direction: column;
        position: absolute;
        top: 60px;
        left: 0;
        width: 100%;
        background-color: #333;
        text-align: center;
        padding-top: 10px 0;
    }
    
    .nav-list.active {
        display: flex;
    }
    
    .nav-list li {
        margin: 10px 0;
    }
}

 /* Move the download button down */
.download-btn {
   background-color: red;
    color: white;
    padding: 10px 15px;
    text-decoration: none;
    font-size: 14px;
    border-radius: 5px;
    transition: background 0.3s ease;/* Moves button lower */
}

/* Hover Effect */
.download-btn:hover {
    background-color: #0056b3; 
    color: white;
    
}

/* Responsive Styling */
@media screen and (max-width: 768px) {
    .download-btn {
        width: 80%;
        font-size: 14px;
    }
}

@media screen and (max-width: 480px) {
    .download-btn {
        width: 100%;
        font-size: 12px;
        padding: 14px;
    }
}

   
    </style>
</head>
<body>
    
     <nav class="navbar">
    <div class="logo"><img src="images/logo.png" alt="logo"></div>
    <div class="menu-icon" onclick="toggleMenu()">&#9776;</div>
    <ul class="nav-list">
        <li><a href="index.html">HOME</a></li>
        <li><a href="aboutus.html">ABOUT US</a></li>
        <li><a href="register.html">REGISTRATION</a></li>
        <!--<li><a href="contactus.html">CONTACT US</a></li>-->
        <li><a href="search.html">SEARCH</a></li>
        <li class="login-item">
            <a href="#">LOGIN</a>
            <div class="dropdown">
                <a href="login.html">Faculty</a>
                <a href="adminLogin.html">Admin</a>
            </div>
        </li>
    </ul>
    <div class="BVlogo">
        <img src="images/BVLogo.png" alt="BV Logo" height="70px" width="auto" />
    </div>
</nav>
   
    


<h1>Range of Publication Results</h1> <!-- Display search year -->

<div class="container">
    <div style="text-align: right; padding: 10px;">
        <% 
            List<Map<String, String>> resultsList = (List<Map<String, String>>) request.getAttribute("resultsList");
            if (resultsList != null && !resultsList.isEmpty()) { 
        %>
            <a href="DownloadCSVServletRangeOfPublication" class="download-btn">Download CSV</a>
        <% } %>
    </div>

    <%
        String errorMessage = (String) request.getAttribute("errorMessage");
    %>

    <style>
        
        .scrollable-container {
            max-height: 500px;
            overflow-y: auto;
            border: 1px solid #ccc;
            padding: 10px;
        }
        .faculty-section {
            border-bottom: 2px solid #ddd;
            padding-bottom: 15px;
            margin-bottom: 15px;
        }
        .faculty-header {
            font-weight: bold;
            font-size: 16px;
            margin-bottom: 10px;
        }
        .publication-details {
            margin-left: 20px;
        }
        footer {
    background-color: #003366;
    color: white;
    text-align: center;
    padding: 20px;
    margin-top: 0%;
    width: 100%;
    /*position:fixed;*/
    bottom: 0;
}

footer .contact {
    font-size: 24px;
}

footer h4 {
    color: white;
    margin-top: 5px;
}

.fill-white {
    color: white;
    font-size: 13px;
    margin-top: 30px;
}

    </style>

    <%
        if (errorMessage != null) {
    %>
        <p class="error-message"><%= errorMessage %></p>
    <%
        } else if (resultsList != null && !resultsList.isEmpty()) {
            String currentFaculty = "";
    %>
    
    <%
        int totalResults = (resultsList != null) ? resultsList.size() : 0;
    %>
    <div style="text-align: left; padding: 10px; font-weight: bold;">
        Total Results: <%= totalResults %>
    </div>

    <div class="scrollable-container">
        <%
            for (Map<String, String> row : resultsList) {
                String facultyName = row.get("f_name");
                if (!facultyName.equals(currentFaculty)) {
                    if (!currentFaculty.isEmpty()) {
        %>
</div> <!-- Close previous faculty section -->
        <%
                    }
                    currentFaculty = facultyName;
        %>
<div class="faculty-section">
    <div class="faculty-header">
        Faculty Name: <%= facultyName %> 
        <span>Designation: <%= row.get("f_desg") %></span>
        <span>Department: <%= row.get("f_department") %></span>
    </div>
    <%
                }
    %>
    <div class="publication-details">
        <%
            String[][] orderedFields = {
                {"pub_type", "Publication Type"},
                {"pub_title", "Title/Chapter"},
                {"journal_book", "Journal/Book Title"},
                {"pub_date", "Publication Date"},
                {"authors", "Authors"},
                {"pub_category", "Category"},
                {"pub_link", "URL"},
                {"doi", "DOI"},
                {"volume", "Volume"},
                {"page_no", "Page No."},
                {"editor", "Editor"},
                {"publisher", "Publisher"}
            };

            for (String[] field : orderedFields) {
                String key = field[0];
                String label = field[1];
                String value = row.get(key);
                if (value != null && !value.isEmpty()) {
        %>
        <p><strong><%= label %>:</strong> <%= value %></p>
        <%
                }
            }
        %>
    </div>
    <%
            }
            if (!currentFaculty.isEmpty()) {
    %>
</div> <!-- Close last faculty section -->
    <%
            }
    %>
    </div> <!-- End scrollable-container -->
    <%
        } else {
    %>
    <p class="error-message">No publications found within the given date range.</p>
    <%
        }
    %>
</div>



    <footer>
        <h3 class="contact">Get in touch</h3>
        <h4>Department of Computer Science<br>Banasthali Vidyapith<br>Jaipur, Rajasthan</h4>
        <h5>&copy; 2025 Gyananshu: The Research Nexus</h5>
    </footer>

</body>
</html>


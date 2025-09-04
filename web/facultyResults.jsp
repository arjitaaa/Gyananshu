

<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Name Search Results</title>
    <!--<link rel="stylesheet" href="contactus.css"/>-->
    <script>
        function toggleMenu() 
        {
            const navList = document.querySelector(".nav-list");
            navList.classList.toggle("active");
        }
    </script>
    <style>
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


/* CSS - practice.css */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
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
        padding-top: 10px;
    }
    
    .nav-list.active {
        display: flex;
    }
    
    .nav-list li {
        margin: 15px 0;
    }
}
/* Make LOGIN stand out */
.nav-list .login-item > a {
    font-size: 19px; /* Increase font size */
    font-weight: bold; /* Make it bold */
    color: #fcb08f; /* Different color */
    text-transform: uppercase;
    transition: 0.3s ease-in-out;
}

.nav-list .login-item > a:hover {
    color: #69a4e8;
     /* Slightly darker on hover */
     
}


h1 {
            text-align: center;
            color: #333;
            margin: 100px 0;
            font-size: 2.5em;
            font-family: 'Georgia', serif;
            letter-spacing: 1px;
            text-transform: none;  /* Remove uppercase transformation */
        }
        

       .search-results-container {
    max-width: 900px;
    margin: -99px auto 20px; /* Adjusted margin to fit better */
    background-color: white;
    border-radius: 8px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    padding: 20px;
    position: relative; /* Allows button to align properly */
}
/* Download Button */
.download-container {
    text-align: right;
    margin-bottom: 15px;
}

.download-btn {
    background-color: red;
    color: white;
    padding: 10px 15px;
    text-decoration: none;
    font-size: 14px;
    border-radius: 5px;
    transition: background 0.3s ease;
}

.download-btn:hover {
    background-color: #0056b3;
}

        .faculty-card {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            padding: 15px;
            background-color: #f0f0f0;
            border-radius: 6px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
            flex-wrap: wrap;
        }

        .faculty-card img {
            border-radius: 50%;
            margin-right: 20px;
            border: 5px solid transparent;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            width: 100px;
            height: 100px;
            object-fit: cover;
        }

        .faculty-card div {
            flex: 1;
            min-width: 200px;
        }

        .faculty-card h3 {
            margin: 0;
            color: #333;
            font-size: 1.5em;
        }

        .faculty-card p {
            color: #555;
            margin: 5px 0;
        }

        .error-message {
            color: #e74c3c;
            text-align: center;
            margin-bottom: 20px;
            font-size: 1.2em;
        }

        
        

        /* Responsive Design */
        @media (max-width: 768px) {
            

            .faculty-card {
                flex-direction: column;
                align-items: center;
                text-align: center;
            }

            .faculty-card img {
                margin-right: 0;
                margin-bottom: 15px;
                width: 80px;
                height: 80px;
            }

            .faculty-card div {
                min-width: auto;
            }
              .download-container {
        text-align: center; /* Centers the button on small screens */
    }
        }

        @media (max-width: 480px) {
          
            .navbar {
                padding: 10px;
            }

            .faculty-card h3 {
                font-size: 1.2em;
            }

            .faculty-card p {
                font-size: 0.9em;
            }
        }
        .scrollable-container {
            max-height: 500px;
            overflow-y: auto;
            border: 1px solid #ccc;
            padding: 10px;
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
    
  <h1>Faculty Results</h1>
<div class="search-results-container">

    <% 
        List<Map<String, String>> results = (List<Map<String, String>>) session.getAttribute("results"); 
        String errorMessage = (String) request.getAttribute("errorMessage");
    %>

    <!-- Conditionally Display Download Button -->
    <% if (results != null && !results.isEmpty()) { %>
        <div style="text-align: right; padding: 10px;">
            <a href="DownloadCSVServlet" class="download-btn">Download CSV</a>
        </div>
    <% } %>
    
    <%
        int totalResults = (results != null) ? results.size() : 0;
    %>
    <div style="text-align: left; padding: 10px; font-weight: bold;">
        Total Results: <%= totalResults %>
    </div>


    
    <div class="scrollable-container">

    <!-- Display Error Message if No Data -->
    <% if (errorMessage != null) { %>
        <p class="error-message"><%= errorMessage %></p>
    <% } else if (results != null && !results.isEmpty()) { 
            for (Map<String, String> row : results) { %>
        
        <!-- Faculty Card -->
        <div class="faculty-card">
            <img src="data:image/jpeg;base64,<%= row.get("f_photo") %>" alt="Photo">
            <div>
                <h3><%= row.get("f_name") %></h3>
                <p><strong>Designation:</strong> <%= row.get("f_desg") %></p>
                <p><strong>Expertise:</strong> <%= row.get("f_expertise") %></p>
                <p><strong>Department:</strong> <%= row.get("f_department") %></p>
            </div>
        </div>

    <% 
            } 
        } else { %>
        <p class="error-message">No results found.</p>
    <% } %>

    </div>
</div>


    <footer>
        <h3>Get in touch</h3>
        <h4>Department of Computer Science<br>Banasthali Vidyapith<br>Jaipur, Rajasthan</h4>
        <h5>&copy; 2025 Gyananshu: The Research Nexus</h5>
    </footer>

</body>
</html>


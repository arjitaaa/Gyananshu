
<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Expertise Search Results</title>
    <!--<link rel="stylesheet" href="registration.css">-->
    <link rel="stylesheet" href="login.css">
    <script>
        function toggleMenu() 
        {
            const navList = document.querySelector(".nav-list");
            navList.classList.toggle("active");
        }
    </script>
    <style>
       
        /* Heading Style */
        h1 {
            text-align: center;
            margin-top: 156px ;
            font-size: 2.5em;
            color: #333;
            font-weight: bold;
        }

        /* Container for Faculty Entries */
        .results-container {
            max-width: 1100px;
            margin: 0 auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        /* Individual Faculty Card Style */
        .faculty {
            display: flex;
            align-items: center;
            background-color: #f0f0f0; /* Lightest grey */
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

/*        .faculty:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
        }*/

        .faculty img {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            margin-right: 20px;
            object-fit: cover;
        }

        .faculty h3 {
            font-size: 1.6em;
            color: #333;
            margin-bottom: 10px;
        }

        .faculty p {
            color: #555;
            font-size: 1.1em;
            margin: 5px 0;
        }

        .faculty strong {
            color: #333;
        }

        /* Error Message Style */
        .error-message {
            text-align: center;
            font-size: 1.3em;
            color: #e74c3c;
            margin-top: 30px;
        }

        /* Responsive Design for Mobile and Tablets */
        @media (max-width: 768px) {
            h1 {
                font-size: 2em;
            }

            .faculty {
                flex-direction: column;
                align-items: center;
                text-align: center;
                position: sticky;
            }

            .faculty img {
                margin-right: 0;
                margin-bottom: 15px;
                width: 80px;
                height: 80px;
            }

            .faculty h3 {
                font-size: 1.4em;
            }

            .faculty p {
                font-size: 1em;
            }

            .results-container {
                padding: 15px;
            }
        }
            
            .BVlogo img {
                position: absolute;
                right: 20px;
                top: 50%;
                transform: translateY(-50%);
                max-height: 60px;
                width: auto;
            }

           body {
            
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            color: #333;
            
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
    
    
    <h1>Faculty Information</h1>

<div class="results-container">

    <%
        List<Map<String, String>> results = (List<Map<String, String>>) request.getAttribute("results");
        String errorMessage = (String) request.getAttribute("errorMessage");
    %>

    <div style="text-align: right; padding: 10px;">
        <% if (results != null && !results.isEmpty()) { %>
            <a href="DownloadCSVServletExpertise" class="download-btn">Download CSV</a>
        <% } %>
    </div>
    
    <%
        int totalResults = (results != null) ? results.size() : 0;
    %>
    <div style="text-align: left; padding: 10px; font-weight: bold;">
        Total Results: <%= totalResults %>
    </div>


    <div class="scrollable-container">
        <%
            if (errorMessage != null) {
        %>
            <p class="error-message"><%= errorMessage %></p>
        <%
            } else if (results != null && !results.isEmpty()) {
                for (Map<String, String> row : results) {
        %>
            <div class="faculty">
                <img src="data:image/jpeg;base64,<%= row.get("f_photo") %>" alt="Photo">
                <div>
                    <h3>Name: <%= row.get("f_name") %></h3>
                    <p><strong>Designation:</strong> <%= row.get("f_desg") %></p>
                    <p><strong>Expertise:</strong> <%= row.get("f_expertise") %></p>
                    <p><strong>Department:</strong> <%= row.get("f_department") %></p>
                </div>
            </div>
        <%
                }
            } else {
        %>
            <p class="error-message">No results found.</p>
        <%
            }
        %>
    </div>
</div>


    <footer>
        <h3 class="contact">Get in touch</h3>
        <h4>Department of Computer Science<br>Banasthali Vidyapith<br>Jaipur, Rajasthan</h4>
        <h5>&copy; 2025 Gyananshu: The Research Nexus</h5>
    </footer>
</body>
</html>


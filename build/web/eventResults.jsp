
<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.Blob" %>
<%@ page import="java.util.Base64" %>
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
    <title>Conference Results</title>
    <link rel="stylesheet" href="login.css"/>
   
    <style>
        /* General Reset and Font Style */
                h1 {
            text-align: center;
            margin: 40px 0;
            font-size: 2.4em;
            font-weight: bold;
            color: #2c3e50;
        }

        /* Main Container for Content */
        .main-container {
            width: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px;
        }

        /* Container for Each Entry */
        section {
            background: #ffffff;
            border-radius: 12px;
            margin-bottom: 25px;
            /*padding: 25px;*/
            width: 100%;
            max-width:750px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            transition: box-shadow 0.3s ease, transform 0.3s ease;
        }

/*        section:hover {
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
            transform: translateY(-5px);
        }*/

        /* Header with Name and Designation */
        .name-container {
            background-color: #A0A0A0;
            color: #fff;
            padding:10px;
            border-radius: 3px;
            /*margin-bottom: x;*/
            text-align:left;
        }

        .name-container h2 {
            font-size: 1.8em;
            font-weight: 700;
            margin: 0;
        }
        

        /* Inner Section for Event Details */
        .inner-section {
            background-color: #f8f9fa;
            padding: 10px;
            border-radius: 8px;
            box-shadow: inset 0 1px 5px rgba(0, 0, 0, 0.05);
        }

        section h2 {
            font-size: 1.5em;
            color: #2c3e50;
            font-weight: 700;
            margin-bottom: 15px;
        }

        section p {
            margin: 10px 0;
            font-size: 1.1em;
            color: #555;
            line-height: 1.6;
        }

        section p strong {
            font-weight: bold;
            color: #2c3e50;
        }

        /* Download Button Styling */
        /* Move the download button down */
.download-btn {
   background-color: red;
    color: white;
    padding: 10px 15px;
    text-decoration: none;
    font-size: 14px;
    border-radius: 5px;
    align-self: center;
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


        .error-message {
            color: #e74c3c;
            text-align: center;
            font-size: 1.2em;
            margin: 20px 0;
            font-weight: bold;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            h1 {
                font-size: 2em;
            }

            section {
                padding: 20px;
            }

            section h2 {
                font-size: 1.3em;
            }

            section p {
                font-size: 1em;
            }

          
        }

        @media (max-width: 480px) {
            h1 {
                font-size: 1.8em;
            }

            section {
                padding: 18px;
            }

            section h2 {
                font-size: 1.2em;
            }

            section p {
                font-size: 0.95em;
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
   <div class="main-container">
    <br><br>
    <h1>Search Results: <%= session.getAttribute("searchValue") %></h1>

    <%  
        List<Map<String, String>> results = (List<Map<String, String>>) request.getAttribute("results");
        String errorMessage = (String) request.getAttribute("errorMessage");

        if (errorMessage != null) {
    %>
        <p class="error-message"><%= errorMessage %></p>
    <%
        } else if (results != null && !results.isEmpty()) {
    %>
        <!-- CSV Download Button -->
       <form action="DownloadCSVServletCWF" method="post">
            <input type="hidden" name="searchValue" value="<%= session.getAttribute("searchValue") %>">
            <button type="submit" class="download-btn" style="text-align: right; padding: 10px;">Download CSV</button>
        </form>
            
    <%
        int totalResults = (results != null) ? results.size() : 0;
    %>
    <div style="text-align: left; padding: 10px; font-weight: bold;">
        Total Results: <%= totalResults %>
    </div>

            <div class="scrollable-container">

    <%
            for (Map<String, String> row : results) {
    %>
        <section>
            <div class="name-container">
                <h2><%= row.get("f_name") %> - <%= row.get("f_desg") %> </h2>
                <span><h3 style="color: black;">Department: <%= row.get("f_department") %></h3></span>

            </div>

            <div class="inner-section">
                <p><strong>Event Name:</strong> <%= row.get("cwf_name") %></p>
                <p><strong>Event Type:</strong> <%= row.get("cwf_type") %></p>
                <p><strong>Event Scope:</strong> <%= row.get("cwf_scope") %></p>
                <p><strong>Venue:</strong> <%= row.get("venue") %></p>
                <p><strong>Certificate:</strong> 
                    <%
                        String certificate = row.get("certificate");
                        if (certificate != null && !certificate.equals("No Certificate Available")) {
                    %>
                        <a class="download-btn" href="data:application/pdf;base64,<%= certificate %>" download="Certificate.pdf">
                            Download
                        </a>
                    <%
                        } else {
                    %>
                        Certificate not present yet
                    <%
                        }
                    %>
                </p>
            </div>
        </section>
    <%
            }
        } else {
    %>
        <p class="error-message">No events found for the type <%= session.getAttribute("searchValue") %>.</p>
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


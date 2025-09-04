

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<title>Faculty Profile</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        /* Styling for Faculty Profile Section */

body {
            
            background-color: #f9f9f9;
            
            color: #333;
            
        }

        * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Times New Roman', sans-serif;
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
/* Main Content Section */
.section {
    position: sticky;
    margin:80px auto -55px;
    margin-bottom: 30px;
    margin: 55px auto 10px; 
    max-width:900px;
    /*width:80%;*/
    background-color: #fff;
    border-radius: 8px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    padding: 20px 30px;
    margin-top: 60px;
    
    
}

/* Faculty Profile Section */
.faculty-profile {
    text-align: center;
    position: relative;
}

.faculty-photo-box {
    display: inline-block;
    position: relative;
    width: 150px;
    height: 150px;
    margin: 20px auto;
    /*border: 5px solid black;*/
    /* Centered and spaced */
}

.faculty-photo {
    width: 100%;
    height: 100%;
    object-fit: cover;
    border-radius: 50%;
    border: 3px solid #333;
}

.change-photo-icon {
    position: absolute;
    top: 5px;
    right: 5px;
    background-color: grey;
    color: #333;
    border-radius: 50%;
    width: 30px;
    height: 30px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1rem;
    cursor: pointer;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
    transition: background-color 0.3s;
}

.change-photo-icon:hover {
    background-color: whitesmoke;
    border: 1px solid black;
}

.faculty-name {
    font-size: 1.8rem;
    margin: 10px 0;
    color: #333;
}

.faculty-actions {
    display: flex;
    justify-content: center;
    gap: 15px;
    margin-top: 15px;
}

.faculty-actions a {
    font-size: 0.9rem;
    padding: 10px 15px;
    color: #333;
    text-decoration: none;
    border: 1px solid #007bff;
    border-radius: 5px;
    transition: background-color 0.3s, color 0.3s;
}

.faculty-actions a:hover {
    background-color: #007bff;
    color: #333;
}

/* Section Headers */
h2 {
    border-bottom: 2px solid #007bff;
    padding-bottom: 5px;
    display: inline-block;
    margin-bottom: 10px; /* Reduced bottom margin */
    
}

/* List Items */
.list-item {
    background-color: #f1f1f1;
    padding: 15px;
    border-radius: 8px;
    margin-bottom: 10px; /* Reduced bottom margin for tighter layout */
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    position: relative;
}

/* Action Icons */
.section .action-icons {
    position: absolute;
    top: 15px;
    right: 20px;
}

.section .action-icons i {
    margin-left: 10px;
    color: #333;
    cursor: pointer;
    font-size: 1.2rem;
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
    .overall-add-publication {
    position: absolute;
    top: 10px;
    right: 10px;
    
}

.overall-add-publication button {
    position: absolute;
    top: 0px;
    right: -6px;
    margin-left: 10px;
    color: #333;
    cursor: pointer;
    font-size: 1.2rem;
    
}
/*patent*/
.overall-add-patent {
    position: absolute;
    top: 10px;
    right: 10px;
}

.overall-add-patent button {
    position: absolute;
    top: 0px;
    right: -6px;
    margin-left: 10px;
    color: #333;
    cursor: pointer;
    font-size: 1.2rem;
}


.overall-add-workshop {
    position: absolute;
    top: 10px;
    right: 10px;
}

.overall-add-workshop button {
    position: absolute;
    top: 0px;
    right: -6px;
    margin-left: 10px;
    color: #333;
    cursor: pointer;
    font-size: 1.2rem;
}

.dropdown {
        position: relative;
        display: inline-block;
    }
    
    .dropdown-content {
        display: none;
        position: absolute;
        background-color: white;
        min-width: 150px;
        box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.2);
        z-index: 1;
    }
    
    .dropdown-content a {
        color: black;
        padding: 10px;
        text-decoration: none;
        display: block;
    }

    .dropdown-content a:hover {
        background-color: #f1f1f1;
    }
    
    .dropdown:hover .dropdown-content {
        display: block;
    }
    
    .dropbtn {
        text-decoration: none;
        color: black;
        padding: 10px;
        display: inline-block;
    }

</style>
    <script>
        function toggleMenu() 
        {
            const navList = document.querySelector(".nav-list");
            navList.classList.toggle("active");
        }
    </script>
<script>
  function toggleChangePhoto() {
    var photoForm = document.getElementById("photoEdit");
    photoForm.style.display = (photoForm.style.display === "none" || photoForm.style.display === "") ? "block" : "none";
}

function updatePhoto() {
    var formData = new FormData(document.getElementById("photoForm"));
    formData.append("action", "updatePhoto"); // Add action identifier

    fetch("EditProfileServlet", {
        method: "POST",
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        if (data.startsWith("Success")) {
            alert("Photo updated successfully! The page will now reload.");
            location.reload(); // Reload the page to reflect the updated photo
        } else {
            alert("Error updating photo.");
        }
    })
    .catch(error => {
        console.error("Error:", error);
        alert("An error occurred while updating the photo.");
    });
}

function toggleEditName() {
    var nameForm = document.getElementById("nameEdit");
    nameForm.style.display = (nameForm.style.display === "none" || nameForm.style.display === "") ? "block" : "none";
}

function updateName() {
    var titleInput = document.getElementById("newFacultyTitle").value;
    var nameInput = document.getElementById("newFacultyName").value;
    var fullName = titleInput + " " + nameInput;

    var formData = new FormData();
    formData.append("action", "updateProfile");
    formData.append("title", titleInput);
    formData.append("name", nameInput);

    fetch("EditProfileServlet", {
        method: "POST",
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        if (data.startsWith("Success")) {
            document.getElementById("facultyName").innerText = fullName; // Update UI
            alert("Name updated successfully!");
            toggleEditName();
        } else {
            alert("Error updating name.");
        }
    })
    .catch(error => console.error("Error:", error));
}

</script>

    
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
    
    <!-- Faculty Profile Section -->
<div class="section">
    <div class="faculty-profile">
        
        <!-- Faculty Photo with Change Photo Icon -->
        <div class="faculty-photo-box">
            <img id="facultyPhoto" src="${f_photo != null ? f_photo : 'images/default-photo.png'}" 
                alt="${f_name != null ? f_name : 'Faculty Photo'}" 
                class="faculty-photo" />
            <div class="change-photo-icon" title="Change Photo" onclick="toggleChangePhoto()">
                <i class="fas fa-camera"></i>
            </div>
        </div>

        <!-- Hidden Change Photo Form -->
        <div id="photoEdit" class="edit-form" style="display:none; margin-top:10px;">
            <form id="photoForm" enctype="multipart/form-data">
                <label>Upload New Photo: <input type="file" name="new_photo" required></label>
                <button type="button" onclick="updatePhoto()">Save</button>
                <button type="button" onclick="toggleChangePhoto()">Cancel</button>
            </form>
        </div>

        <!-- Faculty Name -->
            <div class="faculty-name">
                <span id="facultyName">${fullName}</span>
                <button onclick="toggleEditName()">Edit</button>
            </div>

            <!-- Hidden Edit Name Form -->
            <div id="nameEdit" class="edit-form" style="display:none; margin-top:10px;">
                <select id="newFacultyTitle">
                    <option value="Dr." ${f_title == 'Dr.' ? 'selected' : ''}>Dr.</option>
                    <option value="Mr." ${f_title == 'Mr.' ? 'selected' : ''}>Mr.</option>
                    <option value="Ms." ${f_title == 'Ms.' ? 'selected' : ''}>Ms.</option>
                    <option value="Mrs." ${f_title == 'Mrs.' ? 'selected' : ''}>Mrs.</option>
                </select>
                <input type="text" id="newFacultyName" value="${f_name}" required>
                <button type="button" onclick="updateName()">Save</button>
                <button type="button" onclick="toggleEditName()">Cancel</button>
            </div>


    </div>
</div>


            <div class="faculty-actions">
                <div class="dropdown">
                    <a href="#" class="dropbtn">Download CV</a>
                    <div class="dropdown-content">
                        <a href="DownloadCVServlet">Without Photo</a>
                        <a href="DownloadPhotoCVServlet">With Photo</a>
                    </div>
                </div>
                <a href="resetpassword.jsp">Reset Password</a>
                <a href="Logout.jsp">Logout</a>
            </div>
        </div>
    </div>
     
    <!-- Personal Information -->
<div class="section">
    <div id="personalDisplay">
        <h2>Personal Information</h2>
        <p><strong>Designation:</strong> <span id="display_desg">${f_desg != null ? f_desg : 'Not Available'}</span></p>
        <p><strong>Qualification:</strong> <span id="display_qualif">${f_qualif != null ? f_qualif : 'Not Available'}</span></p>
        <p><strong>Expertise:</strong> <span id="display_expertise">${f_expertise != null ? f_expertise : 'Not Available'}</span></p>
        <div class="action-icons">
            <i class="fas fa-edit" title="Edit" onclick="togglePersonalEdit()"></i>
        </div>
    </div>

    <div id="personalEdit" class="edit-form" style="display:none;">
        <h2>Edit Personal Information</h2>
        <form id="personalForm">
            <label>Designation: <input type="text" id="f_desg" name="f_desg" value="${f_desg}"></label><br>
            <label>Qualification: <input type="text" id="f_qualif" name="f_qualif" value="${f_qualif}"></label><br>
            <label>Expertise: <input type="text" id="f_expertise" name="f_expertise" value="${f_expertise}"></label><br>
            <button type="button" onclick="savePersonalInfo()">Save</button>
            <button type="button" onclick="togglePersonalEdit()">Cancel</button>
        </form>
    </div>
</div>

<script>
function togglePersonalEdit() {
    var displayDiv = document.getElementById("personalDisplay");
    var editDiv = document.getElementById("personalEdit");
    displayDiv.style.display = displayDiv.style.display === "none" ? "block" : "none";
    editDiv.style.display = editDiv.style.display === "none" ? "block" : "none";
}

function savePersonalInfo() {
    var desg = document.getElementById("f_desg").value.trim();
    var qualif = document.getElementById("f_qualif").value.trim();
    var expertise = document.getElementById("f_expertise").value.trim();

    console.log("Before Sending:");
    console.log("Designation:", desg);
    console.log("Qualification:", qualif);
    console.log("Expertise:", expertise);

    if (!desg || !qualif || !expertise) {
        alert("Error: All fields are required!");
        return;
    }

    var formData = new URLSearchParams(); // Fix: Use URLSearchParams
    formData.append("f_desg", desg);
    formData.append("f_qualif", qualif);
    formData.append("f_expertise", expertise);

    fetch("EditFacultyServlet", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" }, // Fix: Set encoding properly
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        console.log("Server Response:", data);
        if (data.trim() === "Success") {
            document.getElementById("display_desg").innerText = desg;
            document.getElementById("display_qualif").innerText = qualif;
            document.getElementById("display_expertise").innerText = expertise;
            togglePersonalEdit();
        } else {
            alert("Update failed: " + data);
        }
    })
    .catch(error => console.error("Error:", error));
}

</script>

    <!-- Contact Information -->
    <div class="section">
    <div id="contactDisplay">
        <h2>Contact Information</h2>
        <p><strong>Email:</strong> <span id="display_email">${f_email != null ? f_email : 'Not Available'}</span></p>
        <p><strong>Phone:</strong> <span id="display_phone">${f_phone != null ? f_phone : 'Not Available'}</span></p>

        <div class="action-icons">
            <i class="fas fa-edit" title="Edit" onclick="toggleContactEdit()"></i>
        </div>
    </div>
    <div id="contactEdit" class="edit-form" style="display:none;">
        <h2>Edit Contact Information</h2>
        <form id="contactForm">
            <label>Email: <input type="email" name="f_email" value="${f_email}"></label><br>
            <label>Phone: <input type="text" name="f_phone" value="${f_phone}"></label><br>
            <button type="button" onclick="saveContactInfo()">Save</button>
            <button type="button" onclick="toggleContactEdit()">Cancel</button>
        </form>
    </div>
</div>
   <script>
    
    function toggleContactEdit() {
      var displayDiv = document.getElementById("contactDisplay");
      var editDiv = document.getElementById("contactEdit");
      if (editDiv.style.display === "none" || editDiv.style.display === "") {
          displayDiv.style.display = "none";
          editDiv.style.display = "block";
      } else {
          editDiv.style.display = "none";
          displayDiv.style.display = "block";
      }
  }
    function saveContactInfo() {
    var email = document.querySelector("input[name='f_email']").value.trim();
    var phone = document.querySelector("input[name='f_phone']").value.trim();

    console.log("Before Sending:");
    console.log("Email:", email);
    console.log("Phone:", phone);

    if (!email || !phone) {
        alert("Error: All fields are required!");
        return;
    }

    var formData = new URLSearchParams();
    formData.append("f_email", email);
    formData.append("f_phone", phone);

    fetch("EditFacultyServlet", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: formData
    })

    .then(response => response.text())
    .then(data => {
        console.log("Server Response:", data);
        if (data.trim() === "Success") {
            document.getElementById("display_email").innerText = email;
            document.getElementById("display_phone").innerText = phone;
            toggleContactEdit();
        } else {
            alert("Update failed: " + data);
        }
    })

    .catch(error => console.error("Error:", error));
}

</script>            
            
   <!-- Experience -->
<div class="section">
    <div id="experienceDisplay">
        <h2>Experience</h2>
        <p><strong>Experience:</strong> <span id="display_experience">${f_experience != null ? f_experience : 'Not Available'}</span> years</p>
        <div class="action-icons">
            <i class="fas fa-edit" title="Edit" onclick="toggleExperienceEdit()"></i>
        </div>
    </div>
    <div id="experienceEdit" class="edit-form" style="display:none;">
        <h2>Edit Experience</h2>
        <form id="experienceForm">
            <label>Experience: <input type="number" id="f_experience" name="f_experience" value="${f_experience}"></label><br>
            <button type="button" onclick="saveExperience()">Save</button>
            <button type="button" onclick="toggleExperienceEdit()">Cancel</button>
        </form>
    </div>
</div>

<script>
function toggleExperienceEdit() {
    var displayDiv = document.getElementById("experienceDisplay");
    var editDiv = document.getElementById("experienceEdit");
    if (editDiv.style.display === "none" || editDiv.style.display === "") {
        displayDiv.style.display = "none";
        editDiv.style.display = "block";
    } else {
        editDiv.style.display = "none";
        displayDiv.style.display = "block";
    }
}

function saveExperience() {
    var experience = document.getElementById("f_experience").value.trim();

    console.log("Before Sending:");
    console.log("Experience:", experience);

    if (!experience) {
        alert("Error: Experience field is required!");
        return;
    }

    var formData = new URLSearchParams();
    formData.append("f_experience", experience);

    fetch("EditFacultyServlet", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        console.log("Server Response:", data);
        if (data.trim() === "Success") {
            // Update the displayed experience dynamically
            document.getElementById("display_experience").innerText = experience;
            toggleExperienceEdit(); // Hide the edit form after successful update
        } else {
            alert("Update failed: " + data);
        }
    })
    .catch(error => console.error("Error:", error));
}
</script>

    <!-- Retrieve Faculty ID from Session -->
<% String facultyId = (session.getAttribute("f_id") != null) ? session.getAttribute("f_id").toString() : ""; %>

    <!-- Publications Section -->
<div class="section publications-section" style="position: relative;" data-faculty-id="<%= facultyId %>">
    <h2>Publications</h2>
    
    <!-- Hidden Input for Backup -->
    <input type="hidden" id="hiddenFacultyId" value="<%= facultyId %>" />

    <!-- Overall Add Publication Button -->
    <div class="overall-add-publication">
        <button type="button" onclick="showAddPublicationForm()" class="fas fa-plus-circle" title="Add"></button>
    </div>

    <c:forEach var="pub" items="${publications}">
    <div class="list-item" id="pub-display-${pub.pub_id}">
        <p><strong>Work Type:</strong> <span id="type-${pub.pub_id}">${pub.pub_type}</span></p>
        <p><strong>Title/Chapter:</strong> <span id="title-${pub.pub_id}">${pub.pub_title}</span></p>
        
        <c:if test="${not empty pub.journal_book}">
            <p><strong>Journal/Book Title:</strong> <span id="journal-${pub.pub_id}">${pub.journal_book}</span></p>
        </c:if>

        <c:if test="${not empty pub.pub_date}">
            <p><strong>Date:</strong> <span id="date-${pub.pub_id}">${pub.pub_date}</span></p>
        </c:if>

        <c:if test="${not empty pub.authors}">
            <p><strong>Author(s):</strong> <span id="authors-${pub.pub_id}">${pub.authors}</span></p>
        </c:if>

        <c:if test="${not empty pub.pub_category}">
            <p><strong>Category:</strong> <span id="category-${pub.pub_id}">${pub.pub_category}</span></p>
        </c:if>

        <c:if test="${not empty pub.pub_link}">
            <p><strong>URL:</strong> <a id="link-${pub.pub_id}" href="${pub.pub_link}" target="_blank">View</a></p>
        </c:if>

        <c:if test="${not empty pub.doi}">
            <p><strong>DOI:</strong> <span id="doi-${pub.pub_id}">${pub.doi}</span></p>
        </c:if>

        <c:if test="${not empty pub.volume}">
            <p><strong>Volume:</strong> <span id="volume-${pub.pub_id}">${pub.volume}</span></p>
        </c:if>

        <c:if test="${not empty pub.page_no}">
            <p><strong>Page No.:</strong> <span id="page-${pub.pub_id}">${pub.page_no}</span></p>
        </c:if>

        <c:if test="${not empty pub.editor}">
            <p><strong>Editor:</strong> <span id="editor-${pub.pub_id}">${pub.editor}</span></p>
        </c:if>

        <c:if test="${not empty pub.publisher}">
            <p><strong>Publisher:</strong> <span id="publisher-${pub.pub_id}">${pub.publisher}</span></p>
        </c:if>

        <div class="action-icons">
            <i class="fas fa-edit" title="Edit" onclick="togglePublicationEdit(${pub.pub_id})"></i>
            <i class="fas fa-trash-alt" title="Delete" style="color: black; cursor: pointer;"
               onclick="removePublication(${pub.pub_id}, this, '<%= facultyId %>')"></i>
        </div>
    </div>

    
        <!-- Inline edit form (hidden by default) -->
        <div class="list-item edit-form" id="pub-edit-${pub.pub_id}" style="display:none;">
            <form id="pubForm-${pub.pub_id}">
                <label>Work Type:
                    <select name="pub_type">
                        <option value="" disabled selected>Type</option>
                        <option value="Article" ${pub.pub_type == 'Article' ? 'selected' : ''}>Article</option>
                        <option value="Book" ${pub.pub_type == 'Book' ? 'selected' : ''}>Book</option>
                        <option value="Book Chapter" ${pub.pub_type == 'Book Chapter' ? 'selected' : ''}>Book Chapter</option>
                        <option value="Conference Paper" ${pub.pub_type == 'Conference Paper' ? 'selected' : ''}>Conference Paper</option>
                        <option value="Conference Proceedings" ${pub.pub_type == 'Conference Proceedings' ? 'selected' : ''}>Conference Proceedings</option>
                        <option value="Other" ${pub.pub_type == 'Other' ? 'selected' : ''}>Other</option>
                    </select>
                </label><br>
                <label>Title/Chapter: <input type="text" name="pub_title" value="${pub.pub_title}" placeholder="Title of the Publication"></label><br>
                <label>Journal/Book Title: <input type="text" name="journal_book" value="${pub.journal_book}" placeholder="Enter Journal/Book Title"></label><br>
                <label>Date: <input type="date" name="pub_date" value="${pub.pub_date}"></label><br>
                <label>Author(s): <input type="text" name="authors" value="${pub.authors}" placeholder="Enter Author"></label><br>
                <label>Category:
                    <select name="pub_category">
                        <option value="National" ${pub.pub_category == 'National' ? 'selected' : ''}>National</option>
                        <option value="International" ${pub.pub_category == 'International' ? 'selected' : ''}>International</option>
                    </select>
                </label><br>
                <label>URL: <input type="text" name="pub_link" value="${pub.pub_link}" placeholder="Enter Url"></label><br>
                <label>DOI: <input type="text" name="doi" value="${pub.doi}" placeholder="Enter Doi"></label><br>
                <label>Volume: <input type="text" name="volume" value="${pub.volume}" placeholder="Enter Volume"></label><br>
                <label>Page No.: <input type="text" name="page_no" value="${pub.page_no}" placeholder="Enter Page No"></label><br>
                <label>Editor: <input type="text" name="editor" value="${pub.editor}" placeholder="Enter Editor Name"></label><br>
                <label>Publisher: <input type="text" name="publisher" value="${pub.publisher}" placeholder="Enter Publisher Name"></label><br>
                <button type="button" onclick="savePublication(${pub.pub_id})">Save</button>
                <button type="button" onclick="togglePublicationEdit(${pub.pub_id})">Cancel</button>
            </form>
        </div>
    </c:forEach>
</div>

<style>
    .publications-section {
        max-height: 300px;  /* Adjust height as needed */
        overflow-y: auto;   /* Enables scrolling when content exceeds height */
        padding-right: 10px; /* Prevents content from hiding behind scrollbar */
        border: 1px solid #ccc; /* Optional: Adds a border for better visibility */
    }
</style>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        let pubSection = document.querySelector(".publications-section");

        if (pubSection) {
            pubSection.style.overflowY = "auto"; // Always enable scrolling
            pubSection.style.maxHeight = "200px"; // Set a max height to activate scrolling
        }
    });
</script>


<script>
function togglePublicationEdit(pubId) {
    var displayDiv = document.getElementById("pub-display-" + pubId);
    var editDiv = document.getElementById("pub-edit-" + pubId);
    var form = document.getElementById("pubForm-" + pubId);

    if (!editDiv.dataset.originalValues) {
        // Store original values before entering edit mode
        let originalValues = {};
        for (let field of form.elements) {
            if (field.name) {
                originalValues[field.name] = field.value; // Save original values
            }
        }
        editDiv.dataset.originalValues = JSON.stringify(originalValues);
    }

    if (editDiv.style.display === "none" || editDiv.style.display === "") {
        // Switch to edit mode
        displayDiv.style.display = "none";
        editDiv.style.display = "block";
    } else {
        // Switch back to display mode (Cancel clicked)
        resetForm(pubId);
        editDiv.style.display = "none";
        displayDiv.style.display = "block";
    }
}

function resetForm(pubId) {
    var editDiv = document.getElementById("pub-edit-" + pubId);
    var form = document.getElementById("pubForm-" + pubId);

    if (editDiv.dataset.originalValues) {
        let originalValues = JSON.parse(editDiv.dataset.originalValues);
        for (let field of form.elements) {
            if (originalValues[field.name] !== undefined) {
                field.value = originalValues[field.name]; // Restore original value
            }
        }
    }
}


function updateElementText(id, value) {
    var element = document.getElementById(id);
    if (element) {
        // Escape < and > to prevent XSS
        element.innerText = value.replace(/</g, "&lt;").replace(/>/g, "&gt;");
    }
}

function updateElementHref(id, value) {
    var element = document.getElementById(id);
    if (element) {
        element.href = value;
        element.innerText = value ? "View" : "";
    }
}

function isValidURL(url) {
    try {
        new URL(url);
        return true;
    } catch (_) {
        return false;
    }
}

function getNullableValue(input) {
    let value = input.trim();
    return value === "" ? null : value; // Return NULL if empty
}

function savePublication(pubId) {
    var form = document.getElementById("pubForm-" + pubId);
    
    if (!form) {
        alert("Error: Form not found!");
        return;
    }

    // Required fields (Must not be empty)
    var requiredFields = {
        "pub_type": "Publication Type",
        "pub_title": "Publication Title",
        "journal_book": "Journal/Book",
        "pub_date": "Publication Date",
        "authors": "Authors",
        "pub_category": "Publication Category"
    };

    var formData = new URLSearchParams();
    formData.append("action", "editPublication");
    formData.append("pub_id", pubId);

    var hasError = false;
    var errorFields = []; // Store missing fields

    for (var field in requiredFields) {
    if (form.elements[field]) {  // Ensure the field exists in the form
        var value = form.elements[field].value.trim();
        if (value === "") {
            hasError = true;
            console.log("Missing Field:", field, "Label:", requiredFields[field]); // Debugging output
            errorFields.push(requiredFields[field] + " is required.");
        }
        formData.append(field, value);
    } else {
        console.warn("Missing input element in form:", field);
    }
}



    // Optional fields (can be empty)
    var optionalFields = ["pub_link", "doi", "volume", "page_no", "editor", "publisher"];
    optionalFields.forEach(field => {
        var value = form.elements[field].value.trim();
        formData.append(field, value === "" ? "" : value);
    });
    

    
    
    // Date validation: Ensure date is between 1990-01-01 and today
    var dateFields = ["pub_date"]; // Updated with correct input name
    var minDate = new Date("1990-01-01");
    var today = new Date();

    // Iterate through date fields and validate
    dateFields.forEach(field => {
        if (form.elements[field]) {  // Check if the input exists
            var value = form.elements[field].value.trim(); 
            if (value) {
                var dateValue = new Date(value);
                // Validate if the date is out of range
                if (dateValue < minDate || dateValue > today) {
                    hasError = true;
                    errorFields.push(field.replace("_", " ") + " must be between 1990 and today.");
                }
                formData.append(field, value); // Add to form data if valid
            }
        }
    });



    
    // If any required field is empty, show error and stop submission
    if (hasError) {
        alert("Please fill the following required fields:\n\n" + errorFields.join("\n"));
        return;
    }

    fetch("EditFacultyServlet", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        console.log("Server Response:", data);
        if (data.trim() === "Success") {
            alert("Publication updated successfully!");
            location.reload(); // Reload page after update
        } else {
            alert("Update failed: " + data);
        }
    })
    .catch(error => {
        console.error("Error:", error);
        alert("Something went wrong! Please try again.");
    });
}






function showAddPublicationForm() {
    if (document.getElementById("pub-add-new")) return;

    var facultyId = document.querySelector(".publications-section")?.getAttribute("data-faculty-id") || "";

    var newFormHTML = `
      <div class="list-item edit-form" id="pub-add-new">
          <form id="pubForm-new">
              <label>Work Type <span style="color: red;">*</span>:
                  <select name="pub_type" required>
                      <option value="" disabled selected>Type</option>
                      <option value="Article">Article</option>
                      <option value="Book">Book</option>
                      <option value="Book Chapter">Book Chapter</option>
                      <option value="Conference Paper">Conference Paper</option>
                      <option value="Conference Proceedings">Conference Proceedings</option>
                      <option value="Other">Other</option>
                  </select>
              </label><br>

              <label>Title/Chapter <span style="color: red;">*</span>: 
                  <input type="text" name="pub_title" required placeholder="Title of the Publication" style="color: gray;">
              </label><br>

              <label>Journal/Book Title: 
                  <input type="text" name="journal_book" placeholder="Enter Journal/Book Title" style="color: gray;">
              </label><br>

              <label>Date <span style="color: red;">*</span>: 
                  <input type="date" name="pub_date" required>
              </label><br>

              <label>Author(s) <span style="color: red;">*</span>: 
                  <input type="text" name="authors" required placeholder="Enter Author" style="color: gray;">
              </label><br>

              <label>Category <span style="color: red;">*</span>:
                  <select name="pub_category" required>
                      <option value="National">National</option>
                      <option value="International">International</option>
                  </select>
              </label><br>

              <label>URL: 
                  <input type="text" name="pub_link" placeholder="Enter URL" style="color: gray;">
              </label><br>

              <label>DOI: 
                  <input type="text" name="doi" placeholder="Enter DOI" style="color: gray;">
              </label><br>

              <label>Volume: 
                  <input type="text" name="volume" placeholder="Enter Volume" style="color: gray;">
              </label><br>

              <label>Page No.: 
                  <input type="text" name="page_no" placeholder="Enter Page No" style="color: gray;">
              </label><br>

              <label>Editor: 
                  <input type="text" name="editor" placeholder="Enter Editor Name" style="color: gray;">
              </label><br>

              <label>Publisher: 
                  <input type="text" name="publisher" placeholder="Enter Publisher Name" style="color: gray;">
              </label><br>

              <button type="button" id="savePublicationBtn">Save</button>
              <button type="button" onclick="removeAddPublicationForm()">Cancel</button>
          </form>
      </div>
    `;

    document.querySelector(".overall-add-publication").insertAdjacentHTML("afterend", newFormHTML);
    document.getElementById("savePublicationBtn").addEventListener("click", () => addPublication(facultyId));
    
    // Add the input listener after inserting the form
    document.querySelectorAll("#pubForm-new input").forEach(input => {
        input.addEventListener("input", function() {
            this.style.color = "black"; // Change text color when user types
            this.style.fontWeight = "normal";
        });
    });
}



function addPublication(facultyId) {
    var form = document.getElementById("pubForm-new");
    if (!form) {
        console.error("Error: Form not found!");
        alert("Error: Form not found!");
        return;
    }
    

    
    // Date validation: Ensure pub_date is between 1990-01-01 and today
    var pubDateField = form.elements["pub_date"];
    var minDate = new Date("1990-01-01");
    var today = new Date();

    if (pubDateField) {
        var pubDateValue = new Date(pubDateField.value.trim());
        if (pubDateValue < minDate || pubDateValue > today) {
            alert("Publication Date must be between 1990-01-01 and today.");
            pubDateField.focus();
            return; // Stop execution if date is invalid
        }
    }
    
    
//--------------------------------------------------------------

    var formData = new FormData(form);
    formData.append("action", "addPublication");
    formData.append("facultyId", facultyId);

    console.log("Sending data to backend:", new URLSearchParams(formData).toString());

    fetch("EditFacultyServlet", {
        method: "POST",
        body: new URLSearchParams(formData)
    })
    .then(response => response.text())
    .then(text => {
        console.log("Raw server response:", text);

        if (text.startsWith("Success")) {
            let parts = text.split(",");
            if (parts.length === 2) {
                let pubId = parts[1].trim();

                // Refresh the page after adding a publication
                setTimeout(() => {
                    location.reload();
                }, 1000);
            } else {
                throw new Error("Invalid response format: " + text);
            }
        } else {
            throw new Error("Unexpected server response: " + text);
        }
    })
    .catch(error => {
        console.error("Fetch error:", error);
        alert("An error occurred while saving the publication. Check console for details.");
    });
}


function addPublicationToUI(pubId, type, title, journalBook, date, authors, category, link, doi, volume, pageNo, editor, publisher, facultyId) {
    let publicationsSection = document.querySelector(".publications-section");

    if (!publicationsSection) {
        console.error("Error: .publications-section not found!");
        alert("Could not update the UI. Please refresh the page.");
        return;
    }

    let newPubHTML = `
      <div class="list-item" id="pub-display-${pubId}">
          <p><strong>Work Type:</strong> <span id="type-${pubId}">${type || "N/A"}</span></p>
          <p><strong>Title/Chapter:</strong> <span id="title-${pubId}">${title || "N/A"}</span></p>
          <p><strong>Journal/Book Title:</strong> <span id="journal-${pubId}">${journalBook || "N/A"}</span></p>
          <p><strong>Date:</strong> <span id="date-${pubId}">${date || "N/A"}</span></p>
          <p><strong>Author(s):</strong> <span id="authors-${pubId}">${authors || "N/A"}</span></p>
          <p><strong>Category:</strong> <span id="category-${pubId}">${category || "N/A"}</span></p>
          <p><strong>URL:</strong> <a id="link-${pubId}" href="${link}" target="_blank">${link ? "View" : "N/A"}</a></p>
          <p><strong>DOI:</strong> <span id="doi-${pubId}">${doi || "N/A"}</span></p>
          <p><strong>Volume:</strong> <span id="volume-${pubId}">${volume || "N/A"}</span></p>
          <p><strong>Page No.:</strong> <span id="page-${pubId}">${pageNo || "N/A"}</span></p>
          <p><strong>Editor:</strong> <span id="editor-${pubId}">${editor || "N/A"}</span></p>
          <p><strong>Publisher:</strong> <span id="publisher-${pubId}">${publisher || "N/A"}</span></p>
          <div class="action-icons">
              <i class="fas fa-edit" title="Edit" onclick="togglePublicationEdit(${pubId})"></i>
              <i class="fas fa-trash-alt" title="Delete" style="color: black; cursor: pointer;"
                 onclick="removePublication(${pubId}, '${facultyId}')"></i>
          </div>
      </div>
    `;

    publicationsSection.insertAdjacentHTML("beforeend", newPubHTML);
}


function removePublication(pubId, element, facultyId) {
    console.log("Received Pub ID:", pubId);
    console.log("Initially Received Faculty ID:", facultyId);

    if (!facultyId || facultyId.trim() === "") {
        facultyId = document.querySelector(".publications-section")?.getAttribute("data-faculty-id") || 
                    document.getElementById("hiddenFacultyId")?.value || 
                    null;
        console.log("Final Faculty ID Used:", facultyId);
    }

    if (!facultyId || facultyId.trim() === "") {
        alert("Error: Faculty ID is missing.");
        console.error("Faculty ID is missing for pubId:", pubId);
        return;
    }

    if (!confirm("Are you sure you want to delete this publication?")) return;

    var formData = new URLSearchParams();
    formData.append("action", "removePublication");
    formData.append("pub_id", pubId);
    formData.append("f_id", facultyId);

    console.log("Sending request with data:", formData.toString());

    fetch("EditFacultyServlet", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        console.log("Server Response:", data);

        if (data.trim() === "Success") {
            let pubElement = document.getElementById("pub-display-" + pubId);
            if (pubElement) {
                pubElement.remove();
                console.log("Publication removed from UI.");
            } else {
                console.warn("Publication element not found in DOM.");
            }
        } else {
            alert("Deletion failed: " + data);
            console.error(" Error from server:", data);
        }
    })
    .catch(error => {
        console.error(" Error during fetch request:", error);
        alert("An error occurred while processing your request.");
    });
}


function removeAddPublicationForm() {
    let form = document.getElementById("pub-add-new");
    if (form) {
        form.style.display = "none";  // Hides the form instead of removing it
    }
}

</script>


    <!-- Workshops/Conferences -->
<div class="section workshops-section" style="position: relative;">
    <h2>Workshops/Conferences/FDPs</h2>

    <!-- Hidden input field to store faculty_id -->
    <input type="hidden" id="facultyId" value="${facultyId}">

    <!-- Overall Add Workshop/Conference Button -->
    <div class="overall-add-workshop">
        <button type="button" onclick="showAddWorkshopForm()" class="fas fa-plus-circle" title="Add"></button>
    </div>

    <c:forEach var="workshop" items="${workshops}">
        <!-- Display view for each workshop -->
        
<div class="list-item" id="workshop-display-${workshop.cwf_id}">
    <c:if test="${not empty workshop.cwf_name}">
        <p><strong>Name:</strong> <span id="name-${workshop.cwf_id}">${workshop.cwf_name}</span></p>
    </c:if>
    <c:if test="${not empty workshop.cwf_type}">
        <p><strong>Type:</strong> <span id="type-${workshop.cwf_id}">${workshop.cwf_type}</span></p>
    </c:if>
    <c:if test="${not empty workshop.cwf_scope}">
        <p><strong>Scope:</strong> <span id="scope-${workshop.cwf_id}">${workshop.cwf_scope}</span></p>
    </c:if>
    <c:if test="${not empty workshop.cwf_sdate}">
        <p><strong>Start Date:</strong> <span id="startDate-${workshop.cwf_id}">${workshop.cwf_sdate}</span></p>
    </c:if>
    <c:if test="${not empty workshop.cwf_edate}">
        <p><strong>End Date:</strong> <span id="endDate-${workshop.cwf_id}">${workshop.cwf_edate}</span></p>
    </c:if>
    <c:if test="${not empty workshop.venue}">
        <p><strong>Venue:</strong> <span id="venue-${workshop.cwf_id}">${workshop.venue}</span></p>
    </c:if>
    
    
    <c:if test="${not empty workshop.certificate}">
        <p>
            <a href="facultyprofile?certificate_id=${workshop.cwf_id}" class="download-link">
                <i class="fas fa-download"></i> Download Certificate
            </a>
        </p>
    </c:if>

    <div class="action-icons">
        <i class="fas fa-edit" title="Edit" onclick="toggleWorkshopEdit(${workshop.cwf_id})"></i>
        <i class="fas fa-trash-alt" title="Delete" style="color: black; cursor: pointer;" 
           onclick="removeWorkshop(${workshop.cwf_id}, '${facultyId}')"></i>
    </div>
</div>

        
        <!-- Inline edit form (hidden by default) -->
        <div class="list-item edit-form" id="workshop-edit-${workshop.cwf_id}" style="display:none;">
            <form id="workshopForm-${workshop.cwf_id}">
                <label>Name: <input type="text" name="cwf_name" id="edit-name-${workshop.cwf_id}" value="${workshop.cwf_name}"></label><br>
                <label>Type: 
                    <select name="cwf_type" id="edit-type-${workshop.cwf_id}">
                        <option value="Conference" ${workshop.cwf_type == 'Conference' ? 'selected' : ''}>Conference</option>
                        <option value="Workshop" ${workshop.cwf_type == 'Workshop' ? 'selected' : ''}>Workshop</option>
                        <option value="FDP" ${workshop.cwf_type == 'FDP' ? 'selected' : ''}>FDP</option>
                    </select>
                </label><br>

                <label>Scope: 
                    <select name="cwf_scope" id="edit-scope-${workshop.cwf_id}">
                        <option value="National" ${workshop.cwf_scope == 'National' ? 'selected' : ''}>National</option>
                        <option value="International" ${workshop.cwf_scope == 'International' ? 'selected' : ''}>International</option>
                    </select>
                </label><br>

                <label>Start Date: <input type="date" name="cwf_sdate" id="edit-startDate-${workshop.cwf_id}" value="${workshop.cwf_sdate}"></label><br>
                <label>End Date: <input type="date" name="cwf_edate" id="edit-endDate-${workshop.cwf_id}" value="${workshop.cwf_edate}"></label><br>
                <label>Venue: <input type="text" name="venue" id="edit-venue-${workshop.cwf_id}" value="${workshop.venue}"></label><br>
                <label>Certificate: <input type="file" id="edit-certificate-${workshop.cwf_id}" name="certificate"></label><br>

                <button type="button" onclick="saveWorkshop(${workshop.cwf_id})">Save</button>
                <button type="button" onclick="toggleWorkshopEdit(${workshop.cwf_id})">Cancel</button>
            </form>
        </div>

    </c:forEach>
</div>
    <style>
    .workshop-section {
        max-height: 300px;  /* Adjust height as needed */
        overflow-y: auto;   /* Enables scrolling when content exceeds height */
        padding-right: 10px; /* Prevents content from hiding behind scrollbar */
        border: 1px solid #ccc; /* Optional: Adds a border for better visibility */
    }
</style>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        let workshopSection = document.querySelector(".workshops-section");

        if (workshopSection) {
            workshopSection.style.overflowY = "scroll"; // Always show scrollbar
            workshopSection.style.maxHeight = "200px";  // Set a fixed height to ensure scrolling is possible
        }
    });
</script>

<script>
    function toggleWorkshopEdit(cwfId) {
    var displayDiv = document.getElementById("workshop-display-" + cwfId);
    var editDiv = document.getElementById("workshop-edit-" + cwfId);
    var form = document.getElementById("workshopForm-" + cwfId);

    if (!editDiv.dataset.originalValues) {
        let originalValues = {};
        for (let field of form.elements) {
            if (field.name) {
                originalValues[field.name] = field.value; // Save original values
            }
        }
        editDiv.dataset.originalValues = JSON.stringify(originalValues);
    }

    if (editDiv.style.display === "none" || editDiv.style.display === "") {
        displayDiv.style.display = "none";
        editDiv.style.display = "block";
    } else {
        resetWorkshopForm(cwfId);
        editDiv.style.display = "none";
        displayDiv.style.display = "block";
    }
}


function resetWorkshopForm(cwfId) {
    var editDiv = document.getElementById("workshop-edit-" + cwfId);
    var form = document.getElementById("workshopForm-" + cwfId);

    if (editDiv.dataset.originalValues) {
        let originalValues = JSON.parse(editDiv.dataset.originalValues);
        for (let field of form.elements) {
            if (originalValues[field.name] !== undefined) {
                field.value = originalValues[field.name]; // Restore original value
            }
        }
    }
}

function saveWorkshop(cwfId) {
    var facultyId = document.getElementById("facultyId").value;
    var form = document.getElementById("workshopForm-" + cwfId);
    
    if (!form) {
        alert("Error: Form not found!");
        return;
    }

    var requiredFields = {
        "cwf_name": "Workshop Name",
        "cwf_type": "Type",
        "cwf_sdate": "Start Date",
        "cwf_edate": "End Date"
    };

    var formData = new FormData();
    formData.append("action", "editCWF");
    formData.append("cwf_id", cwfId);
    formData.append("faculty_id", facultyId);

    var hasError = false;
    var errorFields = [];

    for (var field in requiredFields) {
        if (form.elements[field]) {
            var value = form.elements[field].value.trim();
            if (value === "") {
                hasError = true;
                errorFields.push(requiredFields[field] + " is required.");
            }
            formData.append(field, value);
        }
    }

//---------------------------------------------------------------------


//  Date Validation Block (Newly Added)
    var startDate = new Date(form.elements["cwf_sdate"].value);
    var endDate = new Date(form.elements["cwf_edate"].value);
    var minDate = new Date("1990-01-01");
    var today = new Date();

    if (startDate < minDate) {
        hasError = true;
        errorFields.push("Start Date cannot be before 1990-01-01.");
    }

    if (endDate < startDate) {
        hasError = true;
        errorFields.push("End Date cannot be before Start Date.");
    }

    if (endDate > today) {
        hasError = true;
        errorFields.push("End Date cannot be a future date.");
    }


//-----------------------------------------------------------------------
    // Optional Fields
    ["cwf_scope", "venue"].forEach(field => {
        if (form.elements[field]) {
            formData.append(field, form.elements[field].value.trim());
        }
    });

    var certificateInput = document.getElementById("edit-certificate-" + cwfId);
    if (certificateInput.files.length > 0) {
        formData.append("certificate", certificateInput.files[0]);
    } else {
        formData.append("keep_existing_certificate", "true"); // Indicate that the previous certificate should be kept
    }


    if (hasError) {
        alert("Please fill the following required fields:\n\n" + errorFields.join("\n"));
        return;
    }

    fetch("EditCWFServlet", {
        method: "POST",
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        if (data.trim() === "Success") {
            location.reload(); // Reload to reflect changes
        } else {
            alert("Update failed: " + data);
        }
    })
    .catch(error => {
        console.error("Error:", error);
        alert("Something went wrong! Please try again.");
    });
}


function showAddWorkshopForm() {
    if (document.getElementById("workshop-add-new")) return;

    var newFormHTML = `
      <div class="list-item edit-form" id="workshop-add-new">
          <form id="workshopForm-new" enctype="multipart/form-data">
              <label>Name: <span style="color: red;">*</span>
                <input type="text" name="cwf_name" placeholder="Enter Name" required>
              </label><br>
              
              <label>Type: <span style="color: red;">*</span>
                <select name="cwf_type" required>
                    <option value="">Select Type</option>
                    <option value="Conference">Conference</option>
                    <option value="Workshop">Workshop</option>
                    <option value="FDP">FDP</option>
                </select>
              </label><br>

              <label>Scope: <span style="color: red;">*</span>
                <select name="cwf_scope" required>
                    <option value="">Select Scope</option>
                    <option value="National">National</option>
                    <option value="International">International</option>
                </select>
              </label><br>

              <label>Start Date: <span style="color: red;">*</span>
                <input type="date" name="cwf_sdate" required>
              </label><br>

              <label>End Date: <span style="color: red;">*</span>
                <input type="date" name="cwf_edate" required>
              </label><br>

              <label>Venue:
                <input type="text" name="venue" placeholder="Enter Venue">
              </label><br>

              <label>Certificate:
                <input type="file" name="certificate" accept=".pdf,.jpg,.png">
              </label><br>

              <button type="button" id="saveWorkshopBtn">Save</button>
              <button type="button" onclick="removeAddWorkshopForm()">Cancel</button>
          </form>
      </div>
    `;

    document.querySelector(".overall-add-workshop").insertAdjacentHTML("afterend", newFormHTML);
    document.getElementById("saveWorkshopBtn").addEventListener("click", addWorkshop);
}

function addWorkshop() {
    var form = document.getElementById("workshopForm-new");
    if (!form) return alert("Error: Form not found!");

    var formData = new FormData(form);
    formData.append("action", "addCWF");

    // Validation: Ensure required fields are filled
    let requiredFields = ["cwf_name", "cwf_type", "cwf_scope", "cwf_sdate", "cwf_edate"];
    for (let field of requiredFields) {
        if (!form.elements[field].value.trim()) {
            alert("Please fill all mandatory fields.");
            return;
        }
    }
//------------------------------------------------------------------------

//  Date Validation Block (Newly Added)
    let startDate = new Date(form.elements["cwf_sdate"].value);
    let endDate = new Date(form.elements["cwf_edate"].value);
    let minDate = new Date("1990-01-01");
    let today = new Date();

    if (startDate < minDate) {
        alert("Start Date cannot be before 1990-01-01.");
        return;
    }

    if (endDate < startDate) {
        alert("End Date cannot be earlier than Start Date.");
        return;
    }

    if (endDate > today) {
        alert("End Date cannot be a future date.");
        return;
    }


//--------------------------------------------------------------------
    fetch("EditCWFServlet", {
        method: "POST",
        body: formData
    })
    .then(response => response.text())
    .then(text => {
        if (text.startsWith("Success")) {
            let parts = text.split(",");
            if (parts.length === 2) {
                let cwfId = parts[1].trim();
                addWorkshopToUI(
                    cwfId,
                    form.elements["cwf_name"].value,
                    form.elements["cwf_type"].value,
                    form.elements["cwf_scope"].value,
                    form.elements["cwf_sdate"].value,
                    form.elements["cwf_edate"].value,
                    form.elements["venue"].value
                );
                removeAddWorkshopForm();
                setTimeout(() => location.reload(), 1000);
            } else {
                alert("Error: Invalid response format.");
            }
        } else {
            alert("Error: " + text);
        }
    })
    .catch(error => alert("An error occurred while saving the workshop."));
}

function addWorkshopToUI(cwfId, name, type, scope, startDate, endDate, venue) {
    let workshopsSection = document.querySelector(".workshops-section");
    if (!workshopsSection) return alert("Could not update the UI. Refresh the page.");

    let newWorkshopHTML = `
      <div class="list-item" id="workshop-display-${cwfId}">
          <p><strong>Name:</strong> ${name}</p>
          <p><strong>Type:</strong> ${type}</p>
          <p><strong>Scope:</strong> ${scope}</p>
          <p><strong>Start Date:</strong> ${startDate}</p>
          <p><strong>End Date:</strong> ${endDate}</p>
          <p><strong>Venue:</strong> ${venue}</p>
          <div class="action-icons">
              <i class="fas fa-trash-alt" onclick="removeWorkshop(${cwfId})"></i>
          </div>
      </div>
    `;
    workshopsSection.insertAdjacentHTML("beforeend", newWorkshopHTML);
}



    function removeWorkshop(cwfId, fId) {
        if (!confirm("Are you sure you want to delete this workshop?")) return;

        var formData = new URLSearchParams();
        formData.append("action", "removeCWF");
        formData.append("cwf_id", cwfId);
        formData.append("f_id", fId);

        fetch("EditCWFServlet", {
            method: "POST",
            headers: { "Content-Type": "application/x-www-form-urlencoded" },
            body: formData
        })
        .then(response => response.text())
        .then(data => {
            if (data.trim() === "Success") {
                document.getElementById("workshop-display-" + cwfId).remove();
                document.getElementById("workshop-edit-" + cwfId).remove();
            } else {
                alert("Deletion failed: " + data);
            }
        })
        .catch(error => console.error("Error:", error));
    }

    function removeAddWorkshopForm() {
        let form = document.getElementById("workshop-add-new");
        if (form) {
            form.style.display = "none";
        }
    }
</script>


<%-- Retrieve Faculty ID from Session --%>

<%--<% String facultyId = (session.getAttribute("f_id") != null) ? session.getAttribute("f_id").toString() : ""; %>--%>

<!-- Patents Section -->
<div class="section patents-section" style="position: relative;" data-faculty-id="<%= facultyId %>">
    <h2>Patents </h2>
    
    <!-- Hidden Input for Backup -->
    <input type="hidden" id="hiddenFacultyId" value="<%= facultyId %>" />

    <!-- Overall Add Patent Button -->
    <div class="overall-add-patent">
        <button type="button" onclick="showAddPatentForm()" class="fas fa-plus-circle" title="Add"></button>
    </div>

    <c:forEach var="pat" items="${patents}">
    <div class="list-item" id="pat-display-${pat.patent_id}">
        <p><strong>Title of the Patent:</strong> <span id="title-${pat.patent_id}">${pat.title}</span></p>
        <p><strong>Inventor(s):</strong> <span id="inventors-${pat.patent_id}">${pat.inventors}</span></p>
        
        <c:if test="${not empty pat.applicant_name}">
            <p><strong>Applicant Name:</strong> <span id="applicant-${pat.patent_id}">${pat.applicant_name}</span></p>
        </c:if>

        <p><strong>Application Number:</strong> <span id="application-${pat.patent_id}">${pat.application_number}</span></p>
        
        <c:if test="${not empty pat.patent_number}">
            <p><strong>Patent Number:</strong> <span id="patentno-${pat.patent_id}">${pat.patent_number}</span></p>
        </c:if>

        <c:if test="${not empty pat.filing_country}">
            <p><strong>Filing Country:</strong> <span id="country-${pat.patent_id}">${pat.filing_country}</span></p>
        </c:if>

        <c:if test="${not empty pat.subject_category}">
            <p><strong>Subject Category:</strong> <span id="category-${pat.patent_id}">${pat.subject_category}</span></p>
        </c:if>

        <p><strong>Filing Date:</strong> <span id="filing-${pat.patent_id}">${pat.filing_date}</span></p>
        
        <c:if test="${not empty pat.publication_date}">
            <p><strong>Publication Date:</strong> <span id="pubdate-${pat.patent_id}">${pat.publication_date}</span></p>
        </c:if>

        <p><strong>Status:</strong> <span id="status-${pat.patent_id}">${pat.status}</span></p>

        <div class="action-icons">
            <i class="fas fa-edit" title="Edit" onclick="togglePatentEdit(${pat.patent_id})"></i>
            <i class="fas fa-trash-alt" title="Delete" style="color: black; cursor: pointer;"
               onclick="removePatent(${pat.patent_id}, this, '<%= facultyId %>')"></i>
        </div>
    </div>

    <!-- Inline edit form (hidden by default) -->
    <div class="list-item edit-form" id="pat-edit-${pat.patent_id}" style="display:none;">
        <form id="patForm-${pat.patent_id}">
            <label>Title of the Patent <span style="color: red;">*</span>: 
                <input type="text" name="title" value="${pat.title}" placeholder="Title of the Patent"></label><br>
            <label>Inventor(s) <span style="color: red;">*</span>: 
                <input type="text" name="inventors" value="${pat.inventors}" placeholder="Patent Creator(s)"></label><br>
            <label>Applicant Name: 
                <input type="text" name="applicant_name" value="${pat.applicant_name}" placeholder="Person/Organization Name"></label><br>
            <label>Application Number <span style="color: red;">*</span>: 
                <input type="text" name="application_number" value="${pat.application_number}" placeholder="Application Number"></label><br>
            <label>Patent Number: 
                <input type="text" name="patent_number" value="${pat.patent_number}" placeholder="Patent Number"></label><br>
            <label>Filing Country: 
                <select name="filing_country">
                    <option value="" disabled selected>Select Country</option>
                    <option value="India" ${pat.filing_country == 'India' ? 'selected' : ''}>India</option>
                    <option value="USA" ${pat.filing_country == 'USA' ? 'selected' : ''}>USA</option>
                    <option value="UK" ${pat.filing_country == 'UK' ? 'selected' : ''}>UK</option>
                    <option value="Germany" ${pat.filing_country == 'Germany' ? 'selected' : ''}>Germany</option>
                    <option value="China" ${pat.filing_country == 'China' ? 'selected' : ''}>China</option>
                    <option value="Japan" ${pat.filing_country == 'Japan' ? 'selected' : ''}>Japan</option>
                    <option value="Other" ${pat.filing_country == 'Other' ? 'selected' : ''}>Other</option>
                </select>
            </label><br>
            <label>Subject Category: 
            <select name="subject_category">
                <option value="" disabled selected>Select Category</option>
                <option value="Computer Science & IT" ${pat.subject_category == 'Computer Science & IT' ? 'selected' : ''}>Computer Science & Information Technology</option>
                <option value="Electronics & Communication" ${pat.subject_category == 'Electronics & Communication' ? 'selected' : ''}>Electronics & Communication</option>
                <option value="Mechanical & Automotive" ${pat.subject_category == 'Mechanical & Automotive' ? 'selected' : ''}>Mechanical & Automotive Engineering</option>
                <option value="Chemical & Materials" ${pat.subject_category == 'Chemical & Materials' ? 'selected' : ''}>Chemical & Material Sciences</option>
                <option value="Civil & Structural" ${pat.subject_category == 'Civil & Structural' ? 'selected' : ''}>Civil & Structural Engineering</option>
                <option value="Other" ${pat.subject_category == 'Other' ? 'selected' : ''}>Other</option>
            </select>
        </label><br>

            <label>Filing Date <span style="color: red;">*</span>: 
                <input type="date" name="filing_date" value="${pat.filing_date}"></label><br>
            <label>Publication Date: 
                <input type="date" name="publication_date" value="${pat.publication_date}"></label><br>
            <label>Status <span style="color: red;">*</span>: 
                <select name="status">
                    <option value="Filed" ${pat.status == 'Filed' ? 'selected' : ''}>Filed</option>
                    <option value="Published" ${pat.status == 'Published' ? 'selected' : ''}>Published</option>
                    <option value="Granted" ${pat.status == 'Granted' ? 'selected' : ''}>Granted</option>
                </select>
            </label><br>
            <button type="button" onclick="savePatent(${pat.patent_id})">Save</button>
            <button type="button" onclick="togglePatentEdit(${pat.patent_id})">Cancel</button>
        </form>
    </div>
    </c:forEach>
</div>
    
<style>
    .patents-section {
        max-height: 300px;  /* Adjust height as needed */
        overflow-y: auto;   /* Enables scrolling when content exceeds height */
        padding-right: 10px; /* Prevents content from hiding behind scrollbar */
        border: 1px solid #ccc; /* Optional: Adds a border for better visibility */
    }
</style>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        let patentSection = document.querySelector(".patents-section");

        if (patentSection) {
            patentSection.style.overflowY = "auto"; // Always enable scrolling
            patentSection.style.maxHeight = "200px"; // Set a max height to activate scrolling
        }
    });
</script>
<script>
    function togglePatentEdit(patId) {
    var displayDiv = document.getElementById("pat-display-" + patId);
    var editDiv = document.getElementById("pat-edit-" + patId);
    var form = document.getElementById("patForm-" + patId);

    if (!editDiv.dataset.originalValues) {
        let originalValues = {};
        for (let field of form.elements) {
            if (field.name) {
                originalValues[field.name] = field.value;
            }
        }
        editDiv.dataset.originalValues = JSON.stringify(originalValues);
    }

    if (editDiv.style.display === "none" || editDiv.style.display === "") {
        displayDiv.style.display = "none";
        editDiv.style.display = "block";
    } else {
        resetPatentForm(patId);
        editDiv.style.display = "none";
        displayDiv.style.display = "block";
    }
}

function resetPatentForm(patId) {
    var editDiv = document.getElementById("pat-edit-" + patId);
    var form = document.getElementById("patForm-" + patId);

    if (editDiv.dataset.originalValues) {
        let originalValues = JSON.parse(editDiv.dataset.originalValues);
        for (let field of form.elements) {
            if (originalValues[field.name] !== undefined) {
                field.value = originalValues[field.name];
            }
        }
    }
}

function savePatent(patId) {
    var form = document.getElementById("patForm-" + patId);
    if (!form) {
        alert("Error: Form not found!");
        return;
    }

    // Required fields
    var requiredFields = {
        "title": "Patent Title",
        "inventors": "Inventor(s)",
        "application_number": "Application Number",
        "filing_date": "Filing Date",
        "status": "Status"
    };

    var formData = new URLSearchParams();
    formData.append("action", "editPatent");
    formData.append("patent_id", patId);

    var hasError = false;
    var errorFields = [];

    for (var field in requiredFields) {
        if (form.elements[field]) {
            var value = form.elements[field].value.trim();
            if (value === "") {
                hasError = true;
                errorFields.push(requiredFields[field] + " is required.");
            } else {
                formData.append(field, value);
            }
        }
    }

    // Validate Date Fields (Must be between 1990 and today)
    var minDate = new Date("1990-01-01");
    var today = new Date();

    var filingDate = form.elements["filing_date"] ? new Date(form.elements["filing_date"].value) : null;
    var publicationDate = form.elements["publication_date"] ? new Date(form.elements["publication_date"].value) : null;

    if (filingDate) {
        if (filingDate < minDate || filingDate > today) {
            hasError = true;
            errorFields.push("Filing Date must be between 1990 and today.");
        }
        formData.append("filing_date", form.elements["filing_date"].value);
    }

    if (publicationDate) {
        if (publicationDate < minDate || publicationDate > today) {
            hasError = true;
            errorFields.push("Publication Date must be between 1990 and today.");
        }
        formData.append("publication_date", form.elements["publication_date"].value);
    }

    //  Validate Filing Date <= Publication Date (if both are provided)
    if (filingDate && publicationDate && filingDate > publicationDate) {
        hasError = true;
        errorFields.push("Filing Date cannot be greater than Publication Date.");
    }

    // Optional fields
    var optionalFields = ["applicant_name", "patent_number", "filing_country", "subject_category"];
    optionalFields.forEach(field => {
        if (form.elements[field]) {
            var value = form.elements[field].value.trim();
            formData.append(field, value || ""); // Send empty string if field is empty
        }
    });

    if (hasError) {
        alert("Please fix the following errors:\n\n" + errorFields.join("\n"));
        return;
    }

    fetch("EditPatentServlet", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        console.log("Response from server:", data);
        if (data.trim().startsWith("Success")) {
            alert("Patent updated successfully!");
            location.reload();
        } else {
            alert("Update failed: " + data);
        }
    })
    .catch(error => {
        alert("Something went wrong! Please try again.");
    });
}

// Function to show the add patent form

document.addEventListener("DOMContentLoaded", function () {
    var addButton = document.querySelector(".fa-plus-circle");
    if (addButton) {
        addButton.addEventListener("click", showAddPatentForm);
    } else {
        console.error("Add patent button not found!");
    }
});

function showAddPatentForm() {
    if (document.getElementById("pat-add-new")) return;

    var facultyId = document.querySelector(".patents-section")?.getAttribute("data-faculty-id") || "";

    var newFormHTML = `
      <div class="list-item edit-form" id="pat-add-new">
          <form id="patForm-new">
              <label>Title of the Patent <span style="color: red;">*</span>: 
                  <input type="text" name="title" placeholder="Title of the Patent" required>
              </label><br>
              <label>Inventor(s) <span style="color: red;">*</span>: 
                  <input type="text" name="inventors" placeholder="Patent Creator(s)" required>
              </label><br>
              <label>Applicant Name: 
                  <input type="text" name="applicant_name" placeholder="Person Name / Organisation Name">
              </label><br>
              <label>Application Number <span style="color: red;">*</span>: 
                  <input type="text" name="application_number" placeholder="Application Number" required>
              </label><br>
              <label>Patent Number: 
                  <input type="text" name="patent_number" placeholder="Patent Number">
              </label><br>
              <label>Filing Country: 
                  <select name="filing_country">
                      <option value="" disabled selected>Select Country</option>
                      <option value="India">India</option>
                      <option value="USA">USA</option>
                      <option value="UK">UK</option>
                      <option value="Germany">Germany</option>
                      <option value="China">China</option>
                      <option value="Japan">Japan</option>
                      <option value="Other">Other</option>
                  </select>
              </label><br>
              <label>Subject Category: 
                  <select name="subject_category">
                      <option value="" disabled selected>Select Category</option>
                      <option value="Computer Science & IT">Computer Science & IT</option>
                      <option value="Electronics & Communication">Electronics & Communication</option>
                      <option value="Mechanical & Automotive Engineering">Mechanical & Automotive Engg.</option>
                      <option value="Chemical & Material Sciences">Chemical & Material Sciences</option>
                      <option value="Civil & Structural Engineering">Civil & Structural Engineering</option>
                      <option value="Other">Other</option>
                  </select>
              </label><br>
              <label>Filing Date <span style="color: red;">*</span>: 
                  <input type="date" name="filing_date" required>
              </label><br>
              <label>Publication Date: 
                  <input type="date" name="publication_date" id="publication_date">
              </label><br>
              <label>Status <span style="color: red;">*</span>: 
                  <select name="status" required>
                      <option value="Filed">Filed</option>
                      <option value="Published">Published</option>
                      <option value="Granted">Granted</option>
                  </select>
              </label><br>
              <button type="button" onclick="validateAndSavePatent('${facultyId}')">Save</button>
              <button type="button" onclick="removeAddPatentForm()">Cancel</button>
          </form>
      </div>`;

    var container = document.querySelector(".overall-add-patent");
    if (!container) {
        console.error("Container for adding patents not found!");
        return;
    }
    
    container.insertAdjacentHTML("afterend", newFormHTML);
}

function removeAddPatentForm() {
    var form = document.getElementById("pat-add-new");
    if (form) {
        form.remove();
    }
}

function validateAndSavePatent(facultyId) {
    var form = document.getElementById("patForm-new");
    if (!form) {
        console.error("Patent form not found!");
        return;
    }

    var formData = new URLSearchParams();
    formData.append("action", "addPatent");
    formData.append("f_id", facultyId);

    var requiredFields = {
        "title": "Title of the Patent",
        "inventors": "Inventor(s)",
        "application_number": "Application Number",
        "filing_date": "Filing Date",
        "status": "Status"
    };
    
    var hasError = false;
    var errorMessages = [];
    
    for (var field in requiredFields) {
        var value = form.elements[field]?.value.trim();
        if (!value) {
            hasError = true;
            errorMessages.push(requiredFields[field] + " is required.");
        } else {
            formData.append(field, value);
        }
    }

    // Date fields for validation
    var dateFields = ["filing_date", "publication_date"];
    var minDate = "1990-01-01";
    var today = new Date().toISOString().split("T")[0];

    // Extracting and validating dates
    var filingDate = form.elements["filing_date"]?.value.trim();
    var publicationDate = form.elements["publication_date"]?.value.trim();

    dateFields.forEach(field => {
        var value = form.elements[field]?.value.trim();
        if (value) {
            if (value < minDate || value > today) {
                hasError = true;
                errorMessages.push(field.replace("_", " ") + " must be between 1990 and today.");
            }
            formData.append(field, value);
        }
    });

    //  Validate Filing Date <= Publication Date (if both are provided)
    if (filingDate && publicationDate && filingDate > publicationDate) {
        hasError = true;
        errorMessages.push("Filing Date cannot be greater than Publication Date.");
    }

    
    var optionalFields = ["applicant_name", "patent_number", "filing_country", "subject_category"];
    optionalFields.forEach(field => {
        var value = form.elements[field]?.value.trim() || "";
        formData.append(field, value);
    });

    if (hasError) {
        alert("Please fix the following errors:\n\n" + errorMessages.join("\n"));
        return;
    }

    fetch("EditPatentServlet", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        console.log("Response from server:", data);
        if (data.trim().startsWith("Success")) {
            alert("Patent added successfully!");
            location.reload();
        } else {
            alert("Failed to add patent: " + data);
        }
    })
    .catch(error => {
        alert("An error occurred. Please try again.");
        console.error("Error adding patent:", error);
    });
}
// remove patent section
function removePatent(patId) {
    if (!confirm("Are you sure you want to delete this patent?")) {
        return;
    }

    var formData = new URLSearchParams();
    formData.append("action", "removePatent");
    formData.append("patent_id", patId);

    fetch("EditPatentServlet", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: formData
    })
    .then(response => response.text())
    .then(data => {
        console.log("Response:", data);
        if (data.trim().startsWith("Success")) {
            alert("Patent deleted successfully!");
            location.reload();
        } else {
            alert("Failed to delete patent: " + data);
        }
    })
    .catch(error => {
        console.error("Error deleting patent:", error);
        alert("An error occurred. Please try again.");
    });
}
document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll(".fa-trash-alt").forEach(button => {
        button.addEventListener("click", function () {
            var patentId = this.getAttribute("data-patent-id");
            if (patentId) {
                removePatent(patentId);
            } else {
                console.error("Patent ID not found for deletion.");
            }
        });
    });
});


</script>

    <footer>
        <h3 class="contact">Get in touch</h3>
        <h4>Department of Computer Science<br>Banasthali Vidyapith<br>Jaipur, Rajasthan</h4>
        <h5 class="fill-white">Copyright &copy;2025 Gyananshu: The Research Nexus</h5>
    </footer>
</body>
</html>




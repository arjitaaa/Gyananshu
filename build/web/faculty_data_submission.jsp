<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Data Submission</title>
    <style>
        
        * {
    font-family: "Arial", sans-serif;
    box-sizing: border-box;
}

body {
    margin: 0;
    padding: 20px;
    background-color: #f4f6f9;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: flex-start;
    min-height: 100vh;
}

h2 {
    text-align: center;
    font-size: 2.2em;
    color: #2c3e50;
    font-weight: bold;
    margin-bottom: 20px;
}

.container {
    background: #ffffff;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0px 6px 15px rgba(0, 0, 0, 0.15);
    width: 100%;
    max-width: 900px; /* Increased width */
    border: 1px solid #d1d1d1;
    text-align: center;
}

fieldset {
    margin-bottom: 25px;
    border: 1px solid #bdc3c7;
    padding: 25px;
    border-radius: 8px;
    background: #f8f9fa;
    text-align: left;
}

legend {
    font-weight: bold;
    font-size: 1.3em;
    color: #34495e;
    padding: 0 12px;
}

label {
    display: block;
    margin-top: 12px;
    font-weight: 600;
    color: #2c3e50;
}

input, select {
    margin-top: 6px;
    margin-bottom: 16px;
    padding: 14px;
    width: 90%; /* Increased field width */
    border: 1px solid #bdc3c7;
    border-radius: 6px;
    font-size: 1.05em;
    background: #ffffff;
    transition: border 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
}

input:focus, select:focus {
    border-color: #007bff;
    outline: none;
    box-shadow: 0px 0px 8px rgba(0, 123, 255, 0.4);
}

.dynamic-section {
    margin-bottom: 18px;
    border-top: 1px dashed #bdc3c7;
    padding-top: 12px;
}

.add-remove-btn {
    display: inline-block;
    margin-top: 12px;
    background-color: #007bff;
    color: white;
    border: none;
    padding: 10px 16px;
    cursor: pointer;
    border-radius: 6px;
    font-size: 1em;
    transition: background 0.3s ease-in-out;
}

.remove-btn {
    background-color: #dc3545;
}

.add-remove-btn:hover {
    background-color: #0056b3;
}

.remove-btn:hover {
    background-color: #c82333;
}

.submit-btn {
    display: block;
    width: 90%;
    padding: 14px;
    background: #28a745;
    color: #fff;
    border: none;
    border-radius: 8px;
    font-size: 1.2em;
    font-weight: bold;
    cursor: pointer;
    transition: background 0.3s ease-in-out;
    margin-top: 25px;
}

.submit-btn:hover {
    background: #218838;
}
    </style>
</head>
<body>
    <h1>Faculty Data Submission</h1>
    <form action="<%= request.getContextPath() %>/StoreFacultyServlet" method="POST" enctype="multipart/form-data">
        <fieldset>
            <legend>Faculty Details</legend>
            <label for="f_name">Name:<span style="color: red;">*</span></label>
            <input type="text" id="f_name" name="f_name" value="<%= request.getAttribute("f_name") != null ? request.getAttribute("f_name") : "" %>" required>

            <label for="f_email">Email:<span style="color: red;">*</span></label>
            <input type="email" id="f_email" name="f_email" value="<%= request.getAttribute("f_email") != null ? request.getAttribute("f_email") : "" %>" required>

            <label for="f_phone">Phone:<span style="color: red;">*</span></label>
            <input type="text" id="f_phone" name="f_phone" value="<%= request.getAttribute("f_phone") != null ? request.getAttribute("f_phone") : "" %>" required pattern="\d{10}" title="Phone number must be exactly 10 digits.">

            <label for="f_desg">Designation:<span style="color: red;">*</span></label>
            <input type="text" id="f_desg" name="f_desg" value="<%= request.getAttribute("f_desg") != null ? request.getAttribute("f_desg") : "" %>" required>

            <label for="f_qualif">Qualification:<span style="color: red;">*</span></label>
            <input type="text" id="f_qualif" name="f_qualif" value="<%= request.getAttribute("f_qualif") != null ? request.getAttribute("f_qualif") : "" %>" required>

            <label for="f_exp">Experience (Years):<span style="color: red;">*</span></label>
            <input type="text" id="f_exp" name="f_exp" value="<%= request.getAttribute("f_experience") != null ? request.getAttribute("f_experience") : "" %>" required>

            <label for="f_expertise">Expertise:<span style="color: red;">*</span></label>
            <input type="text" id="f_expertise" name="f_expertise" value="<%= request.getAttribute("f_expertise") != null ? request.getAttribute("f_expertise") : "" %>" required>

            <label for="f_photo">Photo:</label>
            <input type="file" id="f_photo" name="f_photo" accept="image/*">
        </fieldset>

        <fieldset id="publication-section">
    <legend>Publication Details</legend>
    <div class="dynamic-section">
        <label for="pub_type">Work Type: <span style="color: red;">*</span></label>
        <select name="pub_type[]" required>
            <option value="" disabled selected>Type</option>
            <option value="Article">Article</option>
            <option value="Book">Book</option>
            <option value="Book Chapter">Book Chapter</option>
            <option value="Conference Paper">Conference Paper</option>
            <option value="Conference Proceedings">Conference Proceedings</option>
            <option value="Other">Other</option>
        </select>

        <label for="pub_title">Title/Chapter: <span style="color: red;">*</span></label>
        <input type="text" name="pub_title[]" placeholder="Title of the Publication" required>

        <label for="journal_book">Journal/Book Title: <span style="color: red;">*</span></label>
        <input type="text" name="journal_book[]" placeholder="Enter Journal/Book Title" required>

        <label for="pub_date">Date: <span style="color: red;">*</span></label>
        <input type="date" name="pub_date[]" required>

        <label for="authors">Author(s): <span style="color: red;">*</span></label>
        <input type="text" name="authors[]" placeholder="Enter Author" required>
        
        <label for="pub_category">Category: <span style="color: red;">*</span></label>
                <select name="pub_category[]">
                    <option value="International">International</option>
                    <option value="National">National</option>
                </select>

        <label for="pub_link">URL:</label>
        <input type="url" name="pub_link[]" placeholder="Enter URL">
        

        <label for="doi">DOI:</label>
        <input type="text" name="doi[]" placeholder="Enter DOI">

        <label for="volume">Volume:</label>
        <input type="text" name="volume[]" placeholder="Enter Volume">

        <label for="page_no">Page No.:</label>
        <input type="text" name="page_no[]" placeholder="Enter Page No.">

        <label for="editor">Editor:</label>
        <input type="text" name="editor[]" placeholder="Enter Editor Name">

        <label for="publisher">Publisher:</label>
        <input type="text" name="publisher[]" placeholder="Enter Publisher Name">

        <button type="button" class="add-remove-btn remove-btn" onclick="removeSection(this)">-</button>
    </div>
    <button type="button" class="add-remove-btn" onclick="addPublicationSection()">+</button>
</fieldset>

            
        <fieldset id="cwf-section">
    <legend>Conference/Workshop/FDP Details</legend>
    <div class="dynamic-section">
        <label for="cwf_name">Name: <span style="color: red;">*</span></label>
        <input type="text" name="cwf_name[]" placeholder="Enter Name" required>

        <label for="cwf_type">Type: <span style="color: red;">*</span></label>
        <select name="cwf_type[]" onchange="toggleCwfScope(this)" required>
            <option value="" disabled selected>Select Type</option>
            <option value="Conference">Conference</option>
            <option value="Workshop">Workshop</option>
            <option value="FDP">FDP</option>
        </select>

        <label for="cwf_scope">Scope: <span style="color: red;">*</span></label>
        <select name="cwf_scope[]" required>
            <option value="" disabled selected>Select Scope</option>
            <option value="National">National</option>
            <option value="International">International</option>
        </select>

        <label for="cwf_sdate">Start Date: <span style="color: red;">*</span></label>
        <input type="date" name="cwf_sdate[]" required>

        <label for="cwf_edate">End Date: <span style="color: red;">*</span></label>
        <input type="date" name="cwf_edate[]" required>

        <label for="certificate">Certificate:</label>
        <input type="file" name="certificate[]" accept=".pdf,.docx,.jpg,.png,.jpeg">

        <label for="venue">Venue:</label>
        <input type="text" name="venue[]" placeholder="Enter Venue">

        <button type="button" class="add-remove-btn remove-btn" onclick="removeSection(this)">-</button>
    </div>
    <button type="button" class="add-remove-btn" onclick="addCWFSection()">+</button>
</fieldset>
            
            
    <fieldset id="patent-section">
    <legend>Patent Details</legend>
    <div class="dynamic-section">
        <label for="patent_title">Title of the Patent: <span style="color: red;">*</span></label>
        <input type="text" name="patent_title[]" placeholder="Title of the Patent" required>

        <label for="inventors">Inventor(s): <span style="color: red;">*</span></label>
        <input type="text" name="inventors[]" placeholder="Patent Creator(s)" required>
        
        <label for="applicant_name">Applicant Name:</label>
        <input type="text" name="applicant_name[]" placeholder="Person Name / Organisation Name">
        
        <label for="application_number">Application Number: <span style="color: red;">*</span></label>
        <input type="text" name="application_number[]" placeholder="Application Number" required>
        
        <label for="patent_number">Patent Number:</label>
        <input type="text" name="patent_number[]" placeholder="Patent Number">
        
        <label for="filing_country">Filing Country:</label>
        <select name="filing_country[]">
            <option value="" disabled selected>Select Country</option>
            <option value="India">India</option>
            <option value="USA">USA</option>
            <option value="UK">UK</option>
            <option value="Germany">Germany</option>
            <option value="China">China</option>
            <option value="Japan">Japan</option>
            <option value="Other">Other</option>
        </select>
        
        <label for="subject_category">Subject Category:</label>
        <select name="subject_category[]">
            <option value="" disabled selected>Select Category</option>
            <option value="Computer Science & Information Technology">Computer Science & Information Technology</option>
            <option value="Electronics & Communication">Electronics & Communication</option>
            <option value="Mechanical & Automotive Engineering">Mechanical & Automotive Engineering</option>
            <option value="Chemical & Material Sciences">Chemical & Material Sciences</option>
            <option value="Civil & Structural Engineering">Civil & Structural Engineering</option>
            <option value="Other">Other</option>
        </select>
        
        <label for="filing_date">Filing Date: <span style="color: red;">*</span></label>
        <input type="date" name="filing_date[]" required>
        
        <label for="publication_date">Publication Date:</label>
        <input type="date" name="publication_date[]">
        
        <label for="status">Status: <span style="color: red;">*</span></label>
        <select name="status[]" required>
            <option value="" disabled selected>Select Status</option>
            <option value="Filed">Filed</option>
            <option value="Published">Published</option>
            <option value="Granted">Granted</option>
        </select>
        
        <button type="button" class="add-remove-btn remove-btn" onclick="removeSection(this)">-</button>
    </div>
    <button type="button" class="add-remove-btn" onclick="addPatentSection()">+</button>
</fieldset>
            
            



        <button type="submit">Submit</button>
    </form>

    <script>
        function addPublicationSection() {
        const publicationSection = document.getElementById('publication-section');
        const newSection = document.createElement('div');
        newSection.classList.add('dynamic-section');
        newSection.innerHTML = `
            <label for="pub_type">Work Type: <span style="color: red;">*</span></label>
            <select name="pub_type[]" required>
                <option value="" disabled selected>Type</option>
                <option value="Article">Article</option>
                <option value="Book">Book</option>
                <option value="Book Chapter">Book Chapter</option>
                <option value="Conference Paper">Conference Paper</option>
                <option value="Conference Proceedings">Conference Proceedings</option>
                <option value="Other">Other</option>
            </select>

            <label for="pub_title">Title/Chapter: <span style="color: red;">*</span></label>
            <input type="text" name="pub_title[]" placeholder="Title of the Publication" required>

            <label for="journal_book">Journal/Book Title: <span style="color: red;">*</span></label>
            <input type="text" name="journal_book[]" placeholder="Enter Journal/Book Title" required>

            <label for="pub_date">Date: <span style="color: red;">*</span></label>
            <input type="date" name="pub_date[]" required>

            <label for="authors">Author: <span style="color: red;">*</span></label>
            <input type="text" name="authors[]" placeholder="Enter Author" required>
        
            <label for="pub_category">Category: <span style="color: red;">*</span></label>
                <select name="pub_category[]">
                    <option value="International">International</option>
                    <option value="National">National</option>
                </select>

            <label for="pub_link">URL:</label>
            <input type="url" name="pub_link[]" placeholder="Enter URL">

            <label for="doi">DOI:</label>
            <input type="text" name="doi[]" placeholder="Enter DOI">

            <label for="volume">Volume:</label>
            <input type="text" name="volume[]" placeholder="Enter Volume">

            <label for="page_no">Page No.:</label>
            <input type="text" name="page_no[]" placeholder="Enter Page No.">

            <label for="editor">Editor:</label>
            <input type="text" name="editor[]" placeholder="Enter Editor Name">

            <label for="publisher">Publisher:</label>
            <input type="text" name="publisher[]" placeholder="Enter Publisher Name">

            <button type="button" class="add-remove-btn remove-btn" onclick="removeSection(this)">-</button>
        `;
        publicationSection.appendChild(newSection);
    }
        function addCWFSection() {
        const cwfSection = document.getElementById('cwf-section');
        const newSection = document.createElement('div');
        newSection.classList.add('dynamic-section');
        newSection.innerHTML = `
            <label for="cwf_name">Name: <span style="color: red;">*</span></label>
            <input type="text" name="cwf_name[]" placeholder="Enter Name" required>

            <label for="cwf_type">Type: <span style="color: red;">*</span></label>
            <select name="cwf_type[]" onchange="toggleCwfScope(this)" required>
                <option value="" disabled selected>Select Type</option>
                <option value="Conference">Conference</option>
                <option value="Workshop">Workshop</option>
                <option value="FDP">FDP</option>
            </select>

            <label for="cwf_scope">Scope: <span style="color: red;">*</span></label>
            <select name="cwf_scope[]" required>
                <option value="" disabled selected>Select Scope</option>
                <option value="National">National</option>
                <option value="International">International</option>
            </select>

            <label for="cwf_sdate">Start Date: <span style="color: red;">*</span></label>
            <input type="date" name="cwf_sdate[]" required>

            <label for="cwf_edate">End Date: <span style="color: red;">*</span></label>
            <input type="date" name="cwf_edate[]" required>

            <label for="certificate">Certificate:</label>
            <input type="file" name="certificate[]" accept=".pdf,.docx,.jpg,.png,.jpeg">

            <label for="venue">Venue:</label>
            <input type="text" name="venue[]" placeholder="Enter Venue">

            <button type="button" class="add-remove-btn remove-btn" onclick="removeSection(this)">-</button>
        `;
        cwfSection.appendChild(newSection);
    }
    
    function addPatentSection() {
    const patentSection = document.getElementById('patent-section');
    const newSection = document.createElement('div');
    newSection.classList.add('dynamic-section');
    newSection.innerHTML = `
        <label for="patent_title">Title of the Patent: <span style="color: red;">*</span></label>
        <input type="text" name="patent_title[]" placeholder="Title of the Patent" required>
        
        <label for="inventors">Inventor(s): <span style="color: red;">*</span></label>
        <input type="text" name="inventors[]" placeholder="Patent Creator(s)" required>
        
        <label for="applicant_name">Applicant Name:</label>
        <input type="text" name="applicant_name[]" placeholder="Person Name / Organisation Name">
        
        <label for="application_number">Application Number: <span style="color: red;">*</span></label>
        <input type="text" name="application_number[]" placeholder="Application Number" required>
        
        <label for="patent_number">Patent Number:</label>
        <input type="text" name="patent_number[]" placeholder="Patent Number">
        
        <label for="filing_country">Filing Country:</label>
        <select name="filing_country[]">
            <option value="" disabled selected>Select Country</option>
            <option value="India">India</option>
            <option value="USA">USA</option>
            <option value="UK">UK</option>
            <option value="Germany">Germany</option>
            <option value="China">China</option>
            <option value="Japan">Japan</option>
            <option value="Other">Other</option>
        </select>
        
        <label for="subject_category">Subject Category:</label>
        <select name="subject_category[]">
            <option value="" disabled selected>Select Category</option>
            <option value="Computer Science & Information Technology">Computer Science & Information Technology</option>
            <option value="Electronics & Communication">Electronics & Communication</option>
            <option value="Mechanical & Automotive Engineering">Mechanical & Automotive Engineering</option>
            <option value="Chemical & Material Sciences">Chemical & Material Sciences</option>
            <option value="Civil & Structural Engineering">Civil & Structural Engineering</option>
            <option value="Other">Other</option>
        </select>
        
        <label for="filing_date">Filing Date: <span style="color: red;">*</span></label>
        <input type="date" name="filing_date[]" required>
        
        <label for="publication_date">Publication Date:</label>
        <input type="date" name="publication_date[]">
        
        <label for="status">Status: <span style="color: red;">*</span></label>
        <select name="status[]" required>
            <option value="" disabled selected>Select Status</option>
            <option value="Filed">Filed</option>
            <option value="Published">Published</option>
            <option value="Granted">Granted</option>
        </select>
        
        <button type="button" class="add-remove-btn remove-btn" onclick="removeSection(this)">-</button>
    `;
    patentSection.appendChild(newSection);
}
        function removeSection(button) {
            button.parentElement.remove();
        }
        
        


document.addEventListener("DOMContentLoaded", function () {
    document.querySelector("form").addEventListener("submit", function (event) {
        let isValid = true;
        const today = new Date().toISOString().split("T")[0];
        const minDate = "1990-01-01";

        // Map field names to user-friendly labels
        const fieldNames = {
            "pub_date[]": "Publication Date",
            "cwf_sdate[]": "Conference/Workshop Start Date",
            "cwf_edate[]": "Conference/Workshop End Date",
            "start_date[]": "Research Project Start Date",
            "end_date[]": "Research Project End Date",
            "filing_date[]": "Patent Filing Date",
            "publication_date[]": "Patent Publication Date"
        };

        document.querySelectorAll("input[type='date']").forEach(function (input) {
            if (input.value) {
                const fieldName = input.name;
                const label = fieldNames[fieldName] || "Invalid Date Field";

                // Check if the date is in the future
                if (input.value > today) {
                    if (fieldName === "cwf_edate[]" || fieldName === "end_date[]") {
                        alert(label + " cannot be in the future.");
                    } else {
                        alert(label + " cannot exceed the current date.");
                    }
                    isValid = false;
                }

                // Check if the date is before 1990
                if (input.value < minDate) {
                    alert(label + " cannot be before January 1, 1990.");
                    isValid = false;
                }
            }
        });

        if (!isValid) {
            event.preventDefault(); // Prevent form submission
        }
    });
});





    </script>
</body>
</html>




<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reset Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 100%;
            max-width: 400px;
            margin: 50px auto;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h1 {
            text-align: center;
            color: #333;
        }
        label {
            font-weight: bold;
            margin-bottom: 8px;
            display: block;
        }
        input {
            width: 100%;
            padding: 10px;
            margin: 10px 0 20px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }
        button {
            width: 100%;
            padding: 10px;
            background-color: #007BFF;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
        .error-message {
            color: red;
            font-size: 14px;
            text-align: center;
        }
        .success-message {
            color: green;
            font-size: 14px;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Reset Password</h1>
        <form action="resetpassword" method="post" id="resetPasswordForm">
            <div id="currentPasswordSection">
                <label for="currentPassword">Current Password:</label>
                <input type="password" id="currentPassword" name="currentPassword" required>
                <button type="button" onclick="verifyCurrentPassword()">Verify Current Password</button>
            </div>

            <div id="newPasswordSection" style="display: none;">
                <label for="newPassword">New Password:</label>
                <input type="password" id="newPassword" name="newPassword" required>

                <label for="confirmPassword">Confirm Password:</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required>

                <button type="submit">Reset Password</button>
            </div>
        </form>

        <div id="messageContainer"></div>
    </div>

    <script>
        function verifyCurrentPassword() {
            const currentPassword = document.getElementById('currentPassword').value;
            const messageContainer = document.getElementById('messageContainer');

            if (!currentPassword) {
                messageContainer.innerHTML = '<p class="error-message">Please enter your current password.</p>';
                return;
            }

            fetch('resetpassword', {
                method: 'POST',
                body: new URLSearchParams({
                    'action': 'verify',
                    'currentPassword': currentPassword
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                }
            })
            .then(response => response.json())
            .then(data => {
                if (data.status === "error") {
                    messageContainer.innerHTML = `<p class="error-message">Invalid password</p>`;
                } else {
                    messageContainer.innerHTML = '';
                    document.getElementById('currentPasswordSection').style.display = 'none';
                    document.getElementById('newPasswordSection').style.display = 'block';
                }
            });
        }

        document.getElementById('resetPasswordForm').addEventListener('submit', function(event) {
            event.preventDefault();

            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            if (newPassword !== confirmPassword) {
                document.getElementById('messageContainer').innerHTML = '<p class="error-message">New password and confirm password do not match.</p>';
                return;
            }

            fetch('resetpassword', {
                method: 'POST',
                body: new URLSearchParams({
                    'action': 'reset',
                    'newPassword': newPassword,
                    'confirmPassword': confirmPassword
                }),
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                }
            })
            .then(response => response.json())
            .then(data => {
                if (data.status === "success") {
                    document.getElementById('messageContainer').innerHTML = '<p class="success-message">Password reset successful.</p>';
                    setTimeout(function() {
                window.location.href = 'login.html'; // Redirect to the login page
            }, 2000);
                } else {
                    document.getElementById('messageContainer').innerHTML = `<p class="error-message">${data.message}</p>`;
                }
            });
        });
    </script>
</body>
</html>

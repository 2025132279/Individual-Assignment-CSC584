<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    
    <title>${sessionScope.name}'s Beautiful Profile</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@100..900&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    
    <style>
        
        body { 
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #F8BBD0, #f8d0e3);
            padding: 30px; 
            line-height: 1.6;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            position: relative;
            overflow: auto;
        }
        
        .floating-icon {
            position: fixed;
            font-size: 40px;
            color: rgba(233, 30, 99, 0.5);
            z-index: 0;
            animation: float 15s infinite linear;
        }
        
        .floating-icon:nth-child(1) { top: 10%; left: 5%; animation-duration: 20s; }
        .floating-icon:nth-child(2) { top: 20%; right: 10%; animation-duration: 25s; }
        .floating-icon:nth-child(3) { bottom: 15%; left: 15%; animation-duration: 18s; }
        .floating-icon:nth-child(4) { bottom: 25%; right: 5%; animation-duration: 22s; }
        
        @keyframes float {
            0% { transform: translate(0, 0) rotate(0deg); }
            25% { transform: translate(50px, 40px) rotate(90deg); }
            50% { transform: translate(80px, 20px) rotate(180deg); }
            75% { transform: translate(40px, -30px) rotate(270deg); }
            100% { transform: translate(0, 0) rotate(360deg); }
        }
        
        .profile-card { 
            width: 90%; 
            max-width: 600px; 
            margin: 40px auto; 
            background: rgba(255, 255, 255, 0.95); 
            padding: 45px; 
            border-radius: 20px; 
            box-shadow: 0 15px 35px rgba(233, 30, 99, 0.3); 
            border: 2px solid #F8BBD0;
            position: relative;
            z-index: 1;
        }
        
        
        h1 { 
            color: #E91E63; 
            font-size: 2.2em;
            margin-bottom: 5px; 
            text-shadow: 1px 1px 2px #fbc0c0;
            text-align: center;
            font-weight: 800;
        }
        
        
        h2 { 
            color: #E91E63; 
            margin-top: 35px; 
            padding-bottom: 5px;
            border-bottom: 2px solid #F8BBD0; 
            font-size: 1.5em;
            font-weight: 700;
        }
        
        
        .detail-row { 
            display: flex; 
            margin-bottom: 15px; 
            border-bottom: 1px dashed #F8BBD0; 
            padding-bottom: 5px;
        }
        
        .label { 
            font-weight: bold; 
            width: 160px; 
            color: #555; 
            display: flex;
            align-items: center;
            font-weight: 600;
        }
        
        .icon {
            margin-right: 8px; 
            color: #E91E63; 
            font-size: 1.1em;
        }
        
        .value { 
            flex-grow: 1; 
            color: #333;
            display: flex;
            align-items: center;
        }
        
        
        .intro-box { 
            background-color: #FFF0F5; 
            border-left: 6px solid #E91E63; 
            padding: 20px; 
            border-radius: 8px; 
            margin-top: 15px;
            border: 1px solid #F8BBD0;
        }
        
        .footer {
            margin-top: 30px; 
            text-align: right; 
            color: #aaa; 
            font-size: 0.8em;
        }
        
        .name-display {
            color: #333333; 
            font-size: 1.5em; 
            font-weight: bold; 
            margin-bottom: 30px;
            text-align: center;
            padding: 10px;
            background: linear-gradient(135deg, #f8d0e3, #F8BBD0);
            border-radius: 10px;
            border: 1px solid #F8BBD0;
        }
        
        
        @media (max-width: 640px) {
            body { 
                padding: 15px; 
            }
            .profile-card { 
                padding: 30px 20px; 
                border-radius: 15px; 
            }
            h1 { 
                font-size: 1.8em; 
            }
            .name-display {
                font-size: 1.3em;
            }
            .detail-row {
                flex-direction: column;
            }
            .label {
                width: 100%;
                margin-bottom: 5px;
            }
            .floating-icon { 
                font-size: 30px; 
            }
        }
    </style>
</head>
<body>


<div class="floating-icon"><i class="fas fa-heart"></i></div>
<div class="floating-icon"><i class="fas fa-star"></i></div>
<div class="floating-icon"><i class="fas fa-bowling-ball"></i></div>
<div class="floating-icon"><i class="fas fa-gem"></i></div>

<div class="profile-card">
    
    <h1>Personal Profile</h1>
    
    <div class="name-display">${sessionScope.name}</div>
    
    <h2>Personal Details</h2>
    
    <div class="detail-row">
        <span class="label"><span class="icon"><i class="fas fa-id-card"></i></span> Student ID:</span>
        <span class="value">${sessionScope.id}</span>
    </div>
    
    <div class="detail-row">
        <span class="label"><span class="icon"><i class="fas fa-graduation-cap"></i></span> Program:</span>
        <span class="value">${sessionScope.program}</span>
    </div>
    
    <div class="detail-row">
        <span class="label"><span class="icon"><i class="fas fa-envelope"></i></span> Email:</span>
        <span class="value">${sessionScope.email}</span>
    </div>
    
    <div class="detail-row">
        <span class="label"><span class="icon"><i class="fas fa-gamepad"></i></span> Hobbies:</span>
        <span class="value">${sessionScope.hobbies}</span>
    </div>

    <h2>About Me</h2>
    <div class="intro-box">
        <p>${sessionScope.intro}</p>
    </div>
    
</div>

<% 
    session.removeAttribute("name");
    session.removeAttribute("id");
    session.removeAttribute("program");
    session.removeAttribute("email");
    session.removeAttribute("hobbies");
    session.removeAttribute("intro");
%>

</body>
</html>
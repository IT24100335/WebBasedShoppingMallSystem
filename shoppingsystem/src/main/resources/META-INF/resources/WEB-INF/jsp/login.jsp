<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @keyframes gradient {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        .animated-gradient {
            background: linear-gradient(-45deg, #667eea, #764ba2, #f093fb, #4facfe);
            background-size: 400% 400%;
            animation: gradient 15s ease infinite;
        }
        .glass-morphism {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        .input-focus:focus {
            transform: translateY(-2px);
            transition: all 0.3s ease;
        }
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }
        .float-animation {
            animation: float 6s ease-in-out infinite;
        }
        @keyframes shimmer {
            0% { background-position: -200% center; }
            100% { background-position: 200% center; }
        }
        .shimmer {
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.4), transparent);
            background-size: 200% 100%;
            animation: shimmer 3s infinite;
        }
        @keyframes pulse-glow {
            0%, 100% { box-shadow: 0 0 20px rgba(102, 126, 234, 0.4); }
            50% { box-shadow: 0 0 40px rgba(102, 126, 234, 0.8); }
        }
        .pulse-glow {
            animation: pulse-glow 2s ease-in-out infinite;
        }
    </style>
</head>
<body class="flex items-center justify-center h-screen overflow-hidden relative">

<!-- Background Image with Overlay -->
<div class="absolute inset-0 z-0">
    <img src="https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=1920&q=80"
         alt="Shopping Mall Background"
         class="w-full h-full object-cover" />
    <div class="absolute inset-0 bg-black/60"></div>
</div>

<!-- Animated gradient overlay -->
<div class="absolute inset-0 z-0 animated-gradient opacity-40"></div>

<!-- Decorative floating elements -->
<div class="absolute top-20 left-10 w-72 h-72 bg-purple-300 rounded-full mix-blend-multiply filter blur-xl opacity-70 float-animation"></div>
<div class="absolute top-40 right-10 w-72 h-72 bg-yellow-300 rounded-full mix-blend-multiply filter blur-xl opacity-70 float-animation" style="animation-delay: 2s;"></div>
<div class="absolute bottom-20 left-1/2 w-72 h-72 bg-pink-300 rounded-full mix-blend-multiply filter blur-xl opacity-70 float-animation" style="animation-delay: 4s;"></div>

<div class="glass-morphism p-8 rounded-3xl shadow-2xl w-full max-w-md relative z-10 transform hover:scale-[1.02] transition-transform duration-300 border-2 border-white/30 mx-4">
    <!-- Logo/Icon -->
    <div class="flex justify-center mb-5">
        <div class="relative">
            <div class="absolute inset-0 bg-gradient-to-br from-purple-600 to-blue-500 rounded-2xl blur-lg opacity-60 pulse-glow"></div>
            <div class="relative w-16 h-16 bg-gradient-to-br from-purple-600 via-purple-500 to-blue-500 rounded-2xl flex items-center justify-center shadow-2xl transform rotate-3 hover:rotate-6 transition-all duration-500 hover:scale-110">
                <svg class="w-10 h-10 text-white drop-shadow-lg" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"></path>
                </svg>
            </div>
        </div>
    </div>

    <h1 class="text-3xl font-extrabold mb-2 text-center bg-gradient-to-r from-purple-600 via-purple-500 to-blue-500 bg-clip-text text-transparent drop-shadow-sm">Welcome Back</h1>
    <p class="text-gray-700 text-center mb-6 font-medium text-sm">Sign in to continue your journey</p>

    <div id="message" class="mb-4 text-center text-sm rounded-xl p-3 transition-all duration-300"></div>

    <form id="loginForm" class="space-y-5">
        <div class="relative group">
            <label for="username" class="block mb-2 font-bold text-gray-700 text-sm tracking-wide">Email Address</label>
            <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none z-10">
                    <svg class="w-5 h-5 text-purple-500 group-hover:text-purple-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 12a4 4 0 10-8 0 4 4 0 008 0zm0 0v1.5a2.5 2.5 0 005 0V12a9 9 0 10-9 9m4.5-1.206a8.959 8.959 0 01-4.5 1.207"></path>
                    </svg>
                </div>
                <input type="email" id="username" required
                       class="input-focus w-full pl-12 pr-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:ring-4 focus:ring-purple-200 focus:border-purple-500 transition-all duration-300 bg-gradient-to-br from-gray-50 to-white hover:border-purple-300 font-medium shadow-sm text-sm"
                       placeholder="you@example.com" />
            </div>
        </div>

        <div class="relative group">
            <label for="password" class="block mb-2 font-bold text-gray-700 text-sm tracking-wide">Password</label>
            <div class="relative">
                <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none z-10">
                    <svg class="w-5 h-5 text-purple-500 group-hover:text-purple-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"></path>
                    </svg>
                </div>
                <input type="password" id="password" required
                       class="input-focus w-full pl-12 pr-4 py-3 border-2 border-gray-200 rounded-xl focus:outline-none focus:ring-4 focus:ring-purple-200 focus:border-purple-500 transition-all duration-300 bg-gradient-to-br from-gray-50 to-white hover:border-purple-300 font-medium shadow-sm text-sm"
                       placeholder="••••••••" />
            </div>
        </div>

        <button type="submit" class="relative w-full bg-gradient-to-r from-purple-600 to-blue-500 text-white py-3.5 rounded-xl hover:from-purple-700 hover:to-blue-600 transition-all duration-300 font-bold text-base shadow-2xl hover:shadow-purple-500/50 transform hover:-translate-y-0.5 active:scale-[0.98] overflow-hidden group">
            <span class="relative z-10">Sign In</span>
            <div class="absolute inset-0 shimmer"></div>
            <div class="absolute inset-0 bg-gradient-to-r from-blue-600 to-purple-600 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
        </button>
    </form>

    <div class="mt-5 text-center">
        <p class="text-gray-700 font-medium text-sm">
            Don't have an account?
            <a href="/register" class="text-transparent bg-clip-text bg-gradient-to-r from-purple-600 to-blue-500 hover:from-purple-700 hover:to-blue-600 font-bold transition-all duration-300 hover:underline ml-1">Create Account</a>
        </p>
    </div>

    <!-- Divider with social login hint -->
    <div class="mt-6 flex items-center">
        <div class="flex-1 border-t-2 border-gray-300"></div>
        <span class="px-4 text-xs text-gray-600 font-bold tracking-wider bg-gradient-to-r from-purple-600 to-blue-500 bg-clip-text text-transparent">SECURE LOGIN</span>
        <div class="flex-1 border-t-2 border-gray-300"></div>
    </div>

    <!-- Security badges -->
    <div class="mt-5 flex justify-center items-center gap-3">
        <div class="flex items-center gap-2 bg-purple-50 px-3 py-1.5 rounded-full border border-purple-200">
            <svg class="w-3.5 h-3.5 text-purple-600" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M5 9V7a5 5 0 0110 0v2a2 2 0 012 2v5a2 2 0 01-2 2H5a2 2 0 01-2-2v-5a2 2 0 012-2zm8-2v2H7V7a3 3 0 016 0z" clip-rule="evenodd"></path>
            </svg>
            <span class="text-xs font-bold text-purple-700">256-bit SSL</span>
        </div>
        <div class="flex items-center gap-2 bg-blue-50 px-3 py-1.5 rounded-full border border-blue-200">
            <svg class="w-3.5 h-3.5 text-blue-600" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M2.166 4.999A11.954 11.954 0 0010 1.944 11.954 11.954 0 0017.834 5c.11.65.166 1.32.166 2.001 0 5.225-3.34 9.67-8 11.317C5.34 16.67 2 12.225 2 7c0-.682.057-1.35.166-2.001zm11.541 3.708a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"></path>
            </svg>
            <span class="text-xs font-bold text-blue-700">Protected</span>
        </div>
    </div>
</div>

<script>
    const loginForm = document.getElementById('loginForm');
    const messageDiv = document.getElementById('message');

    loginForm.addEventListener('submit', async (e) => {
        e.preventDefault();

        // Clear previous message
        messageDiv.textContent = '';
        messageDiv.className = 'mb-4 text-center text-sm rounded-xl p-3 transition-all duration-300';

        const payload = {
            email: document.getElementById('username').value,
            password: document.getElementById('password').value
        };

        try {
            const response = await fetch('/api/auth/login', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(payload)
            });

            const data = await response.json();

            if (response.ok) {
                messageDiv.textContent = "Login successful! Redirecting...";
                messageDiv.classList.add('text-green-500', 'bg-green-50', 'border', 'border-green-200');

                // Redirect based on role
                if (data.role && data.role.toLowerCase() === 'admin') {
                    setTimeout(() => window.location.href = '/admin/dashboard', 1000);
                } else {
                    setTimeout(() => window.location.href = '/home', 1000);
                }
            } else {
                messageDiv.textContent = data.error || "Login failed!";
                messageDiv.classList.add('text-red-500', 'bg-red-50', 'border', 'border-red-200');
            }
        } catch (err) {
            console.error(err);
            messageDiv.textContent = "Something went wrong!";
            messageDiv.classList.add('text-red-500', 'bg-red-50', 'border', 'border-red-200');
        }
    });
</script>

</body>
</html>
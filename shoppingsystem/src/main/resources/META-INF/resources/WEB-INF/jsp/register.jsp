<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Register</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-br from-green-50 via-emerald-50 to-teal-50 flex items-center justify-center min-h-screen py-8 relative overflow-hidden">
    <!-- Background Image with Overlay -->
    <div class="absolute inset-0 z-0">
        <img src="https://images.unsplash.com/photo-1519567241046-7f570eee3ce6?w=1920&q=80"
             alt="Background"
             class="w-full h-full object-cover" />
        <div class="absolute inset-0 bg-black/60"></div>
    </div>

    <!-- Animated Background Elements -->
    <div class="absolute inset-0 z-0 overflow-hidden">
        <div class="absolute top-20 left-20 w-72 h-72 bg-green-400 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob"></div>
        <div class="absolute top-40 right-20 w-72 h-72 bg-teal-400 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob animation-delay-2000"></div>
        <div class="absolute bottom-20 left-40 w-72 h-72 bg-emerald-400 rounded-full mix-blend-multiply filter blur-xl opacity-20 animate-blob animation-delay-4000"></div>
    </div>

    <style>
        @keyframes blob {
            0%, 100% { transform: translate(0, 0) scale(1); }
            33% { transform: translate(30px, -50px) scale(1.1); }
            66% { transform: translate(-20px, 20px) scale(0.9); }
        }
        .animate-blob {
            animation: blob 7s infinite;
        }
        .animation-delay-2000 {
            animation-delay: 2s;
        }
        .animation-delay-4000 {
            animation-delay: 4s;
        }
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }
        .animate-float {
            animation: float 3s ease-in-out infinite;
        }
        @keyframes shimmer {
            0% { background-position: -1000px 0; }
            100% { background-position: 1000px 0; }
        }
        .animate-shimmer {
            animation: shimmer 3s infinite;
            background: linear-gradient(to right, transparent 0%, rgba(255,255,255,0.3) 50%, transparent 100%);
            background-size: 1000px 100%;
        }
    </style>

    <div class="relative z-10 bg-white/95 backdrop-blur-2xl p-10 rounded-3xl shadow-2xl w-full max-w-6xl border border-white/30 hover:shadow-green-500/20 transition-all duration-500">
        <div class="flex items-center gap-10">
            <!-- Left Side - Logo and Welcome Text -->
            <div class="flex-shrink-0 flex flex-col items-center justify-center w-72 px-6">
                <!-- Logo/Icon Section -->
                <div class="flex justify-center mb-6 relative">
                    <div class="absolute inset-0 bg-gradient-to-br from-green-500 to-teal-600 rounded-2xl blur-xl opacity-50 animate-pulse"></div>
                    <div class="relative w-20 h-20 bg-gradient-to-br from-green-500 via-emerald-500 to-teal-600 rounded-2xl flex items-center justify-center shadow-2xl transform hover:scale-110 hover:rotate-6 transition-all duration-500 animate-float">
                        <svg class="w-10 h-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18 9v3m0 0v3m0-3h3m-3 0h-3m-2-5a4 4 0 11-8 0 4 4 0 018 0zM3 20a6 6 0 0112 0v1H3v-1z"></path>
                        </svg>
                    </div>
                </div>

                <h1 class="text-4xl font-extrabold mb-3 text-center bg-gradient-to-r from-green-600 via-emerald-600 to-teal-600 bg-clip-text text-transparent">Create Account</h1>
                <p class="text-gray-600 text-center text-sm leading-relaxed mb-6">Join our shopping community and start your journey today</p>

                <!-- Feature Icons -->
                <div class="space-y-3 w-full">
                    <div class="flex items-center gap-3 text-xs text-gray-600 bg-green-50/50 p-3 rounded-xl border border-green-100">
                        <div class="w-8 h-8 bg-green-500 rounded-lg flex items-center justify-center flex-shrink-0">
                            <svg class="w-4 h-4 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                            </svg>
                        </div>
                        <span class="font-medium">Secure Shopping</span>
                    </div>
                    <div class="flex items-center gap-3 text-xs text-gray-600 bg-teal-50/50 p-3 rounded-xl border border-teal-100">
                        <div class="w-8 h-8 bg-teal-500 rounded-lg flex items-center justify-center flex-shrink-0">
                            <svg class="w-4 h-4 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                        </div>
                        <span class="font-medium">Fast Checkout</span>
                    </div>
                    <div class="flex items-center gap-3 text-xs text-gray-600 bg-emerald-50/50 p-3 rounded-xl border border-emerald-100">
                        <div class="w-8 h-8 bg-emerald-500 rounded-lg flex items-center justify-center flex-shrink-0">
                            <svg class="w-4 h-4 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                        </div>
                        <span class="font-medium">Exclusive Offers</span>
                    </div>
                </div>
            </div>

            <!-- Divider with Gradient -->
            <div class="h-[500px] w-px bg-gradient-to-b from-transparent via-green-400 to-transparent relative">
                <div class="absolute inset-0 bg-gradient-to-b from-transparent via-teal-400 to-transparent animate-pulse"></div>
            </div>

            <!-- Right Side - Form -->
            <div class="flex-1">
                <div id="message" class="mb-4 text-center text-sm font-medium"></div>

                <form id="registerForm">
                    <div class="grid grid-cols-2 gap-5">
                        <!-- First Name -->
                        <div class="group">
                            <label for="firstName" class="block mb-2 font-bold text-gray-700 text-xs tracking-wide uppercase">First Name</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                    <svg class="w-5 h-5 text-green-500 group-hover:text-green-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                                    </svg>
                                </div>
                                <input type="text" id="firstName" required
                                       class="w-full pl-12 pr-4 py-3.5 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-green-500 focus:ring-4 focus:ring-green-100 transition-all duration-300 bg-gradient-to-br from-gray-50 to-white hover:border-green-300 text-sm font-medium"
                                       placeholder="John"/>
                            </div>
                        </div>

                        <!-- Last Name -->
                        <div class="group">
                            <label for="lastName" class="block mb-2 font-bold text-gray-700 text-xs tracking-wide uppercase">Last Name</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                    <svg class="w-5 h-5 text-green-500 group-hover:text-green-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                                    </svg>
                                </div>
                                <input type="text" id="lastName" required
                                       class="w-full pl-12 pr-4 py-3.5 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-green-500 focus:ring-4 focus:ring-green-100 transition-all duration-300 bg-gradient-to-br from-gray-50 to-white hover:border-green-300 text-sm font-medium"
                                       placeholder="Doe"/>
                            </div>
                        </div>
                    </div>

                    <!-- Email Address -->
                    <div class="mt-5 group">
                        <label for="email" class="block mb-2 font-bold text-gray-700 text-xs tracking-wide uppercase">Email Address</label>
                        <div class="relative">
                            <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                <svg class="w-5 h-5 text-green-500 group-hover:text-green-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 12a4 4 0 10-8 0 4 4 0 008 0zm0 0v1.5a2.5 2.5 0 005 0V12a9 9 0 10-9 9m4.5-1.206a8.959 8.959 0 01-4.5 1.207"></path>
                                </svg>
                            </div>
                            <input type="email" id="email" required
                                   class="w-full pl-12 pr-4 py-3.5 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-green-500 focus:ring-4 focus:ring-green-100 transition-all duration-300 bg-gradient-to-br from-gray-50 to-white hover:border-green-300 text-sm font-medium"
                                   placeholder="you@example.com"/>
                        </div>
                    </div>

                    <!-- Register As -->
                    <div class="mt-5 group">
                        <label for="role" class="block mb-2 font-bold text-gray-700 text-xs tracking-wide uppercase">Register As</label>
                        <div class="relative">
                            <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none z-10">
                                <svg class="w-5 h-5 text-green-500 group-hover:text-green-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path>
                                </svg>
                            </div>
                           <select id="role" required
                                   class="w-full pl-12 pr-12 py-3.5 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-green-500 focus:ring-4 focus:ring-green-100 transition-all duration-300 bg-gradient-to-br from-gray-50 to-white hover:border-green-300 appearance-none cursor-pointer text-sm font-medium">
                               <option value="">Select Role</option>
                               <option value="USER">Customer</option>
                               <option value="MANAGER">Manager</option>
                               <option value="SUPERVISOR">Supervisor</option>
                               <option value="SALESMAN">Salesman</option>
                           </select>

                            <div class="absolute inset-y-0 right-0 pr-4 flex items-center pointer-events-none">
                                <svg class="w-5 h-5 text-green-500 group-hover:text-green-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
                                </svg>
                            </div>
                        </div>
                        <p class="text-xs text-gray-600 mt-2 ml-1 flex items-start">
                            <svg class="w-4 h-4 text-green-500 mr-1.5 mt-0.5 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                                <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"></path>
                            </svg>
                        </p>
                    </div>

                    <div class="grid grid-cols-2 gap-5 mt-5">
                        <!-- Password -->
                        <div class="group">
                            <label for="password" class="block mb-2 font-bold text-gray-700 text-xs tracking-wide uppercase">Password</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                    <svg class="w-5 h-5 text-green-500 group-hover:text-green-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"></path>
                                    </svg>
                                </div>
                                <input type="password" id="password" required
                                       class="w-full pl-12 pr-4 py-3.5 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-green-500 focus:ring-4 focus:ring-green-100 transition-all duration-300 bg-gradient-to-br from-gray-50 to-white hover:border-green-300 text-sm font-medium"
                                       placeholder="••••••••"/>
                            </div>
                        </div>

                        <!-- Confirm Password -->
                        <div class="group">
                            <label for="confirmPassword" class="block mb-2 font-bold text-gray-700 text-xs tracking-wide uppercase">Confirm Password</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                                    <svg class="w-5 h-5 text-green-500 group-hover:text-green-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                    </svg>
                                </div>
                                <input type="password" id="confirmPassword" required
                                       class="w-full pl-12 pr-4 py-3.5 border-2 border-gray-200 rounded-xl focus:outline-none focus:border-green-500 focus:ring-4 focus:ring-green-100 transition-all duration-300 bg-gradient-to-br from-gray-50 to-white hover:border-green-300 text-sm font-medium"
                                       placeholder="••••••••"/>
                            </div>
                        </div>
                    </div>

                    <button type="submit" class="relative w-full bg-gradient-to-r from-green-600 via-emerald-600 to-teal-600 text-white py-4 rounded-xl font-bold shadow-2xl hover:shadow-green-500/50 hover:scale-[1.02] active:scale-[0.98] transition-all duration-300 transform mt-6 text-sm tracking-wide uppercase overflow-hidden group">
                        <span class="relative z-10">Create Account</span>
                        <div class="absolute inset-0 bg-gradient-to-r from-teal-600 via-emerald-600 to-green-600 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                    </button>
                </form>

                <div class="mt-6 text-center">
                    <p class="text-gray-600 text-sm">
                        Already have an account?
                        <a href="/login" class="text-green-600 hover:text-teal-600 font-bold hover:underline transition-colors duration-300 ml-1">Sign In</a>
                    </p>
                </div>

                <!-- Decorative Line -->
                <div class="mt-6 flex items-center">
                    <div class="flex-1 border-t-2 border-gradient-to-r from-transparent via-green-300 to-transparent"></div>
                    <span class="px-4 text-xs text-gray-500 font-bold tracking-wider bg-gradient-to-r from-green-600 to-teal-600 bg-clip-text text-transparent">SECURE REGISTRATION</span>
                    <div class="flex-1 border-t-2 border-gradient-to-r from-transparent via-teal-300 to-transparent"></div>
                </div>
            </div>
        </div>
    </div>

    <script>
        const form = document.getElementById('registerForm');
        const messageDiv = document.getElementById('message');

        form.addEventListener('submit', async (e) => {
            e.preventDefault();

            // Clear previous message
            messageDiv.textContent = '';
            messageDiv.className = 'mb-4 text-center text-sm font-medium';

            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const role = document.getElementById('role').value;

            if (!role) {
                messageDiv.textContent = "Please select a role!";
                messageDiv.classList.add('text-red-500');
                return;
            }

            if (password !== confirmPassword) {
                messageDiv.textContent = "Passwords do not match!";
                messageDiv.classList.add('text-red-500');
                return;
            }

            const payload = {
                firstName: document.getElementById('firstName').value,
                lastName: document.getElementById('lastName').value,
                email: document.getElementById('email').value,
                role: role,
                password: password,
                confirmPassword: confirmPassword
            };

            try {
                const response = await fetch('/api/auth/register', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(payload)
                });

                const data = await response.json();

                if (response.ok) {
                    messageDiv.textContent = "User registered successfully! Redirecting to login...";
                    messageDiv.classList.add('text-green-500');
                    setTimeout(() => window.location.href = '/login', 1500);
                } else {
                    messageDiv.textContent = data.error || "Registration failed!";
                    messageDiv.classList.add('text-red-500');
                }
            } catch (err) {
                console.error(err);
                messageDiv.textContent = "Something went wrong!";
                messageDiv.classList.add('text-red-500');
            }
        });
    </script>
</body>
</html>
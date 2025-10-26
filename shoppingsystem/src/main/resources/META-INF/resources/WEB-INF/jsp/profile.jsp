<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>User Profile</title>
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
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
        }
        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-30px) rotate(5deg); }
        }
        .float-animation {
            animation: float 8s ease-in-out infinite;
        }
        @keyframes pulse-glow {
            0%, 100% { box-shadow: 0 0 20px rgba(102, 126, 234, 0.4); }
            50% { box-shadow: 0 0 40px rgba(102, 126, 234, 0.8); }
        }
        .pulse-glow {
            animation: pulse-glow 3s ease-in-out infinite;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px) scale(0.95); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
        .modal-fade-in {
            animation: fadeIn 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards;
        }
        @keyframes shimmer {
            0% { background-position: -1000px 0; }
            100% { background-position: 1000px 0; }
        }
        .shimmer {
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            background-size: 1000px 100%;
            animation: shimmer 3s infinite;
        }
        .profile-card-hover {
            transition: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .profile-card-hover:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
        }
        .info-card {
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            position: relative;
            overflow: hidden;
        }
        .info-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: left 0.5s;
        }
        .info-card:hover::before {
            left: 100%;
        }
        .info-card:hover {
            transform: translateX(5px);
            box-shadow: -5px 5px 20px rgba(0, 0, 0, 0.1);
        }
        @keyframes rotate-gradient {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        .rotating-border {
            position: relative;
        }
        .rotating-border::before {
            content: '';
            position: absolute;
            inset: -2px;
            background: linear-gradient(45deg, #667eea, #764ba2, #f093fb, #4facfe);
            border-radius: inherit;
            z-index: -1;
            animation: rotate-gradient 3s linear infinite;
            opacity: 0;
            transition: opacity 0.3s;
        }
        .rotating-border:hover::before {
            opacity: 1;
        }
        .btn-modern {
            position: relative;
            overflow: hidden;
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .btn-modern::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.3);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }
        .btn-modern:hover::before {
            width: 300px;
            height: 300px;
        }
        .btn-modern:active {
            transform: scale(0.95);
        }
        @keyframes slide-in {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        .slide-in {
            animation: slide-in 0.5s ease-out forwards;
        }
        .slide-in:nth-child(1) { animation-delay: 0.1s; }
        .slide-in:nth-child(2) { animation-delay: 0.2s; }
        .slide-in:nth-child(3) { animation-delay: 0.3s; }
        .slide-in:nth-child(4) { animation-delay: 0.4s; }
        .input-glow:focus {
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.2);
        }
    </style>
</head>
<body class="flex flex-col min-h-screen animated-gradient">
    <!-- Include Header -->
    <jsp:include page="/WEB-INF/jsp/header.jsp" />

    <!-- Main Content -->
    <main class="flex-grow relative p-4 overflow-hidden">
        <!-- Enhanced decorative floating elements -->
        <div class="absolute top-10 left-5 w-96 h-96 bg-gradient-to-br from-purple-400 to-pink-400 rounded-full mix-blend-multiply filter blur-3xl opacity-30 float-animation"></div>
        <div class="absolute top-20 right-10 w-80 h-80 bg-gradient-to-br from-blue-400 to-cyan-400 rounded-full mix-blend-multiply filter blur-3xl opacity-30 float-animation" style="animation-delay: 2s;"></div>
        <div class="absolute bottom-10 left-1/3 w-72 h-72 bg-gradient-to-br from-pink-400 to-rose-400 rounded-full mix-blend-multiply filter blur-3xl opacity-30 float-animation" style="animation-delay: 4s;"></div>
        <div class="absolute bottom-20 right-1/4 w-64 h-64 bg-gradient-to-br from-indigo-400 to-purple-400 rounded-full mix-blend-multiply filter blur-3xl opacity-30 float-animation" style="animation-delay: 6s;"></div>

        <!-- Profile Card Container -->
        <div class="flex items-center justify-center min-h-screen relative z-10 py-8">
            <div class="glass-morphism p-8 md:p-12 rounded-3xl shadow-2xl w-full max-w-3xl profile-card-hover">
                <!-- Profile Header with Avatar -->
                <div class="text-center mb-10">
                    <div class="flex justify-center mb-6">
                        <div class="relative">
                            <div class="w-28 h-28 bg-gradient-to-br from-purple-600 via-pink-600 to-blue-600 rounded-full flex items-center justify-center shadow-2xl pulse-glow relative overflow-hidden">
                                <div class="absolute inset-0 shimmer"></div>
                                <svg class="w-16 h-16 text-white relative z-10" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                                </svg>
                            </div>
                            <div class="absolute -bottom-2 -right-2 w-10 h-10 bg-green-500 rounded-full border-4 border-white flex items-center justify-center shadow-lg">
                                <svg class="w-5 h-5 text-white" fill="currentColor" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd"></path>
                                </svg>
                            </div>
                        </div>
                    </div>
                    <h1 class="text-5xl font-extrabold mb-3">
                        <span class="bg-gradient-to-r from-purple-600 via-pink-600 to-blue-600 bg-clip-text text-transparent">
                            My Profile
                        </span>
                    </h1>
                    <p class="text-gray-600 text-lg font-medium">Manage and customize your account</p>
                    <div class="mt-4 flex justify-center gap-2">
                        <div class="w-2 h-2 bg-purple-600 rounded-full animate-pulse"></div>
                        <div class="w-2 h-2 bg-pink-600 rounded-full animate-pulse" style="animation-delay: 0.2s;"></div>
                        <div class="w-2 h-2 bg-blue-600 rounded-full animate-pulse" style="animation-delay: 0.4s;"></div>
                    </div>
                </div>

                <!-- Profile Details with Modern Cards -->
                <div id="profileDetails" class="space-y-4 mb-10">
                    <div class="info-card slide-in bg-gradient-to-r from-purple-50 via-white to-purple-50 p-5 rounded-2xl border-2 border-purple-100 hover:border-purple-300">
                        <div class="flex items-center">
                            <div class="w-14 h-14 bg-gradient-to-br from-purple-600 to-purple-700 rounded-2xl flex items-center justify-center mr-5 shadow-lg flex-shrink-0 transform hover:rotate-6 transition-transform">
                                <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                                </svg>
                            </div>
                            <div class="flex-1 min-w-0">
                                <span class="text-xs uppercase tracking-wider text-purple-600 font-bold">First Name</span>
                                <p class="text-gray-900 font-bold text-xl truncate mt-1" id="firstName"></p>
                            </div>
                        </div>
                    </div>

                    <div class="info-card slide-in bg-gradient-to-r from-pink-50 via-white to-pink-50 p-5 rounded-2xl border-2 border-pink-100 hover:border-pink-300">
                        <div class="flex items-center">
                            <div class="w-14 h-14 bg-gradient-to-br from-pink-600 to-rose-600 rounded-2xl flex items-center justify-center mr-5 shadow-lg flex-shrink-0 transform hover:rotate-6 transition-transform">
                                <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                                </svg>
                            </div>
                            <div class="flex-1 min-w-0">
                                <span class="text-xs uppercase tracking-wider text-pink-600 font-bold">Last Name</span>
                                <p class="text-gray-900 font-bold text-xl truncate mt-1" id="lastName"></p>
                            </div>
                        </div>
                    </div>

                    <div class="info-card slide-in bg-gradient-to-r from-blue-50 via-white to-blue-50 p-5 rounded-2xl border-2 border-blue-100 hover:border-blue-300">
                        <div class="flex items-center">
                            <div class="w-14 h-14 bg-gradient-to-br from-blue-600 to-cyan-600 rounded-2xl flex items-center justify-center mr-5 shadow-lg flex-shrink-0 transform hover:rotate-6 transition-transform">
                                <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path>
                                </svg>
                            </div>
                            <div class="flex-1 min-w-0">
                                <span class="text-xs uppercase tracking-wider text-blue-600 font-bold">Email Address</span>
                                <p class="text-gray-900 font-bold text-xl truncate mt-1" id="email"></p>
                            </div>
                        </div>
                    </div>

                    <div class="info-card slide-in bg-gradient-to-r from-indigo-50 via-white to-indigo-50 p-5 rounded-2xl border-2 border-indigo-100 hover:border-indigo-300">
                        <div class="flex items-center">
                            <div class="w-14 h-14 bg-gradient-to-br from-indigo-600 to-purple-600 rounded-2xl flex items-center justify-center mr-5 shadow-lg flex-shrink-0 transform hover:rotate-6 transition-transform">
                                <svg class="w-7 h-7 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
                                </svg>
                            </div>
                            <div class="flex-1 min-w-0">
                                <span class="text-xs uppercase tracking-wider text-indigo-600 font-bold">Account Role</span>
                                <p class="text-gray-900 font-bold text-xl truncate mt-1" id="role"></p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="mt-10 flex flex-col sm:flex-row justify-center gap-4">
                    <button id="editBtn"
                            class="btn-modern px-8 py-4 bg-gradient-to-r from-purple-600 via-pink-600 to-blue-600 text-white rounded-2xl font-bold shadow-2xl transform hover:scale-105 active:scale-95 flex items-center justify-center space-x-3 relative overflow-hidden group">
                        <svg class="w-6 h-6 relative z-10 group-hover:rotate-12 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                        </svg>
                        <span class="relative z-10 text-lg">Edit Profile</span>
                    </button>
                    <button id="deleteBtn"
                            class="btn-modern px-8 py-4 bg-gradient-to-r from-red-600 via-rose-600 to-pink-600 text-white rounded-2xl font-bold shadow-2xl transform hover:scale-105 active:scale-95 flex items-center justify-center space-x-3 relative overflow-hidden group">
                        <svg class="w-6 h-6 relative z-10 group-hover:rotate-12 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                        </svg>
                        <span class="relative z-10 text-lg">Delete Account</span>
                    </button>
                </div>
            </div>
        </div>
    </main>

    <!-- Enhanced Edit Modal -->
    <div id="editModal" class="hidden fixed inset-0 flex items-center justify-center bg-gradient-to-br from-purple-900/60 via-pink-900/60 to-blue-900/60 backdrop-blur-sm z-50 p-4">
        <div class="glass-morphism rounded-3xl shadow-2xl w-full max-w-lg p-8 modal-fade-in transform">
            <div class="flex items-center justify-between mb-8">
                <div>
                    <h2 class="text-4xl font-extrabold">
                        <span class="bg-gradient-to-r from-purple-600 via-pink-600 to-blue-600 bg-clip-text text-transparent">
                            Edit Profile
                        </span>
                    </h2>
                    <p class="text-gray-600 text-sm mt-1">Update your account information</p>
                </div>
                <button id="cancelBtnTop" class="text-gray-400 hover:text-gray-600 transition-all hover:rotate-90 transform duration-300 p-2 hover:bg-gray-100 rounded-xl">
                    <svg class="w-7 h-7" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                </button>
            </div>

            <div id="editMessage" class="mb-4 text-sm text-center rounded-2xl p-3 transition-all duration-300"></div>

            <form id="editForm" class="space-y-5">
                <div class="space-y-2">
                    <label for="editFirstName" class="block text-sm font-bold text-gray-700 flex items-center">
                        <span class="w-2 h-2 bg-purple-600 rounded-full mr-2"></span>
                        First Name
                    </label>
                    <div class="relative group">
                        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                            <svg class="w-5 h-5 text-purple-500 group-focus-within:text-purple-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                            </svg>
                        </div>
                        <input type="text" id="editFirstName" name="firstName"
                               class="input-glow w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-0 focus:border-purple-500 transition-all duration-300 bg-white font-medium text-gray-900" required>
                    </div>
                </div>
                <div class="space-y-2">
                    <label for="editLastName" class="block text-sm font-bold text-gray-700 flex items-center">
                        <span class="w-2 h-2 bg-pink-600 rounded-full mr-2"></span>
                        Last Name
                    </label>
                    <div class="relative group">
                        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                            <svg class="w-5 h-5 text-pink-500 group-focus-within:text-pink-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                            </svg>
                        </div>
                        <input type="text" id="editLastName" name="lastName"
                               class="input-glow w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-0 focus:border-pink-500 transition-all duration-300 bg-white font-medium text-gray-900" required>
                    </div>
                </div>
                <div class="space-y-2">
                    <label for="editEmail" class="block text-sm font-bold text-gray-700 flex items-center">
                        <span class="w-2 h-2 bg-blue-600 rounded-full mr-2"></span>
                        Email Address
                    </label>
                    <div class="relative group">
                        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                            <svg class="w-5 h-5 text-blue-500 group-focus-within:text-blue-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path>
                            </svg>
                        </div>
                        <input type="email" id="editEmail" name="email"
                               class="input-glow w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-0 focus:border-blue-500 transition-all duration-300 bg-white font-medium text-gray-900" required>
                    </div>
                </div>
                <div class="space-y-2">
                    <label for="editPassword" class="block text-sm font-bold text-gray-700 flex items-center">
                        <span class="w-2 h-2 bg-indigo-600 rounded-full mr-2"></span>
                        Password
                    </label>
                    <div class="relative group">
                        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                            <svg class="w-5 h-5 text-indigo-500 group-focus-within:text-indigo-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"></path>
                            </svg>
                        </div>
                        <input type="password" id="editPassword" name="password"
                               class="input-glow w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-0 focus:border-indigo-500 transition-all duration-300 bg-white font-medium text-gray-900" required>
                    </div>
                </div>
                <div class="space-y-2">
                    <label for="editConfirmPassword" class="block text-sm font-bold text-gray-700 flex items-center">
                        <span class="w-2 h-2 bg-green-600 rounded-full mr-2"></span>
                        Confirm Password
                    </label>
                    <div class="relative group">
                        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
                            <svg class="w-5 h-5 text-green-500 group-focus-within:text-green-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                        </div>
                        <input type="password" id="editConfirmPassword" name="confirmPassword"
                               class="input-glow w-full pl-12 pr-4 py-4 border-2 border-gray-200 rounded-2xl focus:ring-0 focus:border-green-500 transition-all duration-300 bg-white font-medium text-gray-900" required>
                    </div>
                </div>
                <div class="flex justify-end space-x-3 pt-6">
                    <button type="button" id="cancelBtnBottom"
                            class="px-8 py-4 bg-gray-100 text-gray-700 rounded-2xl hover:bg-gray-200 transition-all duration-300 font-bold border-2 border-gray-200 hover:border-gray-300">Cancel</button>
                    <button type="submit"
                            class="btn-modern px-8 py-4 bg-gradient-to-r from-green-600 via-emerald-600 to-teal-600 text-white rounded-2xl font-bold shadow-xl hover:shadow-2xl transform hover:scale-105 active:scale-95 relative overflow-hidden">
                        <span class="relative z-10">Save Changes</span>
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- Include Footer -->
    <jsp:include page="footer.jsp" />

    <script>
        const editMessage = document.getElementById("editMessage");

        async function loadProfile() {
            const response = await fetch("${pageContext.request.contextPath}/api/user/profile");
            if (response.ok) {
                const data = await response.json();
                document.getElementById("firstName").textContent = data.firstName;
                document.getElementById("lastName").textContent = data.lastName;
                document.getElementById("email").textContent = data.email;
                document.getElementById("role").textContent = data.role;

                document.getElementById("editFirstName").value = data.firstName;
                document.getElementById("editLastName").value = data.lastName;
                document.getElementById("editEmail").value = data.email;
            } else {
                editMessage.textContent = "Failed to load profile.";
                editMessage.className = "mb-4 text-center text-red-500 bg-red-50 border border-red-200 rounded-xl p-3";
            }
        }

        document.getElementById("editBtn").addEventListener("click", () => {
            editMessage.textContent = '';
            editMessage.className = 'mb-4 text-sm text-center rounded-xl p-3 transition-all duration-300';
            document.getElementById("editModal").classList.remove("hidden");
        });

        document.getElementById("cancelBtnTop").addEventListener("click", () => {
            document.getElementById("editModal").classList.add("hidden");
        });

        document.getElementById("cancelBtnBottom").addEventListener("click", () => {
            document.getElementById("editModal").classList.add("hidden");
        });

        document.getElementById("editForm").addEventListener("submit", async function(e) {
            e.preventDefault();

            const password = document.getElementById("editPassword").value;
            const confirmPassword = document.getElementById("editConfirmPassword").value;

            editMessage.textContent = '';
            editMessage.className = 'mb-4 text-sm text-center rounded-xl p-3 transition-all duration-300';

            if (password !== confirmPassword) {
                editMessage.textContent = "Passwords do not match!";
                editMessage.classList.add("text-red-500", "bg-red-50", "border", "border-red-200");
                return;
            }

            const updateRequest = {
                firstName: document.getElementById("editFirstName").value,
                lastName: document.getElementById("editLastName").value,
                email: document.getElementById("editEmail").value,
                password: password,
                confirmPassword: confirmPassword
            };

            try {
                const response = await fetch("${pageContext.request.contextPath}/api/user/profile", {
                    method: "PUT",
                    headers: { "Content-Type": "application/json" },
                    body: JSON.stringify(updateRequest)
                });

                const data = await response.json();

                if (response.ok) {
                    editMessage.textContent = "Profile updated successfully!";
                    editMessage.classList.add("text-green-500", "bg-green-50", "border", "border-green-200");
                    setTimeout(() => {
                        document.getElementById("editModal").classList.add("hidden");
                        loadProfile();
                    }, 1000);
                } else {
                    editMessage.textContent = data.error || "Update failed!";
                    editMessage.classList.add("text-red-500", "bg-red-50", "border", "border-red-200");
                }
            } catch (err) {
                console.error(err);
                editMessage.textContent = "Something went wrong!";
                editMessage.classList.add("text-red-500", "bg-red-50", "border", "border-red-200");
            }
        });

        // Delete Account
        document.getElementById("deleteBtn").addEventListener("click", async () => {
            if (!confirm("Are you sure you want to delete your account? This action cannot be undone.")) return;

            try {
                const response = await fetch("${pageContext.request.contextPath}/api/user/delete", {
                    method: "DELETE"
                });

                const data = await response.json();

                if (response.ok) {
                    alert(data.message || "Account deleted successfully!");
                    window.location.href = "${pageContext.request.contextPath}/dashboard";
                } else {
                    alert(data.error || "Failed to delete account.");
                }
            } catch (err) {
                console.error(err);
                alert("Something went wrong!");
            }
        });

        loadProfile();
    </script>
</body>
</html>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }
        @keyframes slideIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes pulse-soft {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.8; }
        }
        .float-animation {
            animation: float 3s ease-in-out infinite;
        }
        .slide-in {
            animation: slideIn 0.6s ease-out forwards;
        }
        .glass-effect {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }
        .gradient-border {
            position: relative;
            background: white;
            border-radius: 1rem;
        }
        .gradient-border::before {
            content: '';
            position: absolute;
            inset: 0;
            border-radius: 1rem;
            padding: 2px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
            -webkit-mask-composite: xor;
            mask-composite: exclude;
        }
        .stat-card {
            position: relative;
            overflow: hidden;
        }
        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 100px;
            height: 100px;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            border-radius: 50%;
            transform: translate(30%, -30%);
        }
        .action-card {
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }
        .action-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }
        .icon-wrapper {
            transition: transform 0.3s ease;
        }
        .action-card:hover .icon-wrapper {
            transform: scale(1.1) rotate(5deg);
        }
        @keyframes shimmer {
            0% { background-position: -1000px 0; }
            100% { background-position: 1000px 0; }
        }
        .shimmer-effect {
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            background-size: 1000px 100%;
            animation: shimmer 2s infinite;
        }
        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        .gradient-animated {
            background-size: 200% 200%;
            animation: gradientShift 8s ease infinite;
        }
        .stat-icon {
            transition: all 0.3s ease;
        }
        .stat-card:hover .stat-icon {
            transform: scale(1.15) rotate(-5deg);
        }
        .card-glow {
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }
        .card-glow:hover {
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
        }
    </style>
</head>
<body class="bg-gradient-to-br from-gray-50 via-blue-50 to-purple-50 min-h-screen">
<%@ include file="/WEB-INF/jsp/header.jsp" %>

<!-- Navigation Header -->
<nav class="glass-effect sticky top-0 z-50 shadow-xl border-b border-white/50">
    <div class="max-w-7xl mx-auto px-6 py-5 flex justify-between items-center">
        <div class="flex items-center space-x-4">
            <div class="relative">
                <div class="absolute inset-0 bg-gradient-to-br from-blue-500 to-purple-600 rounded-2xl blur opacity-70"></div>
                <div class="relative bg-gradient-to-br from-blue-500 to-purple-600 p-3 rounded-2xl shadow-lg transform hover:scale-110 transition-transform duration-300">
                    <i class="fas fa-shopping-bag text-white text-2xl"></i>
                </div>
            </div>
            <div>
                <h1 class="text-3xl font-extrabold bg-gradient-to-r from-blue-600 via-purple-600 to-blue-800 bg-clip-text text-transparent">Shopping Hub</h1>
                <p class="text-sm text-gray-500 font-medium">Your Personal Dashboard</p>
            </div>
        </div>
    </div>
</nav>

<!-- Main Content -->
<div class="max-w-7xl mx-auto px-6 py-10">

    <!-- Welcome Section -->
    <div class="relative bg-gradient-to-r from-blue-600 via-purple-600 to-blue-800 text-white rounded-3xl p-12 mb-10 shadow-2xl overflow-hidden slide-in card-glow gradient-animated">
        <div class="absolute top-0 right-0 w-96 h-96 bg-white opacity-5 rounded-full -mr-48 -mt-48"></div>
        <div class="absolute bottom-0 left-0 w-72 h-72 bg-white opacity-5 rounded-full -ml-36 -mb-36"></div>
        <div class="absolute inset-0 shimmer-effect opacity-20"></div>
        <div class="relative z-10 flex items-center justify-between">
            <div>
                <div class="inline-block bg-white/20 backdrop-blur-sm px-4 py-1.5 rounded-full mb-4 border border-white/30">
                    <span class="text-xs font-bold text-white uppercase tracking-wider">Dashboard Overview</span>
                </div>
                <h2 class="text-6xl font-extrabold mb-4 tracking-tight drop-shadow-lg">Welcome Back!</h2>
                <p class="text-blue-100 text-xl font-medium max-w-2xl leading-relaxed">Manage your orders, payments, and account from one powerful dashboard. Everything you need is just a click away.</p>
            </div>
            <div class="hidden lg:block">
                <div class="relative">
                    <div class="absolute inset-0 bg-white/10 rounded-3xl blur-xl"></div>
                    <div class="relative bg-white/10 backdrop-blur-sm p-8 rounded-3xl border border-white/20">
                        <i class="fas fa-store text-white text-8xl float-animation drop-shadow-2xl"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Stats -->
    <div class="mb-10">
        <div class="flex items-center justify-between mb-6">
            <h3 class="text-2xl font-bold text-gray-800">Quick Stats</h3>
            <div class="flex items-center gap-2 bg-gradient-to-r from-blue-50 to-purple-50 px-4 py-2 rounded-full border border-blue-200">
                <div class="w-2 h-2 bg-green-500 rounded-full animate-pulse"></div>
                <span class="text-sm font-semibold text-gray-700">Live Data</span>
            </div>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            <div class="stat-card bg-white rounded-2xl shadow-xl p-7 hover:shadow-2xl transition-all duration-300 transform hover:-translate-y-2 slide-in border-t-4 border-blue-500 card-glow" style="animation-delay: 0.1s">
                <div class="flex items-center justify-between mb-4">
                    <div class="stat-icon bg-gradient-to-br from-blue-400 to-blue-600 p-4 rounded-2xl shadow-lg">
                        <i class="fas fa-shopping-bag text-white text-3xl"></i>
                    </div>
                    <div class="text-right">
                        <p class="text-gray-500 text-xs font-bold uppercase tracking-wider">Total Orders</p>
                        <p class="text-5xl font-extrabold bg-gradient-to-r from-blue-600 to-blue-400 bg-clip-text text-transparent mt-1">-</p>
                    </div>
                </div>
                <a href="/orders" class="flex items-center justify-between text-blue-600 text-sm font-bold mt-4 px-4 py-2.5 bg-blue-50 rounded-xl hover:bg-blue-100 transition-all group">
                    <span>View Orders</span>
                    <i class="fas fa-arrow-right group-hover:translate-x-1 transition-transform"></i>
                </a>
            </div>

            <div class="stat-card bg-white rounded-2xl shadow-xl p-7 hover:shadow-2xl transition-all duration-300 transform hover:-translate-y-2 slide-in border-t-4 border-green-500 card-glow" style="animation-delay: 0.2s">
                <div class="flex items-center justify-between mb-4">
                    <div class="stat-icon bg-gradient-to-br from-green-400 to-green-600 p-4 rounded-2xl shadow-lg">
                        <i class="fas fa-cart-shopping text-white text-3xl"></i>
                    </div>
                    <div class="text-right">
                        <p class="text-gray-500 text-xs font-bold uppercase tracking-wider">Cart Items</p>
                        <p class="text-5xl font-extrabold bg-gradient-to-r from-green-600 to-green-400 bg-clip-text text-transparent mt-1">-</p>
                    </div>
                </div>
                <a href="/cart" class="flex items-center justify-between text-green-600 text-sm font-bold mt-4 px-4 py-2.5 bg-green-50 rounded-xl hover:bg-green-100 transition-all group">
                    <span>View Cart</span>
                    <i class="fas fa-arrow-right group-hover:translate-x-1 transition-transform"></i>
                </a>
            </div>

            <div class="stat-card bg-white rounded-2xl shadow-xl p-7 hover:shadow-2xl transition-all duration-300 transform hover:-translate-y-2 slide-in border-t-4 border-purple-500 card-glow" style="animation-delay: 0.3s">
                <div class="flex items-center justify-between mb-4">
                    <div class="stat-icon bg-gradient-to-br from-purple-400 to-purple-600 p-4 rounded-2xl shadow-lg">
                        <i class="fas fa-credit-card text-white text-3xl"></i>
                    </div>
                    <div class="text-right">
                        <p class="text-gray-500 text-xs font-bold uppercase tracking-wider">Payments</p>
                        <p class="text-5xl font-extrabold bg-gradient-to-r from-purple-600 to-purple-400 bg-clip-text text-transparent mt-1">-</p>
                    </div>
                </div>
                <a href="/payments/my" class="flex items-center justify-between text-purple-600 text-sm font-bold mt-4 px-4 py-2.5 bg-purple-50 rounded-xl hover:bg-purple-100 transition-all group">
                    <span>View Payments</span>
                    <i class="fas fa-arrow-right group-hover:translate-x-1 transition-transform"></i>
                </a>
            </div>

            <div class="stat-card bg-white rounded-2xl shadow-xl p-7 hover:shadow-2xl transition-all duration-300 transform hover:-translate-y-2 slide-in border-t-4 border-orange-500 card-glow" style="animation-delay: 0.4s">
                <div class="flex items-center justify-between mb-4">
                    <div class="stat-icon bg-gradient-to-br from-orange-400 to-orange-600 p-4 rounded-2xl shadow-lg">
                        <i class="fas fa-undo text-white text-3xl"></i>
                    </div>
                    <div class="text-right">
                        <p class="text-gray-500 text-xs font-bold uppercase tracking-wider">Refunds</p>
                        <p class="text-5xl font-extrabold bg-gradient-to-r from-orange-600 to-orange-400 bg-clip-text text-transparent mt-1">-</p>
                    </div>
                </div>
                <a href="/refunds/my" class="flex items-center justify-between text-orange-600 text-sm font-bold mt-4 px-4 py-2.5 bg-orange-50 rounded-xl hover:bg-orange-100 transition-all group">
                    <span>View Refunds</span>
                    <i class="fas fa-arrow-right group-hover:translate-x-1 transition-transform"></i>
                </a>
            </div>
        </div>
    </div>

    <!-- Main Actions Grid -->
    <div>
        <div class="flex items-center justify-between mb-6">
            <h3 class="text-2xl font-bold text-gray-800">Quick Actions</h3>
            <div class="flex items-center gap-2">
                <div class="w-2 h-2 bg-blue-500 rounded-full"></div>
                <div class="w-2 h-2 bg-purple-500 rounded-full"></div>
                <div class="w-2 h-2 bg-green-500 rounded-full"></div>
            </div>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">

            <!-- Browse Products -->
            <div class="action-card bg-white rounded-2xl shadow-xl overflow-hidden slide-in card-glow" style="animation-delay: 0.5s">
                <div class="h-48 bg-gradient-to-br from-green-400 via-green-500 to-green-600 flex items-center justify-center relative overflow-hidden">
                    <div class="absolute inset-0 bg-white opacity-10"></div>
                    <div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
                    <div class="icon-wrapper relative z-10">
                        <i class="fas fa-store text-white text-7xl drop-shadow-2xl"></i>
                    </div>
                </div>
                <div class="p-7">
                    <div class="flex items-center gap-2 mb-3">
                        <div class="w-1 h-6 bg-gradient-to-b from-green-500 to-green-600 rounded-full"></div>
                        <h3 class="text-2xl font-extrabold text-gray-800">Browse Products</h3>
                    </div>
                    <p class="text-gray-600 text-sm mb-6 leading-relaxed">Discover our wide range of quality products with amazing deals</p>
                    <a href="/products/user/list" class="inline-flex items-center px-6 py-3 bg-gradient-to-r from-green-500 to-green-600 text-white rounded-xl hover:from-green-600 hover:to-green-700 transition shadow-lg hover:shadow-xl transform hover:scale-105 font-bold">
                        Shop Now
                        <i class="fas fa-arrow-right ml-2"></i>
                    </a>
                </div>
            </div>

            <!-- View Cart -->
            <div class="action-card bg-white rounded-2xl shadow-xl overflow-hidden slide-in card-glow" style="animation-delay: 0.6s">
                <div class="h-48 bg-gradient-to-br from-blue-400 via-blue-500 to-blue-600 flex items-center justify-center relative overflow-hidden">
                    <div class="absolute inset-0 bg-white opacity-10"></div>
                    <div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
                    <div class="icon-wrapper relative z-10">
                        <i class="fas fa-shopping-cart text-white text-7xl drop-shadow-2xl"></i>
                    </div>
                </div>
                <div class="p-7">
                    <div class="flex items-center gap-2 mb-3">
                        <div class="w-1 h-6 bg-gradient-to-b from-blue-500 to-blue-600 rounded-full"></div>
                        <h3 class="text-2xl font-extrabold text-gray-800">Your Cart</h3>
                    </div>
                    <p class="text-gray-600 text-sm mb-6 leading-relaxed">Review items in your cart and proceed to checkout</p>
                    <a href="/cart" class="inline-flex items-center px-6 py-3 bg-gradient-to-r from-blue-500 to-blue-600 text-white rounded-xl hover:from-blue-600 hover:to-blue-700 transition shadow-lg hover:shadow-xl transform hover:scale-105 font-bold">
                        Open Cart
                        <i class="fas fa-arrow-right ml-2"></i>
                    </a>
                </div>
            </div>

            <!-- My Orders -->
            <div class="action-card bg-white rounded-2xl shadow-xl overflow-hidden slide-in card-glow" style="animation-delay: 0.7s">
                <div class="h-48 bg-gradient-to-br from-purple-400 via-purple-500 to-purple-600 flex items-center justify-center relative overflow-hidden">
                    <div class="absolute inset-0 bg-white opacity-10"></div>
                    <div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
                    <div class="icon-wrapper relative z-10">
                        <i class="fas fa-list text-white text-7xl drop-shadow-2xl"></i>
                    </div>
                </div>
                <div class="p-7">
                    <div class="flex items-center gap-2 mb-3">
                        <div class="w-1 h-6 bg-gradient-to-b from-purple-500 to-purple-600 rounded-full"></div>
                        <h3 class="text-2xl font-extrabold text-gray-800">My Orders</h3>
                    </div>
                    <p class="text-gray-600 text-sm mb-6 leading-relaxed">Track and manage all your orders in one place</p>
                    <a href="/orders" class="inline-flex items-center px-6 py-3 bg-gradient-to-r from-purple-500 to-purple-600 text-white rounded-xl hover:from-purple-600 hover:to-purple-700 transition shadow-lg hover:shadow-xl transform hover:scale-105 font-bold">
                        View Orders
                        <i class="fas fa-arrow-right ml-2"></i>
                    </a>
                </div>
            </div>

            <!-- Payments History -->
            <div class="action-card bg-white rounded-2xl shadow-xl overflow-hidden slide-in card-glow" style="animation-delay: 0.8s">
                <div class="h-48 bg-gradient-to-br from-yellow-400 via-yellow-500 to-yellow-600 flex items-center justify-center relative overflow-hidden">
                    <div class="absolute inset-0 bg-white opacity-10"></div>
                    <div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
                    <div class="icon-wrapper relative z-10">
                        <i class="fas fa-wallet text-white text-7xl drop-shadow-2xl"></i>
                    </div>
                </div>
                <div class="p-7">
                    <div class="flex items-center gap-2 mb-3">
                        <div class="w-1 h-6 bg-gradient-to-b from-yellow-500 to-yellow-600 rounded-full"></div>
                        <h3 class="text-2xl font-extrabold text-gray-800">Payments</h3>
                    </div>
                    <p class="text-gray-600 text-sm mb-6 leading-relaxed">View your payment history and transaction details</p>
                    <a href="/payments/my" class="inline-flex items-center px-6 py-3 bg-gradient-to-r from-yellow-500 to-yellow-600 text-white rounded-xl hover:from-yellow-600 hover:to-yellow-700 transition shadow-lg hover:shadow-xl transform hover:scale-105 font-bold">
                        View Payments
                        <i class="fas fa-arrow-right ml-2"></i>
                    </a>
                </div>
            </div>

            <!-- Refund Requests -->
            <div class="action-card bg-white rounded-2xl shadow-xl overflow-hidden slide-in card-glow" style="animation-delay: 0.9s">
                <div class="h-48 bg-gradient-to-br from-orange-400 via-orange-500 to-orange-600 flex items-center justify-center relative overflow-hidden">
                    <div class="absolute inset-0 bg-white opacity-10"></div>
                    <div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
                    <div class="icon-wrapper relative z-10">
                        <i class="fas fa-undo-alt text-white text-7xl drop-shadow-2xl"></i>
                    </div>
                </div>
                <div class="p-7">
                    <div class="flex items-center gap-2 mb-3">
                        <div class="w-1 h-6 bg-gradient-to-b from-orange-500 to-orange-600 rounded-full"></div>
                        <h3 class="text-2xl font-extrabold text-gray-800">Refund Requests</h3>
                    </div>
                    <p class="text-gray-600 text-sm mb-6 leading-relaxed">Check the status of your refund requests</p>
                    <a href="/refunds/my" class="inline-flex items-center px-6 py-3 bg-gradient-to-r from-orange-500 to-orange-600 text-white rounded-xl hover:from-orange-600 hover:to-orange-700 transition shadow-lg hover:shadow-xl transform hover:scale-105 font-bold">
                        View Refunds
                        <i class="fas fa-arrow-right ml-2"></i>
                    </a>
                </div>
            </div>

            <!-- Profile Settings -->
            <div class="action-card bg-white rounded-2xl shadow-xl overflow-hidden slide-in card-glow" style="animation-delay: 1s">
                <div class="h-48 bg-gradient-to-br from-red-400 via-red-500 to-red-600 flex items-center justify-center relative overflow-hidden">
                    <div class="absolute inset-0 bg-white opacity-10"></div>
                    <div class="absolute inset-0 bg-gradient-to-t from-black/20 to-transparent"></div>
                    <div class="icon-wrapper relative z-10">
                        <i class="fas fa-user-cog text-white text-7xl drop-shadow-2xl"></i>
                    </div>
                </div>
                <div class="p-7">
                    <div class="flex items-center gap-2 mb-3">
                        <div class="w-1 h-6 bg-gradient-to-b from-red-500 to-red-600 rounded-full"></div>
                        <h3 class="text-2xl font-extrabold text-gray-800">Profile</h3>
                    </div>
                    <p class="text-gray-600 text-sm mb-6 leading-relaxed">Manage your account settings and profile information</p>
                    <a href="/profile" class="inline-flex items-center px-6 py-3 bg-gradient-to-r from-red-500 to-red-600 text-white rounded-xl hover:from-red-600 hover:to-red-700 transition shadow-lg hover:shadow-xl transform hover:scale-105 font-bold">
                        Edit Profile
                        <i class="fas fa-arrow-right ml-2"></i>
                    </a>
                </div>
            </div>

        </div>
    </div>

</div>



<script>
    document.getElementById("logoutBtn").addEventListener("click", async () => {
        if (confirm("Are you sure you want to logout?")) {
            try {
                const response = await fetch('/api/auth/logout', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' }
                });

                if (response.ok) {
                    window.location.href = '/login';
                } else {
                    alert('Logout failed!');
                }
            } catch (error) {
                console.error('Logout error:', error);
                alert('Logout failed!');
            }
        }
    });
</script>

</body>
<%@ include file="footer.jsp" %>
</html>
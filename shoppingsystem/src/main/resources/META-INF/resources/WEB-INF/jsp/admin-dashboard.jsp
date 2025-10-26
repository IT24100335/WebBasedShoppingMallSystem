<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes pulse {
            0%, 100% {
                opacity: 1;
            }
            50% {
                opacity: 0.8;
            }
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes float {
            0%, 100% {
                transform: translateY(0px);
            }
            50% {
                transform: translateY(-10px);
            }
        }

        @keyframes shimmer {
            0% {
                background-position: -1000px 0;
            }
            100% {
                background-position: 1000px 0;
            }
        }

        .animate-fade-in-up {
            animation: fadeInUp 0.6s ease-out forwards;
        }

        .animate-slide-in {
            animation: slideIn 0.5s ease-out forwards;
        }

        .animate-float {
            animation: float 3s ease-in-out infinite;
        }

        .card-hover {
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .card-hover:hover {
            transform: translateY(-12px) scale(1.02);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
        }

        .gradient-bg {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            position: relative;
            overflow: hidden;
        }

        .gradient-bg::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: float 6s ease-in-out infinite;
        }

        .glass-effect {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
        }

        .stat-card {
            position: relative;
            overflow: hidden;
            background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.8), transparent);
            transition: left 0.5s;
        }

        .stat-card:hover::before {
            left: 100%;
        }

        .stat-card::after {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 100px;
            height: 100px;
            background: radial-gradient(circle, rgba(99, 102, 241, 0.05) 0%, transparent 70%);
            border-radius: 50%;
            transform: translate(30%, -30%);
        }

        .icon-glow {
            filter: drop-shadow(0 4px 12px currentColor);
        }

        .icon-bounce:hover {
            animation: float 1s ease-in-out infinite;
        }

        .gradient-text {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .section-card {
            background: linear-gradient(135deg, rgba(255,255,255,0.95) 0%, rgba(255,255,255,0.98) 100%);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255,255,255,0.3);
        }

        .quick-action-item {
            position: relative;
            overflow: hidden;
        }

        .quick-action-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.4), transparent);
            transition: left 0.5s;
        }

        .quick-action-item:hover::before {
            left: 100%;
        }

        .status-indicator {
            box-shadow: 0 0 0 4px rgba(34, 197, 94, 0.2);
        }

        .delay-100 { animation-delay: 0.1s; }
        .delay-200 { animation-delay: 0.2s; }
        .delay-300 { animation-delay: 0.3s; }
        .delay-400 { animation-delay: 0.4s; }
        .delay-500 { animation-delay: 0.5s; }
        .delay-600 { animation-delay: 0.6s; }
        .delay-700 { animation-delay: 0.7s; }
        .delay-800 { animation-delay: 0.8s; }
    </style>
</head>
<body class="bg-gradient-to-br from-slate-50 via-blue-50 to-indigo-100 min-h-screen">

<%@ include file="/WEB-INF/jsp/header.jsp" %>

<!-- Main Content -->
<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">

    <!-- Welcome Section -->
    <div class="gradient-bg text-white rounded-3xl p-8 lg:p-12 mb-8 shadow-2xl relative overflow-hidden animate-fade-in-up">
        <div class="absolute top-0 right-0 w-96 h-96 bg-white opacity-5 rounded-full -mr-48 -mt-48"></div>
        <div class="absolute bottom-0 left-0 w-72 h-72 bg-white opacity-5 rounded-full -ml-36 -mb-36"></div>
        <div class="absolute top-1/2 left-1/2 w-64 h-64 bg-white opacity-5 rounded-full transform -translate-x-1/2 -translate-y-1/2"></div>

        <div class="relative z-10">
            <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between">
                <div class="mb-6 lg:mb-0">
                    <div class="flex items-center mb-4">
                        <div class="w-16 h-16 bg-white bg-opacity-20 rounded-2xl flex items-center justify-center mr-4 backdrop-blur-sm border border-white border-opacity-30 animate-float">
                            <i class="fas fa-crown text-yellow-300 text-3xl icon-glow"></i>
                        </div>
                        <div>
                            <h2 class="text-4xl lg:text-5xl font-black mb-2">Welcome Back, Admin</h2>
                            <p class="text-indigo-100 text-lg lg:text-xl font-medium">Your Command Center for Total Control</p>
                        </div>
                    </div>
                    <p class="text-indigo-100 text-base lg:text-lg max-w-2xl">Manage orders, payments, refunds, users, and system settings from your control center</p>
                </div>

                <div class="flex flex-col space-y-4">
                    <div class="flex items-center space-x-4 bg-white bg-opacity-20 backdrop-blur-sm rounded-2xl px-6 py-3 border border-white border-opacity-30">
                        <div class="flex items-center space-x-2">
                            <div class="w-3 h-3 bg-green-400 rounded-full animate-pulse status-indicator"></div>
                            <span class="text-sm font-bold">System Online</span>
                        </div>
                        <div class="text-sm opacity-75">|</div>
                        <div class="text-sm font-medium">Last login: Today</div>
                    </div>

                    <div class="grid grid-cols-3 gap-3">
                        <div class="text-center bg-white bg-opacity-10 backdrop-blur-sm rounded-xl py-3 px-2 border border-white border-opacity-20">
                            <div class="text-2xl font-black">24/7</div>
                            <div class="text-xs text-indigo-200 font-medium">Available</div>
                        </div>
                        <div class="text-center bg-white bg-opacity-10 backdrop-blur-sm rounded-xl py-3 px-2 border border-white border-opacity-20">
                            <div class="text-2xl font-black">100%</div>
                            <div class="text-xs text-indigo-200 font-medium">Uptime</div>
                        </div>
                        <div class="text-center bg-white bg-opacity-10 backdrop-blur-sm rounded-xl py-3 px-2 border border-white border-opacity-20">
                            <div class="text-2xl font-black"><i class="fas fa-shield-alt"></i></div>
                            <div class="text-xs text-indigo-200 font-medium">Secured</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- System Stats Grid -->
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">

        <div class="stat-card rounded-3xl shadow-xl p-6 card-hover border-l-4 border-blue-500 animate-fade-in-up delay-100">
            <div class="flex items-center justify-between mb-6">
                <div class="w-16 h-16 bg-gradient-to-br from-blue-500 to-blue-600 rounded-2xl flex items-center justify-center shadow-lg icon-bounce">
                    <i class="fas fa-shopping-bag text-white text-2xl"></i>
                </div>
                <div class="text-right">
                    <p class="text-gray-500 text-xs font-bold uppercase tracking-wider mb-1">Total Orders</p>
                    <p class="text-4xl font-black text-gray-800">-</p>
                    <p class="text-xs text-blue-600 font-semibold mt-1">All Time</p>
                </div>
            </div>
            <a href="/orders/admin/all" class="flex items-center justify-between text-blue-600 text-sm font-bold hover:text-blue-700 transition group bg-blue-50 rounded-xl px-4 py-3 hover:bg-blue-100">
                <span>Manage Orders</span>
                <i class="fas fa-arrow-right transform group-hover:translate-x-2 transition-transform"></i>
            </a>
        </div>

        <div class="stat-card rounded-3xl shadow-xl p-6 card-hover border-l-4 border-green-500 animate-fade-in-up delay-200">
            <div class="flex items-center justify-between mb-6">
                <div class="w-16 h-16 bg-gradient-to-br from-green-500 to-green-600 rounded-2xl flex items-center justify-center shadow-lg icon-bounce">
                    <i class="fas fa-credit-card text-white text-2xl"></i>
                </div>
                <div class="text-right">
                    <p class="text-gray-500 text-xs font-bold uppercase tracking-wider mb-1">Total Payments</p>
                    <p class="text-4xl font-black text-gray-800">-</p>
                    <p class="text-xs text-green-600 font-semibold mt-1">Processed</p>
                </div>
            </div>
            <a href="/payments/admin/all" class="flex items-center justify-between text-green-600 text-sm font-bold hover:text-green-700 transition group bg-green-50 rounded-xl px-4 py-3 hover:bg-green-100">
                <span>View Payments</span>
                <i class="fas fa-arrow-right transform group-hover:translate-x-2 transition-transform"></i>
            </a>
        </div>

        <div class="stat-card rounded-3xl shadow-xl p-6 card-hover border-l-4 border-orange-500 animate-fade-in-up delay-300">
            <div class="flex items-center justify-between mb-6">
                <div class="w-16 h-16 bg-gradient-to-br from-orange-500 to-orange-600 rounded-2xl flex items-center justify-center shadow-lg icon-bounce">
                    <i class="fas fa-undo-alt text-white text-2xl"></i>
                </div>
                <div class="text-right">
                    <p class="text-gray-500 text-xs font-bold uppercase tracking-wider mb-1">Refund Requests</p>
                    <p class="text-4xl font-black text-gray-800">-</p>
                    <p class="text-xs text-orange-600 font-semibold mt-1">Pending</p>
                </div>
            </div>
            <a href="/refunds/admin/all" class="flex items-center justify-between text-orange-600 text-sm font-bold hover:text-orange-700 transition group bg-orange-50 rounded-xl px-4 py-3 hover:bg-orange-100">
                <span>Review Refunds</span>
                <i class="fas fa-arrow-right transform group-hover:translate-x-2 transition-transform"></i>
            </a>
        </div>

        <div class="stat-card rounded-3xl shadow-xl p-6 card-hover border-l-4 border-purple-500 animate-fade-in-up delay-400">
            <div class="flex items-center justify-between mb-6">
                <div class="w-16 h-16 bg-gradient-to-br from-purple-500 to-purple-600 rounded-2xl flex items-center justify-center shadow-lg icon-bounce">
                    <i class="fas fa-users text-white text-2xl"></i>
                </div>
                <div class="text-right">
                    <p class="text-gray-500 text-xs font-bold uppercase tracking-wider mb-1">Total Users</p>
                    <p class="text-4xl font-black text-gray-800">-</p>
                    <p class="text-xs text-purple-600 font-semibold mt-1">Registered</p>
                </div>
            </div>
            <a href="/admin/users" class="flex items-center justify-between text-purple-600 text-sm font-bold hover:text-purple-700 transition group bg-purple-50 rounded-xl px-4 py-3 hover:bg-purple-100">
                <span>Manage Users</span>
                <i class="fas fa-arrow-right transform group-hover:translate-x-2 transition-transform"></i>
            </a>
        </div>

    </div>

    <!-- Management Sections -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">

        <!-- Orders Management -->
        <div class="section-card rounded-3xl shadow-2xl overflow-hidden card-hover group animate-fade-in-up delay-500">
            <div class="h-56 bg-gradient-to-br from-blue-500 via-blue-600 to-blue-700 flex items-center justify-center relative overflow-hidden">
                <div class="absolute inset-0 bg-black opacity-0 group-hover:opacity-20 transition-opacity duration-300"></div>
                <i class="fas fa-boxes text-white text-7xl icon-glow relative z-10 transform group-hover:scale-125 group-hover:rotate-12 transition-all duration-300"></i>
                <div class="absolute top-6 right-6 w-24 h-24 bg-white opacity-10 rounded-full animate-float"></div>
                <div class="absolute bottom-6 left-6 w-20 h-20 bg-white opacity-10 rounded-full animate-float" style="animation-delay: 1s;"></div>
                <div class="absolute top-1/2 left-1/2 w-32 h-32 bg-white opacity-5 rounded-full transform -translate-x-1/2 -translate-y-1/2"></div>
            </div>
            <div class="p-8">
                <div class="flex items-center justify-between mb-3">
                    <h3 class="text-2xl font-black text-gray-800">Orders Management</h3>
                    <span class="text-xs bg-blue-100 text-blue-700 px-3 py-1.5 rounded-full font-bold">Active</span>
                </div>
                <p class="text-gray-600 text-sm mb-6 leading-relaxed">View, track, and update order statuses with real-time monitoring</p>
                <a href="/orders/admin/all" class="inline-flex items-center justify-center w-full px-6 py-4 bg-gradient-to-r from-blue-600 to-blue-700 text-white rounded-2xl hover:from-blue-700 hover:to-blue-800 transition-all font-bold shadow-lg hover:shadow-2xl transform hover:-translate-y-1">
                    Manage Orders
                    <i class="fas fa-arrow-right ml-3"></i>
                </a>
            </div>
        </div>

        <!-- Payments Management -->
        <div class="section-card rounded-3xl shadow-2xl overflow-hidden card-hover group animate-fade-in-up delay-600">
            <div class="h-56 bg-gradient-to-br from-green-500 via-green-600 to-green-700 flex items-center justify-center relative overflow-hidden">
                <div class="absolute inset-0 bg-black opacity-0 group-hover:opacity-20 transition-opacity duration-300"></div>
                <i class="fas fa-money-bill-wave text-white text-7xl icon-glow relative z-10 transform group-hover:scale-125 group-hover:rotate-12 transition-all duration-300"></i>
                <div class="absolute top-6 right-6 w-24 h-24 bg-white opacity-10 rounded-full animate-float"></div>
                <div class="absolute bottom-6 left-6 w-20 h-20 bg-white opacity-10 rounded-full animate-float" style="animation-delay: 1s;"></div>
                <div class="absolute top-1/2 left-1/2 w-32 h-32 bg-white opacity-5 rounded-full transform -translate-x-1/2 -translate-y-1/2"></div>
            </div>
            <div class="p-8">
                <div class="flex items-center justify-between mb-3">
                    <h3 class="text-2xl font-black text-gray-800">Payments Management</h3>
                    <span class="text-xs bg-green-100 text-green-700 px-3 py-1.5 rounded-full font-bold">Active</span>
                </div>
                <p class="text-gray-600 text-sm mb-6 leading-relaxed">Approve or reject payment transactions securely and efficiently</p>
                <a href="/payments/admin/all" class="inline-flex items-center justify-center w-full px-6 py-4 bg-gradient-to-r from-green-600 to-green-700 text-white rounded-2xl hover:from-green-700 hover:to-green-800 transition-all font-bold shadow-lg hover:shadow-2xl transform hover:-translate-y-1">
                    Manage Payments
                    <i class="fas fa-arrow-right ml-3"></i>
                </a>
            </div>
        </div>

        <!-- Refunds Management -->
        <div class="section-card rounded-3xl shadow-2xl overflow-hidden card-hover group animate-fade-in-up delay-700">
            <div class="h-56 bg-gradient-to-br from-orange-500 via-orange-600 to-orange-700 flex items-center justify-center relative overflow-hidden">
                <div class="absolute inset-0 bg-black opacity-0 group-hover:opacity-20 transition-opacity duration-300"></div>
                <i class="fas fa-exchange-alt text-white text-7xl icon-glow relative z-10 transform group-hover:scale-125 group-hover:rotate-12 transition-all duration-300"></i>
                <div class="absolute top-6 right-6 w-24 h-24 bg-white opacity-10 rounded-full animate-float"></div>
                <div class="absolute bottom-6 left-6 w-20 h-20 bg-white opacity-10 rounded-full animate-float" style="animation-delay: 1s;"></div>
                <div class="absolute top-1/2 left-1/2 w-32 h-32 bg-white opacity-5 rounded-full transform -translate-x-1/2 -translate-y-1/2"></div>
            </div>
            <div class="p-8">
                <div class="flex items-center justify-between mb-3">
                    <h3 class="text-2xl font-black text-gray-800">Refunds Management</h3>
                    <span class="text-xs bg-orange-100 text-orange-700 px-3 py-1.5 rounded-full font-bold">Active</span>
                </div>
                <p class="text-gray-600 text-sm mb-6 leading-relaxed">Process and track refund requests from users seamlessly</p>
                <a href="/refunds/admin/all" class="inline-flex items-center justify-center w-full px-6 py-4 bg-gradient-to-r from-orange-600 to-orange-700 text-white rounded-2xl hover:from-orange-700 hover:to-orange-800 transition-all font-bold shadow-lg hover:shadow-2xl transform hover:-translate-y-1">
                    Manage Refunds
                    <i class="fas fa-arrow-right ml-3"></i>
                </a>
            </div>
        </div>

        <!-- Products Management -->
        <div class="section-card rounded-3xl shadow-2xl overflow-hidden card-hover group animate-fade-in-up delay-500">
            <div class="h-56 bg-gradient-to-br from-yellow-500 via-yellow-600 to-yellow-700 flex items-center justify-center relative overflow-hidden">
                <div class="absolute inset-0 bg-black opacity-0 group-hover:opacity-20 transition-opacity duration-300"></div>
                <i class="fas fa-apple-alt text-white text-7xl icon-glow relative z-10 transform group-hover:scale-125 group-hover:rotate-12 transition-all duration-300"></i>
                <div class="absolute top-6 right-6 w-24 h-24 bg-white opacity-10 rounded-full animate-float"></div>
                <div class="absolute bottom-6 left-6 w-20 h-20 bg-white opacity-10 rounded-full animate-float" style="animation-delay: 1s;"></div>
                <div class="absolute top-1/2 left-1/2 w-32 h-32 bg-white opacity-5 rounded-full transform -translate-x-1/2 -translate-y-1/2"></div>
            </div>
            <div class="p-8">
                <div class="flex items-center justify-between mb-3">
                    <h3 class="text-2xl font-black text-gray-800">Products Management</h3>
                    <span class="text-xs bg-yellow-100 text-yellow-700 px-3 py-1.5 rounded-full font-bold">Active</span>
                </div>
                <p class="text-gray-600 text-sm mb-6 leading-relaxed">Add, edit, and manage product inventory with ease</p>
                <a href="/products" class="inline-flex items-center justify-center w-full px-6 py-4 bg-gradient-to-r from-yellow-600 to-yellow-700 text-white rounded-2xl hover:from-yellow-700 hover:to-yellow-800 transition-all font-bold shadow-lg hover:shadow-2xl transform hover:-translate-y-1">
                    Manage Products
                    <i class="fas fa-arrow-right ml-3"></i>
                </a>
            </div>
        </div>

        <!-- Users Management -->
        <div class="section-card rounded-3xl shadow-2xl overflow-hidden card-hover group animate-fade-in-up delay-600">
            <div class="h-56 bg-gradient-to-br from-purple-500 via-purple-600 to-purple-700 flex items-center justify-center relative overflow-hidden">
                <div class="absolute inset-0 bg-black opacity-0 group-hover:opacity-20 transition-opacity duration-300"></div>
                <i class="fas fa-user-shield text-white text-7xl icon-glow relative z-10 transform group-hover:scale-125 group-hover:rotate-12 transition-all duration-300"></i>
                <div class="absolute top-6 right-6 w-24 h-24 bg-white opacity-10 rounded-full animate-float"></div>
                <div class="absolute bottom-6 left-6 w-20 h-20 bg-white opacity-10 rounded-full animate-float" style="animation-delay: 1s;"></div>
                <div class="absolute top-1/2 left-1/2 w-32 h-32 bg-white opacity-5 rounded-full transform -translate-x-1/2 -translate-y-1/2"></div>
            </div>
            <div class="p-8">
                <div class="flex items-center justify-between mb-3">
                    <h3 class="text-2xl font-black text-gray-800">Users Management</h3>
                    <span class="text-xs bg-purple-100 text-purple-700 px-3 py-1.5 rounded-full font-bold">Active</span>
                </div>
                <p class="text-gray-600 text-sm mb-6 leading-relaxed">Manage user accounts and permissions effectively</p>
                <a href="/admin/users" class="inline-flex items-center justify-center w-full px-6 py-4 bg-gradient-to-r from-purple-600 to-purple-700 text-white rounded-2xl hover:from-purple-700 hover:to-purple-800 transition-all font-bold shadow-lg hover:shadow-2xl transform hover:-translate-y-1">
                    Manage Users
                    <i class="fas fa-arrow-right ml-3"></i>
                </a>
            </div>
        </div>

    </div>

    <!-- Admin Info Section -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">

        <!-- Quick Actions -->
        <div class="section-card rounded-3xl shadow-2xl p-8 card-hover animate-fade-in-up delay-800">
            <div class="flex items-center mb-8">
                <div class="w-14 h-14 bg-gradient-to-br from-yellow-400 to-orange-500 rounded-2xl flex items-center justify-center mr-4 shadow-lg">
                    <i class="fas fa-bolt text-white text-2xl"></i>
                </div>
                <h3 class="text-3xl font-black text-gray-800">Quick Actions</h3>
            </div>
            <div class="space-y-4">
                <a href="/products/add" class="quick-action-item block bg-gradient-to-r from-blue-50 to-blue-100 hover:from-blue-100 hover:to-blue-200 text-blue-700 rounded-2xl p-5 transition-all transform hover:scale-105 shadow-md hover:shadow-xl border border-blue-200">
                    <div class="flex items-center">
                        <div class="w-12 h-12 bg-blue-600 rounded-xl flex items-center justify-center mr-4 shadow-md">
                            <i class="fas fa-plus-circle text-white text-xl"></i>
                        </div>
                        <div>
                            <p class="font-bold text-lg">Add New Product</p>
                            <p class="text-xs text-blue-600 font-medium">Expand your inventory</p>
                        </div>
                    </div>
                </a>
                <a href="/payments/admin/all" class="quick-action-item block bg-gradient-to-r from-green-50 to-green-100 hover:from-green-100 hover:to-green-200 text-green-700 rounded-2xl p-5 transition-all transform hover:scale-105 shadow-md hover:shadow-xl border border-green-200">
                    <div class="flex items-center">
                        <div class="w-12 h-12 bg-green-600 rounded-xl flex items-center justify-center mr-4 shadow-md">
                            <i class="fas fa-check-circle text-white text-xl"></i>
                        </div>
                        <div>
                            <p class="font-bold text-lg">Review Pending Payments</p>
                            <p class="text-xs text-green-600 font-medium">Process transactions</p>
                        </div>
                    </div>
                </a>
                <a href="/refunds/admin/all" class="quick-action-item block bg-gradient-to-r from-orange-50 to-orange-100 hover:from-orange-100 hover:to-orange-200 text-orange-700 rounded-2xl p-5 transition-all transform hover:scale-105 shadow-md hover:shadow-xl border border-orange-200">
                    <div class="flex items-center">
                        <div class="w-12 h-12 bg-orange-600 rounded-xl flex items-center justify-center mr-4 shadow-md">
                            <i class="fas fa-exclamation-circle text-white text-xl"></i>
                        </div>
                        <div>
                            <p class="font-bold text-lg">Review Refund Requests</p>
                            <p class="text-xs text-orange-600 font-medium">Handle customer refunds</p>
                        </div>
                    </div>
                </a>
                <a href="/orders/admin/all" class="quick-action-item block bg-gradient-to-r from-purple-50 to-purple-100 hover:from-purple-100 hover:to-purple-200 text-purple-700 rounded-2xl p-5 transition-all transform hover:scale-105 shadow-md hover:shadow-xl border border-purple-200">
                    <div class="flex items-center">
                        <div class="w-12 h-12 bg-purple-600 rounded-xl flex items-center justify-center mr-4 shadow-md">
                            <i class="fas fa-truck text-white text-xl"></i>
                        </div>
                        <div>
                            <p class="font-bold text-lg">Update Order Status</p>
                            <p class="text-xs text-purple-600 font-medium">Track deliveries</p>
                        </div>
                    </div>
                </a>
            </div>
        </div>

        <!-- System Info -->
        <div class="section-card rounded-3xl shadow-2xl p-8 card-hover animate-fade-in-up delay-800">
            <div class="flex items-center mb-8">
                <div class="w-14 h-14 bg-gradient-to-br from-blue-400 to-indigo-500 rounded-2xl flex items-center justify-center mr-4 shadow-lg">
                    <i class="fas fa-info-circle text-white text-2xl"></i>
                </div>
                <h3 class="text-3xl font-black text-gray-800">System Information</h3>
            </div>
            <div class="space-y-4">
                <div class="flex justify-between items-center p-5 bg-gradient-to-r from-gray-50 to-gray-100 rounded-2xl shadow-sm border border-gray-200">
                    <div class="flex items-center">
                        <div class="w-3 h-3 bg-green-500 rounded-full mr-4 animate-pulse status-indicator"></div>
                        <span class="font-bold text-gray-800 text-base">Admin Status</span>
                    </div>
                    <span class="text-green-700 font-black bg-green-100 px-4 py-2 rounded-xl text-sm shadow-sm">Active</span>
                </div>
                <div class="flex justify-between items-center p-5 bg-gradient-to-r from-gray-50 to-gray-100 rounded-2xl shadow-sm border border-gray-200">
                    <div class="flex items-center">
                        <div class="w-3 h-3 bg-blue-500 rounded-full mr-4 shadow-sm"></div>
                        <span class="font-bold text-gray-800 text-base">Access Level</span>
                    </div>
                    <span class="text-blue-700 font-black bg-blue-100 px-4 py-2 rounded-xl text-sm shadow-sm">Full Control</span>
                </div>
                <div class="flex justify-between items-center p-5 bg-gradient-to-r from-gray-50 to-gray-100 rounded-2xl shadow-sm border border-gray-200">
                    <div class="flex items-center">
                        <div class="w-3 h-3 bg-purple-500 rounded-full mr-4 shadow-sm"></div>
                        <span class="font-bold text-gray-800 text-base">Last Login</span>
                    </div>
                    <span class="text-gray-700 font-bold">Today</span>
                </div>
                <div class="flex justify-between items-center p-5 bg-gradient-to-r from-gray-50 to-gray-100 rounded-2xl shadow-sm border border-gray-200">
                    <div class="flex items-center">
                        <div class="w-3 h-3 bg-indigo-500 rounded-full mr-4 shadow-sm"></div>
                        <span class="font-bold text-gray-800 text-base">Profile</span>
                    </div>
                    <a href="/profile" class="text-blue-600 hover:text-blue-700 font-bold hover:underline flex items-center group">
                        View Profile
                        <i class="fas fa-external-link-alt ml-2 text-xs transform group-hover:translate-x-1 group-hover:-translate-y-1 transition-transform"></i>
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
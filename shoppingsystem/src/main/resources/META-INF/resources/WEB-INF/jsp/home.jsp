<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Food Ordering - Home</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }

        .slide {
            display: none;
            animation: fadeIn 1s ease-in-out;
        }

        .slide.active {
            display: block;
        }

        .animate-slide-in {
            animation: slideIn 0.8s ease-out forwards;
        }

        .animate-float {
            animation: float 3s ease-in-out infinite;
        }

        .card-hover {
            transition: all 0.3s ease;
        }

        .card-hover:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
        }

        .gradient-bg {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .gradient-overlay {
            background: linear-gradient(to bottom, rgba(0,0,0,0.4), rgba(0,0,0,0.6));
        }

        html {
            scroll-behavior: smooth;
        }

        .feature-card {
            transition: all 0.3s ease;
            opacity: 0;
            transform: translateY(20px);
        }

        .feature-card.visible {
            opacity: 1;
            transform: translateY(0);
        }

        @keyframes slideLeft {
            0% { transform: translateX(0); }
            100% { transform: translateX(-100%); }
        }

        .testimonial-slider {
            animation: slideLeft 30s linear infinite;
        }

        .testimonial-slider:hover {
            animation-play-state: paused;
        }

        .testimonial-card {
            min-width: 350px;
            transition: all 0.3s ease;
        }

        .testimonial-card:hover {
            transform: translateY(-5px) scale(1.02);
        }

        @keyframes shine {
            0% { left: -100%; }
            100% { left: 100%; }
        }

        .shine-effect {
            position: relative;
            overflow: hidden;
        }

        .shine-effect::after {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            animation: shine 3s infinite;
        }
    </style>
</head>
<body class="bg-gray-50">
<%@ include file="header.jsp" %>
    <!-- Full Screen Banner with Slideshow -->
    <section id="banner" class="relative h-screen w-full overflow-hidden">
        <!-- Slide 1 -->
        <div class="slide active absolute inset-0">
            <img src="https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=1920&h=1080&fit=crop"
                 alt="Shopping Store" class="w-full h-full object-cover">
            <div class="gradient-overlay absolute inset-0"></div>
        </div>

        <!-- Slide 2 -->
        <div class="slide absolute inset-0">
            <img src="https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=1920&h=1080&fit=crop"
                 alt="Shopping Bags" class="w-full h-full object-cover">
            <div class="gradient-overlay absolute inset-0"></div>
        </div>

        <!-- Slide 3 -->
        <div class="slide absolute inset-0">
            <img src="https://images.unsplash.com/photo-1555421689-d68471e189f2?w=1920&h=1080&fit=crop"
                 alt="Online Shopping" class="w-full h-full object-cover">
            <div class="gradient-overlay absolute inset-0"></div>
        </div>

        <!-- Slide 4 -->
        <div class="slide absolute inset-0">
            <img src="https://images.unsplash.com/photo-1483985988355-763728e1935b?w=1920&h=1080&fit=crop"
                 alt="Fashion Shopping" class="w-full h-full object-cover">
            <div class="gradient-overlay absolute inset-0"></div>
        </div>

        <!-- Banner Content -->
        <div class="absolute inset-0 flex flex-col items-center justify-center text-white z-10">
            <h1 class="text-6xl md:text-8xl font-bold mb-6 animate-slide-in text-center px-4">
                Shop Smarter,<br/>Live Better
            </h1>
            <p class="text-xl md:text-2xl mb-12 animate-slide-in text-center px-4" style="animation-delay: 0.2s;">
                Discover endless possibilities with our curated collection
            </p>
            <a href="#main-content"
               class="bg-orange-500 hover:bg-orange-600 text-white px-12 py-4 rounded-full text-xl font-semibold transition-all duration-300 transform hover:scale-110 shadow-2xl animate-slide-in"
               style="animation-delay: 0.4s;">
                Get Started
            </a>
        </div>

        <!-- Scroll Indicator -->
        <div class="absolute bottom-10 left-1/2 transform -translate-x-1/2 animate-bounce z-10">
            <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 14l-7 7m0 0l-7-7m7 7V3"></path>
            </svg>
        </div>
    </section>

    <!-- Main Content Section -->
    <section id="main-content" class="py-20 px-4 md:px-8 lg:px-16">
        <div class="max-w-7xl mx-auto">

            <!-- Main Action Cards -->
            <div class="mb-20">
                <h2 class="text-4xl md:text-5xl font-bold text-center mb-4 text-gray-800">
                    Your Shopping Journey Starts Here
                </h2>
                <p class="text-center text-gray-600 text-lg mb-12">
                    Everything you need, all in one place
                </p>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                    <!-- Food Items Card -->
                    <a href="/products/user/list" class="card-hover bg-white rounded-2xl shadow-lg overflow-hidden group relative">
                        <div class="absolute inset-0 bg-gradient-to-br from-blue-500 to-purple-600 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative bg-gradient-to-br from-blue-400 via-blue-500 to-indigo-600 h-48 flex items-center justify-center overflow-hidden">
                            <div class="absolute inset-0 bg-white opacity-10 transform -skew-y-6"></div>
                            <svg class="w-24 h-24 text-white animate-float relative z-10" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"></path>
                            </svg>
                        </div>
                        <div class="p-6 relative z-10 bg-white group-hover:bg-opacity-95 transition-all duration-300">
                            <div class="flex items-center justify-between mb-3">
                                <h3 class="text-2xl font-bold text-gray-800 group-hover:text-blue-600 transition-colors duration-300">Browse Products</h3>
                                <svg class="w-6 h-6 text-gray-400 group-hover:text-blue-600 transform group-hover:translate-x-1 transition-all duration-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path>
                                </svg>
                            </div>
                            <p class="text-gray-600">Explore thousands of quality products across all categories</p>
                        </div>
                    </a>

                    <!-- My Cart Card -->
                    <a href="/cart" class="card-hover bg-white rounded-2xl shadow-lg overflow-hidden group relative">
                        <div class="absolute inset-0 bg-gradient-to-br from-green-500 to-teal-600 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative bg-gradient-to-br from-emerald-400 via-green-500 to-teal-600 h-48 flex items-center justify-center overflow-hidden">
                            <div class="absolute inset-0 bg-white opacity-10 transform skew-y-6"></div>
                            <svg class="w-24 h-24 text-white animate-float relative z-10" style="animation-delay: 0.2s;" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z"></path>
                            </svg>
                        </div>
                        <div class="p-6 relative z-10 bg-white group-hover:bg-opacity-95 transition-all duration-300">
                            <div class="flex items-center justify-between mb-3">
                                <h3 class="text-2xl font-bold text-gray-800 group-hover:text-green-600 transition-colors duration-300">Shopping Cart</h3>
                                <svg class="w-6 h-6 text-gray-400 group-hover:text-green-600 transform group-hover:translate-x-1 transition-all duration-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path>
                                </svg>
                            </div>
                            <p class="text-gray-600">Review your selections and complete your purchase securely</p>
                        </div>
                    </a>

                    <!-- My Orders Card -->
                    <a href="/orders" class="card-hover bg-white rounded-2xl shadow-lg overflow-hidden group relative">
                        <div class="absolute inset-0 bg-gradient-to-br from-orange-500 to-red-600 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                        <div class="relative bg-gradient-to-br from-orange-400 via-orange-500 to-pink-600 h-48 flex items-center justify-center overflow-hidden">
                            <div class="absolute inset-0 bg-white opacity-10 transform -skew-y-3"></div>
                            <svg class="w-24 h-24 text-white animate-float relative z-10" style="animation-delay: 0.4s;" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"></path>
                            </svg>
                        </div>
                        <div class="p-6 relative z-10 bg-white group-hover:bg-opacity-95 transition-all duration-300">
                            <div class="flex items-center justify-between mb-3">
                                <h3 class="text-2xl font-bold text-gray-800 group-hover:text-orange-600 transition-colors duration-300">Order History</h3>
                                <svg class="w-6 h-6 text-gray-400 group-hover:text-orange-600 transform group-hover:translate-x-1 transition-all duration-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path>
                                </svg>
                            </div>
                            <p class="text-gray-600">Track your orders and manage your purchase history</p>
                        </div>
                    </a>
                </div>
            </div>

            <!-- Why Choose Us Section -->
            <div class="mb-20">
                <h2 class="text-4xl md:text-5xl font-bold text-center mb-4 text-gray-800">
                    Why Shop With Us?
                </h2>
                <p class="text-center text-gray-600 text-lg mb-12">
                    Experience the future of online shopping
                </p>

                <div class="grid grid-cols-1 md:grid-cols-4 gap-6">
                    <div class="feature-card text-center p-8 bg-white rounded-2xl shadow-lg hover:shadow-2xl transition-shadow duration-300 border-2 border-transparent hover:border-purple-200">
                        <div class="relative">
                            <div class="absolute inset-0 bg-purple-400 rounded-full blur-xl opacity-20 animate-pulse"></div>
                            <div class="relative bg-gradient-to-br from-purple-400 to-purple-600 w-20 h-20 rounded-full flex items-center justify-center mx-auto mb-4 shadow-lg">
                                <svg class="w-10 h-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path>
                                </svg>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold mb-3 text-gray-800">Lightning Fast</h3>
                        <p class="text-gray-600">Swift delivery to your doorstep with real-time tracking</p>
                    </div>

                    <div class="feature-card text-center p-8 bg-white rounded-2xl shadow-lg hover:shadow-2xl transition-shadow duration-300 border-2 border-transparent hover:border-green-200">
                        <div class="relative">
                            <div class="absolute inset-0 bg-green-400 rounded-full blur-xl opacity-20 animate-pulse"></div>
                            <div class="relative bg-gradient-to-br from-green-400 to-green-600 w-20 h-20 rounded-full flex items-center justify-center mx-auto mb-4 shadow-lg">
                                <svg class="w-10 h-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
                                </svg>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold mb-3 text-gray-800">Secure Shopping</h3>
                        <p class="text-gray-600">Your data protected with industry-leading security</p>
                    </div>

                    <div class="feature-card text-center p-8 bg-white rounded-2xl shadow-lg hover:shadow-2xl transition-shadow duration-300 border-2 border-transparent hover:border-blue-200">
                        <div class="relative">
                            <div class="absolute inset-0 bg-blue-400 rounded-full blur-xl opacity-20 animate-pulse"></div>
                            <div class="relative bg-gradient-to-br from-blue-400 to-blue-600 w-20 h-20 rounded-full flex items-center justify-center mx-auto mb-4 shadow-lg">
                                <svg class="w-10 h-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                </svg>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold mb-3 text-gray-800">Best Value</h3>
                        <p class="text-gray-600">Unbeatable prices with exclusive deals daily</p>
                    </div>

                    <div class="feature-card text-center p-8 bg-white rounded-2xl shadow-lg hover:shadow-2xl transition-shadow duration-300 border-2 border-transparent hover:border-orange-200">
                        <div class="relative">
                            <div class="absolute inset-0 bg-orange-400 rounded-full blur-xl opacity-20 animate-pulse"></div>
                            <div class="relative bg-gradient-to-br from-orange-400 to-orange-600 w-20 h-20 rounded-full flex items-center justify-center mx-auto mb-4 shadow-lg">
                                <svg class="w-10 h-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M14.828 14.828a4 4 0 01-5.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                </svg>
                            </div>
                        </div>
                        <h3 class="text-xl font-bold mb-3 text-gray-800">24/7 Support</h3>
                        <p class="text-gray-600">Always here to help with your shopping needs</p>
                    </div>
                </div>
            </div>

            <!-- Customer Feedback Section -->
            <div class="mb-20">
                <h2 class="text-4xl md:text-5xl font-bold text-center mb-4 text-gray-800">
                    What Our Customers Say
                </h2>
                <p class="text-center text-gray-600 text-lg mb-12">
                    Real stories from real shoppers who love our service
                </p>

                <!-- Statistics Banner -->
                <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-12">
                    <div class="feature-card bg-gradient-to-br from-blue-500 to-blue-600 rounded-2xl p-6 text-center text-white shadow-xl shine-effect">
                        <div class="text-5xl font-bold mb-2">50K+</div>
                        <div class="text-blue-100 text-lg">Happy Customers</div>
                    </div>
                    <div class="feature-card bg-gradient-to-br from-green-500 to-green-600 rounded-2xl p-6 text-center text-white shadow-xl shine-effect">
                        <div class="text-5xl font-bold mb-2">4.9★</div>
                        <div class="text-green-100 text-lg">Average Rating</div>
                    </div>
                    <div class="feature-card bg-gradient-to-br from-purple-500 to-purple-600 rounded-2xl p-6 text-center text-white shadow-xl shine-effect">
                        <div class="text-5xl font-bold mb-2">98%</div>
                        <div class="text-purple-100 text-lg">Satisfaction Rate</div>
                    </div>
                    <div class="feature-card bg-gradient-to-br from-orange-500 to-orange-600 rounded-2xl p-6 text-center text-white shadow-xl shine-effect">
                        <div class="text-5xl font-bold mb-2">15K+</div>
                        <div class="text-orange-100 text-lg">5-Star Reviews</div>
                    </div>
                </div>

                <!-- Testimonials Slider -->
                <div class="relative overflow-hidden rounded-3xl bg-gradient-to-r from-gray-50 to-gray-100 py-12 px-4">
                    <div class="absolute top-0 left-0 w-full h-2 bg-gradient-to-r from-blue-500 via-purple-500 to-pink-500"></div>

                    <div class="flex gap-6 testimonial-slider">
                        <!-- Testimonial 1 -->
                        <div class="testimonial-card bg-white rounded-2xl shadow-lg p-8 border-2 border-transparent hover:border-blue-300">
                            <div class="flex items-center mb-6">
                                <div class="w-16 h-16 rounded-full bg-gradient-to-br from-blue-400 to-blue-600 flex items-center justify-center text-white text-2xl font-bold shadow-lg">
                                    S
                                </div>
                                <div class="ml-4">
                                    <h4 class="text-lg font-bold text-gray-800">Sarah Johnson</h4>
                                    <div class="flex text-yellow-400">
                                        <span>★★★★★</span>
                                    </div>
                                </div>
                            </div>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                "Absolutely love the shopping experience! Fast delivery, quality products, and amazing customer service. I've been a loyal customer for over 2 years now!"
                            </p>
                            <div class="text-sm text-gray-400">Verified Purchase - 2 days ago</div>
                        </div>

                        <!-- Testimonial 2 -->
                        <div class="testimonial-card bg-white rounded-2xl shadow-lg p-8 border-2 border-transparent hover:border-green-300">
                            <div class="flex items-center mb-6">
                                <div class="w-16 h-16 rounded-full bg-gradient-to-br from-green-400 to-green-600 flex items-center justify-center text-white text-2xl font-bold shadow-lg">
                                    M
                                </div>
                                <div class="ml-4">
                                    <h4 class="text-lg font-bold text-gray-800">Michael Chen</h4>
                                    <div class="flex text-yellow-400">
                                        <span>★★★★★</span>
                                    </div>
                                </div>
                            </div>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                "The best online shopping platform I've used! Products always arrive in perfect condition and the prices are unbeatable. Highly recommend to everyone!"
                            </p>
                            <div class="text-sm text-gray-400">Verified Purchase - 5 days ago</div>
                        </div>

                        <!-- Testimonial 3 -->
                        <div class="testimonial-card bg-white rounded-2xl shadow-lg p-8 border-2 border-transparent hover:border-purple-300">
                            <div class="flex items-center mb-6">
                                <div class="w-16 h-16 rounded-full bg-gradient-to-br from-purple-400 to-purple-600 flex items-center justify-center text-white text-2xl font-bold shadow-lg">
                                    E
                                </div>
                                <div class="ml-4">
                                    <h4 class="text-lg font-bold text-gray-800">Emily Rodriguez</h4>
                                    <div class="flex text-yellow-400">
                                        <span>★★★★★</span>
                                    </div>
                                </div>
                            </div>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                "Outstanding service from start to finish! The tracking system is amazing and customer support resolved my query within minutes. Will definitely shop again!"
                            </p>
                            <div class="text-sm text-gray-400">Verified Purchase - 1 week ago</div>
                        </div>

                        <!-- Testimonial 4 -->
                        <div class="testimonial-card bg-white rounded-2xl shadow-lg p-8 border-2 border-transparent hover:border-orange-300">
                            <div class="flex items-center mb-6">
                                <div class="w-16 h-16 rounded-full bg-gradient-to-br from-orange-400 to-orange-600 flex items-center justify-center text-white text-2xl font-bold shadow-lg">
                                    D
                                </div>
                                <div class="ml-4">
                                    <h4 class="text-lg font-bold text-gray-800">David Thompson</h4>
                                    <div class="flex text-yellow-400">
                                        <span>★★★★★</span>
                                    </div>
                                </div>
                            </div>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                "Impressed by the product quality and packaging. Everything arrived exactly as described. This is now my go-to shopping destination!"
                            </p>
                            <div class="text-sm text-gray-400">Verified Purchase - 3 days ago</div>
                        </div>

                        <!-- Testimonial 5 -->
                        <div class="testimonial-card bg-white rounded-2xl shadow-lg p-8 border-2 border-transparent hover:border-pink-300">
                            <div class="flex items-center mb-6">
                                <div class="w-16 h-16 rounded-full bg-gradient-to-br from-pink-400 to-pink-600 flex items-center justify-center text-white text-2xl font-bold shadow-lg">
                                    L
                                </div>
                                <div class="ml-4">
                                    <h4 class="text-lg font-bold text-gray-800">Lisa Anderson</h4>
                                    <div class="flex text-yellow-400">
                                        <span>★★★★★</span>
                                    </div>
                                </div>
                            </div>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                "Five stars all the way! The user interface is intuitive, checkout is smooth, and the delivery was faster than expected. Couldn't ask for more!"
                            </p>
                            <div class="text-sm text-gray-400">Verified Purchase - 4 days ago</div>
                        </div>

                        <!-- Testimonial 6 -->
                        <div class="testimonial-card bg-white rounded-2xl shadow-lg p-8 border-2 border-transparent hover:border-indigo-300">
                            <div class="flex items-center mb-6">
                                <div class="w-16 h-16 rounded-full bg-gradient-to-br from-indigo-400 to-indigo-600 flex items-center justify-center text-white text-2xl font-bold shadow-lg">
                                    J
                                </div>
                                <div class="ml-4">
                                    <h4 class="text-lg font-bold text-gray-800">James Wilson</h4>
                                    <div class="flex text-yellow-400">
                                        <span>★★★★★</span>
                                    </div>
                                </div>
                            </div>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                "Exceptional value for money! Great deals, genuine products, and hassle-free returns. Shopping here has been a game-changer for me!"
                            </p>
                            <div class="text-sm text-gray-400">Verified Purchase - 1 week ago</div>
                        </div>

                        <!-- Duplicate testimonials for continuous scroll -->
                        <!-- Testimonial 1 Duplicate -->
                        <div class="testimonial-card bg-white rounded-2xl shadow-lg p-8 border-2 border-transparent hover:border-blue-300">
                            <div class="flex items-center mb-6">
                                <div class="w-16 h-16 rounded-full bg-gradient-to-br from-blue-400 to-blue-600 flex items-center justify-center text-white text-2xl font-bold shadow-lg">
                                    S
                                </div>
                                <div class="ml-4">
                                    <h4 class="text-lg font-bold text-gray-800">Sarah Johnson</h4>
                                    <div class="flex text-yellow-400">
                                        <span>★★★★★</span>
                                    </div>
                                </div>
                            </div>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                "Absolutely love the shopping experience! Fast delivery, quality products, and amazing customer service. I've been a loyal customer for over 2 years now!"
                            </p>
                            <div class="text-sm text-gray-400">Verified Purchase - 2 days ago</div>
                        </div>

                        <!-- Testimonial 2 Duplicate -->
                        <div class="testimonial-card bg-white rounded-2xl shadow-lg p-8 border-2 border-transparent hover:border-green-300">
                            <div class="flex items-center mb-6">
                                <div class="w-16 h-16 rounded-full bg-gradient-to-br from-green-400 to-green-600 flex items-center justify-center text-white text-2xl font-bold shadow-lg">
                                    M
                                </div>
                                <div class="ml-4">
                                    <h4 class="text-lg font-bold text-gray-800">Michael Chen</h4>
                                    <div class="flex text-yellow-400">
                                        <span>★★★★★</span>
                                    </div>
                                </div>
                            </div>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                "The best online shopping platform I've used! Products always arrive in perfect condition and the prices are unbeatable. Highly recommend to everyone!"
                            </p>
                            <div class="text-sm text-gray-400">Verified Purchase - 5 days ago</div>
                        </div>

                        <!-- Testimonial 3 Duplicate -->
                        <div class="testimonial-card bg-white rounded-2xl shadow-lg p-8 border-2 border-transparent hover:border-purple-300">
                            <div class="flex items-center mb-6">
                                <div class="w-16 h-16 rounded-full bg-gradient-to-br from-purple-400 to-purple-600 flex items-center justify-center text-white text-2xl font-bold shadow-lg">
                                    E
                                </div>
                                <div class="ml-4">
                                    <h4 class="text-lg font-bold text-gray-800">Emily Rodriguez</h4>
                                    <div class="flex text-yellow-400">
                                        <span>★★★★★</span>
                                    </div>
                                </div>
                            </div>
                            <p class="text-gray-600 leading-relaxed mb-4">
                                "Outstanding service from start to finish! The tracking system is amazing and customer support resolved my query within minutes. Will definitely shop again!"
                            </p>
                            <div class="text-sm text-gray-400">Verified Purchase - 1 week ago</div>
                        </div>
                    </div>
                </div>

                <!-- Trust Badges -->
                <div class="grid grid-cols-2 md:grid-cols-5 gap-4 mt-12">
                    <div class="feature-card bg-white rounded-xl p-6 text-center shadow-md hover:shadow-xl transition-all duration-300 border border-gray-100">
                        <div class="text-3xl mb-2">🏆</div>
                        <div class="text-sm font-semibold text-gray-800">Award Winning</div>
                        <div class="text-xs text-gray-500 mt-1">Service Excellence</div>
                    </div>
                    <div class="feature-card bg-white rounded-xl p-6 text-center shadow-md hover:shadow-xl transition-all duration-300 border border-gray-100">
                        <div class="text-3xl mb-2">✓</div>
                        <div class="text-sm font-semibold text-gray-800">Verified Reviews</div>
                        <div class="text-xs text-gray-500 mt-1">100% Authentic</div>
                    </div>
                    <div class="feature-card bg-white rounded-xl p-6 text-center shadow-md hover:shadow-xl transition-all duration-300 border border-gray-100">
                        <div class="text-3xl mb-2">🔒</div>
                        <div class="text-sm font-semibold text-gray-800">Secure Payment</div>
                        <div class="text-xs text-gray-500 mt-1">SSL Protected</div>
                    </div>
                    <div class="feature-card bg-white rounded-xl p-6 text-center shadow-md hover:shadow-xl transition-all duration-300 border border-gray-100">
                        <div class="text-3xl mb-2">📦</div>
                        <div class="text-sm font-semibold text-gray-800">Free Returns</div>
                        <div class="text-xs text-gray-500 mt-1">30 Day Policy</div>
                    </div>
                    <div class="feature-card bg-white rounded-xl p-6 text-center shadow-md hover:shadow-xl transition-all duration-300 border border-gray-100">
                        <div class="text-3xl mb-2">💬</div>
                        <div class="text-sm font-semibold text-gray-800">Live Support</div>
                        <div class="text-xs text-gray-500 mt-1">24/7 Available</div>
                    </div>
                </div>
            </div>

            <!-- Call to Action -->
            <div class="relative overflow-hidden bg-gradient-to-r from-purple-600 via-pink-600 to-indigo-600 rounded-3xl p-12 text-center text-white shadow-2xl">
                <div class="absolute top-0 left-0 w-64 h-64 bg-white opacity-5 rounded-full -ml-32 -mt-32"></div>
                <div class="absolute bottom-0 right-0 w-96 h-96 bg-white opacity-5 rounded-full -mr-48 -mb-48"></div>
                <div class="relative z-10">
                    <h2 class="text-4xl md:text-5xl font-bold mb-4">
                        Start Your Shopping Adventure
                    </h2>
                    <p class="text-xl mb-8 opacity-90 max-w-2xl mx-auto">
                        Join millions of satisfied shoppers and discover amazing deals on products you love
                    </p>
                    <a href="/products/user/list"
                       class="inline-block bg-white text-purple-600 px-10 py-4 rounded-full text-lg font-semibold hover:bg-gray-100 transition-all duration-300 transform hover:scale-110 shadow-lg">
                        Explore Products Now
                    </a>
                </div>
            </div>

        </div>
    </section>

    <script>
        // Slideshow functionality
        let currentSlide = 0;
        const slides = document.querySelectorAll('.slide');

        function showSlide(n) {
            slides[currentSlide].classList.remove('active');
            currentSlide = (n + slides.length) % slides.length;
            slides[currentSlide].classList.add('active');
        }

        function nextSlide() {
            showSlide(currentSlide + 1);
        }

        // Change slide every 4 seconds
        setInterval(nextSlide, 4000);

        // Intersection Observer for feature cards animation
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        };

        const observer = new IntersectionObserver(function(entries) {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                }
            });
        }, observerOptions);

        // Observe all feature cards
        document.querySelectorAll('.feature-card').forEach(card => {
            observer.observe(card);
        });

        // Smooth scroll for Get Started button
        document.querySelector('a[href="#main-content"]').addEventListener('click', function(e) {
            e.preventDefault();
            document.querySelector('#main-content').scrollIntoView({
                behavior: 'smooth'
            });
        });
    </script>

</body>
<%@ include file="footer.jsp" %>
</html>
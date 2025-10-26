<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html class="h-full">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Products</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-image: url('https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=1920&q=80');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            position: relative;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.6);
            z-index: -1;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .animate-fade-in {
            animation: fadeIn 0.6s ease-out;
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .product-card {
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            backdrop-filter: blur(10px);
        }

        .product-card:hover {
            transform: translateY(-12px);
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.4);
        }

        .product-image {
            transition: transform 0.4s ease;
        }

        .product-card:hover .product-image {
            transform: scale(1.15);
        }

        .nav-bar {
            backdrop-filter: blur(20px);
            background: rgba(255, 255, 255, 0.95);
        }

        .action-btn {
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
        }

        .action-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: left 0.5s;
        }

        .action-btn:hover::before {
            left: 100%;
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }

        @keyframes pulse-slow {
            0%, 100% {
                opacity: 1;
                transform: scale(1);
            }
            50% {
                opacity: 0.8;
                transform: scale(1.1);
            }
        }

        .pulse-slow {
            animation: pulse-slow 2s ease-in-out infinite;
        }

        .gradient-text {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .btn-gradient {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .btn-gradient:hover {
            background: linear-gradient(135deg, #5568d3 0%, #63408b 100%);
        }

        .header-gradient {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.95) 0%, rgba(118, 75, 162, 0.95) 100%);
            backdrop-filter: blur(20px);
        }

        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .content-wrapper {
            flex: 1;
        }

        @keyframes shimmer {
            0% {
                background-position: -1000px 0;
            }
            100% {
                background-position: 1000px 0;
            }
        }

        .shimmer {
            animation: shimmer 2s infinite;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            background-size: 1000px 100%;
        }

        .filter-select {
            transition: all 0.3s ease;
        }

        .filter-select:focus {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
        }

        .product-hidden {
            display: none;
        }
    </style>
    <script>
        function filterProducts() {
            const selectedCategory = document.getElementById('category').value;
            const productCards = document.querySelectorAll('.product-card');
            const noProductsMessage = document.getElementById('noProductsMessage');
            let visibleCount = 0;

            productCards.forEach(card => {
                const productCategory = card.getAttribute('data-category');

                if (selectedCategory === '' || productCategory === selectedCategory) {
                    card.classList.remove('product-hidden');
                    visibleCount++;
                } else {
                    card.classList.add('product-hidden');
                }
            });

            // Show/hide no products message
            if (visibleCount === 0) {
                noProductsMessage.classList.remove('product-hidden');
            } else {
                noProductsMessage.classList.add('product-hidden');
            }
        }
    </script>
</head>
<body>
<!-- Include Header -->
    <jsp:include page="/WEB-INF/jsp/header.jsp" />

    <div class="main-wrapper">
        <div class="content-wrapper">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
                <!-- Header Section -->
                <div class="mb-10 animate-fade-in">
                    <div class="header-gradient rounded-3xl shadow-2xl p-8 md:p-10 relative overflow-hidden border border-white/20">
                        <!-- Decorative Elements -->
                        <div class="absolute top-0 right-0 w-72 h-72 bg-white opacity-10 rounded-full -mr-36 -mt-36"></div>
                        <div class="absolute bottom-0 left-0 w-56 h-56 bg-white opacity-10 rounded-full -ml-28 -mb-28"></div>
                        <div class="absolute inset-0 shimmer"></div>

                        <div class="relative z-10">
                            <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-6">
                                <!-- Title Section -->
                                <div class="flex items-center gap-4">
                                    <div class="w-16 h-16 bg-white/20 backdrop-blur-sm rounded-2xl flex items-center justify-center shadow-xl">
                                        <svg class="w-9 h-9 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"/>
                                        </svg>
                                    </div>
                                    <div>
                                        <h1 class="text-4xl md:text-5xl font-extrabold text-white mb-1 tracking-tight">
                                            Browse Our Collection
                                        </h1>
                                        <p class="text-white/90 text-lg font-medium">Discover amazing products curated for you</p>
                                    </div>
                                </div>

                                <!-- Action Buttons -->
                                <div class="flex flex-wrap items-center gap-3">
                                    <a href="${pageContext.request.contextPath}/cart"
                                       class="action-btn inline-flex items-center bg-white text-purple-600 font-bold py-3 px-6 rounded-xl hover:bg-white/90 shadow-xl relative group">
                                        <svg class="w-5 h-5 mr-2 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z"/>
                                        </svg>
                                        View Cart
                                        <span class="ml-2 inline-flex items-center justify-center min-w-6 h-6 px-1 text-xs font-bold text-white bg-gradient-to-r from-orange-500 to-red-500 rounded-full pulse-slow shadow-lg">
                                            ${cartItemCount != null ? cartItemCount : 0}
                                        </span>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/orders"
                                       class="action-btn inline-flex items-center bg-white/20 backdrop-blur-sm text-white font-bold py-3 px-6 rounded-xl hover:bg-white/30 border border-white/30 shadow-xl group">
                                        <svg class="w-5 h-5 mr-2 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"/>
                                        </svg>
                                        My Orders
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Filter Section -->
                <div class="mb-8 animate-fade-in">
                    <div class="glass-card rounded-2xl shadow-2xl p-6 border border-purple-100">
                        <div class="space-y-4">
                            <!-- Search Bar -->
                            <div class="w-full">
                                <label for="searchInput" class="flex items-center text-sm font-bold text-gray-700 mb-2">
                                    <svg class="w-5 h-5 mr-2 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                                    </svg>
                                    Search Products
                                </label>
                                <div class="relative">
                                    <input type="text"
                                           id="searchInput"
                                           placeholder="Search by product name or description..."
                                           oninput="filterProducts()"
                                           class="filter-select w-full px-4 py-3 pl-12 border-2 border-purple-200 rounded-xl font-semibold text-gray-700 focus:border-purple-500 focus:outline-none focus:ring-2 focus:ring-purple-200 bg-white">
                                    <svg class="w-5 h-5 text-gray-400 absolute left-4 top-1/2 transform -translate-y-1/2 pointer-events-none" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                                    </svg>
                                </div>
                            </div>

                            <!-- Category Filter and Active Filters -->
                            <div class="flex flex-col sm:flex-row items-start sm:items-end gap-4">
                                <div class="flex-1 w-full">
                                    <label for="category" class="flex items-center text-sm font-bold text-gray-700 mb-2">
                                        <svg class="w-5 h-5 mr-2 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2.586a1 1 0 01-.293.707l-6.414 6.414a1 1 0 00-.293.707V17l-4 4v-6.586a1 1 0 00-.293-.707L3.293 7.293A1 1 0 013 6.586V4z"/>
                                        </svg>
                                        Filter by Category
                                    </label>
                                    <select id="category" name="category"
                                            onchange="filterProducts()"
                                            class="filter-select w-full px-4 py-3 border-2 border-purple-200 rounded-xl font-semibold text-gray-700 focus:border-purple-500 focus:outline-none focus:ring-2 focus:ring-purple-200 bg-white cursor-pointer">
                                        <option value="">-- All Categories --</option>
                                        <option value="Textiles">Textiles</option>
                                        <option value="Bags">Bags</option>
                                        <option value="Watches">Watches</option>
                                        <option value="Shoes">Shoes</option>
                                        <option value="Electric Items">Electric Items</option>
                                        <option value="Furniture">Furniture</option>
                                        <option value="Baby Items">Baby Items</option>
                                    </select>
                                </div>
                                <div id="activeFilters" class="hidden items-center gap-3 flex-wrap">
                                    <span id="categoryBadge" class="hidden items-center px-3 py-1.5 rounded-xl text-xs font-bold bg-gradient-to-r from-purple-500 to-indigo-500 text-white shadow-lg">
                                        <svg class="w-3 h-3 mr-1.5" fill="currentColor" viewBox="0 0 20 20">
                                            <path fill-rule="evenodd" d="M17.707 9.293a1 1 0 010 1.414l-7 7a1 1 0 01-1.414 0l-7-7A.997.997 0 012 10V5a3 3 0 013-3h5c.256 0 .512.098.707.293l7 7zM5 6a1 1 0 100-2 1 1 0 000 2z" clip-rule="evenodd"/>
                                        </svg>
                                        <span id="categoryName"></span>
                                    </span>
                                    <span id="searchBadge" class="hidden items-center px-3 py-1.5 rounded-xl text-xs font-bold bg-gradient-to-r from-indigo-500 to-blue-500 text-white shadow-lg">
                                        <svg class="w-3 h-3 mr-1.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                                        </svg>
                                        Search: "<span id="searchText"></span>"
                                    </span>
                                    <button onclick="clearAllFilters()"
                                           class="action-btn inline-flex items-center justify-center bg-white text-red-600 font-bold py-2 px-4 rounded-xl hover:bg-red-50 shadow-lg border-2 border-red-200 hover:border-red-300">
                                        <svg class="w-4 h-4 mr-1.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                                        </svg>
                                        Clear All
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

    <script>
        function filterProducts() {
            const selectedCategory = document.getElementById('category').value;
            const searchQuery = document.getElementById('searchInput').value.toLowerCase().trim();
            const productCards = document.querySelectorAll('.product-card');
            const noProductsMessage = document.getElementById('noProductsMessage');
            const activeFilters = document.getElementById('activeFilters');
            const categoryBadge = document.getElementById('categoryBadge');
            const categoryName = document.getElementById('categoryName');
            const searchBadge = document.getElementById('searchBadge');
            const searchText = document.getElementById('searchText');
            let visibleCount = 0;

            productCards.forEach(card => {
                const productCategory = card.getAttribute('data-category');
                const productName = card.getAttribute('data-name').toLowerCase();
                const productDescription = card.getAttribute('data-description').toLowerCase();

                const categoryMatch = selectedCategory === '' || productCategory === selectedCategory;
                const searchMatch = searchQuery === '' ||
                                   productName.includes(searchQuery) ||
                                   productDescription.includes(searchQuery);

                if (categoryMatch && searchMatch) {
                    card.classList.remove('product-hidden');
                    visibleCount++;
                } else {
                    card.classList.add('product-hidden');
                }
            });

            // Show/hide no products message
            if (visibleCount === 0) {
                noProductsMessage.classList.remove('product-hidden');
            } else {
                noProductsMessage.classList.add('product-hidden');
            }

            // Show/hide active filters
            let hasActiveFilters = false;

            // Category badge
            if (selectedCategory !== '') {
                categoryName.textContent = selectedCategory;
                categoryBadge.classList.remove('hidden');
                categoryBadge.classList.add('inline-flex');
                hasActiveFilters = true;
            } else {
                categoryBadge.classList.add('hidden');
                categoryBadge.classList.remove('inline-flex');
            }

            // Search badge
            if (searchQuery !== '') {
                searchText.textContent = searchQuery;
                searchBadge.classList.remove('hidden');
                searchBadge.classList.add('inline-flex');
                hasActiveFilters = true;
            } else {
                searchBadge.classList.add('hidden');
                searchBadge.classList.remove('inline-flex');
            }

            // Show/hide active filters container
            if (hasActiveFilters) {
                activeFilters.classList.remove('hidden');
                activeFilters.classList.add('flex');
            } else {
                activeFilters.classList.add('hidden');
                activeFilters.classList.remove('flex');
            }
        }

        function clearAllFilters() {
            document.getElementById('category').value = '';
            document.getElementById('searchInput').value = '';
            filterProducts();
        }
    </script>

                <!-- Messages -->
                <c:if test="${not empty message}">
                    <div class="mb-6 glass-card border-l-4 border-green-500 text-green-700 p-5 rounded-r-2xl shadow-2xl animate-fade-in">
                        <div class="flex items-center gap-3">
                            <div class="flex-shrink-0 w-10 h-10 bg-green-100 rounded-xl flex items-center justify-center">
                                <svg class="w-6 h-6 text-green-600" fill="currentColor" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/>
                                </svg>
                            </div>
                            <p class="font-bold text-lg">${message}</p>
                        </div>
                    </div>
                </c:if>

                <c:if test="${not empty error}">
                    <div class="mb-6 glass-card border-l-4 border-red-500 text-red-700 p-5 rounded-r-2xl shadow-2xl animate-fade-in">
                        <div class="flex items-center gap-3">
                            <div class="flex-shrink-0 w-10 h-10 bg-red-100 rounded-xl flex items-center justify-center">
                                <svg class="w-6 h-6 text-red-600" fill="currentColor" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"/>
                                </svg>
                            </div>
                            <p class="font-bold text-lg">${error}</p>
                        </div>
                    </div>
                </c:if>

                <!-- Products Section -->
                <c:choose>
                    <c:when test="${empty products}">
                        <div class="nav-bar rounded-3xl shadow-2xl p-16 text-center animate-fade-in">
                            <div class="w-32 h-32 mx-auto bg-gradient-to-br from-purple-100 to-indigo-100 rounded-full flex items-center justify-center mb-6">
                                <svg class="w-16 h-16 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4"/>
                                </svg>
                            </div>
                            <p class="text-2xl text-gray-600 font-bold mb-2">No products available at the moment.</p>
                            <p class="text-gray-500 text-lg">Check back soon for delicious offerings!</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <!-- No Products Message (Hidden by default) -->
                        <div id="noProductsMessage" class="nav-bar rounded-3xl shadow-2xl p-16 text-center animate-fade-in product-hidden">
                            <div class="w-32 h-32 mx-auto bg-gradient-to-br from-purple-100 to-indigo-100 rounded-full flex items-center justify-center mb-6">
                                <svg class="w-16 h-16 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                                </svg>
                            </div>
                            <p class="text-2xl text-gray-600 font-bold mb-2">No products found in this category.</p>
                            <p class="text-gray-500 text-lg">Try selecting a different category!</p>
                        </div>

                        <!-- Product Cards Grid -->
                        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
                            <c:forEach var="product" items="${products}">
                                <div class="product-card glass-card rounded-2xl shadow-2xl overflow-hidden animate-fade-in"
                                     data-category="${product.category}"
                                     data-name="${product.name}"
                                     data-description="${product.description}">
                                    <!-- Product Image -->
                                    <div class="relative h-56 bg-gradient-to-br from-purple-100 to-indigo-100 overflow-hidden">
                                        <c:choose>
                                            <c:when test="${not empty product.imagePath}">
                                                <img src="${pageContext.request.contextPath}/${product.imagePath}"
                                                     alt="${product.name}"
                                                     class="product-image w-full h-full object-cover">
                                            </c:when>
                                            <c:otherwise>
                                                <div class="flex items-center justify-center h-full">
                                                    <svg class="w-20 h-20 text-purple-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                                                    </svg>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>

                                        <!-- Category Badge -->
                                        <div class="absolute top-3 left-3">
                                            <span class="inline-flex items-center px-3 py-1.5 rounded-xl text-xs font-bold bg-white/95 backdrop-blur-sm text-purple-700 shadow-xl border border-purple-100">
                                                <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                                                    <path fill-rule="evenodd" d="M17.707 9.293a1 1 0 010 1.414l-7 7a1 1 0 01-1.414 0l-7-7A.997.997 0 012 10V5a3 3 0 013-3h5c.256 0 .512.098.707.293l7 7zM5 6a1 1 0 100-2 1 1 0 000 2z" clip-rule="evenodd"/>
                                                </svg>
                                                ${product.category}
                                            </span>
                                        </div>

                                        <!-- Availability Badge -->
                                        <div class="absolute top-3 right-3">
                                            <c:choose>
                                                <c:when test="${product.availability > 0}">
                                                    <span class="inline-flex items-center px-3 py-1.5 rounded-xl text-xs font-bold bg-gradient-to-r from-green-500 to-emerald-500 text-white shadow-xl">
                                                        <span class="w-2 h-2 bg-white rounded-full mr-1.5 animate-pulse"></span>
                                                        ${product.availability} Left
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="inline-flex items-center px-3 py-1.5 rounded-xl text-xs font-bold bg-gradient-to-r from-red-500 to-rose-500 text-white shadow-xl">
                                                        <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20">
                                                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"/>
                                                        </svg>
                                                        Out of Stock
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>

                                    <!-- Product Info -->
                                    <div class="p-5">
                                        <!-- Product Name -->
                                        <h3 class="text-xl font-bold text-gray-900 mb-2 truncate">${product.name}</h3>

                                        <!-- Description -->
                                        <p class="text-gray-600 text-sm mb-4 line-clamp-2 h-10">${product.description}</p>

                                        <!-- Price -->
                                        <div class="flex items-center justify-between mb-4">
                                            <div class="flex items-baseline">
                                                <span class="text-3xl font-extrabold gradient-text">$<fmt:formatNumber value="${product.price}" pattern="#,##0.00"/></span>
                                            </div>
                                        </div>

                                        <!-- Action Section -->
                                        <div class="space-y-2">
                                            <c:choose>
                                                <c:when test="${product.inStock && product.availability > 0}">
                                                    <form action="${pageContext.request.contextPath}/cart/add" method="post" class="space-y-2">
                                                        <input type="hidden" name="productId" value="${product.id}">
                                                        <div class="flex items-center justify-center space-x-2 bg-gradient-to-r from-purple-50 to-indigo-50 rounded-xl p-3 border border-purple-100">
                                                            <label class="text-sm font-bold text-gray-700">Qty:</label>
                                                            <input type="number" name="quantity" value="1" min="1" max="${product.availability}"
                                                                   class="w-16 px-3 py-2 border-2 border-purple-200 rounded-lg text-center font-bold focus:border-purple-500 focus:outline-none focus:ring-2 focus:ring-purple-200">
                                                            <span class="text-xs text-gray-600 font-semibold">Max: ${product.availability}</span>
                                                        </div>
                                                        <button type="submit"
                                                                class="action-btn w-full bg-gradient-to-r from-orange-500 to-red-500 text-white font-bold py-3 px-4 rounded-xl hover:from-orange-600 hover:to-red-600 shadow-xl">
                                                            <span class="flex items-center justify-center relative z-10">
                                                                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z"/>
                                                                </svg>
                                                                Add to Cart
                                                            </span>
                                                        </button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <button disabled
                                                            class="w-full bg-gray-200 text-gray-500 font-bold py-3 px-4 rounded-xl cursor-not-allowed opacity-60">
                                                        <span class="flex items-center justify-center">
                                                            <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 18.364A9 9 0 005.636 5.636m12.728 12.728A9 9 0 015.636 5.636m12.728 12.728L5.636 5.636"/>
                                                            </svg>
                                                            Out of Stock
                                                        </span>
                                                    </button>
                                                </c:otherwise>
                                            </c:choose>

                                            <!-- View Details Link -->
                                            <a href="${pageContext.request.contextPath}/products/view/${product.id}"
                                               class="action-btn block text-center btn-gradient text-white font-bold py-3 px-4 rounded-xl shadow-xl">
                                                <span class="flex items-center justify-center relative z-10">
                                                    <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                                                    </svg>
                                                    View Details
                                                </span>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</body>
<%@ include file="footer.jsp"%>
</html>
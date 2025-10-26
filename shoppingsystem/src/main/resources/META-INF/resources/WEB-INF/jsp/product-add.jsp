<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Product</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body {
            background-image: url('https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=1920&q=80');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            position: relative;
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
        .form-card {
            backdrop-filter: blur(20px);
            background: rgba(255, 255, 255, 0.98);
        }
        .input-field {
            transition: all 0.3s ease;
        }
        .input-field:focus {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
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
        @keyframes shimmer {
            0% { background-position: -1000px 0; }
            100% { background-position: 1000px 0; }
        }
        .shimmer-effect {
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            background-size: 1000px 100%;
            animation: shimmer 2s infinite;
        }
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }
        .float-animation {
            animation: float 3s ease-in-out infinite;
        }
        .gradient-border {
            position: relative;
        }
        .gradient-border::before {
            content: '';
            position: absolute;
            inset: -2px;
            border-radius: 1rem;
            padding: 2px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
            -webkit-mask-composite: xor;
            mask-composite: exclude;
            z-index: -1;
        }
    </style>
    <script>
        // Validate product name
        function validateProductName(name) {
            const cleaned = name.trim();

            if (cleaned.length < 3) {
                return { valid: false, message: "Product name must be at least 3 characters" };
            }

            if (cleaned.length > 100) {
                return { valid: false, message: "Product name must not exceed 100 characters" };
            }

            if (!/^[a-zA-Z0-9\s\-&(),.']+$/.test(cleaned)) {
                return { valid: false, message: "Product name contains invalid characters" };
            }

            return { valid: true, message: "Valid product name" };
        }

        // Validate description
        function validateDescription(description) {
            const cleaned = description.trim();

            if (cleaned.length === 0) {
                return { valid: false, message: "Description is required" };
            }

            if (cleaned.length < 10) {
                return { valid: false, message: "Description must be at least 10 characters" };
            }

            if (cleaned.length > 1000) {
                return { valid: false, message: "Description must not exceed 1000 characters" };
            }

            return { valid: true, message: "Valid description" };
        }

        // Validate price
        function validatePrice(price) {
            const priceNum = parseFloat(price);

            if (isNaN(priceNum)) {
                return { valid: false, message: "Price must be a valid number" };
            }

            if (priceNum <= 0) {
                return { valid: false, message: "Price must be greater than 0" };
            }

            if (priceNum > 999999.99) {
                return { valid: false, message: "Price must not exceed 999999.99" };
            }

            // Check decimal places
            if (!/^\d+(\.\d{1,2})?$/.test(price)) {
                return { valid: false, message: "Price can have maximum 2 decimal places" };
            }

            return { valid: true, message: "Valid price" };
        }

        // Validate availability/stock
        function validateAvailability(availability) {
            const stockNum = parseInt(availability, 10);

            if (isNaN(stockNum)) {
                return { valid: false, message: "Stock quantity must be a valid number" };
            }

            if (stockNum < 0) {
                return { valid: false, message: "Stock quantity cannot be negative" };
            }

            if (stockNum > 999999) {
                return { valid: false, message: "Stock quantity exceeds maximum limit" };
            }

            return { valid: true, message: "Valid stock quantity" };
        }

        // Validate image file
        function validateImageFile(file) {
            if (!file) {
                return { valid: false, message: "No file selected" };
            }

            const allowedFormats = ['image/jpeg', 'image/png', 'image/gif'];
            if (!allowedFormats.includes(file.type)) {
                return { valid: false, message: "Only JPG, PNG, and GIF formats are allowed" };
            }

            const maxSize = 5 * 1024 * 1024; // 5MB
            if (file.size > maxSize) {
                return { valid: false, message: "File size must not exceed 5MB" };
            }

            const minSize = 100 * 1024; // 100KB minimum
            if (file.size < minSize) {
                return { valid: false, message: "File size must be at least 100KB" };
            }

            return { valid: true, message: "Valid image file" };
        }

        // Real-time validation feedback
        function validateFieldOnChange(fieldId) {
            const field = document.getElementById(fieldId);
            let feedbackId = fieldId + "Feedback";
            let feedback = document.getElementById(feedbackId);

            if (!feedback) {
                feedback = document.createElement("span");
                feedback.id = feedbackId;
                feedback.style.marginLeft = "10px";
                feedback.style.fontSize = "12px";
                field.parentNode.appendChild(feedback);
            }

            const value = field.value;
            let validation = { valid: false, message: "" };

            switch (fieldId) {
                case "name":
                    if (value.trim() === "") {
                        feedback.textContent = "";
                        return;
                    }
                    validation = validateProductName(value);
                    break;
                case "description":
                    if (value.trim() === "") {
                        feedback.textContent = "";
                        return;
                    }
                    validation = validateDescription(value);
                    break;
                case "price":
                    if (value.trim() === "") {
                        feedback.textContent = "";
                        return;
                    }
                    validation = validatePrice(value);
                    break;
                case "availability":
                    if (value.trim() === "") {
                        feedback.textContent = "";
                        return;
                    }
                    validation = validateAvailability(value);
                    break;
            }

            if (validation.valid) {
                feedback.textContent = "✓ " + validation.message;
                feedback.style.color = "green";
            } else {
                feedback.textContent = "✗ " + validation.message;
                feedback.style.color = "red";
            }
        }

        // Comprehensive form validation on submit
        function validateProductForm() {
            const name = document.getElementById("name").value;
            const description = document.getElementById("description").value;
            const category = document.getElementById("category").value;
            const price = document.getElementById("price").value;
            const availability = document.getElementById("availability").value;
            const imageFile = document.getElementById("image").files[0];

            // Validate product name
            let nameValidation = validateProductName(name);
            if (!nameValidation.valid) {
                alert("Product Name: " + nameValidation.message);
                document.getElementById("name").focus();
                return false;
            }

            // Validate description
            let descValidation = validateDescription(description);
            if (!descValidation.valid) {
                alert("Description: " + descValidation.message);
                document.getElementById("description").focus();
                return false;
            }

            // Validate category
            if (!category) {
                alert("Please select a category");
                document.getElementById("category").focus();
                return false;
            }

            // Validate price
            let priceValidation = validatePrice(price);
            if (!priceValidation.valid) {
                alert("Price: " + priceValidation.message);
                document.getElementById("price").focus();
                return false;
            }

            // Validate availability
            let availValidation = validateAvailability(availability);
            if (!availValidation.valid) {
                alert("Stock Quantity: " + availValidation.message);
                document.getElementById("availability").focus();
                return false;
            }

            // Validate image if provided
            if (imageFile) {
                let imageValidation = validateImageFile(imageFile);
                if (!imageValidation.valid) {
                    alert("Product Image: " + imageValidation.message);
                    document.getElementById("image").focus();
                    return false;
                }
            }

            return true;
        }

        // Handle image file change
        document.addEventListener("DOMContentLoaded", function() {
            const imageInput = document.getElementById("image");
            if (imageInput) {
                imageInput.addEventListener("change", function(e) {
                    const file = e.target.files[0];
                    let feedbackId = "imageFeedback";
                    let feedback = document.getElementById(feedbackId);

                    if (!feedback) {
                        feedback = document.createElement("span");
                        feedback.id = feedbackId;
                        feedback.style.marginLeft = "10px";
                        feedback.style.fontSize = "12px";
                        this.parentNode.appendChild(feedback);
                    }

                    if (file) {
                        let validation = validateImageFile(file);
                        if (validation.valid) {
                            feedback.textContent = "✓ Valid image";
                            feedback.style.color = "green";
                        } else {
                            feedback.textContent = "✗ " + validation.message;
                            feedback.style.color = "red";
                            this.value = "";
                        }
                    } else {
                        feedback.textContent = "";
                    }
                });
            }

            // Add real-time validation to form fields
            document.getElementById("name").addEventListener("change", function() {
                validateFieldOnChange("name");
            });
            document.getElementById("description").addEventListener("change", function() {
                validateFieldOnChange("description");
            });
            document.getElementById("price").addEventListener("change", function() {
                validateFieldOnChange("price");
            });
            document.getElementById("availability").addEventListener("change", function() {
                validateFieldOnChange("availability");
            });
        });

        // Format price input
        function formatPrice(input) {
            let value = input.value;
            // Allow only numbers and one decimal point
            value = value.replace(/[^0-9.]/g, '');
            // Remove extra decimal points
            if ((value.match(/\./g) || []).length > 1) {
                value = value.replace(/\.+$/, '');
            }
            input.value = value;
        }

        // Format availability input (integers only)
        function formatAvailability(input) {
            input.value = input.value.replace(/[^0-9]/g, '');
        }
    </script>
</head>
<body>
<!-- Include Header -->
    <jsp:include page="/WEB-INF/jsp/header.jsp" />
    <div class="max-w-5xl mx-auto animate-fade-in py-10 px-4">
        <!-- Header -->
        <div class="text-center mb-10">
            <div class="inline-block mb-4">
                <div class="relative">
                    <div class="absolute inset-0 bg-gradient-to-br from-blue-500 to-purple-600 rounded-3xl blur-xl opacity-60 float-animation"></div>
                    <div class="relative bg-gradient-to-br from-blue-500 to-purple-600 p-5 rounded-3xl shadow-2xl">
                        <svg class="w-16 h-16 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                        </svg>
                    </div>
                </div>
            </div>
            <h1 class="text-6xl font-extrabold text-white mb-3 drop-shadow-2xl">Add New Product</h1>
            <p class="text-gray-100 text-xl font-medium">Fill in the details to add a new product to your inventory</p>
        </div>

        <!-- Messages -->
        <c:if test="${not empty message}">
            <div class="mb-6 bg-gradient-to-r from-green-50 to-emerald-50 border-l-4 border-green-500 text-green-700 p-5 rounded-2xl shadow-xl backdrop-blur-sm">
                <div class="flex items-center">
                    <div class="bg-green-500 rounded-full p-2 mr-4">
                        <svg class="w-6 h-6 text-white" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/>
                        </svg>
                    </div>
                    <p class="font-bold text-lg">${message}</p>
                </div>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="mb-6 bg-gradient-to-r from-red-50 to-pink-50 border-l-4 border-red-500 text-red-700 p-5 rounded-2xl shadow-xl backdrop-blur-sm">
                <div class="flex items-center">
                    <div class="bg-red-500 rounded-full p-2 mr-4">
                        <svg class="w-6 h-6 text-white" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"/>
                        </svg>
                    </div>
                    <p class="font-bold text-lg">${error}</p>
                </div>
            </div>
        </c:if>

        <!-- Form Card -->
        <div class="form-card rounded-3xl shadow-2xl p-10 border-2 border-white/30">
            <form action="${pageContext.request.contextPath}/products/save" method="post" enctype="multipart/form-data" onsubmit="return validateProductForm()">
                <div class="space-y-8">
                    <!-- Product Name -->
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 items-start">
                        <label for="name" class="text-gray-800 font-bold text-lg pt-3">
                            <div class="flex items-center gap-2">
                                <div class="w-1.5 h-8 bg-gradient-to-b from-blue-500 to-blue-600 rounded-full"></div>
                                <span>Product Name <span class="text-red-500">*</span></span>
                            </div>
                        </label>
                        <div class="md:col-span-2">
                            <div class="relative group">
                                <input type="text" id="name" name="name" required
                                       class="input-field w-full px-5 py-4 border-2 border-gray-300 rounded-xl focus:border-blue-500 focus:ring-4 focus:ring-blue-100 focus:outline-none bg-gradient-to-br from-gray-50 to-white hover:border-blue-400 transition-all font-medium text-base shadow-sm"
                                       placeholder="Enter product name (e.g., Organic Apple Juice)"
                                       onchange="validateFieldOnChange('name')">
                                <div class="absolute right-4 top-1/2 transform -translate-y-1/2 text-gray-400 group-hover:text-blue-500 transition-colors">
                                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 7h.01M7 3h5c.512 0 1.024.195 1.414.586l7 7a2 2 0 010 2.828l-7 7a2 2 0 01-2.828 0l-7-7A1.994 1.994 0 013 12V7a4 4 0 014-4z"></path>
                                    </svg>
                                </div>
                            </div>
                            <span id="nameFeedback" class="text-sm font-bold mt-2 block"></span>
                        </div>
                    </div>

                    <!-- Description -->
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 items-start">
                        <label for="description" class="text-gray-800 font-bold text-lg pt-3">
                            <div class="flex items-center gap-2">
                                <div class="w-1.5 h-8 bg-gradient-to-b from-purple-500 to-purple-600 rounded-full"></div>
                                <span>Description <span class="text-red-500">*</span></span>
                            </div>
                        </label>
                        <div class="md:col-span-2">
                            <div class="relative group">
                                <textarea id="description" name="description" rows="5" required
                                          class="input-field w-full px-5 py-4 border-2 border-gray-300 rounded-xl focus:border-purple-500 focus:ring-4 focus:ring-purple-100 focus:outline-none resize-none bg-gradient-to-br from-gray-50 to-white hover:border-purple-400 transition-all font-medium text-base shadow-sm"
                                          placeholder="Enter product description (min 10 characters)"
                                          onchange="validateFieldOnChange('description')"></textarea>
                            </div>
                            <span id="descriptionFeedback" class="text-sm font-bold mt-2 block"></span>
                            <small class="text-gray-600 text-xs font-semibold flex items-center gap-2 mt-2">
                                <svg class="w-4 h-4 text-purple-500" fill="currentColor" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"></path>
                                </svg>
                                Minimum 10 characters, Maximum 1000 characters
                            </small>
                        </div>
                    </div>

                    <!-- Category -->
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 items-start">
                        <label for="category" class="text-gray-800 font-bold text-lg pt-3">
                            <div class="flex items-center gap-2">
                                <div class="w-1.5 h-8 bg-gradient-to-b from-green-500 to-green-600 rounded-full"></div>
                                <span>Category <span class="text-red-500">*</span></span>
                            </div>
                        </label>
                        <div class="md:col-span-2">
                            <div class="relative group">
                                <select id="category" name="category" required
                                        class="input-field w-full px-5 py-4 border-2 border-gray-300 rounded-xl focus:border-green-500 focus:ring-4 focus:ring-green-100 focus:outline-none bg-gradient-to-br from-gray-50 to-white hover:border-green-400 transition-all font-medium text-base shadow-sm appearance-none cursor-pointer">
                                    <option value="">-- Select Category --</option>
                                    <option value="Textiles">Textiles</option>
                                    <option value="Bags">Bags</option>
                                    <option value="Watches">Watches</option>
                                    <option value="Shoes">Shoes</option>
                                    <option value="Electric Items">Electric Items</option>
                                    <option value="Furniture">Furniture</option>
                                    <option value="Baby Items">Baby Items</option>
                                </select>
                                <div class="absolute right-4 top-1/2 transform -translate-y-1/2 text-gray-400 pointer-events-none group-hover:text-green-500 transition-colors">
                                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
                                    </svg>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Price -->
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 items-start">
                        <label for="price" class="text-gray-800 font-bold text-lg pt-3">
                            <div class="flex items-center gap-2">
                                <div class="w-1.5 h-8 bg-gradient-to-b from-yellow-500 to-yellow-600 rounded-full"></div>
                                <span>Price (USD) <span class="text-red-500">*</span></span>
                            </div>
                        </label>
                        <div class="md:col-span-2">
                            <div class="relative group">
                                <span class="absolute left-5 top-1/2 transform -translate-y-1/2 text-gray-500 text-lg font-bold">$</span>
                                <input type="text" id="price" name="price" required
                                       class="input-field w-full pl-12 pr-5 py-4 border-2 border-gray-300 rounded-xl focus:border-yellow-500 focus:ring-4 focus:ring-yellow-100 focus:outline-none bg-gradient-to-br from-gray-50 to-white hover:border-yellow-400 transition-all font-medium text-base shadow-sm"
                                       placeholder="0.00" pattern="\d+(\.\d{1,2})?"
                                       oninput="formatPrice(this); validateFieldOnChange('price')">
                            </div>
                            <span id="priceFeedback" class="text-sm font-bold mt-2 block"></span>
                            <small class="text-gray-600 text-xs font-semibold flex items-center gap-2 mt-2">
                                <svg class="w-4 h-4 text-yellow-500" fill="currentColor" viewBox="0 0 20 20">
                                    <path d="M8.433 7.418c.155-.103.346-.196.567-.267v1.698a2.305 2.305 0 01-.567-.267C8.07 8.34 8 8.114 8 8c0-.114.07-.34.433-.582zM11 12.849v-1.698c.22.071.412.164.567.267.364.243.433.468.433.582 0 .114-.07.34-.433.582a2.305 2.305 0 01-.567.267z"></path>
                                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm1-13a1 1 0 10-2 0v.092a4.535 4.535 0 00-1.676.662C6.602 6.234 6 7.009 6 8c0 .99.602 1.765 1.324 2.246.48.32 1.054.545 1.676.662v1.941c-.391-.127-.68-.317-.843-.504a1 1 0 10-1.51 1.31c.562.649 1.413 1.076 2.353 1.253V15a1 1 0 102 0v-.092a4.535 4.535 0 001.676-.662C13.398 13.766 14 12.991 14 12c0-.99-.602-1.765-1.324-2.246A4.535 4.535 0 0011 9.092V7.151c.391.127.68.317.843.504a1 1 0 101.511-1.31c-.563-.649-1.413-1.076-2.354-1.253V5z" clip-rule="evenodd"></path>
                                </svg>
                                Maximum 2 decimal places, range: 0.01 - 999999.99
                            </small>
                        </div>
                    </div>

                    <!-- Availability -->
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 items-start">
                        <label for="availability" class="text-gray-800 font-bold text-lg pt-3">
                            <div class="flex items-center gap-2">
                                <div class="w-1.5 h-8 bg-gradient-to-b from-orange-500 to-orange-600 rounded-full"></div>
                                <span>Stock Quantity <span class="text-red-500">*</span></span>
                            </div>
                        </label>
                        <div class="md:col-span-2">
                            <div class="relative group">
                                <input type="text" id="availability" name="availability" required
                                       class="input-field w-full px-5 py-4 border-2 border-gray-300 rounded-xl focus:border-orange-500 focus:ring-4 focus:ring-orange-100 focus:outline-none bg-gradient-to-br from-gray-50 to-white hover:border-orange-400 transition-all font-medium text-base shadow-sm"
                                       placeholder="0"
                                       oninput="formatAvailability(this); validateFieldOnChange('availability')">
                                <div class="absolute right-4 top-1/2 transform -translate-y-1/2 text-gray-400 group-hover:text-orange-500 transition-colors">
                                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"></path>
                                    </svg>
                                </div>
                            </div>
                            <span id="availabilityFeedback" class="text-sm font-bold mt-2 block"></span>
                            <small class="text-gray-600 text-xs font-semibold flex items-center gap-2 mt-2">
                                <svg class="w-4 h-4 text-orange-500" fill="currentColor" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"></path>
                                </svg>
                                Enter quantity in whole numbers only
                            </small>
                        </div>
                    </div>

                    <!-- Product Image -->
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 items-start">
                        <label for="image" class="text-gray-800 font-bold text-lg pt-3">
                            <div class="flex items-center gap-2">
                                <div class="w-1.5 h-8 bg-gradient-to-b from-pink-500 to-pink-600 rounded-full"></div>
                                <span>Product Image</span>
                            </div>
                        </label>
                        <div class="md:col-span-2">
                            <div class="flex items-center justify-center w-full">
                                <label for="image" class="flex flex-col items-center justify-center w-full h-40 border-2 border-gray-300 border-dashed rounded-2xl cursor-pointer bg-gradient-to-br from-gray-50 to-white hover:border-pink-400 hover:bg-gradient-to-br hover:from-pink-50 hover:to-white transition-all duration-300 group shadow-sm">
                                    <div class="flex flex-col items-center justify-center pt-5 pb-6">
                                        <div class="bg-gradient-to-br from-pink-400 to-pink-600 p-3 rounded-xl mb-4 group-hover:scale-110 transition-transform duration-300 shadow-lg">
                                            <svg class="w-10 h-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12"/>
                                            </svg>
                                        </div>
                                        <p class="mb-2 text-sm text-gray-600 font-bold"><span class="text-pink-600">Click to upload</span> or drag and drop</p>
                                        <p class="text-xs text-gray-500 font-semibold">JPG, PNG or GIF (100KB - 5MB)</p>
                                    </div>
                                    <input id="image" name="image" type="file" class="hidden" accept="image/jpeg,image/png,image/gif">
                                </label>
                            </div>
                            <span id="imageFeedback" class="text-sm font-bold block mt-3"></span>
                        </div>
                    </div>

                    <!-- Buttons -->
                    <div class="flex flex-col sm:flex-row gap-5 pt-8 border-t-2 border-gray-200">
                        <button type="submit"
                                class="flex-1 bg-gradient-to-r from-blue-600 via-blue-700 to-purple-600 text-white font-bold py-5 px-8 rounded-xl hover:from-blue-700 hover:via-blue-800 hover:to-purple-700 transform hover:scale-105 active:scale-95 transition-all duration-300 shadow-2xl hover:shadow-blue-500/50 relative overflow-hidden group">
                            <span class="relative z-10 flex items-center justify-center text-lg">
                                <svg class="w-6 h-6 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"/>
                                </svg>
                                Add Product
                            </span>
                            <div class="absolute inset-0 shimmer-effect"></div>
                        </button>
                        <a href="${pageContext.request.contextPath}/products" class="flex-1">
                            <button type="button"
                                    class="w-full bg-gradient-to-r from-gray-600 to-gray-700 text-white font-bold py-5 px-8 rounded-xl hover:from-gray-700 hover:to-gray-800 transform hover:scale-105 active:scale-95 transition-all duration-300 shadow-2xl hover:shadow-gray-500/50">
                                <span class="flex items-center justify-center text-lg">
                                    <svg class="w-6 h-6 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                                    </svg>
                                    Cancel
                                </span>
                            </button>
                        </a>
                    </div>
                </div>
            </form>

            <!-- Footer Notes -->
            <div class="mt-10 pt-8 border-t-2 border-gray-200 space-y-4">
                <div class="flex items-start bg-gradient-to-r from-red-50 to-pink-50 p-4 rounded-xl border border-red-200">
                    <div class="bg-red-500 rounded-full p-2 mr-3 flex-shrink-0">
                        <svg class="w-5 h-5 text-white" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"/>
                        </svg>
                    </div>
                    <p class="text-sm font-semibold text-gray-700"><strong>Note:</strong> All fields marked with <span class="text-red-600 font-bold">*</span> are required.</p>
                </div>
                <div class="flex items-start bg-gradient-to-r from-blue-50 to-indigo-50 p-4 rounded-xl border border-blue-200">
                    <div class="bg-blue-500 rounded-full p-2 mr-3 flex-shrink-0">
                        <svg class="w-5 h-5 text-white" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M6.267 3.455a3.066 3.066 0 001.745-.723 3.066 3.066 0 013.976 0 3.066 3.066 0 001.745.723 3.066 3.066 0 012.812 2.812c.051.643.304 1.254.723 1.745a3.066 3.066 0 010 3.976 3.066 3.066 0 00-.723 1.745 3.066 3.066 0 01-2.812 2.812 3.066 3.066 0 00-1.745.723 3.066 3.066 0 01-3.976 0 3.066 3.066 0 00-1.745-.723 3.066 3.066 0 01-2.812-2.812 3.066 3.066 0 00-.723-1.745 3.066 3.066 0 010-3.976 3.066 3.066 0 00.723-1.745 3.066 3.066 0 012.812-2.812zm7.44 5.252a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/>
                        </svg>
                    </div>
                    <p class="text-sm font-semibold text-gray-700"><strong>Validation:</strong> Form validates in real-time as you fill in the fields.</p>
                </div>
            </div>
        </div>
    </div>
</body>
<%@ include file="footer.jsp" %>
</html>
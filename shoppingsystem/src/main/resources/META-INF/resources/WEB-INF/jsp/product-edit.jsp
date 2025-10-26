<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Product</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');

        body {
            font-family: 'Inter', sans-serif;
            background-image: url('https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=1920&q=80');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            min-height: 100vh;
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

        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
        }

        .input-field {
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            background: rgba(249, 250, 251, 0.8);
        }

        .input-field:focus {
            transform: translateY(-2px);
            background: white;
            box-shadow: 0 10px 25px -5px rgba(102, 126, 234, 0.2), 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .animate-slide-up {
            animation: slideUp 0.7s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .current-image {
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .current-image:hover {
            transform: scale(1.08) rotate(2deg);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }

        .gradient-text {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .btn-primary::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: left 0.5s;
        }

        .btn-primary:hover::before {
            left: 100%;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
        }

        .upload-zone {
            transition: all 0.3s ease;
            border: 2px dashed #d1d5db;
        }

        .upload-zone:hover {
            border-color: #667eea;
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.05) 0%, rgba(118, 75, 162, 0.05) 100%);
            transform: scale(1.02);
        }

        .feedback-badge {
            display: inline-flex;
            align-items: center;
            padding: 4px 12px;
            border-radius: 9999px;
            font-size: 0.75rem;
            font-weight: 600;
            margin-top: 8px;
        }

        .feedback-valid {
            background: rgba(34, 197, 94, 0.1);
            color: #16a34a;
        }

        .feedback-invalid {
            background: rgba(239, 68, 68, 0.1);
            color: #dc2626;
        }

        .label-modern {
            color: #374151;
            font-weight: 600;
            font-size: 0.95rem;
            letter-spacing: -0.01em;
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

            // Validate image if provided (optional for edit)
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
            const nameField = document.getElementById("name");
            if (nameField) {
                nameField.addEventListener("change", function() {
                    validateFieldOnChange("name");
                });
            }

            const descField = document.getElementById("description");
            if (descField) {
                descField.addEventListener("change", function() {
                    validateFieldOnChange("description");
                });
            }

            const priceField = document.getElementById("price");
            if (priceField) {
                priceField.addEventListener("change", function() {
                    validateFieldOnChange("price");
                });
            }

            const availField = document.getElementById("availability");
            if (availField) {
                availField.addEventListener("change", function() {
                    validateFieldOnChange("availability");
                });
            }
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

        // Show confirmation for changes
        function confirmUpdate() {
            return confirm("Are you sure you want to update this product? All changes will be saved.");
        }
    </script>
</head>
<body>
<!-- Include Header -->
    <jsp:include page="/WEB-INF/jsp/header.jsp" />

    <div class="container mx-auto px-4 py-8 max-w-5xl">
        <!-- Header Section -->
        <div class="text-center mb-10 animate-slide-up">
            <h1 class="text-5xl md:text-6xl font-extrabold text-white mb-3 tracking-tight">
                Edit Product
            </h1>
            <div class="flex items-center justify-center gap-2 text-white/90">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
                </svg>
                <p class="text-lg font-medium">Update and manage your product details</p>
            </div>
        </div>

        <!-- Messages -->
        <c:if test="${not empty message}">
            <div class="mb-6 glass-card rounded-2xl p-5 border-l-4 border-green-500 animate-slide-up">
                <div class="flex items-center gap-3">
                    <div class="flex-shrink-0 w-10 h-10 bg-green-100 rounded-full flex items-center justify-center">
                        <svg class="w-6 h-6 text-green-600" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/>
                        </svg>
                    </div>
                    <div>
                        <p class="font-semibold text-green-800">${message}</p>
                    </div>
                </div>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="mb-6 glass-card rounded-2xl p-5 border-l-4 border-red-500 animate-slide-up">
                <div class="flex items-center gap-3">
                    <div class="flex-shrink-0 w-10 h-10 bg-red-100 rounded-full flex items-center justify-center">
                        <svg class="w-6 h-6 text-red-600" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"/>
                        </svg>
                    </div>
                    <div>
                        <p class="font-semibold text-red-800">${error}</p>
                    </div>
                </div>
            </div>
        </c:if>

        <!-- Back Button -->
        <div class="mb-6 animate-slide-up">
            <a href="${pageContext.request.contextPath}/products"
               class="inline-flex items-center gap-2 px-6 py-3 bg-white/20 hover:bg-white/30 backdrop-blur-sm text-white font-semibold rounded-xl transition-all duration-300 hover:scale-105 border border-white/30">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
                </svg>
                Back to Products
            </a>
        </div>

        <!-- Form Card -->
        <div class="glass-card rounded-3xl p-8 md:p-10 animate-slide-up">
            <form action="${pageContext.request.contextPath}/products/update/${product.id}" method="post" enctype="multipart/form-data" onsubmit="return validateProductForm() && confirmUpdate()">
                <div class="space-y-8">
                    <!-- Product Name -->
                    <div class="space-y-2">
                        <label for="name" class="label-modern flex items-center gap-2">
                            <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 7h.01M7 3h5c.512 0 1.024.195 1.414.586l7 7a2 2 0 010 2.828l-7 7a2 2 0 01-2.828 0l-7-7A1.994 1.994 0 013 12V7a4 4 0 014-4z"/>
                            </svg>
                            Product Name <span class="text-red-500">*</span>
                        </label>
                        <input type="text" id="name" name="name" value="${product.name}" required
                               class="input-field w-full px-5 py-4 border-2 border-gray-200 rounded-xl focus:border-purple-500 focus:outline-none text-gray-700 font-medium"
                               placeholder="Enter product name"
                               onchange="validateFieldOnChange('name')">
                        <span id="nameFeedback" class="text-sm font-medium"></span>
                    </div>

                    <!-- Description -->
                    <div class="space-y-2">
                        <label for="description" class="label-modern flex items-center gap-2">
                            <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h7"/>
                            </svg>
                            Description <span class="text-red-500">*</span>
                        </label>
                        <textarea id="description" name="description" rows="5" required
                                  class="input-field w-full px-5 py-4 border-2 border-gray-200 rounded-xl focus:border-purple-500 focus:outline-none resize-none text-gray-700 font-medium"
                                  placeholder="Describe your product in detail..."
                                  onchange="validateFieldOnChange('description')">${product.description}</textarea>
                        <span id="descriptionFeedback" class="text-sm font-medium block"></span>
                        <p class="text-xs text-gray-500 flex items-center gap-1">
                            <svg class="w-3 h-3" fill="currentColor" viewBox="0 0 20 20">
                                <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"/>
                            </svg>
                            Minimum 10 characters, Maximum 1000 characters
                        </p>
                    </div>

                    <!-- Category & Price Row -->
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <!-- Category -->
                        <div class="space-y-2">
                            <label for="category" class="label-modern flex items-center gap-2">
                                <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10"/>
                                </svg>
                                Category <span class="text-red-500">*</span>
                            </label>
                            <select id="category" name="category" required
                                    class="input-field w-full px-5 py-4 border-2 border-gray-200 rounded-xl focus:border-purple-500 focus:outline-none text-gray-700 font-medium">
                                <option value="">-- Select Category --</option>
                                <option value="Textiles" ${product.category == 'Textiles' ? 'selected' : ''}>Textiles</option>
                                <option value="Bags" ${product.category == 'Bags' ? 'selected' : ''}>Bags</option>
                                <option value="Watches" ${product.category == 'Watches' ? 'selected' : ''}>Watches</option>
                                <option value="Shoes" ${product.category == 'Shoes' ? 'selected' : ''}>Shoes</option>
                                <option value="Electric Items" ${product.category == 'Electric Items' ? 'selected' : ''}>Electric Items</option>
                                <option value="Furniture" ${product.category == 'Furniture' ? 'selected' : ''}>Furniture</option>
                                <option value="Baby Items" ${product.category == 'Baby Items' ? 'selected' : ''}>Baby Items</option>
                            </select>
                        </div>

                        <!-- Price -->
                        <div class="space-y-2">
                            <label for="price" class="label-modern flex items-center gap-2">
                                <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                                </svg>
                                Price (USD) <span class="text-red-500">*</span>
                            </label>
                            <div class="relative">
                                <span class="absolute left-5 top-4 text-gray-500 text-lg font-bold">$</span>
                                <input type="text" id="price" name="price" value="${product.price}" required
                                       class="input-field w-full pl-12 pr-5 py-4 border-2 border-gray-200 rounded-xl focus:border-purple-500 focus:outline-none text-gray-700 font-medium"
                                       placeholder="0.00"
                                       pattern="\d+(\.\d{1,2})?"
                                       oninput="formatPrice(this); validateFieldOnChange('price')">
                            </div>
                            <span id="priceFeedback" class="text-sm font-medium block"></span>
                            <p class="text-xs text-gray-500 flex items-center gap-1">
                                <svg class="w-3 h-3" fill="currentColor" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"/>
                                </svg>
                                Maximum 2 decimal places, range: 0.01 - 999999.99
                            </p>
                        </div>
                    </div>

                    <!-- Availability -->
                    <div class="space-y-2">
                        <label for="availability" class="label-modern flex items-center gap-2">
                            <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"/>
                            </svg>
                            Stock Quantity <span class="text-red-500">*</span>
                        </label>
                        <input type="text" id="availability" name="availability" value="${product.availability}" required
                               class="input-field w-full px-5 py-4 border-2 border-gray-200 rounded-xl focus:border-purple-500 focus:outline-none text-gray-700 font-medium"
                               placeholder="Enter quantity"
                               oninput="formatAvailability(this); validateFieldOnChange('availability')">
                        <span id="availabilityFeedback" class="text-sm font-medium block"></span>
                        <p class="text-xs text-gray-500 flex items-center gap-1">
                            <svg class="w-3 h-3" fill="currentColor" viewBox="0 0 20 20">
                                <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"/>
                            </svg>
                            Enter quantity in whole numbers only
                        </p>
                    </div>

                    <!-- Image Section -->
                    <div class="space-y-6 bg-gradient-to-br from-purple-50 to-blue-50 p-6 rounded-2xl border border-purple-100">
                        <h3 class="text-lg font-bold text-gray-800 flex items-center gap-2">
                            <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                            </svg>
                            Product Images
                        </h3>

                        <!-- Current Image -->
                        <div class="space-y-2">
                            <label class="label-modern">Current Image</label>
                            <c:choose>
                                <c:when test="${not empty product.imagePath}">
                                    <div class="bg-white p-5 rounded-xl inline-block shadow-md">
                                        <img src="${pageContext.request.contextPath}/${product.imagePath}"
                                             alt="${product.name}"
                                             class="current-image rounded-lg"
                                             style="width: 150px; height: 150px; object-fit: cover;">
                                    </div>
                                    <p class="text-xs text-gray-600 mt-2 flex items-center gap-1">
                                        <svg class="w-3 h-3" fill="currentColor" viewBox="0 0 20 20">
                                            <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"/>
                                        </svg>
                                        This image will be replaced if you upload a new one
                                    </p>
                                </c:when>
                                <c:otherwise>
                                    <div class="bg-white p-8 rounded-xl inline-flex items-center justify-center border-2 border-dashed border-gray-300">
                                        <div class="text-center">
                                            <svg class="w-16 h-16 mx-auto text-gray-300 mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                                            </svg>
                                            <p class="text-gray-500 text-sm font-medium">No image uploaded</p>
                                        </div>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <!-- Upload New Image -->
                        <div class="space-y-2">
                            <label for="image" class="label-modern">Upload New Image</label>
                            <label for="image" class="upload-zone flex flex-col items-center justify-center w-full h-40 rounded-xl cursor-pointer bg-white">
                                <div class="flex flex-col items-center justify-center pt-5 pb-6">
                                    <div class="w-16 h-16 bg-gradient-to-br from-purple-100 to-blue-100 rounded-full flex items-center justify-center mb-3">
                                        <svg class="w-8 h-8 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12"/>
                                        </svg>
                                    </div>
                                    <p class="mb-2 text-sm font-semibold text-gray-700">
                                        <span class="gradient-text">Click to upload</span> or drag and drop
                                    </p>
                                    <p class="text-xs text-gray-500 font-medium">JPG, PNG or GIF (100KB - 5MB)</p>
                                </div>
                                <input id="image" name="image" type="file" class="hidden" accept="image/jpeg,image/png,image/gif">
                            </label>
                            <span id="imageFeedback" class="text-sm font-medium block"></span>
                            <p class="text-xs text-gray-500 flex items-center gap-1">
                                <svg class="w-3 h-3" fill="currentColor" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"/>
                                </svg>
                                Leave empty to keep current image. Supported: JPG, PNG, GIF | Size: 100KB - 5MB
                            </p>
                        </div>
                    </div>

                    <!-- Action Buttons -->
                    <div class="flex flex-col sm:flex-row gap-4 pt-6">
                        <button type="submit"
                                class="btn-primary flex-1 text-white font-bold py-4 px-8 rounded-xl shadow-xl hover:shadow-2xl transition-all duration-300">
                            <span class="flex items-center justify-center gap-2 relative z-10">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
                                </svg>
                                Update Product
                            </span>
                        </button>
                        <a href="${pageContext.request.contextPath}/products" class="flex-1">
                            <button type="button"
                                    class="w-full bg-gray-100 hover:bg-gray-200 text-gray-700 font-bold py-4 px-8 rounded-xl transition-all duration-300 hover:shadow-lg border-2 border-gray-200">
                                <span class="flex items-center justify-center gap-2">
                                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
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
            <div class="mt-8 pt-8 border-t-2 border-gray-100 space-y-3">
                <div class="flex items-start gap-3 bg-red-50 p-4 rounded-xl">
                    <div class="flex-shrink-0 w-8 h-8 bg-red-100 rounded-lg flex items-center justify-center">
                        <svg class="w-5 h-5 text-red-600" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd"/>
                        </svg>
                    </div>
                    <p class="text-sm text-gray-700">
                        <strong class="font-semibold">Required Fields:</strong> All fields marked with <span class="text-red-500 font-bold">*</span> must be filled out.
                    </p>
                </div>
                <div class="flex items-start gap-3 bg-blue-50 p-4 rounded-xl">
                    <div class="flex-shrink-0 w-8 h-8 bg-blue-100 rounded-lg flex items-center justify-center">
                        <svg class="w-5 h-5 text-blue-600" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M6.267 3.455a3.066 3.066 0 001.745-.723 3.066 3.066 0 013.976 0 3.066 3.066 0 001.745.723 3.066 3.066 0 012.812 2.812c.051.643.304 1.254.723 1.745a3.066 3.066 0 010 3.976 3.066 3.066 0 00-.723 1.745 3.066 3.066 0 01-2.812 2.812 3.066 3.066 0 00-1.745.723 3.066 3.066 0 01-3.976 0 3.066 3.066 0 00-1.745-.723 3.066 3.066 0 01-2.812-2.812 3.066 3.066 0 00-.723-1.745 3.066 3.066 0 010-3.976 3.066 3.066 0 00.723-1.745 3.066 3.066 0 012.812-2.812zm7.44 5.252a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/>
                        </svg>
                    </div>
                    <p class="text-sm text-gray-700">
                        <strong class="font-semibold">Real-time Validation:</strong> Form validates automatically as you fill in the fields.
                    </p>
                </div>
            </div>
        </div>
    </div>
</body>
<%@ include file="footer.jsp" %>
</html>
// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader{
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String,dynamic> _ar = {
  "common": {
    "email": "البريد الإلكتروني",
    "password": "كلمة المرور",
    "confirm": "تأكيد",
    "cancel": "إلغاء",
    "loading": "جارٍ التحميل",
    "error": "خطأ"
  },
  "login": {
    "adminPortal": "بوابة المسؤولين",
    "title": "تسجيل الدخول للوحة الإدارة",
    "subtitle": "مخصص للمسؤولين فقط. أدخل بيانات حسابك للمتابعة",
    "forgotPassword": "نسيت كلمة المرور؟",
    "loginButton": "تسجيل الدخول",
    "messages": {
      "success": "تم تسجيل الدخول بنجاح",
      "emailRequired": "يرجى إدخال البريد الإلكتروني",
      "passwordRequired": "يرجى إدخال كلمة المرور",
      "invalidCredentials": "البريد الإلكتروني أو كلمة المرور غير صحيحة",
      "userNotFound": "هذا المستخدم غير موجود",
      "wrongPassword": "كلمة المرور غير صحيحة",
      "networkError": "تعذر الاتصال بالشبكة. يرجى التحقق من الاتصال",
      "unauthorized": "هذا الحساب ليس لديه صلاحية الدخول إلى لوحة الإدارة",
      "generalError": "حدث خطأ، يرجى المحاولة مرة أخرى"
    }
  },
  "dashboard": {
    "welcomeBack": "مرحباً بعودتك، {name}",
    "welcomeLoading": "مرحباً بعودتك",
    "title": "لوحة الإدارة",
    "role": "مسؤول",
    "todayOrders": "الطلبات اليوم",
    "totalProducts": "إجمالي المنتجات",
    "actionsTitle": "الإجراءات والعمليات",
    "actions": {
      "addProduct": "إضافة منتج جديد",
      "addProductDescription": "إضافة فاكهة أو خضار جديدة مع السعر والتفاصيل",
      "manageOrders": "إدارة الطلبات",
      "manageOrdersDescription": "متابعة وتحديث حالات طلبات الزبائن والشحن",
      "featuredProducts": "إضافة المنتجات المميزة",
      "featuredProductsDescription": "رفع وتحديث بانرات العروض المميزة في الصفحة الرئيسية",
      "sendNotification": "إرسال إشعار ترويجي",
      "sendNotificationDescription": "إرسال رسائل وحملات تسويقية وتنبيهات لجميع المستخدمين",
      "manageAdmins": "إدارة المسؤولين",
      "manageAdminsDescription": "ترقية المستخدمين عبر البريد الإلكتروني ومنحهم صلاحيات المسؤول"
    },
    "signOut": "تسجيل الخروج من لوحة التحكم",
    "signOutDialog": {
      "title": "هل ترغب في تسجيل الخروج؟",
      "message": "ستحتاج إلى تسجيل الدخول مرة أخرى للوصول إلى لوحة الإدارة",
      "decline": "لا أرغب"
    },
    "messages": {
      "signOutSuccess": "تم تسجيل الخروج بنجاح"
    }
  },
  "addProduct": {
    "title": "إضافة منتج جديد",
    "imageTitle": "صورة المنتج",
    "selectImage": "اضغط لاختيار صورة المنتج",
    "imageFormat": "PNG أو JPG بحد أقصى 5 ميجابايت",
    "nameAr": "الاسم بالعربي",
    "nameEn": "الاسم بالإنجليزي",
    "nameArHint": "مثال: فراولة",
    "nameEnHint": "مثال: Strawberry",
    "price": "سعر المنتج",
    "priceHint": "{price}",
    "sku": "كود المنتج (SKU)",
    "skuHint": "strw-01",
    "expiration": "مدة الصلاحية",
    "expirationHint": "{months}",
    "calories": "السعرات الحرارية",
    "caloriesHint": "{calories}",
    "quantity": "الكمية المتوفرة",
    "quantityHint": "{quantity}",
    "description": "وصف المنتج",
    "descriptionHint": "اكتب تفاصيل ومصدر الفاكهة الطازجة...",
    "organic": "منتج عضوي 100%",
    "organicDescription": "بدون مبيدات أو مواد كيميائية",
    "addButton": "إضافة المنتج للمتجر",
    "messages": {
      "success": "تمت إضافة المنتج بنجاح",
      "imageRequired": "يرجى اختيار صورة المنتج",
      "fieldsRequired": "يرجى تعبئة الحقول المطلوبة",
      "generalError": "حدث خطأ، يرجى المحاولة مرة أخرى"
    }
  },
  "database": {
    "messages": {
      "addData": "تعذرت إضافة البيانات إلى قاعدة البيانات",
      "getData": "تعذر جلب البيانات من قاعدة البيانات",
      "getSingleData": "تعذر جلب العنصر المحدد",
      "searchData": "تعذر البحث عن البيانات",
      "updateData": "تعذر تحديث البيانات",
      "saveData": "تعذر حفظ البيانات"
    }
  },
  "orders": {
    "title": "الطلبات",
    "search": "البحث",
    "empty": "لا توجد طلبات",
    "statusLabel": "حالة الطلب",
    "userId": "معرّف المستخدم",
    "orderNumber": "رقم الطلب",
    "totalPrice": "السعر الإجمالي",
    "cashPayment": "وسيلة الدفع",
    "orderDate": "تاريخ الطلب",
    "items": "المنتجات المطلوبة",
    "totalValue": "{amount} {currency}",
    "currency": "جنيه",
    "dateValue": "{day} {month} {year}",
    "user": {
      "orderFrom": "طلب من",
      "name": "الاسم"
    },
    "address": {
      "title": "تفاصيل العنوان",
      "address": "العنوان",
      "apartment": "رقم الشقة",
      "city": "المدينة",
      "recipient": "المستلم",
      "phone": "رقم الهاتف"
    },
    "product": {
      "code": "كود المنتج",
      "name": "اسم المنتج",
      "price": "سعر المنتج",
      "quantity": "كمية المنتج"
    },
    "status": {
      "pending": "قيد الانتظار",
      "accepted": "تم قبول الطلب",
      "shipped": "تم شحنه",
      "outForDelivery": "في الطريق",
      "delivered": "تم التسليم",
      "current": "الحالة الحالية: {status}"
    },
    "payment": {
      "cash": "نقداً",
      "notCash": "غير نقدي"
    },
    "months": {
      "january": "يناير",
      "february": "فبراير",
      "march": "مارس",
      "april": "أبريل",
      "may": "مايو",
      "june": "يونيو",
      "july": "يوليو",
      "august": "أغسطس",
      "september": "سبتمبر",
      "october": "أكتوبر",
      "november": "نوفمبر",
      "december": "ديسمبر"
    },
    "seeMore": "عرض التفاصيل",
    "seeLess": "إخفاء التفاصيل",
    "messages": {
      "accepted": "تم قبول الطلب بنجاح",
      "shipped": "تم شحن الطلب بنجاح",
      "outForDelivery": "الطلب في الطريق إلى العميل",
      "delivered": "تم تسليم الطلب بنجاح",
      "alreadyProcessed": "تم تحديث هذه الحالة مسبقاً",
      "completePrevious": "يرجى إكمال الحالات السابقة أولاً"
    }
  },
  "addFeaturedProduct": {
    "title": "إضافة بانر مميز",
    "imageTitle": "رفع صورة بانر مميز جديد",
    "selectImage": "اضغط لاختيار صورة البانر",
    "imageRequirements": "المقاس الموصى به: {width} × {height} بكسل (JPG أو WebP)",
    "publishButton": "نشر البانر المميز",
    "messages": {
      "success": "تمت إضافة البانر المميز بنجاح",
      "imageRequired": "يرجى إرفاق صورة البانر",
      "generalError": "حدث خطأ، يرجى المحاولة مرة أخرى"
    }
  },
  "addNotification": {
    "title": "إرسال إشعار للمستخدمين",
    "notificationTitle": "عنوان الإشعار",
    "titleHint": "وصلت تخفيضات نهاية الأسبوع! 🔥",
    "message": "نص الرسالة",
    "messageHint": "استمتع بخصم يصل إلى {discount}% على تشكيلة مختارة من الفواكه الطازجة. اطلب الآن واستلم طلبك خلال {minutes} دقيقة!",
    "imageOptional": "صورة مرفقة بالإشعار (اختيارية)",
    "selectImage": "اضغط لرفع صورة ترويجية",
    "sendButton": "إرسال الإشعار الآن",
    "messages": {
      "imageRequired": "يرجى إرفاق صورة مع الإشعار",
      "success": "تم نشر الإشعار بنجاح"
    }
  },
  "splash": {
    "title": "لوحة الإدارة",
    "adminPortal": "بوابة المسؤولين"
  },
  "secureStorage": {
    "messages": {
      "deleteData": "تعذر حذف البيانات من التخزين الآمن",
      "getData": "تعذر جلب البيانات من التخزين الآمن",
      "saveData": "تعذر حفظ البيانات في التخزين الآمن"
    }
  },
  "manageAdmins": {
    "title": "إدارة المسؤولين",
    "promoteUser": {
      "title": "ترقية مستخدم عبر البريد الإلكتروني",
      "description": "أدخل بريد مستخدم مسجل للبحث عن حسابه ومنحه صلاحيات المسؤول",
      "paste": "لصق",
      "verificationNote": "سيتم التحقق من الحساب قبل إنشاء سجل الصلاحيات",
      "searchAndPromote": "البحث والترقية إلى مسؤول"
    },
    "currentAdmins": {
      "title": "عرض قائمة المسؤولين الحاليين",
      "description": "استعراض الحسابات التي لديها صلاحيات المسؤول (العدد: {count})"
    },
    "adminsList": {
      "title": "قائمة المسؤولين الحاليين",
      "count": "{count} مسؤولين",
      "activeAccounts": "الحسابات النشطة",
      "fullAccess": "صلاحية كاملة",
      "empty": "لا يوجد مسؤولون حتى الآن",
      "userAdded": "تمت إضافة المسؤول بنجاح",
      "userAlreadyAdmin": "هذا المستخدم مسؤول بالفعل"
    },
    "resultsTitle": "نتائج البحث والتحقق",
    "previewStates": "حالات توضيحية",
    "userId": "معرّف المستخدم: {id}",
    "userFound": "تم العثور على المستخدم",
    "userNotFound": "لم يتم العثور على مستخدم بهذا البريد الإلكتروني",
    "confirmPromotion": "تأكيد ترقية المستخدم إلى مسؤول",
    "messages": {
      "checkAdminPermissions": "حدث خطأ أثناء التحقق من صلاحيات المستخدم"
    }
  }
};
static const Map<String,dynamic> _en = {
  "common": {
    "email": "Email",
    "password": "Password",
    "confirm": "Confirm",
    "cancel": "Cancel",
    "loading": "Loading",
    "error": "Error"
  },
  "login": {
    "adminPortal": "Admin Portal",
    "title": "Sign in to the dashboard",
    "subtitle": "For administrators only. Enter your account details to continue",
    "forgotPassword": "Forgot password?",
    "loginButton": "Sign In",
    "messages": {
      "success": "Signed in successfully",
      "emailRequired": "Please enter your email",
      "passwordRequired": "Please enter your password",
      "invalidCredentials": "Email or password is incorrect",
      "userNotFound": "This user does not exist",
      "wrongPassword": "Password is incorrect",
      "networkError": "Unable to connect. Please check your network connection",
      "unauthorized": "This account does not have permission to access the dashboard",
      "generalError": "An error occurred. Please try again"
    }
  },
  "dashboard": {
    "welcomeBack": "Welcome back, {name}",
    "welcomeLoading": "Welcome back",
    "title": "Admin Dashboard",
    "role": "Admin",
    "todayOrders": "Today's Orders",
    "totalProducts": "Total Products",
    "actionsTitle": "Actions",
    "actions": {
      "addProduct": "Add New Product",
      "addProductDescription": "Add a new fruit or vegetable with price and details",
      "manageOrders": "Manage Orders",
      "manageOrdersDescription": "Monitor and update customer orders and shipping",
      "featuredProducts": "Featured Products",
      "featuredProductsDescription": "Update promotional banners on the homepage",
      "sendNotification": "Send Promotional Notification",
      "sendNotificationDescription": "Send marketing messages and alerts to all users",
      "manageAdmins": "Manage Admins",
      "manageAdminsDescription": "Promote users by email and grant them admin permissions"
    },
    "signOut": "Sign out of the dashboard",
    "signOutDialog": {
      "title": "Sign out?",
      "message": "You will need to sign in again to access the dashboard",
      "decline": "Cancel"
    },
    "messages": {
      "signOutSuccess": "Signed out successfully"
    }
  },
  "addProduct": {
    "title": "Add New Product",
    "imageTitle": "Product Image",
    "selectImage": "Tap to select a product image",
    "imageFormat": "PNG or JPG, up to 5 MB",
    "nameAr": "Arabic Name",
    "nameEn": "English Name",
    "nameArHint": "Example: Strawberry",
    "nameEnHint": "Example: Strawberry",
    "price": "Product Price",
    "priceHint": "{price}",
    "sku": "Product Code (SKU)",
    "skuHint": "strw-01",
    "expiration": "Shelf Life",
    "expirationHint": "{months}",
    "calories": "Calories",
    "caloriesHint": "{calories}",
    "quantity": "Available Quantity",
    "quantityHint": "{quantity}",
    "description": "Product Description",
    "descriptionHint": "Enter the details and source of the fresh produce...",
    "organic": "100% Organic",
    "organicDescription": "No pesticides or chemicals",
    "addButton": "Add Product to Store",
    "messages": {
      "success": "Product added successfully",
      "imageRequired": "Please select a product image",
      "fieldsRequired": "Please complete all required fields",
      "generalError": "An error occurred. Please try again"
    }
  },
  "database": {
    "messages": {
      "addData": "Unable to add data to the database",
      "getData": "Unable to retrieve data from the database",
      "getSingleData": "Unable to retrieve the selected item",
      "searchData": "Unable to search for data",
      "updateData": "Unable to update data",
      "saveData": "Unable to save data"
    }
  },
  "orders": {
    "title": "Orders",
    "search": "Search",
    "empty": "No orders found",
    "statusLabel": "Order Status",
    "userId": "User ID",
    "orderNumber": "Order Number",
    "totalPrice": "Total Price",
    "cashPayment": "Payment Method",
    "orderDate": "Order Date",
    "items": "Items Ordered",
    "totalValue": "{amount} {currency}",
    "currency": "EGP",
    "dateValue": "{day} {month}, {year}",
    "user": {
      "orderFrom": "Order placed by",
      "name": "Name"
    },
    "address": {
      "title": "Shipping Address",
      "address": "Address",
      "apartment": "Apartment",
      "city": "City",
      "recipient": "Recipient",
      "phone": "Phone"
    },
    "product": {
      "code": "Product Code",
      "name": "Product Name",
      "price": "Product Price",
      "quantity": "Quantity"
    },
    "status": {
      "pending": "Pending",
      "accepted": "Accepted",
      "shipped": "Shipped",
      "outForDelivery": "Out for delivery",
      "delivered": "Delivered",
      "current": "Current status: {status}"
    },
    "payment": {
      "cash": "Cash",
      "notCash": "Non-cash"
    },
    "months": {
      "january": "January",
      "february": "February",
      "march": "March",
      "april": "April",
      "may": "May",
      "june": "June",
      "july": "July",
      "august": "August",
      "september": "September",
      "october": "October",
      "november": "November",
      "december": "December"
    },
    "seeMore": "View Details",
    "seeLess": "Hide Details",
    "messages": {
      "accepted": "Order accepted successfully",
      "shipped": "Order shipped successfully",
      "outForDelivery": "The order is on its way to the customer",
      "delivered": "Order delivered successfully",
      "alreadyProcessed": "This status has already been updated",
      "completePrevious": "Please complete the previous steps first"
    }
  },
  "addFeaturedProduct": {
    "title": "Add Featured Banner",
    "imageTitle": "Upload a New Featured Banner",
    "selectImage": "Tap to choose a banner image",
    "imageRequirements": "Recommended size: {width} × {height} px (JPG or WebP)",
    "publishButton": "Publish Featured Banner",
    "messages": {
      "success": "Featured banner added successfully",
      "imageRequired": "Please attach a banner image",
      "generalError": "An error occurred. Please try again"
    }
  },
  "addNotification": {
    "title": "Send a Notification",
    "notificationTitle": "Notification Title",
    "titleHint": "Weekend deals are here! 🔥",
    "message": "Message",
    "messageHint": "Enjoy up to {discount}% off a handpicked selection of fresh fruit. Order now and get it delivered in {minutes} minutes!",
    "imageOptional": "Notification Image (Optional)",
    "selectImage": "Tap to upload a promotional image",
    "sendButton": "Send Notification Now",
    "messages": {
      "imageRequired": "Please attach an image to the notification",
      "success": "Notification published successfully"
    }
  },
  "splash": {
    "title": "Admin Dashboard",
    "adminPortal": "Admin Portal"
  },
  "secureStorage": {
    "messages": {
      "deleteData": "Unable to delete data from secure storage",
      "getData": "Unable to retrieve data from secure storage",
      "saveData": "Unable to save data to secure storage"
    }
  },
  "manageAdmins": {
    "title": "Manage Admins",
    "promoteUser": {
      "title": "Promote a User by Email",
      "description": "Enter a registered user's email to find their account and grant admin access",
      "paste": "Paste",
      "verificationNote": "The account will be verified before an admin permission record is created",
      "searchAndPromote": "Find and Promote to Admin"
    },
    "currentAdmins": {
      "title": "View Current Admins",
      "description": "Browse accounts with admin permissions ({count} admins)"
    },
    "adminsList": {
      "title": "Current Admins",
      "count": "{count} admins",
      "activeAccounts": "Active Accounts",
      "fullAccess": "Full Access",
      "empty": "There are no admins yet",
      "userAdded": "Admin added successfully",
      "userAlreadyAdmin": "This user is already an admin"
    },
    "resultsTitle": "Search and Verification Results",
    "previewStates": "Preview States",
    "userId": "User ID: {id}",
    "userFound": "User Found",
    "userNotFound": "No user was found with this email address",
    "confirmPromotion": "Confirm User Promotion to Admin",
    "messages": {
      "checkAdminPermissions": "An error occurred while checking the user's admin permissions"
    }
  }
};
static const Map<String, Map<String,dynamic>> mapLocales = {"ar": _ar, "en": _en};
}

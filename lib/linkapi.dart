class AppLink {
  // عنوان الخادم (مع دعم بيئات متعددة)
  static const String server = "http://127.0.0.1:8000";
  // روابط اختبار
  static const String test = "$server/api.php";

  // روابط المصادقة
  static const String login = "$server/api/Login"; // رابط تسجيل الدخول
  static const String signUp = "$server/api/register"; // رابط إنشاء حساب
  static const String verifycodessignup =
      "$server/api/verify-code"; // رابط التحقق من الكود

  static const String resend = "$server/auth/resnd_verCode";

  static const String forgotpassword = "$server/api/forgot-password"; //

  static const String resetPassword = "$server/api/password_update"; //
  static const String verifycodeforgetpassword = "$server/api/check-code";

  static const String homepage =
      "$server/api/All_category"; // رابط الصفحة الرئيسية;

  static String productDetails(String id) => "$server/api/item/$id";

  // static String items = "$server/api/category/2"; // رابط العناصر حسب الفئة

  static String items(String categoryId) => "$server/api/category/$categoryId";

  static const String offerPage = "$server/api/discountedItems"; // رابط العروض

  static String item(String itemid) => "$server/api/item/$itemid";

  static const String imageststatic =
      "ecommerce_backend_flutter/public/storage/images/categories";
  //  static const String imageststatic = "/assets/svg/images";

  // static const String imagestCategories = "assets/svg/images/categories";
  // static const String imagestCategories = "assets/svg/";
// static const String imagestCategories = "http://127.0.0.1:8000/uploads/categories";
static const String imagestCategories = "http://127.0.0.1:8000/uploads/categories/";

  static const String imagestItems = "assets/svg/img/";

  //========================== Image ============================

  static const String favoriteAdd = "$server/api/add_to_favorite";
  static const String favoriteRemove = "$server/api/remove_from_favorite";
  static const String favoriteView = "$server/api/getFavorites";
  static const String deletefromfavroite = "$server/api/delete_Favorite";
  //========================== Cart ============================
  static const String cartview = "$server/api/get_cart_items";
  static const String cartadd = "$server/api/add_to_cart";
  static const String cartdelete = "$server/api/delete_cart";
  static const String cartgetcountitems = "$server/api/count_CartItems";
  static const String searchitems = "$server/api/search_items";
  static const String checkout = "$server/api/orderAdd";
  static const String getcheckout = "$server/api/orderAdd";
  static const String checkoutdelete = "$server/api/deleteOrder";
  //=============================address===========================

  static const String addressView = "$server/api/getUserAddresses";
  static const String addressAdd = "$server/api/add_address";
  static const String addressEdit = "$server/api/updateAddress";
  static const String addressDelete = "$server/api/removeLocation";
//////////////////////////////coupon/////////////////////////

  static const String checkcoupon = "$server/api/checkCoupon";
  //========================== Orders ============================
  static const String orderspending = "$server/api/All_orders";
  static const String ordersarchive = "$server/api/getArchiveOrders";
  static const String ordersdetails = "$server/api/orderDetails";
  static const String ordersdelete = "$server/api/deleteOrder";
  static const String ordersrating = "$server/api/rateOrder";

  //========================== Settings ============================
  static const String settings = "$server/api/settings";

  //========================== Profile ============================
  static const String profile = "$server/api/profile";
  //========================== Notifications ============================
  static const String notifications = "$server/api/getnotifi";
  static const String notificationsDelete = "$server/api/deleteNotification";
  static const String sendAndSaveNotification =
      "$server/api/sendAndSaveNotification";

  //==============================deliveryAuth===========================
  static const String deliveryLogin = "$server/api/delivery_Login";
  static const String deliveryregister = "$server/api/delivery_register";
  static const String deliveryverifycode = "$server/api/delivery_verifycode";
  static const String deliveryforgotpassword =
      "$server/api/delivery_forgotpassword";

  static const String deliveryresend = "$server/api/delivery_resend_verCode";
  static const String deliveryresetpassword =
      "$server/api/delivery_password_update";

//=====================================delivery===========================

  static const String availableOrders = "$server/api/availableOrders";
  static const String deliveryOrders = "$server/api/deliveryOrders";
  static const String acceptOrder = "$server/api/acceptOrder";

  static const String getOrderDetails = "$server/api/getOrderDetails";
  static const String updateOrderStatus = "$server/api/updateOrderStatus";
  static const String allAproved = "$server/api/All-Aproved";
  static const String deliveryComplete = "$server/api/DeliveryComplete";

  static const String CollectCash = "$server/api/CollectCash";
  static const String getCash = "$server/api/All_Collection";

//================================AdminAuth====================================
  static const String adminLogin = "$server/api/Admin_Login";
  static const String adminregister = "$server/api/Admin_register";
  static const String adminverifycode = "$server/api/Admin_verifycode";
  static const String adminforgotpassword = "$server/api/admin_forgotpassword";
  static const String adminresend = "$server/api/admin_resend_verCode";
  static const String adminresetpassword = "$server/api/admin_password_update";
  //================================Admincrud====================================
  static const String adminAllCategory = "$server/api/All_catgores";
  static const String adminAddCategory = "$server/api/addcategory";
  static const String adminUpdateCategory = "$server/api/updateCategory";
static const String adminDeleteCategory = "$server/api/deletecategory";
  static const String adminAllItems = "$server/api/catgroyAndItems";
  static const String adminAddItems = "$server/api/addItems";
  static const String adminUpdateItems = "$server/api/admin/updateItems";
  static const String adminDeleteItems = "$server/api/admin/deleteItems";
  static const String adminAllOrders = "$server/api/Admin_orders";
  static const String adminUpdateOrders = "$server/api/admin/updateOrders";
  static const String adminDeleteOrders = "$server/api/admin/deleteOrders";
  static const String searchAdminitem = "$server/api/searchItem";
    static const String adminAcceptOrder = "$server/api/Admin_AcceptOrder";
    static const String adminAllCustomers = "$server/api/Admin_AllCustomers";
    static const String adminAlldelivery = "$server/api/Admin_deliveries";
    //================================AdminDashboard====================================
  static const String adminDashboard = "$server/api/AdminDashboard";







  

}

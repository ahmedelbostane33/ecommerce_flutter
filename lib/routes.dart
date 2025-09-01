import 'package:ecommercee/bindings/Bindingproduct.dart';
import 'package:ecommercee/core/constant/routes.dart';
import 'package:ecommercee/core/middleware/mymiddleware.dart';
import 'package:ecommercee/data/datasource/auth/%D9%90AdminAuth/AdminLogin.dart';
import 'package:ecommercee/data/datasource/auth/%D9%90AdminAuth/AdminSiginup.dart';
import 'package:ecommercee/data/datasource/auth/%D9%90AdminAuth/Adminverfiycode.dart';
import 'package:ecommercee/view/checkout.dart' show Checkout;
import 'package:ecommercee/view/screen/Admin/AdminPage/AdminDashboardScreen.dart';
import 'package:ecommercee/view/screen/Admin/AdminPage/CategoriesPage.dart';
import 'package:ecommercee/view/screen/Admin/AdminPage/DeliveryPage.dart';
import 'package:ecommercee/view/screen/Admin/AdminPage/ProductsPage.dart';
import 'package:ecommercee/view/screen/Admin/AdminPage/UsersPage.dart';
import 'package:ecommercee/view/screen/Admin/AdminPage/orders.dart';
import 'package:ecommercee/view/screen/OfferPage.dart';
import 'package:ecommercee/view/screen/PaymentCardPage.dart';
import 'package:ecommercee/view/screen/address/add.dart';
import 'package:ecommercee/view/screen/address/adddetails.dart';
import 'package:ecommercee/view/screen/address/view.dart';
import 'package:ecommercee/view/screen/auth/forgetpassword.dart';

import 'package:ecommercee/view/screen/auth/login.dart';
import 'package:ecommercee/view/screen/auth/resetpassword.dart';
import 'package:ecommercee/view/screen/auth/signup.dart';
import 'package:ecommercee/view/screen/auth/success_resetpassword.dart';
import 'package:ecommercee/view/screen/auth/success_signup.dart';
import 'package:ecommercee/view/screen/auth/verifycode.dart';
import 'package:ecommercee/view/screen/auth/verifycodesignup.dart';
import 'package:ecommercee/view/screen/cart.dart';
import 'package:ecommercee/view/screen/deliveryAuth/login.dart';
import 'package:ecommercee/view/screen/deliveryAuth/siginup.dart';
import 'package:ecommercee/view/screen/deliveryAuth/verifycodesignup.dart';
import 'package:ecommercee/view/screen/deliveryPages/ApprovedOrders.dart';
import 'package:ecommercee/view/screen/deliveryPages/Deliversettings.dart';
import 'package:ecommercee/view/screen/deliveryPages/Deliverynotifications.dart';
import 'package:ecommercee/view/screen/deliveryPages/deliveyCash.dart';
import 'package:ecommercee/view/screen/deliveryPages/homepage.dart';
import 'package:ecommercee/view/screen/deliveryPages/rating.dart';
import 'package:ecommercee/view/screen/home.dart';
import 'package:ecommercee/view/screen/homescreen.dart';
import 'package:ecommercee/view/screen/items.dart';
import 'package:ecommercee/view/screen/myfavorite.dart';
import 'package:ecommercee/view/screen/onboarding.dart';
import 'package:ecommercee/view/screen/orders/details.dart';
import 'package:ecommercee/view/screen/orders/notification.dart';
import 'package:ecommercee/view/screen/orders/pending.dart';
import 'package:ecommercee/view/screen/productdetails.dart';
import 'package:ecommercee/view/screen/settings.dart';
import 'package:get/get.dart';

List<GetPage<dynamic>>?   routes = [



  GetPage(name: "/", page: () => const  OnBoarding() ,  middlewares:[MyMiddleWare()]),

  GetPage(name: AppRoute.login, page: () => const Login()),
  GetPage(name: AppRoute.signUp, page: () => const SignUp()),
  GetPage(name: AppRoute.forgetPassword, page: () => const ForgetPassword()),
  GetPage(name: AppRoute.verfiyCode, page: () => const VerfiyCode()),
  GetPage(name: AppRoute.verfiyCodeSignUp, page: () => const VerfiyCodeSignUp()),
  GetPage(name: AppRoute.resetPassword, page: () => const ResetPassword()),
  GetPage(name: AppRoute.successResetpassword, page: () => SuccessResetPassword()),
  GetPage(name: AppRoute.successSignUp, page: () => const SuccessSignUp()),
  GetPage(name: AppRoute.onBoarding, page: () => const OnBoarding()),
  GetPage(name: AppRoute.homepage, page: () => HomePage()),
   GetPage(name: AppRoute.homepage, page: () => const HomeScreen()), 
  GetPage(name: AppRoute.items, page: () => const Items()), 
GetPage(
  name: AppRoute.productdetails,
  page: () => const ProductDetails(),
  binding: ProductDetailsBinding(), // ✅ الإضافة دي هي اللي بتحل المشكلة
),
    GetPage(name: AppRoute.myfavroite, page: () => const MyFavorite()), 
    GetPage(name: AppRoute.cart, page: () => const Cart()), 
    GetPage(name: AppRoute.settings, page: () => const Settings()), 
      GetPage(name: AppRoute.addressview, page: () => const AddressView()),
      GetPage(name: AppRoute.addressadd, page: () => const AddressAdd()),
    GetPage(name: AppRoute.addressadddetails, page: () => const AddressAddDetails()),
      GetPage(name: AppRoute.checkout, page: () => const Checkout()),
    // GetPage(name: AppRoute.productDetails, page: () => const ProductDetailsScreen()), 

    GetPage(name: AppRoute.orderspending, page: () => const OrdersPending()),
  // GetPage(name: AppRoute.ordersarchive, page: () => const OrdersArchiveView()),
  GetPage(name: AppRoute.ordersdetails, page: () => const OrdersDetails()),
  // GetPage(name: AppRoute.addressadddetails, page: () => const AddressAddDetails()), 
  GetPage(name: AppRoute.NotificationsPage, page: () => const NotificationsPage()),
//offers
  GetPage(name: AppRoute.offers, page: () => const OffersPage()),
  // GetPage(name: AppRoute.offerDetails, page: () => const OfferDetailsPage()),
  // GetPage(name: AppRoute.offerAdd, page: () => const OfferAddPage()),
  // GetPage(name: AppRoute.offerEdit, page: () => const OfferEditPage()),
  // GetPage(name: AppRoute.offerDelete, page: () => const OfferDeletePage()),
//=========================deliveryPages======================================
GetPage(name: AppRoute.deliveryLogin, page: () => const DeliveryLoginScreen()),
GetPage(name: AppRoute.deliverySignUp, page: () => const DeliverySignUpScreen()),
GetPage(name: AppRoute.deliveryVerifyCode, page: () => const DeliveryVerificationScreen()),
GetPage(name: AppRoute.deliveryhome, page: () => const deliveryhome()),
GetPage(name: AppRoute.ApprovedOrders, page: () => const deliveryApproving()),
GetPage(name: AppRoute.Deliversettings, page: () => const Deliveysetting()),
GetPage(name: AppRoute.Deliverynotifications, page: () => const Deliverynotifications()),
GetPage(name: AppRoute.CashOrders, page: () => const Deliveycash()),
GetPage(name: AppRoute.rating, page: () => const deliveryRating()),




//=========================AdminPage====================================
GetPage(name: AppRoute.adminLogin, page: () => const AdminloginScreen()),
GetPage(name: AppRoute.adminSignUp, page: () => const Adminsiginup()),
GetPage(name: AppRoute.adminVerifyCode, page: () => const AdminVerificationScreen()),

// GetPage(name: AppRoute.adminForgetPassword, page: () => const AdminForgetPasswordScreen()),
// GetPage(name: AppRoute.adminResetPassword, page: () => const AdminResetPasswordScreen()),
 
//=====================================Admin=======================================
  GetPage(name: AppRoute.adminDasshboardAdmin, page: () => AdminDashboardScreen()),
  GetPage(name: AppRoute.adminDashboardOrders, page: () => OrdersPage()),
  GetPage(name: AppRoute.adminDashboardItems, page: () => ProductPage()),
  GetPage(name: AppRoute.adminDashboardcatgories, page: () => CategoriesPage()),


  GetPage(name: AppRoute.adminDashboardUsers, page: () => UsersPage()),
  GetPage(name: AppRoute.adminDashboardDelivery, page: () => DeliveryPage()),

  GetPage(name: AppRoute.Paymentcardpage, page: () => PaymentCardPage()),
  
  // GetPage(name: AppRoute.adminDashboardAdminsetting, page: () => AdminsPageSetting()),














];











//  AppRoute.login: (context) => const Login(),
//   AppRoute.signUp: (context) => const SignUp(),
//   AppRoute.forgetPassword: (context) => const ForgetPassword(),
//   AppRoute.verfiyCode: (context) => const VerfiyCode(),
//   AppRoute.resetPassword: (context) => const ResetPassword(),
//   // AppRoute.checkemail: (context) => const CheckEmail(),
//   AppRoute.successResetpassword: (context) =>  SuccessResetPassword(),
//   AppRoute.successSignUp: (context) => const SuccessSignUp(),
//   AppRoute.verfiyCodeSignUp: (context) => const VerfiyCodeSignUp(),
//   AppRoute.onBoarding: (context) => const OnBoarding() , 
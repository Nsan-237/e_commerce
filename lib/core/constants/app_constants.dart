class AppConstants {
  // App Info
  static const String appName = 'ShopEase';
  static const String appVersion = '1.0.0';

  // SharedPreferences Keys
  static const String keyOnboarded = 'onboarded';
  static const String keyLoggedIn = 'logged_in';
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';
  static const String keyUserPhone = 'user_phone';
  static const String keyUserAvatar = 'user_avatar';
  static const String keyCart = 'cart_items';
  static const String keyAddresses = 'saved_addresses';
  static const String keyOrders = 'orders';
  static const String keyNotifications = 'notifications';

  // Tawk.to (TODO: Replace with your actual Tawk.to widget ID)
  static const String tawkToPropertyId = 'YOUR_TAWKTO_PROPERTY_ID';
  static const String tawkToChatId = 'YOUR_TAWKTO_CHAT_ID';

  // Pagination
  static const int productsPerPage = 10;

  // Order Statuses
  static const String statusPending = 'Pending';
  static const String statusProcessing = 'Processing';
  static const String statusShipped = 'Shipped';
  static const String statusDelivered = 'Delivered';
  static const String statusCancelled = 'Cancelled';
}

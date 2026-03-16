class ARoutes {
  static const login = '/login';
  static const forgetPassword = '/forget-password';
  static const resetPassword = '/reset-password';


  static const home = '/home';
  static const quote = '/quote';
  static const request = '/request';
  static const message = '/message';
  static const calendar = '/calendar';
  static const sched = '/sched';
  static const setting = '/setting';
  static const logout = '/logout';
  static const notFound = '/page-not-found';

  static List sidebarMenuItems = [
    login,
    forgetPassword,
    resetPassword,

    home, 
    quote,
    notFound];
}
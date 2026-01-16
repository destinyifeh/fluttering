import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class QuickActionsItems {
  final Widget icon;
  final String label;

  QuickActionsItems({required this.icon, required this.label});
}

final quickActions = [
  QuickActionsItems(
    icon: Image.asset('assets/images/wallet-add.png', height: 24, width: 24),
    label: 'Fund Wallet',
  ),

  QuickActionsItems(
    icon: Image.asset('assets/images/wallet-minus.png', height: 24, width: 24),
    label: 'Withdraw',
  ),

  QuickActionsItems(
    icon: Image.asset('assets/images/receipt.png', height: 24, width: 24),
    label: 'Pay Bills',
  ),

  QuickActionsItems(
    icon: Image.asset('assets/images/card.png', height: 24, width: 24),
    label: 'Cards',
  ),

  QuickActionsItems(
    icon: Image.asset('assets/images/mobile.png', height: 24, width: 24),
    label: 'Airtime',
  ),

  QuickActionsItems(
    icon: Image.asset('assets/images/wifi.png', height: 24, width: 24),
    label: 'Data',
  ),

  QuickActionsItems(
    icon: Image.asset('assets/images/monitor.png', height: 24, width: 24),
    label: 'Cable TV',
  ),
  QuickActionsItems(
    icon: Image.asset('assets/images/lamp-charge.png', height: 24, width: 24),
    label: 'Utility',
  ),
];

class AppConfig {
  static final String userApiBaseUrl = dotenv.env['GET_USER_API_URL']!;
  static final String userPhotoApiBaseUrl =
      dotenv.env['GET_USER_PHOTO_API_URL']!;
}




//on provider details , these tags under services offered, i think you should find away for it to be entered at the point of onboarding or just handle it the best way. Also on the providers card or providers details they should be a sign for customers to know this a business like there should be a differentiation from individual providers. Alos when chat is closed let them know that since the chats is closes it will be deleted from the server after three days 
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class DashboardWalletWidget extends StatefulWidget {
  const DashboardWalletWidget({super.key});

  @override
  State<DashboardWalletWidget> createState() => _DashboardWalletWidgetState();
}

class _DashboardWalletWidgetState extends State<DashboardWalletWidget> {
  bool showAmount = false;

  void onCopy(BuildContext context, String value) {
    if (kDebugMode) {
      debugPrint('$value the value');
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Copied!',
            style: TextStyle(color: Color(0XFF000A4A)),
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
          backgroundColor: Colors.white,
          behavior: SnackBarBehavior.floating,
          padding: EdgeInsets.zero,

          width: MediaQuery.of(context).size.width > 420
              ? MediaQuery.of(context).size.width * 0.20
              : MediaQuery.of(context).size.width * 0.30,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          showCloseIcon: false,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 176,
          width: double.infinity,
          child: Card(
            color: Color(0XFF000A4A),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,

                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 20,
                      ),
                      minimumSize: Size(0, 0),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      overlayColor: Colors.transparent,
                    ),

                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,

                      children: [
                        Text(
                          'Transaction History',
                          style: TextStyle(
                            color: Color(0XFFFFFFFF),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            height: 1.50,
                          ),
                        ),
                        Icon(
                          Icons.arrow_right,
                          size: 15,
                          color: Color(0XFFFFFFFF),
                        ),
                      ],
                    ),
                  ),
                ),

                Row(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Wallet Balance',

                      style: TextStyle(
                        color: Color(0XFFFFFFFF),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),

                    // IconButton(
                    //   onPressed: () {},
                    //   style: IconButton.styleFrom(
                    //     padding: EdgeInsets.zero,
                    //     tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    //     minimumSize: Size(0, 0),
                    //   ),
                    //   icon: Icon(Icons.remove_red_eye, color: Colors.white),
                    //   iconSize: 12,
                    // ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          showAmount = !showAmount;
                        });
                      },

                      child: Icon(
                        !showAmount
                            ? Icons.remove_red_eye
                            : Icons.remove_red_eye_outlined,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ],
                ),

                Row(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'NGN',
                      style: TextStyle(
                        fontSize: 24,
                        height: 1.40,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -2,
                        color: Color(0XFFFFFFFF),
                      ),
                    ),

                    Text(
                      ' ${showAmount ? '500,000' : '**********'}',
                      style: TextStyle(
                        fontSize: 24,
                        height: 1.40,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -3,
                        color: Color(0XFFFFFFFF),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        Positioned(
          bottom: 0,
          right: 0,
          left: 0,
          child: SizedBox(
            height: 37,
            width: double.infinity,
            child: Card(
              color: Color(0XFF000942),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              child: Row(
                spacing: 5,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Square tag:',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.50,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                      color: Color(0XFFFFFFFF),
                    ),
                  ),
                  Text(
                    '@dez22',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.50,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                      color: Color(0XFFFFFFFF),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      onCopy(context, '@dez22');
                    },
                    child: Icon(Icons.copy, color: Color(0XFF9F56D4), size: 13),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

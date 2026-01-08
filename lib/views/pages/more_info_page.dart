import 'package:flutter/material.dart';
import 'package:learner/views/pages/email_address_page.dart';

class MoreInfoPage extends StatelessWidget {
  const MoreInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (_, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset('assets/images/mail-card.png'),
                            SizedBox(height: 20),
                            Text(
                              'Stay in the Loop!',
                              style: TextStyle(
                                color: Color(0XFF120542),
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                height: 1.35,
                                letterSpacing: 0,
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              'Get ready to be the first to know about all the cool stuff happening at Squareme! From new features and product updates to exclusive offers and insider tips, we’ll make sure you’re always ahead of the curve. Excited to stay connected? Just hit the button below and let us keep you in the know!',
                              style: TextStyle(
                                color: Color(0XFF120542),
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                                height: 1.45,
                                letterSpacing: 0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => EmailAddressPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0XFF000A4A),
                minimumSize: Size(double.infinity, 45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Yes, please',
                style: TextStyle(
                  color: Color(0XFFFFFFFF),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  height: 1.45,
                  letterSpacing: 0,
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(bottom: 30, top: 2),
            child: Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EmailAddressPage()),
                  );
                },

                style: TextButton.styleFrom(
                  // padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text('No, thank you'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

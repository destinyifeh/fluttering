import 'package:flutter/material.dart';
import 'package:learner/views/pages/more_info_page.dart';

class BvnPage extends StatefulWidget {
  const BvnPage({super.key});

  @override
  State<BvnPage> createState() => _BvnPageState();
}

class _BvnPageState extends State<BvnPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Provide your BVN',
          style: TextStyle(
            color: Color(0XFF120542),
            fontSize: 20,
            height: 1.40,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                      child: Text(
                        'Kindly provide your Bank Verification Number ',
                        style: TextStyle(
                          color: Color(0XFF120542),
                          fontSize: 15,
                          height: 1.45,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        vertical: 20,
                        horizontal: 20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'BVN',
                            style: TextStyle(
                              color: Color(0XFF000000),
                              fontSize: 15,
                              height: 1.45,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(0),
                            color: Color(0XFFF3F4F7),
                            child: TextFormField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hint: Center(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    spacing: 5,
                                    children: [
                                      Icon(
                                        Icons.add,
                                        size: 12,
                                        color: Color(0XFF93979E),
                                      ),
                                      Text(
                                        'Click to add',
                                        style: TextStyle(
                                          color: Color(0XFF93979E),
                                          fontSize: 12,
                                          height: 1.50,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                hintStyle: TextStyle(),

                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),

                                  borderSide: BorderSide(
                                    width: 0,
                                    color: Color(0XFFF3F4F7),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),

                                  borderSide: BorderSide(
                                    width: 0,
                                    color: Color(0XFFF3F4F7),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 15,
                        ),
                        width: MediaQuery.of(context).size.width * 0.9,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Color(0XFFF6EFFB),
                        ),
                        child: Expanded(
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,

                                children: [
                                  Row(
                                    spacing: 8.0,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.verified_user_outlined,
                                        size: 20,
                                        color: Color(0XFF9F56D4),
                                      ),
                                      Text(
                                        'Why we need your BVN?',
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          height: 1.50,
                                          letterSpacing: 0,
                                          color: Color(0XFF9F56D4),
                                        ),
                                      ),
                                    ],
                                  ),
                                  InkWell(
                                    onTap: () {},
                                    child: Icon(
                                      Icons.expand_less,
                                      size: 25,
                                      color: Color(0XFF9F56D4),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 5,
                                children: [
                                  Icon(
                                    Icons.circle,
                                    size: 5,
                                    color: Color(0XFF000A4A),
                                  ),
                                  Expanded(
                                    child: Text(
                                      ' Only access to your full name, phone number and date of birth is granted.',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 1.50,
                                        letterSpacing: 0,
                                        color: Color(0XFF000A4A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                spacing: 5,
                                children: [
                                  Icon(
                                    Icons.circle,
                                    size: 5,
                                    color: Color(0XFF000A4A),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Your BVN does not grant access to bank accounts or transaction details.',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 1.50,
                                        letterSpacing: 0,
                                        color: Color(0XFF000A4A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 5,
                                children: [
                                  Icon(
                                    Icons.circle,
                                    size: 5,
                                    color: Color(0XFF000A4A),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Your BVN does not grant access to bank accounts or transaction details.',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 1.50,
                                        letterSpacing: 0,
                                        color: Color(0XFF000A4A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 5,
                                children: [
                                  Icon(
                                    Icons.circle,
                                    size: 5,
                                    color: Color(0XFF000A4A),
                                  ),
                                  Expanded(
                                    child: Text(
                                      ' Rest assured, your data is securely managed by us.',
                                      maxLines: 2,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 1.50,
                                        letterSpacing: 0,
                                        color: Color(0XFF000A4A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                spacing: 5,
                                children: [
                                  Icon(
                                    Icons.circle,
                                    size: 5,
                                    color: Color(0XFF000A4A),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'We request for your BVN to verify your identity and confirm that the account you provided is yours.',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 1.50,
                                        letterSpacing: 0,
                                        color: Color(0XFF000A4A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(bottom: 30),
              width: MediaQuery.of(context).size.width * 0.9,

              child: FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MoreInfoPage()),
                  );
                },

                style: FilledButton.styleFrom(
                  minimumSize: Size(0, 45),
                  backgroundColor: Color(0XFF000A4A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  side: BorderSide(),
                ),
                child: Text(
                  'Submit',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    height: 1.45,
                    letterSpacing: 0,
                    color: Color(0XFFFFFFFF),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

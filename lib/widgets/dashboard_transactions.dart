import 'package:flutter/material.dart';

class DashboardTransactions extends StatefulWidget {
  const DashboardTransactions({super.key});
  @override
  State<DashboardTransactions> createState() => _DashboardTransactionsState();
}

class _DashboardTransactionsState extends State<DashboardTransactions> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Transactions',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                color: Color(0XFF111827),
                height: 1,
              ),
            ),
            InkWell(
              onTap: () {},
              child: Text(
                'View all',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                  color: Color(0XFF9F56D4),
                  height: 1.50,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 20),
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: 45),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Card(
                elevation: 1,
                color: Color(0XFFFFFFFF),
                margin: EdgeInsets.only(bottom: 2),
                //clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 10,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            spacing: 15,
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Color(0XFFFFF4EB),
                                  // color: Colors.red,
                                  borderRadius: BorderRadius.circular(10),
                                ),

                                child: Image.asset(
                                  'assets/images/moneys.png',
                                  height: 24,
                                  width: 24,

                                  // fit: BoxFit.contain,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Withdrawal to bank',
                                    style: TextStyle(
                                      color: Color(0XFF120542),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                      height: 1.50,
                                      letterSpacing: 0,
                                    ),
                                  ),
                                  Text(
                                    'August 25, 06:03 PM',
                                    style: TextStyle(
                                      color: Color(0XFF70747E),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                      height: 1.50,
                                      letterSpacing: 0,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'NGN 5000',
                                style: TextStyle(
                                  color: Color(0XFF23262F),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  height: 1.50,
                                  letterSpacing: 0,
                                ),
                              ),
                              Text(
                                'Failed',
                                style: TextStyle(
                                  color: Color(0XFFD92D20),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  height: 1.50,
                                  letterSpacing: 0,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 10,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            spacing: 15,
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Color(0XFFFFF4EB),
                                  // color: Colors.red,
                                  borderRadius: BorderRadius.circular(10),
                                ),

                                child: Image.asset(
                                  'assets/images/moneys.png',
                                  height: 24,
                                  width: 24,

                                  // fit: BoxFit.contain,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Withdrawal to bank',
                                    style: TextStyle(
                                      color: Color(0XFF120542),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                      height: 1.50,
                                      letterSpacing: 0,
                                    ),
                                  ),
                                  Text(
                                    'August 25, 06:03 PM',
                                    style: TextStyle(
                                      color: Color(0XFF70747E),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                      height: 1.50,
                                      letterSpacing: 0,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                'NGN 5000',
                                style: TextStyle(
                                  color: Color(0XFF23262F),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  height: 1.50,
                                  letterSpacing: 0,
                                ),
                              ),
                              Text(
                                'Successful',
                                style: TextStyle(
                                  color: Color(0XFF039855),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  height: 1.50,
                                  letterSpacing: 0,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),

              Positioned(
                bottom: -7,
                right: 0,
                left: 0,
                child: Center(
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Color(0XFFE4E9F2)),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'See more',
                              style: TextStyle(
                                color: Color(0XFF9F56D4),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 1.50,
                                letterSpacing: 0,
                              ),
                            ),
                            Icon(
                              Icons.arrow_right,
                              color: Color(0XFF9F56D4),
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

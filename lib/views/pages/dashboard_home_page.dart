import 'package:flutter/material.dart';
import 'package:learner/widgets/dashboard_transactions.dart';
import 'package:learner/widgets/dashboard_wallet_widget.dart';
import 'package:learner/widgets/quick_actions.dart';

class DashboardHomePage extends StatefulWidget {
  const DashboardHomePage({super.key});

  @override
  State<DashboardHomePage> createState() => _DashboardHomePageState();
}

class _DashboardHomePageState extends State<DashboardHomePage> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 420),

          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //DashboardInfoWidget(),
              // SizedBox(height: 20),
              DashboardWalletWidget(),
              SizedBox(height: 30),
              QuickActions(),
              SizedBox(height: 30),
              DashboardTransactions(),
              SizedBox(height: 30),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Suggested actions',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      height: 20 / 14,
                      letterSpacing: 0,
                      color: Color(0XFF2E3A59),
                    ),
                  ),
                  SizedBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 10,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 15,
                          ),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Color(0XFFF9F9F9),
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: 250,
                              maxWidth: 270,
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () {},
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        width: 180,
                                        child: Text(
                                          'Earn up to 14% interest on your locked funds',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            height: 24 / 16,
                                            letterSpacing: 0,
                                            color: Color(0XFF2E3A59),
                                          ),
                                        ),
                                      ),
                                      Image.asset(
                                        'assets/images/piggy-bank.png',
                                        fit: BoxFit.contain,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 15,
                          ),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Color(0XFFD7E5FF),
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: 250,
                              maxWidth: 270,
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () {},

                                  child: Column(
                                    children: [
                                      SizedBox(
                                        width: 180,
                                        child: Text(
                                          'Speed up your bills payments',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            height: 24 / 16,
                                            letterSpacing: 0,
                                            color: Color(0XFF2E3A59),
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: 20),

                                      Image.asset(
                                        'assets/images/piggy2.png',
                                        fit: BoxFit.contain,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

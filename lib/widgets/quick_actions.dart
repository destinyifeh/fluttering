import 'package:flutter/material.dart';

import '../contants.dart';

class QuickActions extends StatefulWidget {
  const QuickActions({super.key});

  @override
  State<QuickActions> createState() => _QuickActionsState();
}

class _QuickActionsState extends State<QuickActions> {
  bool showAll = false;

  @override
  Widget build(BuildContext context) {
    final visibleAction = showAll
        ? quickActions
        : quickActions.take(5).toList();
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                color: Color(0XFF111827),
                height: 1,
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  showAll = !showAll;
                });
              },
              child: !showAll
                  ? Text(
                      'See more',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                        color: Color(0XFF9F56D4),
                        height: 1.50,
                      ),
                    )
                  : Text(
                      'See less',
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
        SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.start,
            runSpacing: 18,
            spacing: 10,
            children: visibleAction.map((action) {
              return Material(
                borderRadius: BorderRadius.circular(6.8),
                elevation: 0.1,
                child: InkWell(
                  borderRadius: BorderRadius.circular(6.8),
                  onTap: () {},
                  overlayColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.pressed)) {
                      return Color(0XFFF3F4F7);
                    }
                    return null;
                  }),

                  child: Ink(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Color(0XFFF9F9F9),
                      borderRadius: BorderRadius.circular(6.8),
                    ),
                    child: Column(
                      spacing: 5,
                      children: [
                        action.icon,
                        Text(
                          action.label,
                          style: TextStyle(
                            fontSize: 10.2,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 0,
                            color: Color(0XFF111827),
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

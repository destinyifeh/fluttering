import 'package:flutter/material.dart';

class DashboardInfoWidget extends StatelessWidget {
  final String username;
  final String photo;
  const DashboardInfoWidget({
    super.key,
    required this.username,
    required this.photo,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint('dayy $photo');
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 420),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Wrap(
              spacing: 5,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: photo == ''
                      ? Image.asset(
                          'assets/images/flag.png',
                          height: 30,
                          width: 30,
                        )
                      : Image.network(photo, height: 30, width: 30),
                ),

                Text('Hi, ${username != '' ? username : ''}'),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10,
              children: [
                Stack(
                  children: [
                    IconButton.filled(
                      onPressed: () {},
                      icon: Icon(Icons.wallet_outlined),
                      style: IconButton.styleFrom(
                        backgroundColor: Color(0XFF00C6FB),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      iconSize: 14,
                      color: Colors.white,
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(minWidth: 24, minHeight: 24),
                    ),
                    Positioned(
                      left: 18,
                      top: 1,
                      child: Icon(Icons.circle, size: 6, color: Colors.red),
                    ),
                  ],
                ),

                IconButton.filled(
                  onPressed: () {},
                  style: IconButton.styleFrom(
                    backgroundColor: Color(0XFF00C6FB),
                    //padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  padding: EdgeInsets.zero,
                  iconSize: 14,
                  constraints: BoxConstraints(minHeight: 24, minWidth: 24),
                  icon: Icon(Icons.add),
                ),

                Stack(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.notifications_outlined),
                      iconSize: 20,
                      padding: EdgeInsets.zero,
                      style: IconButton.styleFrom(
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      color: Colors.black,
                    ),
                    Positioned(
                      left: 20,
                      top: 12,
                      child: Icon(Icons.circle, size: 6, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

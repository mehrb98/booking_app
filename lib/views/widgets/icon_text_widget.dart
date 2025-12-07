import "package:booking_app/utils/app_styles.dart";
import "package:flutter/material.dart";
import "package:gap/gap.dart";

class IconTextWidget extends StatelessWidget {
    final IconData icon;
    final String text;

    const IconTextWidget({
        super.key, 
        required this.icon, 
        required this.text
    });

    @override
    Widget build(BuildContext context) {
        return Container(
            margin: EdgeInsets.only(top: 20),
            padding: EdgeInsets.symmetric(
                vertical: 12, horizontal: 12
            ),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
                children: [
                    Icon(icon, color: Color(0xFFBFC2DF)),
                    Gap(10),
                    Text(text, style: Styles.headLineStyle4)
                ],
            ),
        );
    }
}

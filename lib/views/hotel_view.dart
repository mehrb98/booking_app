import "package:flutter/material.dart";
import "package:booking_app/utils/app_styles.dart";
import "package:gap/gap.dart";

class HotelView extends StatelessWidget {
    final Map<String, dynamic> hotel;

    const HotelView({super.key, required this.hotel});

    @override
    Widget build(BuildContext context) {
        final size = MediaQuery.of(context).size;

        return Container(
            height: 350,
            width: size.width * 0.6,
            padding: const EdgeInsets.symmetric(
                horizontal: 15, vertical: 17
            ),
            margin: const EdgeInsets.only(
                right: 17, top: 5
            ),
            decoration: BoxDecoration(
                color: Styles.primary,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                    BoxShadow(
                        color: Colors.grey.shade200,
                        blurRadius: 20,
                        spreadRadius: 5,
                    ),
                ],
            ),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    Container(
                        height: 180,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Styles.primary,
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image: AssetImage("assets/images/${hotel["image"]}"),
                            ),
                        ),
                    ),
                    const Gap(10),
                    Text(
                        "${hotel["place"]}", 
                        style: Styles.headLineStyle2.copyWith(
                            color: Styles.kakiColor,
                        ),
                    ),
                    const Gap(5),
                    Text(
                        "${hotel["destination"]}", 
                        style: Styles.headLineStyle3.copyWith(
                            color: Colors.white,
                        ),
                    ),
                    const Gap(8),
                    Text(
                        "\$${hotel["price"]}/night", 
                        style: Styles.headLineStyle.copyWith(
                            color: Styles.kakiColor,
                        ),
                    ),
                ],
            ),
        );
    }
}
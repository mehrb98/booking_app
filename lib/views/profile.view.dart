import "package:booking_app/utils/app_styles.dart";
import "package:flutter/material.dart";
import "package:gap/gap.dart";

class ProfileView extends StatelessWidget {
    const ProfileView({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            backgroundColor: Styles.bgColor,
            body: ListView(
                padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 20,
                ),
                children: [
                    Gap(40),
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Container(
                                height: 86,
                                width: 86,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    image: const DecorationImage(
                                        image: AssetImage(
                                            "assets/images/logo.png",
                                        ),
                                    ),
                                ),
                            ),
                            const Gap(10),
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Text(
                                        "Book Tickets",
                                        style: Styles.headLineStyle,
                                    ),
                                    Text(
                                        "New-York",
                                        style: Styles.headLineStyle4,
                                    ),
                                    const Gap(8),
                                    Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 3,
                                            vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(100),
                                            color: const Color(0xFFFEF4F3),
                                        ),
                                        child: Row(
                                            children: [
                                                Container(
                                                    padding: const EdgeInsets.all(3),
                                                    decoration: const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Color(0xFF526799),
                                                    ),
                                                    child: const Icon(
                                                        Icons.shield_rounded,
                                                        color: Colors.white,
                                                        size: 15,
                                                    ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                    "Premium status",
                                                    style: Styles.headLineStyle4.copyWith(
                                                        color: const Color(0xFF526799),
                                                    ),
                                                ),

                                            ],
                                        ),
                                    ),
                                ],
                            ),
                            const Spacer(),
                            Column(
                                children: [
                                    InkWell(
                                        onTap: () {
                                            print("Edit profile");
                                        },
                                        child: Text(
                                            "Edit",
                                            style: Styles.textStyle.copyWith(
                                                color: Styles.primary,
                                            ),
                                        ),
                                    ),
                                ],
                            ),
                        ],
                    ),
                    Divider(color: Colors.grey.shade300),
                    Stack(
                        children: [
                            Container(
                                height: 90,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    color: Styles.primary,
                                    borderRadius: BorderRadius.circular(18),
                                ),
                            ),
                            Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 25,
                                    vertical: 20,
                                ),
                                child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                        CircleAvatar(
                                            maxRadius: 25,
                                            backgroundColor: Colors.white,
                                            child: Icon(
                                                Icons.lightbulb,
                                                color: Styles.primary,
                                                size: 27,
                                            ),
                                        ),
                                        const Gap(12),
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                                Text(
                                                    "You\'ve got a new award",
                                                    style: Styles.headLineStyle2.copyWith(
                                                        color: Colors.white,
                                                    ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                    "You have 95 flights in a year",
                                                    style: Styles.headLineStyle4.copyWith(
                                                        color: Colors.white.withOpacity(0.9),
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ],
                                ),
                            )
                        ],
                    ),
                    const Gap(20),
                    Text(
                        "Accumulated miles",
                        style: Styles.headLineStyle2,
                    ),
                    const Gap(20),
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 20,
                        ),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: Styles.bgColor,
                            boxShadow: [
                                BoxShadow(
                                    color: Colors.grey.shade400,
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                ),
                            ],
                        ),
                        child: Column(
                            children: [
                                Text(
                                    "192802",
                                    style: Styles.headLineStyle),
                                const Gap(20),
                                Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                        Text(
                                            "Miles accrued",
                                            style: Styles.headLineStyle4.copyWith(
                                                fontWeight: FontWeight.w500,
                                            ),
                                        ),
                                        Text(
                                            "23 May 2021",
                                            style: Styles.headLineStyle4.copyWith(
                                                fontWeight: FontWeight.w500,
                                            ),
                                        ),
                                    ],
                                ),
                                const Gap(30),
                                Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                                Text(
                                                    "23 042",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                    "Miles",
                                                    style: Styles.headLineStyle4.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                            ],
                                        ),
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                                Text(
                                                    "Airline CO",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                    "Received from",
                                                    style: Styles.headLineStyle4.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ],
                                ),
                                const Gap(30),
                                Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                                Text(
                                                    "24",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                    "Miles",
                                                    style: Styles.headLineStyle4.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                            ],
                                        ),
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                                Text(
                                                    "McDonal's",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                    "Received from",
                                                    style: Styles.headLineStyle4.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ],
                                ),
                                const Gap(30),
                                Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                                Text(
                                                    "52 340",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                    "Miles",
                                                    style: Styles.headLineStyle4.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                            ],
                                        ),
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                                Text(
                                                    "Exuma",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                                const Gap(5),
                                                Text(
                                                    "Received from",
                                                    style: Styles.headLineStyle4.copyWith(
                                                        fontWeight: FontWeight.w500,
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ],
                                ),
                                const Gap(30),
                                InkWell(
                                    onTap: () {
                                        print("How to get more miles");
                                    },
                                    child: Text(
                                        "How to get more miles",
                                        style: Styles.textStyle.copyWith(
                                            color: Styles.primary,
                                        ),
                                    ),
                                ),
                            ],
                        ),
                    ),
                ],
            ),
        );
    }
}
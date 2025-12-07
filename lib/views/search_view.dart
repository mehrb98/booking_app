import "package:booking_app/utils/app_styles.dart";
import "package:booking_app/views/widgets/icon_text_widget.dart";
import "package:booking_app/views/widgets/tickets_tabs.dart";
import "package:flutter/material.dart";
import "package:gap/gap.dart";

class SearchView extends StatelessWidget {
    const SearchView({super.key});

    @override
    Widget build(BuildContext context) {
        final size = MediaQuery.of(context).size;

        return Scaffold(
            backgroundColor: Styles.bgColor,
            body: ListView(
                padding: EdgeInsets.symmetric(
                    horizontal: 20, vertical: 20
                ),
                children: [
                    Gap(40),
                    Text(
                        "What are\nyou looking for?",
                        style: Styles.headLineStyle.copyWith(fontSize: 35)
                    ),
                    Gap(20),
                    TicketsTabs(
                        firstTab: "Airline Tickets",
                        secondTab: "Hotels",
                    ),
                    Gap(25),
                    Column(
                        children: [
                            IconTextWidget(
                                text: "Departure",
                                icon: Icons.flight_takeoff_rounded,
                            ),
                            IconTextWidget(
                                text: "Arrival",
                                icon: Icons.flight_land_rounded,
                            ),
                        ],
                    ),
                    Gap(25),
                    Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 18, horizontal: 15
                        ),
                        decoration: BoxDecoration(
                            color: Color(0xD91130CE),
                            borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                            child: Text(
                                "Find Tickets",
                                style: Styles.textStyle.copyWith(
                                    color: Colors.white,
                                ),
                            ),
                        ),
                    ),
                    Gap(40),
                    Row(
                        mainAxisAlignment: 
                            MainAxisAlignment.spaceBetween,
                        children: [
                            Text(
                                "Upcoming Flights",
                                style: Styles.headLineStyle2,
                            ),
                            InkWell(
                                onTap: () {
                                    print("You are tapped");
                                },
                                child: Text(
                                    "View all",
                                    style: Styles.textStyle.copyWith(
                                        color: Styles.primary,
                                    ),
                                ),
                            ),
                        ],
                    ),
                    Gap(15),
                    Row(
                        children: [
                            Container(
                                height: 420,
                                width: size.width * 0.42,
                                padding: EdgeInsets.symmetric(
                                    vertical: 15, horizontal: 15
                                ),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.shade200,
                                            blurRadius: 1,
                                            spreadRadius: 1,
                                        ),
                                    ],
                                ),
                                child: Column(
                                    children: [
                                        Container(
                                            height: 190,
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(12),
                                                image: DecorationImage(
                                                    fit: BoxFit.cover,
                                                    image: AssetImage(
                                                        "assets/images/hotel.jpg"
                                                    ),
                                                ),
                                            ),
                                        ),
                                        Gap(12),
                                        Text(
                                            "20% discount on the early booking of this flight. Don't miss.",
                                            style: Styles.headLineStyle2.copyWith(
                                                fontWeight: FontWeight.bold
                                            ),
                                        ),
                                    ],
                                ),
                            ), 
                            Gap(15),
                            Column(
                                children: [
                                    Stack(
                                      children: [
                                        Container(
                                            width: size.width * 0.44,
                                            height: 210,
                                            decoration: BoxDecoration(
                                                color: Color(0xFF3AB8B8),
                                                borderRadius: BorderRadius.circular(18),
                                            ),
                                            padding: EdgeInsets.symmetric(
                                                vertical: 15, horizontal: 15
                                            ),
                                            child: Column(
                                                crossAxisAlignment: 
                                                    CrossAxisAlignment.start,
                                                children: [
                                                    Text(
                                                        "Discount\nfor survey",
                                                        style: Styles.headLineStyle2.copyWith(
                                                            color: Colors.white,
                                                        ),
                                                    ),
                                                    Gap(10),
                                                    Text(
                                                        "Take the survey about our services and get discount",
                                                        style: Styles.headLineStyle2.copyWith(
                                                            fontWeight: FontWeight.w500,
                                                            color: Colors.white,
                                                            fontSize: 18,
                                                        ),
                                                    ),
                                                ],
                                            ),
                                        ),
                                        Positioned(
                                            right: -45,
                                            top: -40,
                                            child: 
                                                Container(
                                                    padding: EdgeInsets.all(30),
                                                    decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        border: Border.all(
                                                            width: 18,
                                                            color: Color(0xFF189999),
                                                        ),
                                                        color: Colors.transparent,
                                                    ),
                                                ),
                                        ),
                                      ],
                                    ),
                                    Gap(15),
                                    Container(
                                        width: size.width * 0.44,
                                        height: 190,
                                        padding: EdgeInsets.symmetric(
                                            vertical: 15, horizontal: 15
                                        ),
                                        decoration: BoxDecoration(
                                            color: Color(0xFFEC6545),
                                            borderRadius: BorderRadius.circular(18),
                                        ),
                                        child: Column(
                                            crossAxisAlignment: 
                                                CrossAxisAlignment.center,
                                            children: [
                                                Text(
                                                    "Take Love",
                                                    style: Styles.headLineStyle2.copyWith(
                                                        color: Colors.white,
                                                    ),
                                                ),
                                                Gap(5),
                                                RichText(text: 
                                                    TextSpan(
                                                        children: [
                                                            TextSpan(
                                                                text: "😍",
                                                                style: TextStyle(
                                                                    fontSize: 38,
                                                                ),
                                                            ),
                                                            TextSpan(
                                                                text: "😍",
                                                                style: TextStyle(
                                                                    fontSize: 50,
                                                                ),
                                                            ),
                                                            TextSpan(
                                                                text: "😍",
                                                                style: TextStyle(
                                                                    fontSize: 38,
                                                                ),
                                                            ),
                                                        ],
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ),
                                ],
                            ),
                        ],
                    ),
                ],
            ),
        );
    }
}
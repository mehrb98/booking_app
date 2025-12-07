import "package:gap/gap.dart";
import "package:flutter/material.dart";
import "package:booking_app/views/hotel_view.dart";
import "package:booking_app/utils/app_styles.dart";
import "package:fluentui_icons/fluentui_icons.dart";
import "package:booking_app/views/ticket_view.dart";
import "package:booking_app/utils/app_info_list.dart";

class HomeScreen extends StatelessWidget {
    const HomeScreen({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            backgroundColor:
                Styles.bgColor,
            body: ListView(
                children: [
                    Container(
                        padding: 
                            EdgeInsets
                                .symmetric(horizontal: 20),
                        child: Column(
                            children: [
                                const Gap(40),
                                Row(
                                    mainAxisAlignment: 
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                        Column(
                                            crossAxisAlignment: 
                                                CrossAxisAlignment.start,
                                            children: [
                                                Text(
                                                    "Good Morning",
                                                    style: Styles.headLineStyle3
                                                ),
                                                const Gap(5),
                                                Text(
                                                    "Book Tickets",
                                                    style: Styles.headLineStyle,
                                                ),
                                            ]
                                        ),
                                        Container(
                                            height: 50,
                                            width: 50,
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(10),
                                                image: DecorationImage(
                                                    fit: BoxFit.fitHeight,
                                                    image: AssetImage("assets/images/logo.png"),
                                                ),
                                            ),
                                        ),
                                    ],
                                ),
                                SizedBox(height: 25),
                                Container(
                                    decoration: BoxDecoration(
                                        color: Color(0xFFF4F6FD),
                                        borderRadius: BorderRadius.circular(10),
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 12,
                                    ),
                                    child: Row(
                                        children: [
                                            const Icon(
                                                color: Color(0xFFBFC205),
                                                FluentSystemIcons.ic_fluent_search_regular
                                            ),
                                            Text(
                                                "Search",
                                                style: Styles.headLineStyle4,
                                            )
                                        ],
                                    ),
                                ),
                                const Gap(40),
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
                            ],
                        ),
                    ),
                    const Gap(15),
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(left: 20),
                        child: Row(
                            children: tickets.map((ticket) => 
                                TicketView(ticket: ticket)).toList(),
                        ),
                    ),
                    const Gap(15),
                    Container(
                        padding: 
                            EdgeInsets
                                .symmetric(horizontal: 20),
                        child: Row(
                            mainAxisAlignment: 
                                MainAxisAlignment.spaceBetween,
                            children: [
                                Text(
                                    "Hotels",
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
                    ),
                    const Gap(15),
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(left: 20),
                        child: Row(
                            children: hotels.map((hotel) => 
                                HotelView(hotel: hotel)).toList(),
                        ),
                    ),
                    const Gap(15),
                ],
            ),
        );
    }
}
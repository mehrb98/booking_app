import "package:booking_app/utils/app_info_list.dart";
import "package:booking_app/utils/app_styles.dart";
import "package:booking_app/views/ticket_view.dart";
import "package:booking_app/views/widgets/tickets_tabs.dart";
import "package:flutter/material.dart";
import "package:gap/gap.dart";
import "package:barcode_widget/barcode_widget.dart";

class TicketPage extends StatelessWidget {
    const TicketPage({super.key});
    
      get ticketsList => null;

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            backgroundColor: Styles.bgColor,
            body: ListView(
                padding: EdgeInsets.symmetric(
                    horizontal: 20, vertical: 20
                ),
                children: [
                    Gap(40),
                    Text(
                        "Tickets",
                        style: Styles.headLineStyle.copyWith(
                            fontSize: 42, 
                            fontWeight: FontWeight.w700
                        )
                    ),
                    Gap(20),
                    TicketsTabs(
                        firstTab: "Upcomings",
                        secondTab: "Previous"
                    ),
                    Gap(20),
                    Container(
                        padding: EdgeInsets.only(left: 15),
                        child: TicketView(ticket:  tickets[0], isColor: true,),
                    ),
                    Container(
                        padding: 
                            EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 20
                        ),
                        margin: EdgeInsets.symmetric(
                            horizontal: 15
                        ),
                        color: Colors.white,
                        child: Column(
                            children: [
                                Row(
                                    mainAxisAlignment: 
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                        Column(
                                            children: [
                                                Text(
                                                    "Flutter DB",
                                                    style: Styles.headLineStyle3,
                                                ),
                                                Gap(5),
                                                Text(   
                                                    "Passenger",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        color: Colors.grey
                                                    ),
                                                ),
                                            ],
                                        ),
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                                Text(
                                                    "5221 364869",
                                                    style: Styles.headLineStyle3,
                                                ),
                                                Gap(5),
                                                Text(   
                                                    "Passport",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        color: Colors.grey
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ],
                            ),
                            ],
                        ),
                    ),
                    Container(
                        padding: 
                            EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 20
                        ),
                        margin: EdgeInsets.symmetric(
                            horizontal: 15
                        ),
                        color: Colors.white,
                        child: Column(
                            children: [
                                Row(
                                    mainAxisAlignment: 
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                        Column(
                                            children: [
                                                Text(
                                                    "0055 444 77147",
                                                    style: Styles.headLineStyle3,
                                                ),
                                                Gap(5),
                                                Text(   
                                                    "Number of E-ticket",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        color: Colors.grey
                                                    ),
                                                ),
                                            ],
                                        ),
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                                Text(
                                                    "B2SG28",
                                                    style: Styles.headLineStyle3,
                                                ),
                                                Gap(5),
                                                Text(   
                                                    "Booking code",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        color: Colors.grey
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ],
                            ),
                            ],
                        ),
                    ),
                    Container(
                        padding: 
                            EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 20
                        ),
                        margin: EdgeInsets.symmetric(
                            horizontal: 15
                        ),
                        color: Colors.white,
                        child: Column(
                            children: [
                                Row(
                                    mainAxisAlignment: 
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                        Column(
                                            children: [
                                                Row(
                                                    children: [
                                                        Image.asset(
                                                            "assets/images/visa.png",
                                                            scale: 11,
                                                        ),
                                                        Text(
                                                            " *** 2462",
                                                            style: Styles.headLineStyle3,
                                                        ),
                                                    ],
                                                ),
                                                Gap(5),
                                                Text(   
                                                    "Payment method",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        color: Colors.grey
                                                    ),
                                                ),  
                                            ],
                                        ),
                                        Column(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            children: [
                                                Text(
                                                    "\$245.99",
                                                    style: Styles.headLineStyle3,
                                                ),
                                                Gap(5),
                                                Text(   
                                                    "Price",
                                                    style: Styles.headLineStyle3.copyWith(
                                                        color: Colors.grey
                                                    ),
                                                ),
                                            ],
                                        ),
                                    ],
                            ),
                            ],
                        ),
                    ),
                    Container(
                        padding: 
                            EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 20
                        ),
                        margin: EdgeInsets.symmetric(
                            horizontal: 15
                        ),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                            ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: BarcodeWidget(
                              data: "https://github.com/mehrb98", 
                              barcode: Barcode.code128(),      
                              drawText: false,
                              color: Styles.textColor,
                              width: double.infinity,
                              height: 70,
                          ),
                        )
                    ),
                    Gap(20),
                    Container(
                        padding: EdgeInsets.only(left: 15),
                        child: TicketView(ticket:  tickets[0]),
                    ),
                ],
            ),
        );
    }
}
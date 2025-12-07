import "package:gap/gap.dart";
import "package:flutter/material.dart";
import "package:booking_app/utils/app_styles.dart";
import "package:booking_app/views/widgets/thick_widget.dart";
import "package:get/get.dart";

class TicketView extends StatelessWidget {
    final Map<String, dynamic> ticket;
    final bool? isColor;

    const TicketView({
        super.key,
        required this.ticket, 
        this.isColor
    });

    @override
    Widget build(BuildContext context) {
        final size = MediaQuery.of(context).size;

        return SizedBox(
            width: size.width * 0.85,
            height: GetPlatform.isAndroid == true ? 167 : 205,
            child: Container(
                margin: EdgeInsets.only(
                    right: 16
                ),
                child: Column(
                    children: [
                        Container(
                            decoration: BoxDecoration(
                                color: isColor == null ? 
                                    const Color(0xFF526799) : 
                                    Colors.white,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                ),
                            ),
                            padding: EdgeInsets.all(16),
                            child: Column(
                                children: [
                                    Row(
                                        mainAxisAlignment: 
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                            Text(
                                                ticket["from"]?["code"]?.toString() ?? "N/A",
                                                style: isColor == null ?
                                                    Styles.headLineStyle3.copyWith(color: Colors.white,) : 
                                                    Styles.headLineStyle3,
                                            ),

                                            Expanded(child: Container()),
                                            ThickWidget(isColor: isColor),
                                            
                                            Expanded(child:
                                                Stack(
                                                    children: [
                                                        SizedBox(
                                                            height: 24,
                                                            child: LayoutBuilder(
                                                                builder: (BuildContext context, BoxConstraints constraints) {
                                                                    return Flex(
                                                                        direction: Axis.horizontal,
                                                                        mainAxisSize: MainAxisSize.max,
                                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                        children: List.generate((constraints.constrainWidth() ~/ 6).floor(), (index) => 
                                                                            SizedBox(
                                                                                width: 3,height: 1,
                                                                                child: DecoratedBox(
                                                                                    decoration: 
                                                                                        BoxDecoration(
                                                                                            color: isColor == null ? Colors.white : Colors.black
                                                                                        ),
                                                                                ),
                                                                            )
                                                                        ),
                                                                    );
                                                                }
                                                            ),
                                                        ),
                                                        Center(
                                                          child: Transform.rotate(angle: 1.5,
                                                              child: Icon(
                                                                  color: isColor == null ? 
                                                                    Colors.white : Color(0xFF8ACCF7),
                                                                  Icons.local_airport_rounded, 
                                                              ),
                                                          ),
                                                        ),
                                                    ],
                                                )
                                            ),

                                            ThickWidget(isColor: isColor),
                                            Expanded(child: Container()),
                                            
                                            Text(
                                                ticket["to"]?["code"]?.toString() ?? "N/A",
                                                style: isColor == null ?
                                                    Styles.headLineStyle3.copyWith(color: Colors.white,) : 
                                                    Styles.headLineStyle3,
                                            ),
                                        ],
                                    ),
                                    const Gap(10),
                                    Row(
                                        mainAxisAlignment: 
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                            SizedBox(
                                                width: 100,
                                                child: Text(
                                                    ticket["from"]?["name"]?.toString() ?? "Unknown",
                                                    style: isColor == null ?
                                                        Styles.headLineStyle3.copyWith(color: Colors.white,) : 
                                                        Styles.headLineStyle4,
                                                ),
                                            ),
                                            Text(
                                                ticket["flying_time"]?.toString() ?? "N/A",
                                                style: isColor == null ?
                                                    Styles.headLineStyle3.copyWith(color: Colors.white,) : 
                                                    Styles.headLineStyle4,
                                            ),
                                            SizedBox(
                                                width: 100,
                                                child: Text(
                                                    ticket["to"]?["name"]?.toString() ?? "Unknown",
                                                    textAlign: TextAlign.end,
                                                    style: isColor == null ?
                                                        Styles.headLineStyle3.copyWith(color: Colors.white,) : 
                                                        Styles.headLineStyle4,
                                                ),
                                            ),
                                        ]
                                    )
                                ],
                            )
                        ),
                        Container(
                            color: isColor == null ? Styles.orangeColor : Colors.white,
                            child: LayoutBuilder(
                                builder: (BuildContext context, BoxConstraints constraints) {
                                    return Row(
                                        mainAxisAlignment: 
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                            const SizedBox(
                                                width: 10,
                                                height: 20,
                                                child: DecoratedBox(decoration:     
                                                    BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.only(
                                                            topRight: Radius.circular(10),
                                                            bottomRight: Radius.circular(10),
                                                        ),
                                                    ),
                                                ),
                                            ),
                                            Expanded(
                                                child: Padding(
                                                    padding: const EdgeInsets.all(12.0),
                                                    child: Flex(
                                                        direction: Axis.horizontal,
                                                        mainAxisAlignment: 
                                                            MainAxisAlignment.spaceBetween,
                                                        mainAxisSize: MainAxisSize.max,
                                                        children: List.generate((constraints.constrainWidth() ~/ 15).floor(), (index) => 
                                                            const SizedBox(
                                                                width: 5,
                                                                height: 1,
                                                                child: DecoratedBox(
                                                                    decoration: BoxDecoration(
                                                                        color: Colors.white,
                                                                    ),
                                                                ),
                                                            )
                                                        ),
                                                    ),
                                                ),
                                            ),
                                            const SizedBox(
                                                width: 10,
                                                height: 20,
                                                child: DecoratedBox(decoration:     
                                                    BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.only(
                                                            topLeft: Radius.circular(10),
                                                            bottomLeft: Radius.circular(10),
                                                        ),
                                                    ),
                                                ),
                                            ),
                                        ],
                                    );
                              }
                            ),
                        ),
                        Container(
                            decoration: BoxDecoration(
                                color: isColor == null ? Color(0xFFF37B67) : Colors.white,
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(isColor == null ? 20 : 0),
                                    bottomRight: Radius.circular(isColor == null ? 20 : 0),
                                ),
                            ),
                            padding: const EdgeInsets.all(16),
                            child: Column(
                                children: [
                                    Row(
                                        mainAxisAlignment: 
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                            Column(
                                                crossAxisAlignment: 
                                                    CrossAxisAlignment.start,
                                                children: [
                                                    Text(
                                                        ticket["date"]?.toString() ?? "N/A",
                                                        style: isColor == null ? 
                                                            Styles.headLineStyle2.copyWith(color: Colors.white) : 
                                                            Styles.headLineStyle3,
                                                    ),
                                                    const Gap(5),
                                                    Text(
                                                        "Date",
                                                        style: isColor == null ? 
                                                            Styles.headLineStyle4.copyWith(color: Colors.white) : 
                                                            Styles.headLineStyle4,
                                                    ),
                                                ],
                                            ),
                                            Column(
                                                crossAxisAlignment: 
                                                    CrossAxisAlignment.center,
                                                children: [
                                                    Text(
                                                        ticket["departure_time"]?.toString() ?? "N/A",
                                                        style: isColor == null ? 
                                                            Styles.headLineStyle2.copyWith(color: Colors.white) : 
                                                            Styles.headLineStyle2,
                                                    ),
                                                    const Gap(5),
                                                    Text(
                                                        "Departure time",
                                                        style: isColor == null ? 
                                                            Styles.headLineStyle4.copyWith(color: Colors.white) : 
                                                            Styles.headLineStyle4,
                                                    ),
                                                ],
                                            ),
                                            Column(
                                                crossAxisAlignment: 
                                                    CrossAxisAlignment.end,
                                                children: [
                                                    Text(
                                                        "${ticket["number"] ?? "N/A"}",
                                                        style: isColor == null ? 
                                                            Styles.headLineStyle2.copyWith(color: Colors.white) : 
                                                            Styles.headLineStyle2,
                                                    ),
                                                    const Gap(5),
                                                    Text(
                                                        "Number",
                                                        style: isColor == null ? Styles.headLineStyle4.copyWith(
                                                            color: Colors.white,
                                                        ) : Styles.headLineStyle4,
                                                    ),
                                                ],
                                            ),
                                        ],
                                    )
                                ],
                            )
                        ),
                    ],
                ),
            ),
        );
    }
}
import "package:flutter/material.dart";

class TicketsTabs extends StatelessWidget {
    final String firstTab;
    final String secondTab;
    const TicketsTabs({
        super.key, 
        required this.firstTab, 
        required this.secondTab
    });

    @override
    Widget build(BuildContext context) {
        final size = MediaQuery.of(context).size;
        
        return FittedBox(
            child: Container(
                padding: EdgeInsets.all(3.5),
                decoration: BoxDecoration(
                    color: Color(0xFFF4F6FD),
                    borderRadius: BorderRadius.circular(50),
                ),
                child: Row(
                    children: [
                        Container(
                        width: size.width * 0.44,
                        padding: EdgeInsets.symmetric(vertical: 7),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(50),
                            bottomLeft: Radius.circular(50),
                            ),
                        ),
                        child: Center(child: Text(firstTab)),
                        ),
                        Container(
                        width: size.width * 0.44,
                        padding: EdgeInsets.symmetric(vertical: 7),
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.only(
                            topRight: Radius.circular(50),
                            bottomRight: Radius.circular(50),
                            ),
                        ),
                        child: Center(child: Text(secondTab)),
                        ),
                    ],
                ),
            ),
        );
    }
}

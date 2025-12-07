import "package:flutter/material.dart";

class AppLayout {
    static Size getSize(BuildContext context) {
        return MediaQuery.of(context).size;
    }

    static double getHeight(double pixels, BuildContext context) {
        double screenHeight = MediaQuery.of(context).size.height;
        return (pixels / 812) * screenHeight;
    }

    static double getWidth(double pixels, BuildContext context) {
        double screenWidth = MediaQuery.of(context).size.width;
        return (pixels / 375) * screenWidth;
    }
}
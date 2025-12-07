import "package:booking_app/utils/app_styles.dart";
import "package:flutter/material.dart";
import "package:booking_app/views/widgets/navbar_widget.dart";

void main() {
	runApp(const App());
}

class App extends StatelessWidget {
	const App({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			title: "Booking App",
            home: const Navbar(),
			theme: ThemeData(
                primaryColor: 
                    Styles.primary,
			),
            debugShowCheckedModeBanner: false,
		);
	}
}
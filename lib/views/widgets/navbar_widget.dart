import "package:booking_app/views/pages/home_page.dart";
import "package:booking_app/views/pages/ticket_page.dart";
import "package:booking_app/views/profile.view.dart";
import "package:booking_app/views/search_view.dart";
import "package:fluentui_icons/fluentui_icons.dart";
import "package:flutter/material.dart";

class Navbar extends StatefulWidget {
	const Navbar({super.key});

	@override
	State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
    int _selectedIndex = 0;

    static final List<Widget> _pages = <Widget>[
        HomeScreen(),
        SearchView(),
        TicketPage(),
        ProfileView()
    ];

    void _onItemTapped(int index) {
        setState(() {
            _selectedIndex = index;
        });
    }

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: _pages.elementAt(_selectedIndex),
			bottomNavigationBar: BottomNavigationBar(
				elevation: 10,
                onTap: _onItemTapped,
				showSelectedLabels: false,
				showUnselectedLabels: false,
                type: BottomNavigationBarType.fixed,
				selectedItemColor: Colors.blueGrey,
				unselectedItemColor: const Color(0xFF526480),
				items: const [
					BottomNavigationBarItem(
                        label: "Home",
                        icon: Icon(FluentSystemIcons.ic_fluent_home_regular), 
                        activeIcon: Icon(FluentSystemIcons.ic_fluent_home_filled), 
                    ),
					BottomNavigationBarItem(
                        label: "Search",
                        icon: Icon(FluentSystemIcons.ic_fluent_search_regular), 
                        activeIcon: Icon(FluentSystemIcons.ic_fluent_search_filled), 
                    ),
					BottomNavigationBarItem(
                        label: "Search",
                        icon: Icon(FluentSystemIcons.ic_fluent_ticket_regular), 
                        activeIcon: Icon(FluentSystemIcons.ic_fluent_ticket_filled), 
                    ),
					BottomNavigationBarItem(
                        label: "Profile",
                        icon: Icon(FluentSystemIcons.ic_fluent_person_regular), 
                        activeIcon: Icon(FluentSystemIcons.ic_fluent_person_filled), 
                    ),
				],
			),
		);
	}
}
import 'package:flutter/material.dart';
import 'package:aerium/presentation/pages/portfolio/portfolio_page_desktop.dart';
import 'package:aerium/presentation/pages/portfolio/portfolio_page_mobile.dart';
import 'package:aerium/values/values.dart';
import 'package:responsive_builder/responsive_builder.dart';

//TODO:: Add elevation and shadow to portfolio cards..
class PortfolioPage extends StatelessWidget {
  static const String portfolioPageRoute = StringConst.PORTFOLIO_PAGE;

  const PortfolioPage({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Using PopScope instead of WillPopScope
    return PopScope(
      // The callback for handling pop attempts
      canPop: true, // Return true to allow popping, false to prevent it
      // If you need custom logic, you can use the onPopInvoked callback
      // onPopInvoked: (didPop) async {
      //   if (!didPop) { // If the default pop behavior didn't occur
      //     // Handle the back button press here if needed
      //     // For example, maybe navigate to a specific page or show a dialog
      //   }
      // },
      child: Scaffold(
        body: ScreenTypeLayout.builder(
          mobile: (context) =>
              PortfolioPageMobile(), // Pass context to the builder function
          tablet: (context) =>
              PortfolioPageDesktop(), // Pass context to the builder function
          desktop: (context) =>
              PortfolioPageDesktop(), // Pass context to the builder function
        ),
      ),
    );
  }
}

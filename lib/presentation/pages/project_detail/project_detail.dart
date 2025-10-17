import 'package:flutter/material.dart';
import 'package:aerium/presentation/pages/project_detail/project_detail_desktop.dart';
import 'package:aerium/presentation/pages/project_detail/project_detail_mobile.dart';
import 'package:aerium/values/values.dart';
import 'package:responsive_builder/responsive_builder.dart';

//TODO:: Add elevation and shadow to project covers cards..
class ProjectDetailPage extends StatelessWidget {
  static const String projectDetailPageRoute = StringConst.PROJECT_DETAIL_PAGE;

  const ProjectDetailPage({this.projectDetails, Key? key}) : super(key: key);

  final ProjectDetails? projectDetails;

  @override
  Widget build(BuildContext context) {
    // Using PopScope instead of WillPopScope
    return PopScope(
      // Allow the default pop behavior (equivalent to onWillPop: () async => true)
      canPop: true,
      // Optional: Add onPopInvoked if you need custom logic when a pop is attempted
      // onPopInvoked: (bool didPop) async {
      //   // Example: Log the pop attempt or perform side effects
      //   // print('Pop attempted, didPop: $didPop');
      //   // If didPop is false, you might want to handle it differently
      //   // if (!didPop) {
      //   //   // Maybe navigate manually or show a dialog
      //   // }
      // },
      child: Scaffold(
        body: ScreenTypeLayout.builder(
          mobile: (context) =>
              ProjectDetailMobile(projectDetails: projectDetails),
          tablet: (context) =>
              ProjectDetailDesktop(projectDetails: projectDetails),
          desktop: (context) =>
              ProjectDetailDesktop(projectDetails: projectDetails),
        ),
      ),
    );
  }
}

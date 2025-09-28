
import 'package:flutter/material.dart';
import 'package:myapp/header.dart';
import 'package:myapp/welcome_card.dart';
import 'package:myapp/home_devices_grid.dart';
import 'package:myapp/power_consumed_chart.dart';
import 'package:myapp/data_usage_card.dart';
import 'package:myapp/temperature_control_card.dart';
import 'package:myapp/my_devices_grid.dart';
import 'package:myapp/members_section.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 800) {
            // Mobile Layout: Single Column
            return const SingleChildScrollView(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Header(),
                  SizedBox(height: 30),
                  WelcomeCard(),
                  SizedBox(height: 30),
                  HomeDevicesGrid(),
                  SizedBox(height: 30),
                  SizedBox(height: 350, child: PowerConsumedChart()),
                  SizedBox(height: 30),
                  DataUsageCard(),
                  SizedBox(height: 30),
                  TemperatureControlCard(),
                  SizedBox(height: 30),
                  MyDevicesGrid(),
                  SizedBox(height: 30),
                  MembersSection(),
                ],
              ),
            );
          } else {
            // TV/Desktop Layout: Two Columns
            return Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(32, 32, 16, 32),
                    child: ListView(
                      children: const [
                        Header(),
                        SizedBox(height: 30),
                        WelcomeCard(),
                        SizedBox(height: 30),
                        HomeDevicesGrid(),
                        SizedBox(height: 30),
                        SizedBox(height: 350, child: PowerConsumedChart()),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 32, 32, 32),
                    child: ListView(
                      children: const [
                        DataUsageCard(),
                        SizedBox(height: 30),
                        TemperatureControlCard(),
                        SizedBox(height: 30),
                        MyDevicesGrid(),
                        SizedBox(height: 30),
                        MembersSection(),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}

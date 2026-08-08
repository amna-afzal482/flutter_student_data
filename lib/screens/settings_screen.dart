import 'package:flutter/material.dart';
import 'package:flutter_student_data/custom_widgets/custom_button.dart';
import 'package:flutter_student_data/data/settings_data.dart';
import 'package:flutter_student_data/models/user_model.dart';
import 'package:flutter_student_data/screens/profile_screen.dart';
import 'package:flutter_student_data/services/shared_pref_services.dart';
import 'package:flutter_student_data/setting_widgets/logout_dialog.dart';
import 'package:flutter_student_data/setting_widgets/settings_header.dart';
import 'package:flutter_student_data/setting_widgets/settings_profile_card.dart';
import 'package:flutter_student_data/setting_widgets/settings_section_title.dart';
import 'package:flutter_student_data/setting_widgets/settings_tile.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  UserModel? user;

  @override
  void initState() {
    super.initState();
    getUser();
  }

  Future<void> getUser() async {
    user = await SharedPrefService().getUser();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SettingsHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SettingsProfileCard(
                      user: user!,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProfileScreen(),
                          ),
                        );
                      },
                    ),

                    const SettingsSectionTitle(title: "Account"),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: accountList.length,
                      itemBuilder: (context, index) {
                        return SettingsTile(settings: accountList[index]);
                      },
                    ),

                    const SettingsSectionTitle(title: "Preferences"),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: preferenceList.length,
                      itemBuilder: (context, index) {
                        return SettingsTile(settings: preferenceList[index]);
                      },
                    ),

                    const SettingsSectionTitle(title: "Study"),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: studyList.length,
                      itemBuilder: (context, index) {
                        return SettingsTile(settings: studyList[index]);
                      },
                    ),

                    const SettingsSectionTitle(title: "Support"),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: supportList.length,
                      itemBuilder: (context, index) {
                        return SettingsTile(settings: supportList[index]);
                      },
                    ),

                    const SizedBox(height: 30),

                    CustomButton(
                      title: "Logout",
                      onPressed: () {
                        LogoutDialog.show(context);
                      },
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

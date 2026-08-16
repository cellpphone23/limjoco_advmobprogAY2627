import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import '../widgets/custom_text.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    // I use the ThemeProvider here so the setting is connected
    // to the theme used by the whole application.
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: 'Settings',
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 2,
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: 'Appearance',
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),

              SizedBox(height: 10.h),

              Card(
                elevation: 1,
                margin: EdgeInsets.only(bottom: 8.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 6.h,
                  ),

                  // I change the icon depending on the current
                  // theme selected by the user.
                  leading: Icon(
                    themeProvider.isDark
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    size: 26.sp,
                  ),

                  title: CustomText(
                    text: themeProvider.isDark
                        ? 'Dark Mode'
                        : 'Light Mode',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),

                  subtitle: CustomText(
                    text: themeProvider.isDark
                        ? 'Dark appearance is enabled'
                        : 'Light appearance is enabled',
                    fontSize: 12.sp,
                  ),

                  trailing: Switch(
                    // I get the switch value from ThemeProvider
                    // instead of using a local variable.
                    value: themeProvider.isDark,

                    onChanged: (value) {
                      // I call toggleTheme so the ThemeProvider
                      // can update the theme for the whole app.
                      themeProvider.toggleTheme();
                    },
                  ),
                ),
              ),

              SizedBox(height: 20.h),

              Center(
                child: CustomText(
                  text: themeProvider.isDark
                      ? 'Dark mode is currently active'
                      : 'Light mode is currently active',
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
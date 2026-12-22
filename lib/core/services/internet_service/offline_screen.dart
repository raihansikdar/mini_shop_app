import 'package:flutter/material.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //Assets.images.noInternetConnection.image(),
              Icon(Icons.wifi_off, size: 80, color: Colors.grey),
              const SizedBox(height: 40),


              SizedBox(height: 20),
              Text( "No Internet Connection",
                style: TextStyle(
                  fontSize: 18,
                  color: context.colors.textPrimaryColor,
                ),

              ),

              Text(
                "Check your connection, then refresh the page.",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              SizedBox(height: 30),
              SizedBox(
                // height: 50,
                // width: double.infinity,
                child: TextButton(
                    // onPressed: () {
                    // //  AppSettings.openAppSettings(type: AppSettingsType.wifi);
                    // },
                  onPressed: onPressed,
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),

                    ),
                    child:
                    Text(
                     "Refresh",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),


                    )
                ),
              ),
            ],
        ),
      ),
    );
  }


}

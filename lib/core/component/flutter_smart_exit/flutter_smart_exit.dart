import 'dart:async';


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mini_shop_app/gen/assets.gen.dart';

/// Defines the type of exit confirmation UI.
///
/// - [bottomSheetExit] → Shows a bottom sheet when user attempts to exit.
/// - [popUpExit] → Shows a popup dialog.
/// - [backPressExit] → Shows a SnackBar requiring double back press.
enum ExitType { bottomSheetExit, popUpExit, backPressExit }

/// A customizable widget that intercepts back button presses and shows
/// a confirmation UI (bottom sheet, dialog, or double-tap-to-exit SnackBar).
class FlutterSmartExit extends StatefulWidget {
  /// Type of exit behavior (bottom sheet, popup, or double back press).
  final ExitType exitType;

  /// Whether smart exit is disabled (allows parent/custom handler to act).
  final bool disabled;

  /// Optional image widget to display inside exit popup or bottom sheet.
  final Widget? exitImage;

  /// The exit confirmation message.
  final String? exitMessage;

  /// Custom style for the exit message text.
  final TextStyle? exitMessageStyle;

  /// Text to display on the cancel button.
  final String? cancelButtonText;

  /// Text style for the cancel button.
  final TextStyle? cancelButtonTextStyle;

  /// Custom button style for the cancel button.
  final ButtonStyle? cancelButtonStyle;

  /// Text to display on the exit button.
  final String? exitButtonText;

  /// Text style for the exit button.
  final TextStyle? exitButtonTextStyle;

  /// Custom button style for the exit button.
  final ButtonStyle? exitButtonStyle;

  /// Background color for the popup, bottom sheet, or SnackBar.
  final Color? backgroundColor;

  /// Optional height for the bottom sheet.
  final double? bottomSheetHeight;

  /// Vertical margin for the SnackBar during back press exit.
  final double? backPressExitBottomExit;

  /// Height of the container that wraps the exit image.
  final double? exitImageContainerHeight;

  /// Width of the container that wraps the exit image.
  final double? exitImageContainerWidth;

  /// Decoration applied to the container surrounding the exit image.
  final Decoration? exitImageContainerDecoration;

  /// Background color of the container wrapping the exit image (defaults to [Colors.white]).
  final Color? exitImageBackgroundColor;

  /// Border color of the container wrapping the exit image (defaults to [Colors.red]).
  final Color? exitImageBorderColor;

  /// The main child widget wrapped by this exit handler.
  final Widget child;

  const FlutterSmartExit({
    super.key,
    required this.exitType,
    this.disabled = false,
    this.exitImage,
    this.exitMessage,
    this.exitMessageStyle,
    this.cancelButtonText,
    this.cancelButtonTextStyle,
    this.cancelButtonStyle,
    this.exitButtonText,
    this.exitButtonTextStyle,
    this.exitButtonStyle,
    this.backgroundColor,
    this.bottomSheetHeight,
    this.backPressExitBottomExit,
    this.exitImageContainerHeight,
    this.exitImageContainerWidth,
    this.exitImageContainerDecoration,
    this.exitImageBackgroundColor,
    this.exitImageBorderColor,
    required this.child,
  });

  @override
  State<FlutterSmartExit> createState() => _FlutterSmartExitState();
}

class _FlutterSmartExitState extends State<FlutterSmartExit> {
  static final String _defaultExitGifPath = Assets.gif.exit.path;

  Widget _buildExitImage() {
    return widget.exitImage ??
        Image.asset(
          _defaultExitGifPath,
          fit: BoxFit.contain,
        );
  }

  /// Controls whether the app should pop/exit.
  bool canPop = false;

  /// Tracks double back press count for SnackBar exit type.
  int backPressCounter = 0;

  /// Timer to reset the double back press counter.
  Timer? backPressTimer;

  @override
  void dispose() {
    backPressTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return PopScope(
      canPop: canPop,
      onPopInvokedWithResult: (didPop, dynamic result) {
        if (canPop) {
          return;
        }
        if (widget.disabled) {
          return;
        }

        backPressCounter++;

        if (widget.exitType == ExitType.bottomSheetExit) {
          exitBottomSheet();
        } else if (widget.exitType == ExitType.popUpExit) {
          exitPopUp(size);
        } else if (backPressCounter == 2) {
          canPop = true;
          SystemNavigator.pop();
        } else {
          backPressTimer?.cancel();
          backPressTimer = Timer(const Duration(seconds: 2), () {
            backPressCounter = 0;
          });
          exitSnackBar();
        }
      },
      child: widget.child,
    );
  }

  /// Shows a SnackBar prompting user to double-tap back to exit the app.
  void exitSnackBar() {
    final snackBar = SnackBar(
      content: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.exitImage != null) ...[
            SizedBox(
              height: widget.exitImageContainerHeight ?? 22.0,
              width: widget.exitImageContainerWidth ?? 22.0,
              child: _buildExitImage(),
            ),
            const SizedBox(width: 6.0),
          ],
          Text(
            widget.exitMessage ?? 'Press back again to exit',
            style:
            widget.exitMessageStyle ??
                const TextStyle(
                  color: Colors.black87,
                  fontSize: 13.0,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
      duration: const Duration(seconds: 2),
      behavior: SnackBarBehavior.floating,
      width:
      ((widget.exitMessage ?? 'Press back again to exit').length * 7.5) +
          (widget.exitImage != null ? 50.0 : 36.0),
      padding: const EdgeInsets.symmetric(vertical: 11.0, horizontal: 8.0),
      backgroundColor: widget.backgroundColor ?? Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30.0),
        side: BorderSide(
          color: Colors.grey.withValues(alpha: 0.15),
          width: 1.0,
        ),
      ),
      elevation: 4.0,
    );

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  /// Shows a popup dialog asking the user to confirm exit.
  void exitPopUp(Size size) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: widget.backgroundColor ?? Colors.white,
          contentPadding: EdgeInsets.zero,
          titlePadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          title: Align(
            alignment: Alignment.center,
            child: Container(
              transform: Matrix4.translationValues(0, -size.height * 0.028, 0),
              width: MediaQuery.of(context).size.width * 0.8,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: widget.exitImageContainerHeight ?? 50,
                    width: widget.exitImageContainerWidth ?? 50,
                    decoration:
                    widget.exitImageContainerDecoration ??
                        BoxDecoration(
                          color:
                          widget.exitImageBackgroundColor ?? Colors.white,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: widget.exitImageBorderColor ?? Colors.red,
                            width: 2,
                          ),
                        ),
                    child: _buildExitImage(),
                  ),
                  SizedBox(height: size.height * 0.010),
                  Text(
                    widget.exitMessage ?? 'Are you sure you want to exit?',
                    style:
                    widget.exitMessageStyle ??
                        const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 20,
                        ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0)
                  .copyWith(bottom: 1),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style:
                      widget.cancelButtonStyle ??
                          OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            side: BorderSide(
                              color: Colors.grey.shade300,
                              width: 1.2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        widget.cancelButtonText ?? 'Cancel',
                        style:
                        widget.cancelButtonTextStyle ??
                            const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: ElevatedButton(
                      style:
                      widget.exitButtonStyle ??
                          ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                      onPressed: () async {
                        SystemNavigator.pop();
                      },
                      child: Text(
                        widget.exitButtonText ?? 'Exit',
                        style:
                        widget.exitButtonTextStyle ??
                            const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  /// Shows a bottom sheet asking the user to confirm app exit.
  void exitBottomSheet() {
    Size size = MediaQuery.sizeOf(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: widget.backgroundColor ?? Colors.white,
      // Material 3 caps modal bottom sheets at 640 logical pixels wide
      // (_BottomSheetDefaultsM3.constraints), which leaves the sheet floating
      // in the middle with dimmed gaps on both sides on tablets. Override the
      // constraint so the sheet is always full width, like it is on phones.
      constraints: const BoxConstraints(maxWidth: double.infinity),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (BuildContext context) {
        return Container(
          transform: Matrix4.translationValues(0, -size.height * 0.038, 0),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height:
                  widget.exitImageContainerHeight ??
                      (size.width > 550 ? 70 : 50),
                  width:
                  widget.exitImageContainerWidth ??
                      (size.width > 550 ? 70 : 50),
                  decoration:
                  widget.exitImageContainerDecoration ??
                      BoxDecoration(
                        color: widget.exitImageBackgroundColor ?? Colors.white,
                        borderRadius: BorderRadius.circular(9999),
                        border: Border.all(
                          color: widget.exitImageBorderColor ?? Colors.red,
                          width: 2,
                        ),
                      ),
                  child: _buildExitImage(),
                ),
                SizedBox(height: size.width > 550 ? 10 : 15),
                Text(
                  widget.exitMessage ?? 'Are you sure you want to exit?',
                  style:
                  widget.exitMessageStyle ??
                      TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: size.width < 550 ? 18 : 24,
                      ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0)
                      .copyWith(bottom: 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style:
                          widget.cancelButtonStyle ??
                              OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                side: BorderSide(
                                  color: Colors.grey.shade300,
                                  width: 1.2,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(
                            widget.cancelButtonText ?? 'Cancel',
                            style:
                            widget.cancelButtonTextStyle ??
                                const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: ElevatedButton(
                          style:
                          widget.exitButtonStyle ??
                              ElevatedButton.styleFrom(
                                backgroundColor: Colors.redAccent,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                          onPressed: () async {
                            SystemNavigator.pop();
                          },
                          child: Text(
                            widget.exitButtonText ?? 'Exit',
                            style:
                            widget.exitButtonTextStyle ??
                                const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

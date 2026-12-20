import 'package:fire_fighter/constants/app_colors.dart';
import 'package:fire_fighter/constants/extensions.dart';
import 'package:flutter/material.dart';

/// In-memory only (intentionally NOT persisted): resets on every cold start,
/// so the warning appears each time the app is opened but not again while
/// navigating within the same session.
bool _batterySafetyAcknowledged = false;

/// Shows the battery safety warning once per app session. The dialog cannot be
/// dismissed by tapping outside or pressing back; the user must tap "Agree".
Future<void> showBatterySafetyDialogIfNeeded(BuildContext context) async {
  if (_batterySafetyAcknowledged) return;
  // Set up-front so a rebuild/re-mount can't stack a second dialog.
  _batterySafetyAcknowledged = true;
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const BatterySafetyDialog(),
  );
}

class BatterySafetyDialog extends StatelessWidget {
  const BatterySafetyDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final compact = context.screenHeight < 700;

    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: EdgeInsets.all(context.rs(24, min: 18, max: 32)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(
                context.rs(compact ? 22 : 28, min: 20, max: 32),
              ),
              decoration: BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.circular(
                  context.rs(24, min: 20, max: 28),
                ),
                border: Border.all(
                  color: kPrimaryColor.withOpacity(0.22),
                  width: 1.5,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: context.rs(72, min: 64, max: 82),
                    width: context.rs(72, min: 64, max: 82),
                    decoration: BoxDecoration(
                      color: kContainerYellowColor2,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: kYellowColor.withOpacity(0.7),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.warning_amber_rounded,
                      color: kPrimaryColor2,
                      size: context.rs(42, min: 38, max: 48),
                    ),
                  ),
                  SizedBox(height: context.rs(compact ? 16 : 20, min: 14)),
                  Text(
                    'CAUTION: Vehicle Battery Safety',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: kFontText,
                      fontFamily: 'Inter',
                      fontSize: context.rs(23, min: 21, max: 28),
                      fontWeight: FontWeight.w900,
                      height: 1.2,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  SizedBox(height: context.rs(compact ? 14 : 18, min: 12)),
                  Text(
                    'Working with car batteries involves risks of electrical '
                    'shock, burns, and explosive gases. Always proceed with '
                    'extreme caution. Before performing any actions, consult '
                    'your vehicle’s Owner’s Manual for specific instructions, '
                    'safety warnings, and component locations.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: kFontText7,
                      fontFamily: 'Inter',
                      fontSize: context.rs(16, min: 15, max: 18),
                      fontWeight: FontWeight.w500,
                      height: 1.55,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  SizedBox(height: context.rs(compact ? 22 : 28, min: 20)),
                  SizedBox(
                    width: double.infinity,
                    height: context.rs(52, min: 48, max: 56),
                    child: FilledButton(
                      key: const Key('battery-safety-ok-button'),
                      onPressed: () => Navigator.of(context).pop(),
                      style: FilledButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        foregroundColor: kWhite,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        textStyle: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: context.rs(16, min: 15, max: 18),
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.4,
                        ),
                      ),
                      child: const Text('Agree'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

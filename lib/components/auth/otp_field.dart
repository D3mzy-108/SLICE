import 'package:flutter/material.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

class OtpForm extends StatefulWidget {
  final String email;
  final Function(String email) onFormSubmit;

  const OtpForm({super.key, required this.onFormSubmit, required this.email});

  @override
  State<OtpForm> createState() => _OtpFormState();
}

class _OtpFormState extends State<OtpForm> {
  final _otpCtrl = OtpFieldController();
  String pin = '';

  _handleSubmit() {
    widget.onFormSubmit(pin);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Enter the 4-digit code sent to \n[${widget.email}]',
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 40),
        OTPTextField(
          length: 4,
          width: double.infinity,
          fieldWidth: 67.5,
          textFieldAlignment: MainAxisAlignment.spaceAround,
          fieldStyle: FieldStyle.box,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          otpFieldStyle: OtpFieldStyle(
            backgroundColor: Theme.of(
              context,
            ).colorScheme.surface.withValues(alpha: 0.3),
            borderColor: Theme.of(
              context,
            ).colorScheme.surface.withValues(alpha: 0.4),
            enabledBorderColor: Theme.of(
              context,
            ).colorScheme.surface.withValues(alpha: 0.4),
            focusBorderColor: Theme.of(
              context,
            ).colorScheme.surface.withValues(alpha: 0.4),
            errorBorderColor: Theme.of(
              context,
            ).colorScheme.error.withValues(alpha: 0.4),
          ),
          outlineBorderRadius: 24.0,
          contentPadding: EdgeInsets.symmetric(vertical: 20.0),
          controller: _otpCtrl,
          onChanged: (value) {
            pin = value;
            setState(() {});
          },
        ),
        SizedBox(height: 20.0),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _handleSubmit,
            child: Text('Continue'),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../core/app_export.dart';
import '../widgets/custom_button.dart';

/** 
 * CustomResultCard is a reusable component for displaying patient examination results.
 * It shows patient information including ID, name, measurements, and analysis results
 * with consistent styling and formatting.
 * 
 * @param patientId - Patient identification number displayed as a button
 * @param patientName - Full name of the patient
 * @param resultLabel - Label for the examination results section
 * @param heightMeasurement - Height measurement text
 * @param weightMeasurement - Weight measurement text  
 * @param analysisText - Main analysis description text
 * @param analysisResult - Highlighted result conclusion (will be bold)
 * @param backgroundColor - Background color of the card
 * @param onPatientIdTap - Callback when patient ID button is tapped
 */
class CustomResultCard extends StatelessWidget {
  const CustomResultCard({
    Key? key,
    this.patientId,
    this.patientName,
    this.resultLabel,
    this.heightMeasurement,
    this.weightMeasurement,
    this.analysisText,
    this.analysisResult,
    this.backgroundColor,
    this.onPatientIdTap,
  }) : super(key: key);

  /// Patient identification number displayed as a chip button
  final String? patientId;

  /// Full name of the patient
  final String? patientName;

  /// Label text for the examination results section
  final String? resultLabel;

  /// Height measurement information text
  final String? heightMeasurement;

  /// Weight measurement information text
  final String? weightMeasurement;

  /// Main analysis description text
  final String? analysisText;

  /// Highlighted result conclusion (displayed in bold)
  final String? analysisResult;

  /// Background color of the result card
  final Color? backgroundColor;

  /// Callback function when patient ID button is tapped
  final VoidCallback? onPatientIdTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8.h, vertical: 4.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: backgroundColor ?? Color(0xFFEAF1DF),
        borderRadius: BorderRadius.circular(20.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Patient ID Button
          if (patientId != null)
            CustomButton(
              text: patientId!,
              backgroundColor: appTheme.teal_600,
              fontSize: 14.fSize,
              fontWeight: FontWeight.w700,
              borderRadius: 18.h,
              padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 8.h),
              onPressed: onPatientIdTap,
            ),

          // Patient Name
          if (patientName != null)
            Padding(
              padding: EdgeInsets.only(top: 20.h),
              child: Text(
                patientName!,
                style: TextStyleHelper.instance.title16Bold,
              ),
            ),

          // Result Label
          if (resultLabel != null)
            Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: Text(
                resultLabel!,
                style: TextStyleHelper.instance.body14Regular
                    .copyWith(color: appTheme.teal_700),
              ),
            ),

          // Height Measurement
          if (heightMeasurement != null)
            Padding(
              padding: EdgeInsets.only(top: 6.h),
              child: Text(
                heightMeasurement!,
                style: TextStyleHelper.instance.body14Regular,
              ),
            ),

          // Weight Measurement
          if (weightMeasurement != null)
            Text(
              weightMeasurement!,
              style: TextStyleHelper.instance.body14Regular,
            ),

          // Analysis with Mixed Text Formatting
          if (analysisText != null || analysisResult != null)
            Padding(
              padding: EdgeInsets.only(top: 20.h, bottom: 30.h),
              child: _buildAnalysisText(context),
            ),
        ],
      ),
    );
  }

  Widget _buildAnalysisText(BuildContext context) {
    if (analysisText == null && analysisResult == null) {
      return SizedBox.shrink();
    }

    List<TextSpan> textSpans = [];

    if (analysisText != null) {
      textSpans.add(
        TextSpan(
          text: analysisText!,
          style: TextStyleHelper.instance.body14Regular.copyWith(height: 1.3),
        ),
      );
    }

    if (analysisResult != null) {
      textSpans.add(
        TextSpan(
          text: analysisResult!,
          style: TextStyleHelper.instance.body14Bold.copyWith(height: 1.3),
        ),
      );
    }

    return RichText(
      text: TextSpan(children: textSpans),
    );
  }
}

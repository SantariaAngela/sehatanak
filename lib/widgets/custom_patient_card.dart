import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_button.dart';

/** 
 * CustomPatientCard - A reusable card component for displaying patient examination information.
 * Features patient ID button, examination count, patient name, status, and add examination option.
 * Supports different card background colors and button styling.
 * 
 * @param patientId - The patient identification number displayed on the left button
 * @param patientName - The name of the patient displayed prominently
 * @param examinationCount - Text showing number of examinations (e.g., "2 Kali")
 * @param cardBackgroundColor - Background color of the entire card
 * @param idButtonColor - Background color of the patient ID button
 * @param onIdButtonPressed - Callback when patient ID button is tapped
 * @param onCountButtonPressed - Callback when examination count button is tapped
 * @param onAddExaminationPressed - Callback when add examination text is tapped
 */
class CustomPatientCard extends StatelessWidget {
  const CustomPatientCard({
    Key? key,
    required this.patientId,
    required this.patientName,
    this.examinationCount,
    this.cardBackgroundColor,
    this.idButtonColor,
    this.onIdButtonPressed,
    this.onCountButtonPressed,
    this.onAddExaminationPressed,
    this.onHasilPemeriksaanPressed,
  }) : super(key: key);

  /// The patient identification number displayed on the left button
  final String patientId;

  /// The name of the patient displayed prominently
  final String patientName;

  /// Text showing number of examinations (e.g., "2 Kali")
  final String? examinationCount;

  /// Background color of the entire card
  final Color? cardBackgroundColor;

  /// Background color of the patient ID button
  final Color? idButtonColor;

  /// Callback when patient ID button is tapped
  final VoidCallback? onIdButtonPressed;

  /// Callback when examination count button is tapped
  final VoidCallback? onCountButtonPressed;

  /// Callback when add examination text is tapped
  final VoidCallback? onAddExaminationPressed;

  final VoidCallback? onHasilPemeriksaanPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: cardBackgroundColor ?? Color(0xFFEAF1DF),
        borderRadius: BorderRadius.circular(20.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildButtonRow(),
          SizedBox(height: 20.h),
          _buildPatientName(),
          SizedBox(height: 8.h),
          _buildExaminationResult(),
          SizedBox(height: 44.h),
          if (onAddExaminationPressed != null) _buildAddExaminationLink(),
        ],
      ),
    );
  }

  Widget _buildButtonRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomButton(
          text: patientId,
          backgroundColor: idButtonColor ?? Color(0xFF06A469),
          textColor: appTheme.whiteCustom,
          borderRadius: 18.h,
          fontSize: 14.fSize,
          fontWeight: FontWeight.w700,
          fontFamily: 'Rethink Sans',
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.h),
          onPressed: onIdButtonPressed,
        ),
        CustomButton(
          text: examinationCount ?? '2 Kali',
          backgroundColor: appTheme.whiteCustom,
          textColor: appTheme.blackCustom,
          borderRadius: 18.h,
          fontSize: 14.fSize,
          fontWeight: FontWeight.w700,
          fontFamily: 'Rethink Sans',
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.h),
          onPressed: onCountButtonPressed,
        ),
      ],
    );
  }

  Widget _buildPatientName() {
    return Text(
      patientName,
      style: TextStyleHelper.instance.title16BoldRethinkSans
          .copyWith(color: appTheme.blackCustom, height: 21.h / 16.fSize),
    );
  }

  Widget _buildExaminationResult() {
  return GestureDetector(
    onTap: onHasilPemeriksaanPressed, 
    child: Text(
      'Hasil Pemeriksaan',
      style: TextStyleHelper.instance.body14RegularRethinkSans
          .copyWith(
            height: 19.h / 14.fSize,
            fontStyle: FontStyle.italic,
            color: appTheme.teal_A700, 
          ),
    ),
  );
}

  Widget _buildAddExaminationLink() {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: onAddExaminationPressed,
        child: Padding(
          padding: EdgeInsets.only(right: 12.h, bottom: 10.h),
          child: Text(
            '+ Tambah Pemeriksaan',
            style: TextStyleHelper.instance.body13BoldRethinkSans
                .copyWith(height: 17.h / 13.fSize),
          ),
        ),
      ),
    );
  }
}

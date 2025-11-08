import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_image_view.dart';

class ChildHealthDiagnosisScreen extends StatelessWidget {
  const ChildHealthDiagnosisScreen({Key? key}) : super(key: key);

  String _getDiagnosis(String age, String height, String weight) {
    int umur = int.tryParse(age) ?? 0;
    double tinggi = double.tryParse(height) ?? 0;
    double berat = double.tryParse(weight) ?? 0;

    // Perkiraan kategori sederhana
    if (umur == 4) {
      if (tinggi < 95 || berat < 16) return 'Berisiko Stunting';
      if (tinggi >= 95 && tinggi <= 105 && berat >= 16 && berat <= 20) {
        return 'Normal';
      }
      return 'Resiko Obesitas';
    }
    return 'Sementara Pemeriksaan Untuk Usia 4 Tahun';
  }

  @override
  Widget build(BuildContext context) {
    final data =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final nama = data?['nama'] ?? '-';
    final umur = data?['umur'] ?? '-';
    final tinggi = data?['tinggi'] ?? '-';
    final berat = data?['berat'] ?? '-';
    final gender = data?['gender'] ?? '-';
    final ttl = data?['ttl'] ?? '-';

    final diagnosis = _getDiagnosis(umur, tinggi, berat);

    return Scaffold(
      backgroundColor: appTheme.gray_50,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 30.h, vertical: 40.h),
            padding: EdgeInsets.all(12.h),
            decoration: BoxDecoration(
              color: appTheme.gray_50,
              borderRadius: BorderRadius.circular(24.h),
            ),
            child: Column(
              spacing: 14.h,
              children: [
                Text(
                  'Hasil Diagnosa',
                  style: TextStyleHelper.instance.headline25SemiBoldPoppins,
                ),
                Container(
                  width: double.infinity,
                  height: 440.h,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: 70.h,
                          height: 72.h,
                          margin: EdgeInsets.only(bottom: 162.h),
                          decoration: BoxDecoration(
                            color: diagnosis == 'Normal'
                                ? appTheme.greenCustom
                                : appTheme.redCustom,
                            borderRadius: BorderRadius.circular(36.h),
                          ),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: appTheme.color8A1D43,
                            width: 1.h,
                          ),
                          borderRadius: BorderRadius.circular(10.h),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildText('Nama : $nama'),
                            _buildText('Umur : $umur Tahun'),
                            _buildText('Tinggi : $tinggi cm'),
                            _buildText('Berat : $berat kg'),
                            _buildText('Gender : $gender'),
                            _buildText('Tempat, Tanggal Lahir : $ttl'),
                            Container(
                              margin:
                                  EdgeInsets.only(top: 20.h, bottom: 12.h),
                              alignment: Alignment.center,
                              child: CustomImageView(
                                imagePath: diagnosis == 'Normal'
                                    ? ImageConstant.imgSmile
                                    : ImageConstant.imgFrown,
                                height: 48.h,
                                width: 48.h,
                              ),
                            ),
                            Center(
                              child: Text(
                                '🩺 Status Anak:\n$diagnosis',
                                textAlign: TextAlign.center,
                                style: TextStyleHelper
                                    .instance.title16MediumPoppins,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                CustomButton(
                  text: 'Kembali ke Home',
                  width: double.infinity,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildText(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 8.h, left: 10.h),
      child: Text(
        text,
        style: TextStyleHelper.instance.body13MediumPoppins,
      ),
    );
  }
}

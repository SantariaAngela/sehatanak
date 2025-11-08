import 'package:flutter/material.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_dropdown.dart';
import '../../widgets/custom_edit_text.dart';
import '../../widgets/custom_floating_text_field.dart';
import '../../widgets/custom_image_view.dart';

class ChildDataEntryScreen extends StatelessWidget {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController =
      TextEditingController(text: 'Santaria');
  final TextEditingController _birthPlaceController =
      TextEditingController(text: 'Jakarta, 24 Januari 2021');
  final TextEditingController _genderController =
      TextEditingController(text: 'Perempuan');

  String? _selectedHeight = '98';
  String? _selectedAge = '4';
  String? _selectedWeight = '18';

  ChildDataEntryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.whiteCustom,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgRectangle65Pink100),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                child: _buildMainContent(context),
              ),
            ),
            _buildBottomNavigationBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      title: 'Isi Data Anak',
      leadingImage: ImageConstant.imgIconChevronLeft,
      onLeadingPressed: () => Navigator.pop(context),
      centerTitle: true,
      padding: EdgeInsets.symmetric(horizontal: 22.h, vertical: 2.h),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: appTheme.whiteCustom,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.h),
          topRight: Radius.circular(20.h),
        ),
      ),
      padding: EdgeInsets.fromLTRB(12.h, 26.h, 12.h, 10.h),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildNameSection(context),
            SizedBox(height: 20.h),
            _buildHeightAgeRow(context),
            SizedBox(height: 18.h),
            _buildWeightGenderRow(context),
            SizedBox(height: 30.h),
            _buildBirthPlaceSection(context),
            SizedBox(height: 18.h),
            _buildMonthDayLabel(),
            SizedBox(height: 40.h),
            _buildDiagnosisButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildNameSection(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.fromLTRB(11.h, 0, 4.h, 0),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: CustomImageView(
              imagePath: ImageConstant.imgGroup,
              width: 74.h,
              height: 174.h,
              margin: EdgeInsets.only(right: 6.h),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.only(top: 48.h),
              child: Stack(
                children: [
                  CustomEditText(
                    controller: _nameController,
                    placeholder: "Santaria",
                    validator: _validateName,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 18.h, vertical: 14.h),
                  ),
                  Positioned(
                    top: -8.h,
                    left: 10.h,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.h, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: appTheme.whiteCustom,
                        borderRadius: BorderRadius.circular(6.h),
                      ),
                      child: Text(
                        'Nama',
                        style: TextStyleHelper.instance.body15RegularMontserrat,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeightAgeRow(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 48,
            child: CustomDropdown(
              items: ['95', '96', '97', '98', '99', '100', '101', '102'],
              value: _selectedHeight,
              hintText: 'Tinggi (cm)',
              hasBorder: false,
              onChanged: (value) => _selectedHeight = value,
              validator: _validateHeight,
            ),
          ),
          SizedBox(width: 55.h),
          Expanded(
            flex: 32,
            child: CustomDropdown(
              items: ['3', '4', '5', '6', '7', '8'],
              value: _selectedAge,
              hintText: 'Umur (thn)',
              onChanged: (value) => _selectedAge = value,
              validator: _validateAge,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeightGenderRow(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(22.h, 0, 8.h, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 48,
            child: CustomDropdown(
              items: ['15', '16', '17', '18', '19', '20', '21', '22'],
              value: _selectedWeight,
              hintText: 'Berat (kg)',
              hasBorder: false,
              onChanged: (value) => _selectedWeight = value,
              validator: _validateWeight,
            ),
          ),
          SizedBox(width: 55.h),
          Expanded(
            flex: 32,
            child: CustomFloatingTextField(
              controller: _genderController,
              labelText: 'Gender',
              hintText: 'Pilih gender',
              suffixIconPath: ImageConstant.imgIconInside,
              readOnly: true,
              onTap: () => _showGenderPicker(context),
              validator: _validateGender,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBirthPlaceSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 22.h),
      child: CustomFloatingTextField(
        controller: _birthPlaceController,
        labelText: 'Tempat, Tanggal Lahir',
        hintText: 'Masukkan tempat dan tanggal lahir',
        readOnly: true,
        onTap: () => _selectBirthDate(context),
        validator: _validateBirthPlace,
        contentPadding: EdgeInsets.fromLTRB(20.h, 34.h, 20.h, 12.h),
      ),
    );
  }

  Widget _buildMonthDayLabel() {
    return Padding(
      padding: EdgeInsets.only(left: 42.h),
      child: Text(
        'Bulan, Hari',
        style: TextStyleHelper.instance.body15RegularMontserrat,
      ),
    );
  }

  Widget _buildDiagnosisButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.h, 0, 14.h, 0),
      child: CustomButton(
        text: 'Diagnosa',
        width: double.infinity,
        backgroundColor: appTheme.pink_A400_01,
        textColor: Colors.white,
        onPressed: () => _onDiagnosisPressed(context),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return CustomBottomBar(
      bottomBarItemList: [],
      selectedIndex: 0,
      onChanged: (index) {
        switch (index) {
          case 0:
            Navigator.pushNamed(context, AppRoutes.healthDashboardScreen);
            break;
        }
      },
    );
  }

  // --- VALIDASI ---
  String? _validateName(String? value) =>
      (value == null || value.isEmpty) ? 'Nama anak harus diisi' : null;
  String? _validateHeight(String? value) =>
      (value == null || value.isEmpty) ? 'Tinggi harus dipilih' : null;
  String? _validateAge(String? value) =>
      (value == null || value.isEmpty) ? 'Umur harus dipilih' : null;
  String? _validateWeight(String? value) =>
      (value == null || value.isEmpty) ? 'Berat harus dipilih' : null;
  String? _validateGender(String? value) =>
      (value == null || value.isEmpty) ? 'Gender harus dipilih' : null;
  String? _validateBirthPlace(String? value) =>
      (value == null || value.isEmpty) ? 'Tempat dan tanggal lahir harus diisi' : null;

  // --- HANDLER ---
  void _showGenderPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Pilih Gender', style: TextStyleHelper.instance.title18SemiBold),
            ListTile(
              title: Text('Laki-laki'),
              onTap: () {
                _genderController.text = 'Laki-laki';
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Perempuan'),
              onTap: () {
                _genderController.text = 'Perempuan';
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _selectBirthDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2021, 1, 24),
      firstDate: DateTime(2010),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      _birthPlaceController.text =
          'Jakarta, ${pickedDate.day} ${_getMonthName(pickedDate.month)} ${pickedDate.year}';
    }
  }

  String _getMonthName(int month) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    return months[month - 1];
  }

  void _onDiagnosisPressed(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      final dataAnak = {
        'nama': _nameController.text,
        'umur': _selectedAge,
        'tinggi': _selectedHeight,
        'berat': _selectedWeight,
        'gender': _genderController.text,
        'ttl': _birthPlaceController.text,
      };

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Data anak berhasil disimpan!'),
          backgroundColor: appTheme.greenCustom,
          duration: Duration(seconds: 1),
        ),
      );

      Future.delayed(Duration(seconds: 1), () {
        Navigator.pushNamed(
          context,
          AppRoutes.childHealthDiagnosisScreen,
          arguments: dataAnak,
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Mohon lengkapi semua data yang diperlukan'),
          backgroundColor: appTheme.redCustom,
        ),
      );
    }
  }
}

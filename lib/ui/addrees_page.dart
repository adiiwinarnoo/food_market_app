part of 'pages.dart';

class AddressPage extends StatefulWidget {
  const AddressPage({super.key});

  @override
  State<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends State<AddressPage> {
  TextEditingController numberPhoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController noHouseController = TextEditingController();
  TextEditingController cityController = TextEditingController();

  final FocusNode numberPhoneFocus = FocusNode();
  final FocusNode addressFocus = FocusNode();
  final FocusNode noHouseFocus = FocusNode();
  final FocusNode cityFocus = FocusNode();

  bool isNumberPhone = false;
  bool isAddress = false;
  bool isNoHouse = false;
  bool isCity = false;
  String? selectedCity;

  @override
  Widget build(BuildContext context) {
    return GeneralPage(
      title: 'Address',
      subTitle: 'Make sure it’s valid',
      onBackButton: () {
        Navigator.pop(context);
      },
      child: Column(
        children: [
          _textTitleForm('Number Phone'),
          _formTextField(
            numberPhoneController,
            'Type your phone number',
            isNumberPhone,
            'Phone Number is Required',
            numberPhoneFocus,
          ),
          _textTitleForm('Address'),
          _formTextField(
            addressController,
            'Type your address',
            isAddress,
            'Address is Required',
            addressFocus,
          ),
          _textTitleForm('Number House'),
          _formTextField(
            noHouseController,
            'Type your house number',
            isNoHouse,
            'House Number is Required',
            noHouseFocus,
          ),
          _textTitleForm('City'),
          _dropdownCity(),
          _buttonSignUp(),
        ],
      ),
      backColor: null,
    );
  }

  Widget _dropdownCity() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: paddingEdge),
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: blackColor),
      ),
      child: DropdownButton(
        isExpanded: true,
        underline: SizedBox(),
        value: selectedCity,
        hint: Text('Select your city'),
        items: [
          DropdownMenuItem(
            value: 'Bandung',
            child: Text('Bandung', style: blackTextStyle),
          ),
          DropdownMenuItem(
            value: 'Jakarta',
            child: Text('Jakarta', style: blackTextStyle),
          ),
          DropdownMenuItem(
            value: 'Bogor',
            child: Text('Bogor', style: blackTextStyle),
          ),
          DropdownMenuItem(
            value: 'Tangerang',
            child: Text('Tangerang', style: blackTextStyle),
          ),
        ],
        onChanged: (item) {
          setState() {
            selectedCity = item;
          }
        },
      ),
    );
  }

  Widget _sizedBox35() {
    return SizedBox(height: 35);
  }

  Widget _textTitleForm(String title) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.fromLTRB(paddingEdge, 30, paddingEdge, 10),
      child: Text(title, style: blackTextStyle.copyWith(fontSize: 16)),
    );
  }

  Widget _formTextField(
    TextEditingController controller,
    String hintText,

    bool isError,
    String errorText,
    FocusNode focusNode,
  ) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: paddingEdge),
      padding: EdgeInsets.symmetric(horizontal: paddingEdge),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isError ? Colors.red : blackColor),
      ),
      child: AppTextField(
        validator: (value) {
          if (value!.isEmpty || value == null) {
            return 'Data tidak boleh kosong';
          }
        },
        controller: controller,
        hintText: hintText,
        hintStyle: greyTextStyle,
        focusNode: focusNode,
        isError: isError,
        errorText: errorText,
      ),
    );
  }

  Widget _buttonSignUp() {
    return InkWell(
      onTap: () {},
      child: Container(
        width: double.infinity,
        height: 55,
        margin: EdgeInsets.only(
          top: paddingEdge,
          left: paddingEdge,
          right: paddingEdge,
        ),
        padding: EdgeInsets.symmetric(horizontal: paddingEdge),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: primaryColor,
        ),
        child: Center(
          child: Text(
            'Sign Up Now',
            style: blackTextStyle.copyWith(fontSize: 16),
          ),
        ),
      ),
    );
  }
}

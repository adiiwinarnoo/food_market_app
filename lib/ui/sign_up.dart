part of 'pages.dart';

class SignUpPage extends StatefulWidget {
  SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final FocusNode fullNameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  bool isFullnameError = false;
  bool isEmailError = false;
  bool isPasswordError = false;

  @override
  void dispose() {
    super.dispose();
    fullNameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GeneralPage(
      title: 'Sign Up',
      subTitle: 'Register and eat',
      onBackButton: () {
        Navigator.pop(context);
      },
      child: Column(
        children: [
          _titleForm('Full Name'),
          _formTextField(
            fullNameController,
            'Input your Full Name',
            isFullnameError,
            'Fullname Harus di isi',
            fullNameFocusNode,
          ),
          _titleForm('Email Address'),
          _formTextField(
            emailController,
            'Type your email address',
            isEmailError,
            'Email harus di isi',
            emailFocusNode,
          ),
          _titleForm('Password'),
          _formTextField(
            passwordController,
            'Type your Password',
            isPasswordError,
            'password harus di isi',
            passwordFocusNode,
          ),
          _sizeBox(),
          _buttonContinue(),
        ],
      ),
      backColor: null,
    );
  }

  Widget _sizeBox() {
    return SizedBox(height: 35);
  }

  // NOTE:: TITLE FORM TEXT TITLE
  Widget _titleForm(String title) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.fromLTRB(paddingEdge, 30, paddingEdge, 10),
      child: Text(title, style: blackTextStyle.copyWith(fontSize: 16)),
    );
  }

  // NOTE:: INPUT TEXT FIELD FORM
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
          if (value == null || value.isEmpty) {
            return 'Data tidak boleh kosong';
          }
        },
        controller: controller,
        focusNode: focusNode,
        hintText: hintText,
        hintStyle: greyTextStyle,
        isError: isError,
        errorText: errorText,
      ),
    );
  }

  // NOTE :: BUTTON CONTINUE
  Widget _buttonContinue() {
    return InkWell(
      onTap: () {
        _checkedData();
      },
      child: Container(
        width: double.infinity,
        height: 50,
        margin: EdgeInsets.symmetric(horizontal: paddingEdge),
        padding: EdgeInsets.symmetric(horizontal: paddingEdge),
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text('Continue', style: blackTextStyle.copyWith(fontSize: 16)),
        ),
      ),
    );
  }

  void _checkedData() {
    setState(() {
      isFullnameError = fullNameController.text.isEmpty;
      isEmailError = emailController.text.isEmpty;
      isPasswordError = passwordController.text.isEmpty;
    });

    if (isFullnameError) {
      fullNameFocusNode.requestFocus();
      return;
    }

    if (isEmailError) {
      emailFocusNode.requestFocus();
      return;
    }

    if (isPasswordError) {
      passwordFocusNode.requestFocus();
      return;
    }

    if (!isFullnameError || !isEmailError || !isPasswordError) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AddressPage()),
      );
    }
  }
}

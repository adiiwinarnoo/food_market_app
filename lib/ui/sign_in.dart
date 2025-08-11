part of 'pages.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    bool isLoading = false;

    return GeneralPage(
      title: 'SIGN IN',
      subTitle: 'Find your best ever meal',
      onBackButton: () {
        Navigator.pop(context);
      },
      child: Column(
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.fromLTRB(paddingEdge, 30, paddingEdge, 10),
            child: Text(
              'Email Address',
              style: blackTextStyle.copyWith(fontSize: 16),
            ),
          ),
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: paddingEdge),
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: blackColor),
            ),
            child: TextField(
              controller: emailController,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintStyle: greyTextStyle,
                hintText: 'Type your email address',
              ),
            ),
          ),
          Container(
            width: double.infinity,
            margin: EdgeInsets.fromLTRB(paddingEdge, 25, paddingEdge, 10),
            child: Text(
              'Password',
              style: blackTextStyle.copyWith(fontSize: 16),
            ),
          ),
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: paddingEdge),
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: blackColor),
            ),
            child: TextField(
              controller: emailController,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintStyle: greyTextStyle,
                hintText: 'Type your password',
              ),
            ),
          ),
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(
              top: 30,
              left: paddingEdge,
              right: paddingEdge,
            ),
            padding: EdgeInsets.symmetric(horizontal: paddingEdge),
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: primaryColor,
            ),
            child: isLoading
                ? SpinKitFadingCircle(size: 45, color: primaryColor)
                : Center(
                    child: Text(
                      'SIGN IN',
                      style: blackTextStyle.copyWith(fontSize: 16),
                    ),
                  ),
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignUpPage()),
              );
            },
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.only(
                top: 10,
                left: paddingEdge,
                right: paddingEdge,
              ),
              padding: EdgeInsets.symmetric(horizontal: paddingEdge),
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: greyColor,
              ),
              child: Center(
                child: Text(
                  'Create New Account',
                  style: whiteTextStyle.copyWith(fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
      backColor: null,
    );
  }
}

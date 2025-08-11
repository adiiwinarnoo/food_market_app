part of 'pages.dart';

class GeneralPage extends StatelessWidget {
  final String title;
  final String subTitle;
  final Function? onBackButton;
  final Widget? child;
  final Color? backColor;

  GeneralPage({
    super.key,
    this.title = 'title',
    this.subTitle = 'subtitle',
    required this.onBackButton,
    required this.child,
    required this.backColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Colors.white),
          SafeArea(child: Container(color: backColor)),
          SafeArea(
            child: ListView(
              children: [
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: paddingEdge),
                      width: double.infinity,
                      height: 100,
                      color: Colors.white,
                      child: Row(
                        children: [
                          onBackButton != null
                              ? GestureDetector(
                                  onTap: () {
                                    if (onBackButton != null) {
                                      onBackButton!();
                                    }
                                  },
                                  child: Container(
                                    width: 24,
                                    child: Image.asset(
                                      'assets/images/ic_back.png',
                                    ),
                                  ),
                                )
                              : SizedBox(),
                          Padding(
                            padding: EdgeInsets.only(left: paddingEdge),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  title,
                                  style: blackTextStyle.copyWith(fontSize: 22),
                                ),
                                Text(
                                  subTitle,
                                  style: greyTextStyle.copyWith(fontSize: 16),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: paddingEdge,
                      width: double.infinity,
                      color: 'FAFAFC'.toColor(),
                    ),
                    child ?? SizedBox(),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

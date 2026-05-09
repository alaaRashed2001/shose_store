import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/generated/assets.dart';
import 'package:shose_store/presentation/helpers/account_widgets_divider.dart';
import 'package:shose_store/presentation/helpers/navigator_helper.dart';
import 'package:shose_store/presentation/helpers/warning_dialog.dart';
import 'package:shose_store/presentation/screens/address_screen.dart';
import 'package:shose_store/presentation/screens/login_screen.dart';
import 'package:shose_store/presentation/widgets/custom_elevated_button.dart';
import 'package:shose_store/presentation/widgets/custom_list_tile.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> with WarningDialogHelper{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Account")),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AccountWidgetsMixin.buildAccountDivider(),
            CustomListTile(
              title: "My Order",
              icon: Assets.images.myOrder.path,
              onTap: () {},
            ),
            AccountWidgetsMixin.buildSectionSeparator(),
            CustomListTile(
              title: "My Details",
              icon: Assets.images.myDetails.path,
              onTap: () {},
            ),
            AccountWidgetsMixin.buildAccountDivider(),
            CustomListTile(
              title: "Address Book",
              icon: Assets.images.addressBook.path,
              onTap: ()=>NavigatorHelper.jump(context, screen: AddressScreen()),
            ),
            AccountWidgetsMixin.buildAccountDivider(),
            CustomListTile(
              title: "FAQs",
              icon: Assets.images.question.path,
              onTap: () {},
            ),

            AccountWidgetsMixin.buildSectionSeparator(),

            Spacer(),
            Center(
              child: CustomElevatedButton(
                buttonName: "Logout",
                backgroundColor: Colors.red,
                icon: Icon(Icons.logout, color: Colors.white),
                onPressed: () =>warningDialog(
                    context: context, title: "Logout?",
                    subtitle: "Are you sure you want to logout?",
                    okButtonName: "Yes, Logout",
                    showCancelButton: true,
                    onPressed: ()=> NavigatorHelper.jump(context, screen: LoginScreen(),replace: true),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

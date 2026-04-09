import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../Model/User Registration/user_registration.dart';
import '../../Provider/Fetch All Users Provider/fetch_all_users_provider.dart';

class TutionDetailsScreen extends StatefulWidget {
  const TutionDetailsScreen({super.key});

  @override
  State<TutionDetailsScreen> createState() => _TutionDetailsScreenState();
}

class _TutionDetailsScreenState extends State<TutionDetailsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    Future.microtask(
      () => Provider.of<FetchAllUsersProvider>(
        context,
        listen: false,
      ).getAllUsers(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<FetchAllUsersProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26.sp),
        ),
        title: AutoSizeText("Tution Chat"),
      ),
      body: vm.isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: vm.users.length,
              itemBuilder: (context, index) {
                final user = vm.users[index];
                return ListTile(title: Text("user.firstname.toString()"));
              },
            ),
    );
  }
}

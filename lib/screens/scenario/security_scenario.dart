import 'package:flutter/material.dart';
import 'package:gsm_relay/utils/widgets/settingRow.dart';

import '../../data/constants/constants.dart';

class SecurityScenario extends StatelessWidget {
  const SecurityScenario({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Align(
            alignment: Alignment.centerRight,
            child: Text("تنظیمات دزدگیر",style: TextStyle(color: sharp,fontSize: 14),)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            buildSettingRow(title: "روشن/خاموش", onChange: (v){}, icon: Icons.security_rounded,value: false),
            buildSettingRow(title: "اعلان اپلیکیشن", onChange: (v){}, icon: Icons.notifications,value: false),
            buildSettingRow(title: "ورودی معکوس", onChange: (v){}, icon: Icons.swap_vert,value: false),
            buildSettingRow(title: "خروجی های آژیر", onChange: (v){}, icon: Icons.link,value: false),
          ],
        ),
      ),
    );
  }
}

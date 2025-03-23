import 'package:flutter/material.dart';

import '../home/home_viewmodel.dart';

class RemoteManage extends StatelessWidget {
   RemoteManage({required this.viewModel,super.key});
   HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title:

        Text("RF ریموت")
        ,
      ),
      body: SizedBox(
        height: MediaQuery.of(context).size.height - MediaQuery.of(context).padding.top ,
        child: ListView(
          children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
            Text("ریموت"),
          ],)
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        viewModel.addRemote();
      }),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/constants/constants.dart';
import '../../utils/widgets/title_text.dart';
import '../home/home.dart';
import 'add_device_viewModel.dart';

class AddDevice extends StatelessWidget {
  AddDevice({super.key});

   AddDeviceViewmodel viewModel = Get.put(AddDeviceViewmodel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body:
      Center(
        child: ListView(


          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height - 60 - MediaQuery.of(context).viewInsets.bottom,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.only(top:60.0),
                      child: TitleText(
                        title: "انتخاب مدل دستگاه",
                        color: base_blue,
                        size: 18,
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ),
        Obx(()=> Expanded(
          flex:2,

          child: GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: 24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.1,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16.0,
            ),
            shrinkWrap: true,
            itemCount: viewModel.deviceModels.length,
            itemBuilder: (context,index){
              return InkWell(
                onTap: (){
                  viewModel.setupDevice(index);
                },
                child: Container(
                  alignment: Alignment.center,
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(32),
                      color: black,
                      // gradient: LinearGradient(colors:
                      // [
                      //   button_1,
                      //   base_blue
                      // ],
                      //   begin: Alignment.topLeft,
                      //   end: Alignment.bottomRight,
                      // )
          
                  ),
                  child:  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.devices_other_rounded,size: 40,color: base,),
                      SizedBox(height: 8,),
                      Text(
                        viewModel.deviceModels[index].name??"",
                        style: TextStyle(
                          fontSize: 22,
                          color: base,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            'سیم : ${(viewModel.deviceModels[index].gsm??false) ? "دارد": "ندارد"}',
                            style: TextStyle(
                              fontSize: 8,
                              color: base,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            'وایفای : ${(viewModel.deviceModels[index].wifi??false) ? "دارد": "ندارد"}',
                            style: TextStyle(
                              fontSize: 8,
                              color: base,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ],),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            'ریموت : ${(viewModel.deviceModels[index].rf??false) ? "دارد": "ندارد"}',
                            style: const TextStyle(
                              fontSize: 8,
                              color: base,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          Text(
                            'دماسنج : ${(viewModel.deviceModels[index].temperature??false) ? "دارد": "ندارد"}',
                            style: const TextStyle(
                              fontSize: 8,
                              color: base,
                            ),
                            textAlign: TextAlign.right,
                          ),
                        ],),
                    ],
                  ),
          
                ),
              );
            },
          ),
        ),)

          ],
              ),
            ),



            const SizedBox(
              height: 20,
            ),


          ],
        ),
      )
      ,);
  }
}

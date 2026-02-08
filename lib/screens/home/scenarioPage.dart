
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'home_viewmodel.dart';

class ScenarioPage extends StatelessWidget {
  ScenarioPage({required this.viewModel, super.key});
  HomeViewModel viewModel;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        fit: StackFit.expand,
        alignment: Alignment.topCenter,
        // mainAxisAlignment: MainAxisAlignment.start,
        children: [

        ],
      ),
    );
  }


}

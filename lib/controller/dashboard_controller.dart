import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController{
  var currentIndex = 0.obs;
  var isMobile = true.obs;

  void changeIndex(int index){
    currentIndex.value = index;
  }

  void updateLayout(BoxConstraints constraint) {
    isMobile.value = constraint.maxWidth < 600;
  }

}
import 'package:flutter/material.dart';
import 'package:provider_application/dataModel/dataModel.dart';

class AppDataProvider extends ChangeNotifier
{
  int _counter = 0;
  TextEditingController nameController = TextEditingController();
  TextEditingController rollNoController = TextEditingController();
  bool ? isEdit;
  

  


  final List<Datamodel> _dataList =[
    // Datamodel(name: "Soudip", rollNo: "101"),
    // Datamodel(name: "Sourav", rollNo: "102"),
  ];
    

  

  List<Datamodel> get dataList {
    return _dataList;
  }
  
  
  int get counter {
    
    return _counter;
  } 

  void increment() {
    if (_counter >= 10) {
      return;
    }
    _counter++;
    notifyListeners();
  }

  void decrement() {
    if (_counter <= 0) {
      return;
    }
    _counter--;
    notifyListeners();
  }
  

  void addDataDetails({required String name,required String rollNo}){
    
    if(name.isEmpty || rollNo.isEmpty){
      return;
    }
    dataList.add(Datamodel(name: name, rollNo: rollNo));
    notifyListeners();


  }


  void editData({required String name,required String rollNo,required int index}){
    print("name:$name rollNo:$rollNo index:$index ");
    
    if(name.isEmpty || rollNo.isEmpty){
      return;
    }
    dataList[index].name = name;
    dataList[index].rollNo = rollNo;
    notifyListeners();


  }



  void deleteData( index){
    dataList.removeAt(index);
    notifyListeners();
  }


  
} 
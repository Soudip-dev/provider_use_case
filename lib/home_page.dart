import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_application/controller/app_data_provider.dart';
import 'package:provider_application/second_page.dart';

class HomePage extends StatelessWidget {
   HomePage({super.key});
  AppDataProvider appDataProvider = AppDataProvider();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      floatingActionButton: FloatingActionButton(onPressed: (){
        appDataProvider.isEdit = false;

        print("From Add Data");
        // Provider.of<AppDataProvider>(context,listen: false).numListAdd();
        // print(AppDataProvider().dataList);
          
        inputDataSection(context, );
        // showDialog(context: context, builder: (context) {
        //   return Container(
        //     height: 50,
            
        //     width: 50,
        //     color: Colors.white,
            
        //   );
        // },);
      },
      child: Icon(Icons.add),
      ),
      
      body: SafeArea(child: Container(
        color: Colors.amber,
        height: double.infinity,
        width: double.infinity,
        child: Consumer<AppDataProvider>(
          builder: (context, value, child) {
            
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                width: double.infinity,
                color: Colors.white,
              child: value.dataList.isEmpty? Center(child: Text("No Data Found"),):   ListView.builder(
                  itemCount: value.dataList.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(value.dataList[index].name.toString()),
                      subtitle: Text(value.dataList[index].rollNo.toString()),
                      leading: CircleAvatar(radius: 25,backgroundColor: Colors.amber),
                      trailing: Row(
                        
                        mainAxisSize: MainAxisSize.min,
                        children: [
                        IconButton(onPressed: (){
                       appDataProvider.isEdit = true;
                       print("from Edit");
                       value.nameController.text =value.dataList[index].name.toString();
                       value.rollNoController.text = value.dataList[index].rollNo.toString();
                        print("name:${value.nameController.text} rollNo:${value.rollNoController.text}");
                          inputDataSection(context);

                        }, icon: Icon(Icons.edit)),
                        IconButton(onPressed: (){
                          // value.dataList.removeAt(index);
                          // value.dataList;
                          context.read<AppDataProvider>().deleteData(index);
                          value.dataList;
                          
                        }, icon: Icon(Icons.delete)),
                      ],),
                      // trailing: Icon(Icons.delete,color: Colors.red)
                    );
                  }
                 ,)
                
                ),
              ),
              // ...value.dataList.map((e) => ListTile(
              //   title: Text(e.name.toString()),
              //   subtitle: Text(e.rollNo.toString()),
              // )),
              // ...AppDataProvider().numListGet.map((e) => Text(e.toString())),
            
            Text(value.counter.toString(),style: TextStyle(fontSize: 50)),
            SizedBox(height: 50,),
            Row(
              
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              
              ElevatedButton(onPressed: (){
                Provider.of<AppDataProvider>(context,listen: false).decrement();
              }, child: Icon(Icons.remove)),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: (){
                Provider.of<AppDataProvider>(context,listen: false).increment();
              }, child: Icon(Icons.add)),
              
            ],),
            SizedBox(height: 50,),
            ElevatedButton(onPressed: (){
              Navigator.push(context,MaterialPageRoute(builder: (context) => SecondPage(),));
            }, child: Text("Next Page"))
          
          ],);
   } )
        )),
    );
  }
  
  Future<dynamic> inputDataSection(BuildContext context, ) {
  //   final name=appDataProvider. nameController.text ;
  // final rollNo=appDataProvider. rollNoController.text ;
  

 
    return showModalBottomSheet(context: context, builder: (context) {
        return Container(
          height: 500,
          width: double.infinity,
          
          decoration: BoxDecoration(borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            ),
            color: Colors.white,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(appDataProvider. isEdit == true? "Edit Data" : "Add Data"),
                TextField(
                  controller: appDataProvider.nameController,
                  decoration: InputDecoration(hintText: "Enter Name"),
                  onChanged: (value) {
                    
                  },
              
                ),
                 TextField(
                  controller:appDataProvider. rollNoController,
                  decoration: InputDecoration(hintText: "Enter Roll No."),
                  onChanged: (value) {
                    
                  },
              
                ),
                SizedBox(height: 20,),
                ElevatedButton(onPressed: (){
                  if(appDataProvider. isEdit == true){
                    
                    context.read<AppDataProvider>().editData(
                    name:appDataProvider.nameController.text ,
                    // = appDataProvider.dataList[context.read<AppDataProvider>().dataList.length-1].name.toString() ,
                    rollNo: appDataProvider.rollNoController.text ,
                    // = appDataProvider.dataList[context.read<AppDataProvider>().dataList.length-1].rollNo.toString(),
                    
                    index: context.read<AppDataProvider>().dataList.length-1);
                 appDataProvider.nameController.clear();
                 appDataProvider.rollNoController.clear();
                  Navigator.pop(context);

                  }else{
                    
                     context.read<AppDataProvider>().addDataDetails(
                    name: appDataProvider.nameController.text, rollNo:appDataProvider. rollNoController.text);
                 appDataProvider. nameController.clear();
                 appDataProvider. rollNoController.clear();
                  Navigator.pop(context);

                  }
                  
                 
                }, child: Text("Submit"))
              ],),
            ),
        );
      });
  }
}
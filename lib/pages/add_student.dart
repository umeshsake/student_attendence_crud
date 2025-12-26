import "package:cloud_firestore/cloud_firestore.dart";
import "package:flutter/material.dart";
import "package:random_string/random_string.dart";
import "package:student_attendence_crud_app/service/database.dart";

class AddStudent extends StatefulWidget {
  const AddStudent({super.key});

  @override
  State<AddStudent> createState() => _AddStudentState();
}

class _AddStudentState extends State<AddStudent> {
  TextEditingController namecontroller=TextEditingController();
   TextEditingController agecontroller=TextEditingController();
    TextEditingController rollontroller=TextEditingController();
 
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
       body: Container(
        padding: EdgeInsets.only(top: 50,left: 20) ,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
                     
                      children: [
                        GestureDetector(
                          onTap: (){
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back_ios_new_outlined)),
                        SizedBox(
                          width: 60,
                        ),
                        Text("Add",style: TextStyle(color: Colors.black,fontSize: 30,fontWeight: FontWeight.bold),),
                        SizedBox(width: 10,),
                        Text("Student",style: TextStyle(color: Colors.blue,fontSize: 35,fontWeight: FontWeight.bold),),
            
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text("Student Name",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 20),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 233, 242, 251),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: TextField(
                        controller: namecontroller,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter Student Name",
                          

                        ),

                      ),
                    ),
                     SizedBox(
                      height: 20,
                    ),
                    Text("Student Age",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 20),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 233, 242, 251),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: TextField(
                        controller: agecontroller,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter Student Age",
                          

                        ),

                      ),
                    ),
                     SizedBox(
                      height: 20,
                    ),
                    Text("Student Roll No.",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
                    SizedBox(
                      height: 10,
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 20),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 233, 242, 251),
                        borderRadius: BorderRadius.circular(10)
                      ),
                      child: TextField(
                        controller: rollontroller,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter Student Roll No.",
                          

                        ),

                      ),
                    ),
                    SizedBox(
                      height: 50,
                    ),
                    GestureDetector(
                      onTap: ()async{
                        if(namecontroller.text !="" && agecontroller.text !="" &&
                        rollontroller.text !=""
                        ){
                          String addID=randomAlphaNumeric(10);
                          Map<String,dynamic> studentInfoMap={

                            "Name":namecontroller.text,
                            "Age":agecontroller.text,
                            "Roll No":rollontroller.text,
                            "Present":false,
                            "Absent":false
                          };
                          await DatabseMethods().addStudent(studentInfoMap, addID).then((Value){
                            namecontroller.clear();
                            agecontroller.clear();
                            rollontroller.clear();

                          
                               
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                backgroundColor: Colors.green,
                                content: Text("Student data has been Uploaded!!!")));
                          });

                        }
                      },
                      child: Center(
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          width: 150,
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(10)
                          ),
                          child: Center(child: Text("Add",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white),)),
                        ),
                      ),
                    )

          ],
        ),
            
       ),
    );
  }
}
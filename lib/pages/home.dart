import "package:cloud_firestore/cloud_firestore.dart";
import "package:flutter/material.dart";
import "package:student_attendence_crud_app/pages/add_student.dart";
import "package:student_attendence_crud_app/service/database.dart";

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  @override
  void initState(){
    getontheload();
    super.initState();

  
    
  }

  getontheload()async{

    studentStream=await  DatabseMethods().getStudentDetails();
    setState(() {
      
    });

  }
   Stream? studentStream;

  Widget showStudentList(){

    return StreamBuilder(stream:studentStream ,builder:(context,AsyncSnapshot snapshots){

             return  snapshots.hasData? ListView.separated(
              separatorBuilder: (context, index) =>
             SizedBox(height: 15), 
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index) {
                DocumentSnapshot ds=snapshots.data.docs[index];
                return  Material(
                  elevation: 3,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    margin: EdgeInsets.only(left: 10,top: 10,bottom: 10),
                         width: MediaQuery.of(context).size.width,
                         decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10)
                         ),
                         child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Row(
                                 
                                children: [
                                  Text("Student Name : ",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
                                   Text(ds["Name"],style: TextStyle(color: Colors.blue,fontSize: 25,fontWeight: FontWeight.bold),),
                                  Spacer(),
                                   GestureDetector(
                                    onTap: ()async{
                                      await DatabseMethods().deleteStudentdata(ds.id);

                                    },
                                    child: Icon(Icons.delete,size: 30,))
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Text("Age : ",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
                                 Text(ds["Age"],style: TextStyle(color: Colors.blue,fontSize: 25,fontWeight: FontWeight.bold),),
                              ],
                            ),
                            
                            SizedBox(
                              height: 10,
                            ),

                             Row(
                              children: [
                                Text("Roll No : ",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
                                 Text(ds["Roll No"],style: TextStyle(color: Colors.blue,fontSize: 25,fontWeight: FontWeight.bold),),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),

                             Row(
                              children: [
                                Text("Attendence : ",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
                                
                                SizedBox(
                                  width: 10 ,
                                ),
                                  ds["Present"]==false?
                                  GestureDetector(
                                    onTap: ()async{
                                      await DatabseMethods().updateAttendence("Present","Absent",ds.id);


                                    },
                                    child: Container(
                                    padding: EdgeInsets.all(5),
                                    
                                    width: 50,
                                    decoration: BoxDecoration(
                                      border: Border.all(),
                                      borderRadius: BorderRadius.circular(10)
                                    ),
                                    child: Text("P",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
                                                                    ),
                                  ): Container(
                                  padding: EdgeInsets.all(5),
                                  
                                  width: 50,
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: Text("P",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
                                ),
                                 SizedBox(
                                  width: 30 ,
                                ),
                                 ds["Absent"]==false? 
                                 GestureDetector(
                                   onTap: ()async{
                                      await DatabseMethods().updateAttendence("Absent","Present",ds.id);


                                    },
                                   child: Container(
                                    padding: EdgeInsets.all(5),
                                    
                                    width: 50,
                                    decoration: BoxDecoration(
                                      border: Border.all(),
                                      borderRadius: BorderRadius.circular(10)
                                    ),
                                    child: Text("A",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
                                                                   ),
                                 ):Container(
                                  padding: EdgeInsets.all(5),
                                  
                                  width: 50,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: Text("A",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
                                )
                              ],
                            ),
                         
                          ],
                        
                         ),
                         
                  ),
                  
                  
                );
                },

              padding: EdgeInsets.zero,
             itemCount: snapshots.data.docs.length
             ): Container(

             );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context){

            return AddStudent();
          }));
          
      },
      backgroundColor: Colors.blue,
      child: Icon(Icons.add,size: 30,color: Colors.white,),
      ),
           body: Container(
            padding: EdgeInsets.only(top: 50,right: 20,left: 20),

            child: Column(
             
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Text("Student",style: TextStyle(color: Colors.black,fontSize: 30,fontWeight: FontWeight.bold),),
                    SizedBox(width: 10,),
                    Text("Attendence",style: TextStyle(color: Colors.blue,fontSize: 35,fontWeight: FontWeight.bold),),
                   
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                showStudentList(),
               
              ],
            ),
           ),
    );
  }
}
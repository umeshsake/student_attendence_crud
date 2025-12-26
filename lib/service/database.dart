import 'package:cloud_firestore/cloud_firestore.dart';

//CREATE
 class DatabseMethods {
  Future addStudent(Map<String, dynamic> studentInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection("Students")
        .doc(id)
        .set(studentInfoMap);
  }
//READ
  Future<Stream<QuerySnapshot>> getStudentDetails() async{

    return await FirebaseFirestore.instance.collection("Students").snapshots();
  }

//UPDATE
  updateAttendence(String attendencecase,String str,String id)async{

    return await FirebaseFirestore.instance.collection("Students").doc(id).update({
      attendencecase:true,
      str:false
    });

  }
  //DELETE
  deleteStudentdata(String id)async{

    return await FirebaseFirestore.instance.collection("Students").doc(id).delete();
  }
}

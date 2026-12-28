<<<<<<< HEAD
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main(){
  runApp(
  const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Crudlayout(),
  ));
}

class Crudlayout extends StatefulWidget {
  const Crudlayout({super.key});

  @override
  State<Crudlayout> createState() => _CrudlayoutState();
}

class _CrudlayoutState extends State<Crudlayout> {
  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
//This is basically for editing

  int? editingId;
  List<Map<String,dynamic>> students= [];
  @override
  void initState(){
    super.initState();
    readStudent();
  }

//final editingId = 0;
  @override
  void dispose()
  {
    super.dispose();
    nameController.dispose();
    ageController.dispose();
  }
  //open database
  Future<Database> openmyDatabase() async {

    String folder = await  getDatabasesPath();
    String path = join(folder,'path1.db');
    return openDatabase(
        path ,version:1,
        onCreate:(db,version) async {
          await db.execute('''
              CREATE TABLE students(
                  
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT,
          age INTEGER NOT NULL)
          '''
          );
        });}


  //add,edit/update,Delete,Read/fetch/Get

  //add
  Future<void> addStudent() async {
    Database db = await openmyDatabase();
    await db.insert("students", {

      'name': nameController.text,
      'age': int.tryParse(ageController.text) ?? 0,
    });
    clearBoxes();
    readStudent();
  }

  //fetch/read
  Future<void> readStudent() async {
    Database db = await openmyDatabase();
    List<Map<String,dynamic>> rows= await db.query('students');
    setState(() {
      students= rows;
    });
  }

  //update
  Future<void> updateStudent() async {
    Database db = await openmyDatabase();
    await db.update('students', {
      'name': nameController.text,
      'age': int.parse(ageController.text),
    },
      where: 'id = ?',
      whereArgs: [editingId],);
    clearBoxes();
    readStudent();
  }

  //delete
  Future<void> deleteStudent( int id) async {
    Database db = await openmyDatabase();
    await db.delete('students',
      where: 'id =?',
      whereArgs: [id],);
    readStudent();
  }
// start editing
  void startEditing(Map<String,dynamic> student){
    setState(() {
      editingId = student['id'];
      nameController.text=student['name'];
      ageController.text=student['age'].toString();
    });
  }
// save button
  void saveButton() {

    if(nameController.text.isEmpty || ageController.text.isEmpty)
    {
      return;
    }
    if(editingId == null){
      addStudent();
    }
    else
    {
      updateStudent();
    }

  }


  void clearBoxes()
  {
    setState(() {
      editingId=null;
      nameController.clear();
      ageController.clear();
    });
  }










  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CRUD playground"),),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 8,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  )
              ),
            ),
            SizedBox(height: 8,),
            TextField(
              controller: ageController,
              decoration: InputDecoration(
                  hintText: "Age",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  )
              ),
            ),
            ElevatedButton(onPressed: (){
              saveButton();
            },

              child:Text(editingId==null ? 'Add': 'update'),),
            Center(child: Text("Tap a student to edit.Tap the bin to delete"),),
            Expanded(child:
            ListView.builder(
                itemCount: students.length,

                itemBuilder:(context,index){
                  Map<String,dynamic> student = students[index];
                  return ListTile(
                    leading: Container(
                      height: 30,
                      width: 20,
                      decoration:BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.blue,
                      ) ,
                      child:Align(
                        alignment: .center,
                        child:
                        Text("${student['id']}",style: TextStyle(
                          fontSize: 16,

                        ),),),
                    ),
                    title: Text("Name :${student['name']}"),
                    subtitle: Text('Age: ${student['age']}'),
                    onTap: ()
                    {
                      startEditing(student);
                    },
                    trailing: IconButton(onPressed: (){
                      deleteStudent(student['id']);
                    },
                      icon:Icon(Icons.delete,
                        color: Colors.red,),),
                  );

                })),
          ],
        ),
      ),
=======
import 'package:contact_managementapp/homepage.dart';
import 'package:flutter/material.dart';
void main(){
  runApp(const ContactView());
}

class ContactView extends StatelessWidget {
  const ContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
      title: "Contact Management App",
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurpleAccent),
        ),
        home: const Homepage(),
>>>>>>> 60ea09ad9d160f75cec72b129171d05eb10be1be
    );
  }
}

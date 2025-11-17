import 'dart:developer';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:todo_list/database.dart';
import 'package:svg_flutter/svg_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_list/model/todo_model.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class ToDoListDropDownUI extends StatefulWidget {
  const ToDoListDropDownUI({super.key});

  @override
  State<ToDoListDropDownUI> createState() => _ToDoListDropDownUIState();
}

class _ToDoListDropDownUIState extends State<ToDoListDropDownUI> {
  ///CONTROLLERS
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  final List colorList = const [
    Color.fromRGBO(250, 232, 232, 1),
    Color.fromRGBO(232, 237, 250, 1),
    Color.fromRGBO(250, 249, 232, 1),
    Color.fromRGBO(250, 232, 250, 1),
  ];

  final List<String> imageOptions = [
    "assets/images/toDo1.png",
    "assets/images/toDo2.png",
    "assets/images/toDo3.png",
    "assets/images/toDo4.png",
  ];

  String? selectedImage;

  List<ToDoModel> todoList = [];

  ///FOR DATABASE
  @override
  void initState() {
    super.initState();
    getData();
  }

  void getData() async {
    List<Map> cardList = await ToDoDatabase().getTodoItems();
    log("CARD LIST DATABASE: $cardList");
    log("CARD LIST Length DATABASE: ${cardList.length}");
    for (var element in cardList) {
      todoList.add(
        ToDoModel(
          id: element['id'],
          title: element['title'],
          description: element['description'],
          date: element['date'],
          toDoImage: element['toDoImage'],
        ),
      );
    }
    setState(() {});
    log("CARD LIST Local: $todoList");
    log("CARD LIST Length Local: ${todoList.length}");
  }

  //function for the clear controller
  void clearController() {
    titleController.clear();
    descriptionController.clear();
    dateController.clear();
  }

  //function for the submit details to ther To Do Card
  void submit(bool doEdit, [ToDoModel? obj]) {
    if (titleController.text.isNotEmpty &&
        descriptionController.text.isNotEmpty &&
        dateController.text.isNotEmpty &&
        selectedImage != null) {
      if (doEdit) {
        ///EDIT LOCAL
        obj!.title = titleController.text.trim();
        obj.description = descriptionController.text.trim();
        obj.date = dateController.text.trim();
        obj.toDoImage = selectedImage!;

        ///DATABASE EDIT
        Map<String, dynamic> mapObj = {
          'id': obj.id,
          'title': obj.title,
          'description': obj.description,
          'toDoImage': obj.toDoImage,
          'date': obj.date,
        };
        ToDoDatabase().updateTodoItem(mapObj);
      } else {
        ///ADD LOCAL
        todoList.add(
          ToDoModel(
            title: titleController.text.trim(),
            description: descriptionController.text.trim(),
            date: dateController.text.trim(),
            toDoImage: selectedImage!,
          ),
        );

        ///DATABASE ADD
        Map<String, dynamic> mapObj = {
          'title': titleController.text.trim(),
          'description': descriptionController.text.trim(),
          'toDoImage': selectedImage,
          'date': dateController.text.trim(),
        };
        ToDoDatabase().insertTodoItem(mapObj);
      }
      clearController();
      selectedImage = null;
      setState(() {});
    } else {
      // log("Data not added");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Please fill all fields",
            style: GoogleFonts.quicksand(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
        ),
      );
    }
    Navigator.of(context).pop();
  }

  //For TASK CARD UI
  Widget taskCard({required int taskIndex}) {
    int i = taskIndex % colorList.length;
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(horizontal: 12.5),
      decoration: BoxDecoration(
        color: colorList[i],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset(
                  height: 60,
                  width: 60,
                  todoList[taskIndex].toDoImage,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      todoList[taskIndex].title,
                      style: GoogleFonts.quicksand(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      todoList[taskIndex].description,
                      style: GoogleFonts.quicksand(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                todoList[taskIndex].date,
                style: GoogleFonts.quicksand(
                  fontWeight: FontWeight.w500,
                  fontSize: 10,
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      titleController.text = todoList[taskIndex].title;
                      descriptionController.text =
                          todoList[taskIndex].description;
                      dateController.text = todoList[taskIndex].date;
                      selectedImage = todoList[taskIndex].toDoImage;
                      addBottomSheet(true, todoList[taskIndex]);
                    },
                    child: SvgPicture.asset(
                      "assets/svgs/edit.svg",
                      width: 13,
                      height: 13,
                    ),
                  ),
                  SizedBox(width: 15),
                  GestureDetector(
                    onTap: () {
                      int id = todoList[taskIndex].id;
                      todoList.removeAt(taskIndex);
                      ToDoDatabase().deleteTodoItem(id);
                      setState(() {});
                    },
                    child: SvgPicture.asset(
                      "assets/svgs/delete.svg",
                      width: 10,
                      height: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  //for the bottomSheet
  addBottomSheet(bool doEdit, [ToDoModel? obj]) {
    return showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            padding: EdgeInsets.all(15.0),
            width: MediaQuery.of(context).size.width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Text(
                    doEdit ? "Edit To-Do" : "Create To-Do",
                    style: GoogleFonts.quicksand(
                      fontWeight: FontWeight.w600,
                      fontSize: 22,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                //Title Textfeild
                Text(
                  "Title",
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w400,
                    fontSize: 11,
                    color: Color.fromRGBO(0, 139, 148, 1),
                  ),
                ),
                SizedBox(height: 5),
                SizedBox(
                  height: 40,
                  child: TextField(
                    controller: titleController,
                    //common function for the input decoration with positional parameter for hint and named for suffix icon
                    decoration: buildInputDecoration("Enter Your Title"),
                  ),
                ),
                SizedBox(height: 10),

                //Description Textfeild
                Text(
                  "Description",
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w400,
                    fontSize: 11,
                    fontStyle: FontStyle.normal,
                    color: Color.fromRGBO(0, 139, 148, 1),
                  ),
                ),
                SizedBox(height: 5),
                SizedBox(
                  height: 72,
                  child: TextField(
                    maxLines: 3,
                    controller: descriptionController,
                    //common function for the input decoration with positional parameter for hint and named for suffix icon
                    decoration: buildInputDecoration("Description"),
                  ),
                ),
                SizedBox(height: 10),

                //drop down feild
                Text(
                  "To Do Image",
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w400,
                    fontSize: 11,
                    fontStyle: FontStyle.normal,
                    color: Color.fromRGBO(0, 139, 148, 1),
                  ),
                ),
                SizedBox(height: 5),
                SizedBox(
                  height: 50,
                  child: DropdownButtonFormField2<String>(
                    value: selectedImage,
                    // isExpanded: false, // keeps dropdown compact
                    items: imageOptions.map((img) {
                      return DropdownMenuItem(
                        value: img,
                        child: Row(
                          children: [
                            Image.asset(
                              img,
                              height: 18,
                              width: 18,
                            ), // smaller icons
                            const SizedBox(width: 6),
                            Text(
                              img.split('/').last,
                              style: const TextStyle(fontSize: 12),
                            ), // smaller text
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedImage = value;
                      });
                    },
                    decoration: buildInputDecoration("Choose any To Do Image"),
                    dropdownStyleData: const DropdownStyleData(
                      width: 150, // 👈 popup menu width
                    ),
                    iconStyleData: IconStyleData(
                      icon: const Icon(
                        Icons.keyboard_double_arrow_down,
                        color: Colors.grey,
                        size: 20,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                //Date Textfield
                Text(
                  "Date",
                  style: GoogleFonts.quicksand(
                    fontWeight: FontWeight.w400,
                    fontSize: 11,
                    fontStyle: FontStyle.normal,
                    color: Color.fromRGBO(0, 139, 148, 1),
                  ),
                ),
                SizedBox(height: 5),
                SizedBox(
                  height: 40,
                  child: TextField(
                    controller: dateController,
                    readOnly: true,
                    //common function for the input decoration with positional parameter for hint and named for suffix icon
                    decoration: buildInputDecoration(
                      "Select Date",
                      suffix: Padding(
                        padding: const EdgeInsets.all(12),
                        child: SvgPicture.asset(
                          height: 12,
                          width: 12,
                          "assets/svgs/celender.svg",
                          theme: SvgTheme(
                            currentColor: Color.fromRGBO(0, 0, 0, 0.7),
                          ),
                        ),
                      ),
                    ),

                    //forpicking date
                    onTap: () async {
                      DateTime? datPicked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (datPicked != null) {
                        String formattedDate = DateFormat(
                          'dd-MM-yyyy',
                        ).format(datPicked);
                        setState(() {
                          dateController.text =
                              formattedDate; // update TextField
                        });
                      }
                    },
                  ),
                ),
                SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: SizedBox(
                    width: 300,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromRGBO(0, 139, 148, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        if (doEdit) {
                          submit(true, obj);
                        } else {
                          submit(false);
                        }
                      },
                      child: Text(
                        "Submit",
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  //for input decoration of textfeild
  InputDecoration buildInputDecoration(String hint, {Widget? suffix}) {
    return InputDecoration(
      hint: Text(hint, style: TextStyle(color: Colors.grey, fontSize: 15)),
      suffixIcon: suffix,
      border: OutlineInputBorder(),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(
          color: Color.fromRGBO(0, 139, 148, 1),
          width: 0.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    log("------------IN BUILD------------");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(2, 167, 177, 1),
        leading: Padding(
          padding: const EdgeInsets.only(left: 19, top: 10, bottom: 10),
          child: SvgPicture.asset(
            height: 32,
            width: 32,
            "assets/svgs/todo.svg",
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          "To-do list",
          style: GoogleFonts.quicksand(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.only(top: 12.5),
        itemCount: todoList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12.5),
        itemBuilder: (context, index) => taskCard(taskIndex: index),
      ),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Color.fromRGBO(0, 139, 148, 1),
        onPressed: () {
          addBottomSheet(false);
        },
        child: SvgPicture.asset("assets/svgs/add_fab.svg"),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:to_do_list/model/todo_model.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:svg_flutter/svg_flutter.dart';
// import 'package:intl/intl.dart';

// class ToDoListUI extends StatefulWidget {
//   const ToDoListUI({super.key});

//   @override
//   State<ToDoListUI> createState() => _ToDoListUIState();
// }

// class _ToDoListUIState extends State<ToDoListUI> {
//   TextEditingController titleController = TextEditingController();
//   TextEditingController descriptionController = TextEditingController();
//   TextEditingController dateController = TextEditingController();

//   final List colorList = const [
//     Color.fromRGBO(250, 232, 232, 1),
//     Color.fromRGBO(232, 237, 250, 1),
//     Color.fromRGBO(250, 249, 232, 1),
//     Color.fromRGBO(250, 232, 250, 1),
//   ];

//   List<ToDoModel> todoList = [];

//   int? editingIndex;

//   //function for the clear controller
//   void clearController() {
//     titleController.clear();
//     descriptionController.clear();
//     dateController.clear();
//   }

//   //function for the submit details to ther To Do Card
//   void submit() {
//     if (titleController.text.isNotEmpty &&
//         descriptionController.text.isNotEmpty &&
//         dateController.text.isNotEmpty) {
//       ToDoModel toDoObj = ToDoModel(
//         title: titleController.text,
//         description: descriptionController.text,
//         date: dateController.text,
//       );

//       if (editingIndex != null) {
//         todoList[editingIndex!] = toDoObj;
//         editingIndex = null;
//       } else {
//         todoList.add(toDoObj);
//       }
//       clearController();
//       setState(() {});
//     } else {
//       // log("Data not added");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             "Please fill all fields",
//             style: GoogleFonts.quicksand(
//               fontWeight: FontWeight.w500,
//               fontSize: 16,
//             ),
//           ),
//         ),
//       );
//     }
//     Navigator.of(context).pop();
//   }

//   //For TASK CARD UI
//   Widget taskCard({required int taskIndex}) {
//     int i = taskIndex % colorList.length;
//     return Container(
//       padding: const EdgeInsets.all(10),
//       margin: const EdgeInsets.symmetric(horizontal: 12.5),
//       decoration: BoxDecoration(
//         color: colorList[i],
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 height: 52,
//                 width: 52,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(26),
//                   color: Colors.white,
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 15,
//                   ),
//                   child: SvgPicture.asset(
//                     "assets/svgs/img.svg",
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               SizedBox(width: 10),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       todoList[taskIndex].title,
//                       style: GoogleFonts.quicksand(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 12,
//                       ),
//                     ),
//                     SizedBox(height: 5),
//                     Text(
//                       todoList[taskIndex].description,
//                       style: GoogleFonts.quicksand(fontSize: 12),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 5),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 todoList[taskIndex].date,
//                 style: GoogleFonts.quicksand(
//                   fontWeight: FontWeight.w500,
//                   fontSize: 10,
//                 ),
//               ),
//               Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       editingIndex = taskIndex;
//                       titleController.text = todoList[taskIndex].title;
//                       descriptionController.text =
//                           todoList[taskIndex].description;
//                       dateController.text = todoList[taskIndex].date;
//                       addBottomSheet();
//                     },
//                     child: SvgPicture.asset(
//                       "assets/svgs/edit.svg",
//                       width: 13,
//                       height: 13,
//                     ),
//                   ),
//                   SizedBox(width: 15),
//                   GestureDetector(
//                     onTap: () {
//                       todoList.removeAt(taskIndex);
//                       setState(() {});
//                     },
//                     child: SvgPicture.asset(
//                       "assets/svgs/delete.svg",
//                       width: 10,
//                       height: 13,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   //for the bottomSheet
//   addBottomSheet() {
//     return showModalBottomSheet(
//       isScrollControlled: true,
//       context: context,
//       builder: (BuildContext context) {
//         return Padding(
//           padding: MediaQuery.of(context).viewInsets,
//           child: Container(
//             padding: EdgeInsets.all(15.0),
//             width: MediaQuery.of(context).size.width,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Center(
//                   child: Text(
//                     editingIndex == null ? "Create To-Do" : "Edit To-Do",
//                     style: GoogleFonts.quicksand(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 22,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 10),
//                 //Title Textfeild
//                 Text(
//                   "Title",
//                   style: GoogleFonts.quicksand(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 11,
//                     color: Color.fromRGBO(0, 139, 148, 1),
//                   ),
//                 ),
//                 SizedBox(height: 5),
//                 SizedBox(
//                   height: 40,
//                   child: TextField(
//                     controller: titleController,
//                     //common function for the input decoration with positional parameter for hint and named for suffix icon
//                     decoration: buildInputDecoration("Enter Your Title"),
//                   ),
//                 ),
//                 SizedBox(height: 10),
//                 //Description Textfeild
//                 Text(
//                   "Description",
//                   style: GoogleFonts.quicksand(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 11,
//                     fontStyle: FontStyle.normal,
//                     color: Color.fromRGBO(0, 139, 148, 1),
//                   ),
//                 ),
//                 SizedBox(height: 5),
//                 SizedBox(
//                   height: 72,
//                   child: TextField(
//                     maxLines: 3,
//                     controller: descriptionController,
//                     //common function for the input decoration with positional parameter for hint and named for suffix icon
//                     decoration: buildInputDecoration("Description"),
//                   ),
//                 ),
//                 SizedBox(height: 10),
//                 //Date Textfield
//                 Text(
//                   "Date",
//                   style: GoogleFonts.quicksand(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 11,
//                     fontStyle: FontStyle.normal,
//                     color: Color.fromRGBO(0, 139, 148, 1),
//                   ),
//                 ),
//                 SizedBox(height: 5),
//                 SizedBox(
//                   height: 40,
//                   child: TextField(
//                     controller: dateController,
//                     readOnly: true,
//                     //common function for the input decoration with positional parameter for hint and named for suffix icon
//                     decoration: buildInputDecoration(
//                       "Select Date",
//                       suffix: Padding(
//                         padding: const EdgeInsets.all(12),
//                         child: SvgPicture.asset(
//                           height: 12,
//                           width: 12,
//                           "assets/svgs/celender.svg",
//                           theme: SvgTheme(
//                             currentColor: Color.fromRGBO(0, 0, 0, 0.7),
//                           ),
//                         ),
//                       ),
//                     ),

//                     //forpicking date
//                     onTap: () async {
//                       DateTime? datPicked = await showDatePicker(
//                         context: context,
//                         initialDate: DateTime.now(),
//                         firstDate: DateTime(2000),
//                         lastDate: DateTime(2100),
//                       );
//                       if (datPicked != null) {
//                         String formattedDate = DateFormat(
//                           'dd-MM-yyyy',
//                         ).format(datPicked);
//                         setState(() {
//                           dateController.text =
//                               formattedDate; // update TextField
//                         });
//                       }
//                     },
//                   ),
//                 ),
//                 SizedBox(height: 5),
//                 Padding(
//                   padding: const EdgeInsets.all(15),
//                   child: SizedBox(
//                     width: 300,
//                     height: 50,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Color.fromRGBO(0, 139, 148, 1),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                       ),
//                       onPressed: () {
//                         submit();
//                       },
//                       child: Text(
//                         "Submit",
//                         style: GoogleFonts.inter(
//                           fontWeight: FontWeight.w700,
//                           fontSize: 20,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   //for input decoration of textfeild
//   InputDecoration buildInputDecoration(String hint, {Widget? suffix}) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
//       suffixIcon: suffix,
//       border: OutlineInputBorder(),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(5),
//         borderSide: const BorderSide(
//           color: Color.fromRGBO(0, 139, 148, 1),
//           width: 0.5,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Color.fromRGBO(2, 167, 177, 1),
//         leading: Padding(
//           padding: const EdgeInsets.only(left: 19, top: 10, bottom: 10),
//           child: SvgPicture.asset(
//             height: 32,
//             width: 32,
//             "assets/svgs/todo.svg",
//             fit: BoxFit.cover,
//           ),
//         ),
//         title: Text(
//           "To-do list",
//           style: GoogleFonts.quicksand(
//             fontSize: 26,
//             fontWeight: FontWeight.w700,
//             color: Colors.white,
//           ),
//         ),
//       ),
//       body: ListView.separated(
//         padding: EdgeInsets.only(top: 12.5),
//         itemCount: todoList.length,
//         separatorBuilder: (_, __) => const SizedBox(height: 12.5),
//         itemBuilder: (context, index) => taskCard(taskIndex: index),
//       ),
//       floatingActionButton: FloatingActionButton(
//         shape: CircleBorder(),
//         backgroundColor: Color.fromRGBO(0, 139, 148, 1),
//         onPressed: () {
//           addBottomSheet();
//         },
//         child: SvgPicture.asset("assets/svgs/add_fab.svg"),
//       ),
//     );
//   }
// }

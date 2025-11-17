class ToDoModel {
  int id;
  String toDoImage;
  String title;
  String description;
  String date;

  ToDoModel({
    this.id=0,
    required this.toDoImage,
    required this.title,
    required this.description,
    required this.date,
  });
}

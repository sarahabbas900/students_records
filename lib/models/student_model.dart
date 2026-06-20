class StudentModel {
  final int id;
  final String img;
  final String name;

  StudentModel({required this.id, required this.img, required this.name});
}

List<StudentModel> get students => [
  StudentModel(id: 1, img: "assets/images/profile.jpg", name: "Alex Johnson"),
  StudentModel(id: 2, img: "assets/images/profile.jpg", name: "Sam Smith"),
  StudentModel(id: 3, img: "assets/images/profile.jpg", name: "Sarah william"),
];

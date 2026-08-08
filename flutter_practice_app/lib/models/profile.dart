// Day 2 OOP applied to a real screen: inheritance feeds the static
// Profile Card UI.

class Person {
  final String name;
  final int age;

  Person(this.name, this.age);
}

class Profile extends Person {
  final String initials;
  final String jobTitle;
  final String bio;
  final String email;
  final String phone;
  final int projects;
  final int followers;
  final int following;

  Profile({
    required String name,
    required int age,
    required this.initials,
    required this.jobTitle,
    required this.bio,
    required this.email,
    required this.phone,
    this.projects = 0,
    this.followers = 0,
    this.following = 0,
  }) : super(name, age);
}

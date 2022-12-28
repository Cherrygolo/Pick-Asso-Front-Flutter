import 'package:flutter/widgets.dart';

import 'package:pickasso/Entity/Student/student.dart';

/// Retourne l'avatar a utiliser pour un étudiant connecté :
/// Son avatar personnalisé, s'il en a renseigné un,
/// l'avatar par défaut sinon
ImageProvider getStudentAvatar(Student student) {
  if (student.avatarId == null || student.avatarId!.isEmpty) {
    return Image.asset('assets/defaultAvatar.png').image;
  }
  return NetworkImage(student.avatarId!);
}
import 'package:zeely_task/features/avatars/data/models/avatar_model.dart';

abstract interface class AvatarLocalDataSource {
  Future<List<AvatarModel>> getAvatars();
}

class MockAvatarLocalDataSource implements AvatarLocalDataSource {
  const MockAvatarLocalDataSource();

  @override
  Future<List<AvatarModel>> getAvatars() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _mockAvatarsJson
        .map(AvatarModel.fromJson)
        .toList(growable: false);
  }
}

const List<Map<String, dynamic>> _mockAvatarsJson = <Map<String, dynamic>>[
  {'id': 'a1', 'name': 'Jennifer', 'gender': 'female', 'age': 21, 'pose': 'selfie', 'imagePath': 'assets/images/11.png'},
  {'id': 'a2', 'name': 'Mary', 'gender': 'female', 'age': 38, 'pose': 'sitting', 'imagePath': 'assets/images/100.png'},
  {'id': 'a3', 'name': 'Alina', 'gender': 'female', 'age': 34, 'pose': 'standing', 'imagePath': 'assets/images/44.png'},
  {'id': 'a4', 'name': 'Olivia', 'gender': 'female', 'age': 45, 'pose': 'walking', 'imagePath': 'assets/images/55.png'},
  {'id': 'a5', 'name': 'Sophia', 'gender': 'female', 'age': 19, 'pose': 'selfie', 'imagePath': 'assets/images/77.png'},
  {'id': 'a6', 'name': 'Grace', 'gender': 'female', 'age': 60, 'pose': 'sitting', 'imagePath': 'assets/images/11.png'},
  {'id': 'a7', 'name': 'Chloe', 'gender': 'female', 'age': 27, 'pose': 'carSelfie', 'imagePath': 'assets/images/100.png'},
  {'id': 'a8', 'name': 'Amelia', 'gender': 'female', 'age': 68, 'pose': 'standing', 'imagePath': 'assets/images/44.png'},
  {'id': 'a9', 'name': 'Isabella', 'gender': 'female', 'age': 23, 'pose': 'sitting', 'imagePath': 'assets/images/55.png'},
  {'id': 'a10', 'name': 'Emily', 'gender': 'female', 'age': 30, 'pose': 'selfie', 'imagePath': 'assets/images/77.png'},
  {'id': 'a11', 'name': 'Harper', 'gender': 'female', 'age': 18, 'pose': 'walking', 'imagePath': 'assets/images/11.png'},
  {'id': 'a12', 'name': 'Ava', 'gender': 'female', 'age': 54, 'pose': 'standing', 'imagePath': 'assets/images/100.png'},
  {'id': 'a13', 'name': 'Mia', 'gender': 'female', 'age': 72, 'pose': 'selfie', 'imagePath': 'assets/images/44.png'},
  {'id': 'a14', 'name': 'Zoe', 'gender': 'female', 'age': 26, 'pose': 'carSelfie', 'imagePath': 'assets/images/55.png'},
  {'id': 'a15', 'name': 'Ruby', 'gender': 'female', 'age': 41, 'pose': 'sitting', 'imagePath': 'assets/images/77.png'},
  {'id': 'a16', 'name': 'Tim', 'gender': 'male', 'age': 29, 'pose': 'standing', 'imagePath': 'assets/images/33.png'},
  {'id': 'a17', 'name': 'Marcus', 'gender': 'male', 'age': 31, 'pose': 'sitting', 'imagePath': 'assets/images/22.png'},
  {'id': 'a18', 'name': 'Daniel', 'gender': 'male', 'age': 22, 'pose': 'carSelfie', 'imagePath': 'assets/images/88.png'},
  {'id': 'a19', 'name': 'Ethan', 'gender': 'male', 'age': 52, 'pose': 'standing', 'imagePath': 'assets/images/33.png'},
  {'id': 'a20', 'name': 'Liam', 'gender': 'male', 'age': 24, 'pose': 'walking', 'imagePath': 'assets/images/22.png'},
  {'id': 'a21', 'name': 'Noah', 'gender': 'male', 'age': 40, 'pose': 'selfie', 'imagePath': 'assets/images/88.png'},
  {'id': 'a22', 'name': 'Benjamin', 'gender': 'male', 'age': 47, 'pose': 'walking', 'imagePath': 'assets/images/33.png'},
  {'id': 'a23', 'name': 'Lucas', 'gender': 'male', 'age': 65, 'pose': 'sitting', 'imagePath': 'assets/images/22.png'},
  {'id': 'a24', 'name': 'Henry', 'gender': 'male', 'age': 26, 'pose': 'standing', 'imagePath': 'assets/images/88.png'},
];

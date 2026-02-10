import 'package:hive/hive.dart';
import 'package:mizan_app/features/aqsat/data/models/aqsat_model.dart';
import 'package:mizan_app/features/auth/data/models/login_model.dart';
import 'package:path_provider/path_provider.dart';

class HiveModel {
  static final HiveModel _hiveModel = HiveModel._internal();
  HiveModel._internal();
  factory HiveModel() => _hiveModel;

  Box? box;
  Future<Box> init() async {
    if (!Hive.isBoxOpen('myBox')) {
      final dir = await getApplicationDocumentsDirectory();
      Hive.init(dir.path);
    }
    box = await Hive.openBox('myBox');
    return box!;
  }

  void addData(LoginModel model) {
    box!.add({"type": "login", ...model.toJson()});
  }

  void addAqsat(AqsatModel model) {
    box!.add({"type": "aqsat", ...model.toJson()});
  }

  List<AqsatModel> getAqsat() {
    return box!.values
        .where((e) => e['type'] == 'aqsat')
        .map((e) => AqsatModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  List<LoginModel> getData() {
    return box!.values
        .where((e) => e['type'] == 'login')
        .map((e) => LoginModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  void deleteData(int index) {
    box!.deleteAt(index);
  }

  void updateData(int index, LoginModel model) {
    final entries = box!.toMap();
    int loginIndex = 0;
    int? actualIndex;

    for (var entry in entries.entries) {
      if (entry.value['type'] == 'login') {
        if (loginIndex == index) {
          actualIndex = entry.key;
          break;
        }
        loginIndex++;
      }
    }
    if (actualIndex != null) {
      box!.put(actualIndex, {"type": "login", ...model.toJson()});
    }
  }
}

import 'package:flutter/foundation.dart';
import 'package:sandbox_secure_storage/model/test_model.dart';

class TestChangeNotifier with ChangeNotifier {
  TestChangeNotifier() {
    _testModel = TestModel();
  }

  late TestModel _testModel;

  set testModel(TestModel testModel) {
    _testModel = testModel;
    notifyListeners();
  }

  TestModel get testModel => _testModel;
}

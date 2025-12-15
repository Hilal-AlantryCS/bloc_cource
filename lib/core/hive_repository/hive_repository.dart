import 'package:bloc_course/core/hive_repository/data_type.dart';
import 'package:hive/hive.dart';

class HiveRepository {
  late Box _box;

  //!---- Keys ------
  final String HIVE_APP_LANG = 'app_language';
  final String HIVE_APP_THEME = 'app_theme';
  final String HIVE_IS_LOGED = 'loged_in';

  HiveRepository() {
    _box = Hive.box('app_data');
  }

  //! LogedIn
  void setLogedIn(bool value) {
    _putHiveBox(type: DataType.BOOL, key: HIVE_IS_LOGED, value: value);
  }

  bool getLogedIn() {
    return _box.get(HIVE_IS_LOGED, defaultValue: false) as bool;
  }

  //! App Language
  void setAppLanguage(String code) {
    _putHiveBox(type: DataType.STRING, key: HIVE_APP_LANG, value: code);
  }

  String getAppLanguage() {
    return _box.get(HIVE_APP_LANG, defaultValue: 'ar') as String;
  }

  //! App Theme
  void setAppTheme(String code) {
    _putHiveBox(type: DataType.INT, key: HIVE_APP_THEME, value: code);
  }

  int getAppTheme() {
    return _box.get(HIVE_APP_THEME, defaultValue: 0) as int;
  }

  //*====================================
  //*delete data
  void deleteData(String key) {
    if (_box.containsKey(key)) {
      _box.delete(key);
    }
  }

  //*====================================
  //*add data
  void _putHiveBox({
    required DataType type,
    required String key,
    required dynamic value,
  }) {
    switch (type) {
      case DataType.INT:
        _box.put(key, value as int);
        break;
      case DataType.STRING:
        _box.put(key, value as String);
        break;
      case DataType.BOOL:
        _box.put(key, value as bool);
        break;
      case DataType.DOUBLE:
        _box.put(key, value as double);
        break;
      case DataType.LISTSTRING:
        _box.put(key, value as List<String>);
        break;
      case DataType.MAP:
        _box.put(key, value);
        break;
      case DataType.CUSTOM_OBJECT:
        _box.put(key, value);
        break;
    }
  }
}

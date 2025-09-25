import 'package:safe_word/core/data/config_class/base_config.dart';

class ProdConfig extends BaseConfig {
  @override
  String get apiHost => "";

  @override
  bool get useHttps => false;
}
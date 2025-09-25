import 'package:safe_word/core/data/config_class/base_config.dart';

class DevConfig extends BaseConfig {
  @override
  String get apiHost => "safe-word.gologonow.tech/api/";

  @override
  bool get useHttps => true;
}

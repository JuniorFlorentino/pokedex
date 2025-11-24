
import 'package:flutter_modular/flutter_modular.dart';
import 'package:pokedex/features/home/presentation/pages/home_page.dart';
class AppModule extends Module {
  @override
  void binds(i) {}

  @override
  void routes(r) {
    r.child('/', child: (context) => HomePage());
  }
}

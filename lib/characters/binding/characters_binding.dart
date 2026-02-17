import 'package:get/get.dart';
import 'package:star_wars_app/characters/controller/characters_controller.dart';


class CharacterBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CharacterController>(() => CharacterController(),
      fenix: true,
    );
  }
}
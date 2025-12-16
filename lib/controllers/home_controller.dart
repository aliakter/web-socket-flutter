import 'package:get/get.dart';
import 'package:web_socket_flutter/models/users_model.dart';
import 'package:web_socket_flutter/services/api_services.dart';

class HomeController extends GetxController {
  var users = <UsersModel>[].obs;
  RxBool isLoading = RxBool(false);

  @override
  onInit() {
    super.onInit();
    getUsers();
  }

  Future<void> getUsers() async {
    isLoading.value = true;
    final response = await ApiServices.getUsers();
    isLoading.value = false;
    if (response.statusCode != 200) {
      print(response.body);
      return;
    }
    users.value = usersModelFromJson(response.body);
    update();
  }
}

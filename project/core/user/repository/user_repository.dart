import '../../base/base_response_model.dart';
import '../../network/api_paths.dart';
import '../../network/api_service.dart';
import '../model/create_user_request_dto.dart';
import '../model/create_user_response.dart';
import '../model/user.dart';
import '../../network/enums/http_type.dart';

class UserRepository {
  final ApiService apiService = ApiService.instance;

  Future<CreateUserResponse?> createUser(CreateUserRequestDto request) async {
    final response = await apiService.request(
      '${ApiPaths.baseUrl}${ApiPaths.users}/create',
      fromJson: (json) => BaseResponseModel<CreateUserResponse>.fromJson(
        json,
        (data) => CreateUserResponse.fromJson(data),
      ),
      method: HttpType.post,
      showLoading: true,
      data: request.toJson(),
    );
    if (response != null && response.success) {
      return response.data;
    }
    return null;
  }

  Future<User?> getMe() async {
    final response = await apiService.request(
      '${ApiPaths.baseUrl}${ApiPaths.usersMe}',
      fromJson: (json) => BaseResponseModel<User>.fromJson(
        json,
        (data) => User.fromJson(data['user'] as Map<String, dynamic>),
      ),
      method: HttpType.get,
    );
    if (response != null && response.success) {
      return response.data;
    }
    return null;
  }
}

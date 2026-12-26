import 'dart:convert';
import 'package:another_flushbar/flushbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/error/message_widget.dart';
import 'package:movegui_admin_panel/exception/app_exception.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/providers/auth_provider.dart';
import 'package:movegui_admin_panel/providers/providers.dart';
import 'package:movegui_admin_panel/services/interfaces/i_user_service.dart';
import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_admin_panel/viewmodels/user_view_model.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/models/adress_model.dart';
import 'package:movegui_core/models/person_model.dart';
import 'package:movegui_core/models/user/user_access_role.dart';
import 'package:movegui_core/models/user/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

class UserService extends ModelService<UserModel> implements IUserService {
  final auth = FirebaseAuth.instance;
  UserService({required super.api, required super.seedService});

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_USERS;
  }

  @override
  Future<UserModel?> getByUsername(String username) async {
    final snapshot = await FirebaseFirestore.instance
        .collection(getCollectionName())
        .where('username', isEqualTo: username)
        .get();

    if (snapshot.docs.isEmpty) return null;

    return UserModel.fromJson(snapshot.docs.first.data());
  }

  @override
  Future<UserModel?> registerWithEmail(
    BuildContext context,
    String email,
    String password,
  ) async {
    UserModel? model;
    UserCredential? credential;
    try {
      credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? user = credential.user;
      if (user != null) {
        model = await initializeUserWithEmailAndUID(email, user.uid);
        if (!user.emailVerified) {
          await user.sendEmailVerification();
        }
        if (user.emailVerified) {
          model.isVerified = true;
        }

        await addModel(model);
        return model;
      }
    } on FirebaseException catch (e) {
      await credential!.user!.delete();
      MessageWidget.errorMessage(
        context,
        AppLocalizations.of(context)!.error_register_title,
        '${AppLocalizations.of(context)!.error_register_with_email_message} ${e.message}',
        Icon(Icons.error, color: AppColors.error),
        FlushbarPosition.TOP,
      );
    }
    return null;
  }

  @override
  Future<UserModel?> getByEmail(String email) async {
    final snapshot = await FirebaseFirestore.instance
        .collection(getCollectionName())
        .where('person.email', isEqualTo: email.trim().toLowerCase())
        .get();

    if (snapshot.docs.isEmpty) return null;
    return UserModel.fromJson(snapshot.docs.first.data());
  }

  @override
  Future<void> update(UserModel model) async {
    return FirebaseFirestore.instance
        .collection(getCollectionName())
        .doc(model.id)
        .update(model.toJson());
  }

  Future<UserModel> initializeUserWithEmailAndUID(
    String email,
    String uuid,
  ) async {
    late UserModel currentUser;

    currentUser = UserModel(
      updatedAt: DateTime.now(),
      id: uuid,
      name: email,
      createdAt: DateTime.now(),
      username: email,
      isVerified: false,
      personModel: PersonModel(
        id: Uuid().v4(),
        name: '',
        createdAt: DateTime.now(),
        firstName: '',
        lastName: '',
        profileImageUrl: null,
        email: email,
        phone: null,
        gender: '',
        birthDate: null,
        addresses: [],
      ),
      role: UserRole.Guest,
      isActive: true,
    );
    return currentUser;
  }

  Future<UserModel> initializeUserWithEmailAndUIDAndPhone(
    String email,
    String uuid,
    String phone,
  ) async {
    late UserModel currentUser;

    currentUser = UserModel(
      updatedAt: DateTime.now(),
      id: uuid,
      name: email,
      createdAt: DateTime.now(),
      username: email,
      isVerified: false,
      personModel: PersonModel(
        id: Uuid().v4(),
        name: '',
        createdAt: DateTime.now(),
        firstName: '',
        lastName: '',
        profileImageUrl: null,
        email: email,
        phone: phone,
        gender: '',
        birthDate: null,
        addresses: [],
      ),
      role: UserRole.Guest,
      isActive: true,
    );
    return currentUser;
  }

  @override
  Future<void> setUserRole(
    BuildContext context,
    String uid,
    String role,
  ) async {
    try {
      final url = Uri.parse(
        '${api.env.baseUrl}/movegui-253e0/us-central1/setSuperAdminRole',
      );

      final idToken = await FirebaseAuth.instance.currentUser?.getIdToken();

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $idToken',
        },
        body: jsonEncode({'uid': uid, 'role': role}),
      );
      if (response.statusCode != 200) {
        throw AuthenticationException(
          message:
              'Failed to set user role (${response.statusCode}): ${response.body}',
        );
      }
    } on Exception catch (e) {
      await FirebaseAuth.instance.currentUser?.delete();

      if (e is AuthenticationException) {
        rethrow;
      }
      throw AuthenticationException(message: e.toString());
    }
  }

  Future<void> setAccess(String uid, UserAccessModel access) async {
    try {
      final url = Uri.parse(
        '${api.env.baseUrl}/movegui-253e0/us-central1/setAccess',
      );

      final idToken = await FirebaseAuth.instance.currentUser?.getIdToken();

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $idToken',
        },
        body: jsonEncode({'uid': uid, 'access': access.toJson()}),
      );
      if (response.statusCode != 200) {
        throw AuthenticationException(
          message:
              'Failed to set user role (${response.statusCode}): ${response.body}',
        );
      }
    } on Exception catch (e) {
      await FirebaseAuth.instance.currentUser?.delete();

      if (e is AuthenticationException) {
        rethrow;
      }
      throw AuthenticationException(message: e.toString());
    }
  }

  @override
  Future<UserModel?> createUser(
    String email,
    String? password,
    String role,
    String firstName,
    String lastName,
    List<AdressModel?> adresses,
    String phone,
    String gender,
    DateTime birthDate,
  ) async {
    final user = FirebaseAuth.instance.currentUser;

    final idToken = await user?.getIdToken();

    final response = await http.post(
      Uri.parse('${api.env.baseUrl}/movegui-253e0/us-central1/createUser'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $idToken',
      },
      body: jsonEncode({'email': email, 'password': password, 'role': role}),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data != null && data.length > 0) {
        final userRole = UserRole.values.firstWhere(
          (e) => e.name == role,
          orElse: () => UserRole.Guest,
        );
        return await initializeCreatedUser(
          data['uid'],
          email,
          password,
          userRole,
          firstName,
          lastName,
          adresses,
          phone,
          gender,
          birthDate,
        );
      }
    }
    return null;
  }

  @override
  Future<UserModel?> initializeCreatedUser(
    String uuid,
    String email,
    String? password,
    UserRole role,
    String firstName,
    String lastName,
    List<AdressModel?> addresses,
    String phone,
    String gender,
    DateTime birthDate,
  ) async {
    return UserModel(
      updatedAt: DateTime.now(),
      id: uuid,
      name: email,
      createdAt: DateTime.now(),
      username: email,
      isVerified: false,
      role: role,
      personModel: PersonModel(
        id: Uuid().v4(),
        name: "$firstName $lastName",
        createdAt: DateTime.now(),
        firstName: firstName,
        lastName: lastName,
        profileImageUrl: null,
        email: email,
        phone: phone,
        gender: gender,
        birthDate: birthDate,
        addresses: addresses,
      ),
      isActive: true,
    );
  }

  @override
  Future<List<UserModel>> getAllModelsByRole(UserRole role) async {
    final snapshot = await FirebaseFirestore.instance
        .collection(getCollectionName())
        .where('role', isEqualTo: role.name)
        .get();

    return snapshot.docs.map((doc) => UserModel.fromJson(doc.data())).toList();
  }

  @override
  Future<UserModel?> createUserWithoutPassword(
    String email,
    UserRole role,
    String firstName,
    String lastName,
    List<AdressModel?> adresses,
    String phone,
    String gender,
    DateTime? birthDate,
  ) async {
    final user = FirebaseAuth.instance.currentUser;
    final idToken = await user?.getIdToken();
    final response = await http.post(
      Uri.parse(
        '${api.env.baseUrl}/movegui-253e0/us-central1/createUserWithoutPassword',
      ),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $idToken',
      },
      body: jsonEncode({
        'email': email,
        'name': '$firstName $lastName',
        'role': role.name,
      }),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data != null && data.length > 0) {
        final userRole = UserRole.values.firstWhere(
          (e) => e.name == role.name,
          orElse: () => UserRole.Guest,
        );
        final model = await initializeCreatedUserWithLink(
          data['uid'],
          email,
          data['link'],
          userRole,
          firstName,
          lastName,
          adresses,
          phone,
          gender,
          birthDate,
        );
        await addModel(model!);
        return model;
      }
    }
    return null;
  }

  @override
  Future<UserModel?> initializeCreatedUserWithLink(
    String uuid,
    String email,
    String? resetLink,
    UserRole role,
    String firstName,
    String lastName,
    List<AdressModel?> addresses,
    String phone,
    String gender,
    DateTime? birthDate,
  ) async {
    return UserModel(
      updatedAt: DateTime.now(),
      id: uuid,
      name: email,
      createdAt: DateTime.now(),
      username: email,
      isVerified: false,
      role: role,
      resetLink: resetLink,
      personModel: PersonModel(
        id: Uuid().v4(),
        name: "$firstName $lastName",
        createdAt: DateTime.now(),
        firstName: firstName,
        lastName: lastName,
        profileImageUrl: null,
        email: email,
        phone: phone,
        gender: gender,
        birthDate: birthDate,
        addresses: addresses,
      ),
      isActive: true,
    );
  }

  @override
  Future<void> deleteModel(UserModel model) async {
    await FirebaseFirestore.instance
        .collection(getCollectionName())
        .doc(model.id)
        .delete();
  }

  @override
  UserModel Function(Map<String, dynamic> json) get fromJson =>
      UserModel.fromJson;

  Future<UserViewModel> getCustomerData({required String customerId}) async {
    final snapshot = await FirebaseFirestore.instance
        .collection(MoveGuiCollections.COLLECTION_USERS)
        .doc(customerId)
        .get();

    final data = snapshot.data();

    if (data == null) {
      throw StateError('Customer not found: $customerId');
    }

    return UserViewModel.fromJson(data);
  }

  Future<void> logout(WidgetRef ref) async {
    final auth = ref.read(firebaseAuthProvider);
    await auth.signOut();
    ref.read(userProviderState).setUser(null);
  }
}

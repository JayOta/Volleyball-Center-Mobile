import 'package:firebase_auth/firebase_auth.dart';
import 'package:volleyball_center_mobile/services/auth_service.dart';

class UserUtils {
  static final AuthService _authService = AuthService();

  // ✅ Pegar usuário atual básico (Authentication)
  static User? getCurrentUser() {
    return _authService.currentUser;
  }

  // ✅ Verificar se usuário está logado
  static bool isLoggedIn() {
    return _authService.currentUser != null;
  }

  // ✅ Verificar se o usuário entrou como visitante (login anônimo)
  static bool isGuest() {
    return _authService.currentUser?.isAnonymous ?? false;
  }

  // ✅ Pegar email do usuário
  static String getUserEmail() {
    return _authService.currentUser?.email ?? 'Email não disponível';
  }

  // ✅ Pegar UID do usuário
  static String getUserUID() {
    return _authService.currentUser?.uid ?? '';
  }

  // ✅ Pegar nome do usuário (do Authentication)
  static String getUserDisplayName() {
    if (isGuest()) return 'Visitante';
    return _authService.currentUser?.displayName ?? 'Usuário';
  }

  // ✅ Pegar dados completos do Firestore
  static Future<Map<String, dynamic>?> getUserProfile() async {
    try {
      print('UserUtils: Iniciando busca do perfil...'); // Debug log

      if (!isLoggedIn()) {
        print('UserUtils: Usuário não está logado'); // Debug log
        return null;
      }

      final profile = await _authService.getUserProfile();
      print('UserUtils: Perfil obtido: $profile'); // Debug log

      return profile;
    } catch (e) {
      print('UserUtils: Erro ao buscar perfil: $e'); // Debug log
      print(
          'UserUtils: Stack trace: ${StackTrace.current}'); // Debug stack trace
      return null;
    }
  }

  // ✅ Pegar nome do usuário (prioriza Firestore, fallback para Authentication)
  static Future<String> getUserName() async {
    try {
      print('UserUtils: Buscando nome do usuário...'); // Debug log

      if (!isLoggedIn()) {
        print(
            'UserUtils: Usuário não logado, retornando nome padrão'); // Debug log
        return 'Usuário';
      }

      // Primeiro tenta pegar do Firestore
      try {
        final profile = await getUserProfile();
        if (profile != null &&
            profile['name'] != null &&
            profile['name'].toString().isNotEmpty) {
          print(
              'UserUtils: Nome encontrado no Firestore: ${profile['name']}'); // Debug log
          return profile['name'].toString();
        }
      } catch (e) {
        print(
            'UserUtils: Erro ao buscar no Firestore, usando Authentication: $e'); // Debug log
      }

      // Fallback para Authentication
      final displayName = getUserDisplayName();
      print(
          'UserUtils: Usando nome do Authentication: $displayName'); // Debug log
      return displayName;
    } catch (e) {
      print('UserUtils: Erro geral ao buscar nome: $e'); // Debug log
      return getUserDisplayName(); // Último fallback
    }
  }

  // ✅ Fazer saudação personalizada
  static Future<String> getGreeting() async {
    final name = await getUserName();
    final hour = DateTime.now().hour;

    String greeting;
    if (hour < 12) {
      greeting = 'Bom dia';
    } else if (hour < 18) {
      greeting = 'Boa tarde';
    } else {
      greeting = 'Boa noite';
    }

    return '$greeting, $name!';
  }

  // ✅ Verificar se email está verificado
  static bool isEmailVerified() {
    return _authService.currentUser?.emailVerified ?? false;
  }

  // ✅ Pegar tempo como usuário
  static String getMemberSince() {
    final creationTime = _authService.currentUser?.metadata.creationTime;
    if (creationTime == null) return 'Data não disponível';

    final now = DateTime.now();
    final difference = now.difference(creationTime);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return 'Membro há $years ano${years > 1 ? 's' : ''}';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return 'Membro há $months mês${months > 1 ? 'es' : ''}';
    } else if (difference.inDays > 0) {
      return 'Membro há ${difference.inDays} dia${difference.inDays > 1 ? 's' : ''}';
    } else {
      return 'Novo membro';
    }
  }

  // ✅ Atualizar dados do usuário
  static Future<bool> updateUserProfile(Map<String, dynamic> updates) async {
    try {
      await _authService.updateUserProfile(updates);
      return true;
    } catch (e) {
      print('Erro ao atualizar perfil: $e');
      return false;
    }
  }

  // ✅ Fazer logout
  static Future<void> logout() async {
    await _authService.signOut();
  }
}

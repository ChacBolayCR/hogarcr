enum UserRole {
  user,
  advisor,
  admin;

  bool get canAccessAdvisorPanel => this == advisor || this == admin;

  String get label {
    switch (this) {
      case UserRole.user:
        return 'Usuario';
      case UserRole.advisor:
        return 'Asesor';
      case UserRole.admin:
        return 'Administrador';
    }
  }
}

class AppConfig {
  static const appName = 'HogarCR';
  static const slogan = 'Encontrá tu próximo hogar en Costa Rica';

  // Mock role for demos. Keep this centralized until real auth exists.
  static const mockUserRole = UserRole.user;
}

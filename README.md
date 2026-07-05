# HogarCR

HogarCR es el MVP oficial de una plataforma inmobiliaria premium para Costa Rica. La app está construida en Flutter con Material 3, Provider y datos mock locales para validar la experiencia antes de conectar backend, autenticación o servicios externos.

## Experiencia principal

- Inicio móvil estilo marketplace premium.
- Búsqueda de propiedades con filtros por venta/alquiler, tipo, provincia, precio, habitaciones, baños, área mínima y lotes.
- Detalle con galería de imágenes, favorito, compartir, características, mapa mock y acciones.
- Favoritos.
- Calculadora hipotecaria.
- Agenda de visitas.
- Asistente IA mock con respuestas predefinidas.
- Publicar propiedad con formulario dinámico.
- Mis publicaciones, mis favoritos, mis visitas y configuración desde Perfil.

## Roles

La experiencia principal está orientada a usuarios normales. El Panel Asesor existe como módulo separado y solo se muestra cuando el rol mock centralizado en `lib/config/app_config.dart` es `advisor` o `admin`.

## Qué es mock

- Propiedades.
- Leads.
- Visitas.
- Publicaciones locales.
- Asistente IA.
- Cálculos financieros.
- Mapa visual.
- Rol de usuario.

No hay backend real, Firebase, pagos, autenticación real ni datos sensibles.

## Comandos

```bash
flutter pub get
dart format .
flutter analyze
flutter test
flutter build web
```

## Plataformas objetivo

- Android
- iOS cuando se agregue carpeta `ios/`
- Web
- Windows

## Estructura

```text
lib/
  config/
  data/
  models/
  providers/
  screens/
  theme/
  widgets/
```

## Próximos pasos

- Definir marca final.
- Sustituir imágenes mock por banco visual propio o licenciado.
- Diseñar backend para inventario, usuarios, publicaciones y leads.
- Integrar autenticación por rol.
- Integrar WhatsApp Business o CRM.
- Validar flujo legal y financiero con especialistas en Costa Rica.

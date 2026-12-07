# Ajolotito Hambriento

Notificaciones locales en Flutter con permisos, canales, horas de silencio y toques.

**Autor:** Jonathan Venancio Aguilar Hernandez  
**Materia:** Desarrollo Móvil Integral · UTNG  
**Basado en:** Manual paso a paso con TDD del Prof. Anastacio Rodríguez García

## Descripción

Para esta actividad armé "Ajolotito Hambriento", una mascota virtual cuyo hambre sube con el tiempo y que avisa cuando tiene hambre. El ajolote es el pretexto; lo que se practica es cómo se hacen bien las notificaciones locales con `flutter_local_notifications`.

En la app quedan resueltos el permiso pedido en el momento correcto, los canales de Android, la programación con zona horaria sin duplicados, las horas de silencio con tope diario, no avisar de lo que el usuario ya está viendo y qué pasa al tocar la notificación con la app cerrada, en segundo plano o abierta. El plugin va detrás de una interfaz (`puerto.dart`) para poder probar todo con TDD sin teléfono.

## Estructura del proyecto

```text
ajolotito/
  (raíz)
    pubspec.yaml
  lib/
    app.dart  main.dart
  lib/dominio/
    almacen.dart  categoria.dart  gestor_permiso.dart  mascota.dart  mensajes.dart  payload.dart  planificador.dart  politica.dart  puerto.dart  reloj.dart  servicio.dart
  lib/infra/
    almacen_prefs.dart  puerto_real.dart
  lib/presentacion/
    ajolote_vm.dart  dibujo_ajolote.dart  pantalla_ajolote.dart  pantalla_ajustes.dart
  test/
    falsos.dart  mascota_test.dart  pantalla_test.dart  permiso_test.dart  planificador_test.dart  politica_payload_test.dart  servicio_test.dart  vm_test.dart
```

## Cómo correrlo

Todo esto se corre desde la terminal de Visual Studio Code, parado en la carpeta de la app. El repo trae solo el código (`lib/`, `test/` y `pubspec.yaml`), por eso el primer paso es generar la plataforma Android:

```bash
flutter create .
flutter pub get
flutter test
flutter run
```

`flutter create .` no pisa el código de `lib/`; solo agrega las carpetas `android/`, `ios/` y las demás que faltan. Si `flutter pub get` se queja de alguna versión, borra esa línea del `pubspec.yaml` y mete el paquete con `flutter pub add`, que siempre elige una versión compatible.

### Configuración de Android

En `android/app/src/main/AndroidManifest.xml`, dentro de `<manifest>` y fuera de `<application>`:

```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
```

Dentro de `<application>` van los receptores que hacen que las notificaciones programadas funcionen y sobrevivan a un reinicio del teléfono:

```xml
<receiver android:exported="false"
    android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationReceiver" />
<receiver android:exported="false"
    android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationBootReceiver">
  <intent-filter>
    <action android:name="android.intent.action.BOOT_COMPLETED"/>
    <action android:name="android.intent.action.MY_PACKAGE_REPLACED"/>
    <action android:name="android.intent.action.QUICKBOOT_POWERON" />
    <action android:name="com.htc.intent.action.QUICKBOOT_POWERON"/>
  </intent-filter>
</receiver>
```

En `android/app/build.gradle.kts` (o `build.gradle`) el plugin necesita "desugaring" (`isCoreLibraryDesugaringEnabled = true` en `compileOptions` y la dependencia `desugar_jdk_libs`). Las versiones exactas las dicta el README del paquete para la versión que instalaste; si el compilador de Android se queja, ahí está la respuesta.

## Generar el APK para el teléfono

Ya con la configuración de Android lista, desde la misma carpeta:

```bash
flutter build apk
```

El archivo queda en `build\app\outputs\flutter-apk\app-release.apk`. Lo pasas al teléfono (cable USB, Drive o como prefieras), lo abres y aceptas instalar apps de origen desconocido. Igual, con el teléfono conectado y la depuración USB activa, puedes correrla directo con `flutter run`.

## Capturas de la app funcionando

Capturas tomadas en el celular con la app corriendo:

<img src="capturas/app/app_1.jpg" alt="Ajolotito muy hambriento" width="240">
<img src="capturas/app/app_2.jpg" alt="Ajolotito después de comer" width="240">
<img src="capturas/app/app_3.jpg" alt="Ajolotito lleno" width="240">

## Pruebas con TDD, ronda por ronda

Cada ronda sigue el ciclo del manual: primero la prueba falla en rojo porque el código todavía no existe, luego se escribe lo mínimo para que pase en verde y al final se ordena sin romper nada.

### Ronda 1. Preparar el proyecto

**Código:** `pubspec.yaml`

Esta ronda no trae archivo de pruebas propio; se checa que todo siga en verde con `flutter test`.

### Ronda 2. El reloj y el ajolote

**Código:** `lib/dominio/reloj.dart`, `lib/dominio/mascota.dart`

**Pruebas:** `test/mascota_test.dart`

```bash
flutter test test/mascota_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Fase 2 en rojo](capturas/fases/fase_02_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Fase 2 en verde](capturas/fases/fase_02_verde.png)

### Ronda 3. Categorías, canales y mensajes con personalidad

**Código:** `lib/dominio/categoria.dart`, `lib/dominio/mensajes.dart`

Esta ronda no trae archivo de pruebas propio; se checa que todo siga en verde con `flutter test`.

### Ronda 4. La política de buena educación

**Código:** `lib/dominio/politica.dart`

**Pruebas:** `test/politica_payload_test.dart`

```bash
flutter test test/politica_payload_test.dart
```

### Ronda 5. El payload: lo que viaja dentro

**Código:** `lib/dominio/payload.dart`

Esta ronda no trae archivo de pruebas propio; se checa que todo siga en verde con `flutter test`.

### Ronda 6. El planificador: del estado a la agenda de avisos

**Código:** `lib/dominio/planificador.dart`

**Pruebas:** `test/planificador_test.dart`

```bash
flutter test test/planificador_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Fase 6 en rojo](capturas/fases/fase_06_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Fase 6 en verde](capturas/fases/fase_06_verde.png)

### Ronda 7. El puerto: aislar el plugin para poder probar

**Código:** `lib/dominio/puerto.dart`, `test/falsos.dart`

Esta ronda no trae archivo de pruebas propio; se checa que todo siga en verde con `flutter test`.

### Ronda 8. El permiso: pedir con inteligencia

**Código:** `lib/dominio/almacen.dart`, `lib/dominio/gestor_permiso.dart`

**Pruebas:** `test/permiso_test.dart`

```bash
flutter test test/permiso_test.dart
```

### Ronda 9. El servicio: mantener todo sincronizado

**Código:** `lib/dominio/servicio.dart`

**Pruebas:** `test/servicio_test.dart`

```bash
flutter test test/servicio_test.dart
```

🔴 **Rojo** (la prueba falla porque el código todavía no existe)

![Fase 9 en rojo](capturas/fases/fase_09_rojo.png)

🟢 **Verde** (con el código de la ronda la prueba pasa)

![Fase 9 en verde](capturas/fases/fase_09_verde.png)

### Ronda 10. El adaptador real: hablar con el plugin

**Código:** `lib/infra/puerto_real.dart`, `lib/infra/almacen_prefs.dart`

Esta ronda no trae archivo de pruebas propio; se checa que todo siga en verde con `flutter test`.

### Ronda 11. ViewModel, pantallas y arranque

**Código:** `lib/presentacion/ajolote_vm.dart`, `lib/presentacion/dibujo_ajolote.dart`, `lib/presentacion/pantalla_ajolote.dart`, `lib/presentacion/pantalla_ajustes.dart`, `lib/app.dart`, `lib/main.dart`

**Pruebas:** `test/vm_test.dart`, `test/pantalla_test.dart`

```bash
flutter test test/vm_test.dart
```

```bash
flutter test test/pantalla_test.dart
```

### Suite completa en verde

Al terminar todas las rondas corrí `flutter test` sobre el proyecto completo y pasaron todas las pruebas.

![Suite de pruebas completa en verde, con el nombre del autor](capturas/flutter_test_final.png)

![Todas las pruebas en verde, corridas con --concurrency=1](capturas/fases/fase_final_verde.png)

## Nota

El código está tal cual viene en el manual. Lo único que cambié fue la sangría, que venía con espacios especiales del Word y rompe el YAML y Dart.

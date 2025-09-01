import 'dart:async';
import 'dart:convert';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/services.dart';
import 'package:logger/logger.dart';
import 'package:remember_summer/game/bubuja_de_dialogo/burbuja_de_dialogo.dart';
import 'package:remember_summer/game/personaje.dart';
import 'package:remember_summer/game/screens/background_screen.dart';

class GameScreen extends FlameGame with TapCallbacks, KeyboardHandler {
  late Map<String, dynamic> dialogos;
  String personajeActual = "sakura";
  int indiceDialogo = 0;

  late ScreenBackGround fondo;
  late Personaje personaje;
  late BurbujaDeDialogo burbuja;

  @override
  FutureOr<void> onLoad() async {
    // Cargar JSON
    String jsonString = await rootBundle.loadString(
      "assets/dialog/dialog.json",
    );
    dialogos = json.decode(jsonString);

    // Fondo
    fondo = ScreenBackGround("Calle");
    add(fondo);

    // Personaje
    personaje = Personaje("sakura", "neutral");
    add(personaje);

    // Burbuja de diálogo
    burbuja = BurbujaDeDialogo(
      dialogos[personajeActual][indiceDialogo]["dialog"],
    );
    add(burbuja);

    // Tap para avanzar diálogos
    add(DialogTapDetector(this));

    return super.onLoad();
  }

  void siguienteDialogo() async {
    if (indiceDialogo < dialogos[personajeActual].length - 1) {
      indiceDialogo++;
      burbuja.dialogo = dialogos[personajeActual][indiceDialogo]["dialog"];

      String? nuevaExpresion =
          dialogos[personajeActual][indiceDialogo]["expression"];
      if (nuevaExpresion != null) {
        await personaje.cambiarExpresion(nuevaExpresion);
      }
    } else {
      Logger().w("Escena terminada");
    }
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    if (keysPressed.contains(LogicalKeyboardKey.space)) {
      Logger().i("Se esta oprimiedno space");
      siguienteDialogo();
    }
    return super.onKeyEvent(event, keysPressed);
  }
}

// Detecta taps en toda la pantalla
class DialogTapDetector extends Component with TapCallbacks {
  final GameScreen gameScreen;

  DialogTapDetector(this.gameScreen);

  @override
  void onTapDown(TapDownEvent event) {
    gameScreen.siguienteDialogo();
    super.onTapDown(event);
  }
}

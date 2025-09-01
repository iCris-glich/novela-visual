import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:remember_summer/game/screens/game_screen.dart';

void main() {
  runApp(Focus(autofocus: true, child: GameWidget(game: RemembeSummer())));
}

class RemembeSummer extends FlameGame with KeyboardEvents {
  late GameScreen gameScreen;

  @override
  Future<void> onLoad() async {
    gameScreen = GameScreen();
    add(gameScreen);
    return super.onLoad();
  }

  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    if (keysPressed.contains(LogicalKeyboardKey.space)) {
      gameScreen.siguienteDialogo();
      return KeyEventResult.handled; // indica que lo manejamos
    }
    return KeyEventResult.ignored; // no lo manejamos
  }
}

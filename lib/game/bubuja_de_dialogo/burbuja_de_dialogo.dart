import 'dart:async';
import 'dart:ui';
import 'package:flame/components.dart';
import 'package:remember_summer/game/screens/game_screen.dart';

class BurbujaDeDialogo extends SpriteComponent with HasGameRef<GameScreen> {
  BurbujaDeDialogo(this.dialogo);

  String dialogo;
  final TextPaint textPaint = TextPaint();

  // Tamaño relativo al Game
  final Vector2 relativeSize = Vector2(0.5, 0.3); // 90% ancho, 20% alto

  @override
  FutureOr<void> onLoad() async {
    sprite = await Sprite.load("burbuja_dialogo.png");

    _resizeBubble(gameRef.size);

    return super.onLoad();
  }

  @override
  void onGameResize(Vector2 newSize) {
    super.onGameResize(newSize);
    _resizeBubble(newSize);
  }

  void _resizeBubble(Vector2 gameSize) {
    size = Vector2(gameSize.x * relativeSize.x, gameSize.y * relativeSize.y);
    position = Vector2(
      (gameSize.x - size.x) / 2, // centrado horizontal
      gameSize.y - size.y - 20, // siempre pegado abajo con margen
    );
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final Vector2 textPos = Vector2(170, 130);
    textPaint.render(canvas, dialogo, textPos, anchor: Anchor.center);
  }
}

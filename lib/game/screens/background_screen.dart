import 'dart:async';
import 'package:flame/components.dart';
import 'package:remember_summer/game/screens/game_screen.dart';

class ScreenBackGround extends SpriteComponent with HasGameRef<GameScreen> {
  final String nombreFondo;

  ScreenBackGround(this.nombreFondo);

  @override
  FutureOr<void> onLoad() async {
    final Map<String, String> fondos = {
      "Calle": "sakura_background.png",
      "Motel": "images/motel.png",
    };
    String ruta = fondos[nombreFondo] ?? "sakura_background.png";

    sprite = await Sprite.load(ruta);

    _resizeBackground(gameRef.size);

    return super.onLoad();
  }

  @override
  void onGameResize(Vector2 newSize) {
    super.onGameResize(newSize);
    _resizeBackground(newSize);
  }

  void _resizeBackground(Vector2 newSize) {
    if (sprite == null) return;

    // Escalar proporcionalmente
    double scaleX = newSize.x / sprite!.originalSize.x;
    double scaleY = newSize.y / sprite!.originalSize.y;
    double scale = scaleX < scaleY ? scaleX : scaleY;

    size = sprite!.originalSize * scale;

    position = Vector2((newSize.x - size.x) / 2, (newSize.y - size.y) / 2);
  }
}

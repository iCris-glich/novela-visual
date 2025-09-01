import 'package:flame/components.dart';
import 'package:remember_summer/game/screens/game_screen.dart';

class Personaje extends SpriteComponent with HasGameRef<GameScreen> {
  final String nombre;
  final String expresionInicial;

  // Tamaño relativo al Game (porcentaje)
  final Vector2 relativeSize = Vector2(0.6, 0.88); // ancho 25%, alto 50%

  Personaje(this.nombre, this.expresionInicial);

  @override
  Future<void> onLoad() async {
    await cargarExpresion(expresionInicial);
    return super.onLoad();
  }

  @override
  void onGameResize(Vector2 newSize) {
    super.onGameResize(newSize);
    _recalcularPosicion();
  }

  Future<void> cambiarExpresion(String expresion) async {
    await cargarExpresion(expresion);
  }

  Future<void> cargarExpresion(String expresion) async {
    String ruta = "$nombre/$expresion.png";
    sprite = await Sprite.load(ruta);

    // Ajustar tamaño relativo
    _recalcularPosicion();
  }

  void _recalcularPosicion() {
    if (sprite == null) return;

    size = Vector2(
      gameRef.size.x * relativeSize.x,
      gameRef.size.y * relativeSize.y,
    );

    // Posición pegado abajo, centrado horizontalmente
    position = Vector2(
      (gameRef.size.x - size.x) / 2,
      gameRef.size.y - size.y - 10, // margen inferior de 10 px
    );
  }
}

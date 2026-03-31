import 'package:flame/components.dart';
import 'package:flame/events.dart';
import '../../data/static/decoration_data.dart';

class DecorationComponent extends SpriteComponent
    with HasGameRef, TapCallbacks {
  final DecorationItem decoration;
  final void Function(String decorationId) onTapped;

  DecorationComponent({
    required this.decoration,
    required this.onTapped,
    required Vector2 position,
  }) : super(size: Vector2(48, 48), position: position);

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('decorations/placeholder.png');
  }

  @override
  void onTapDown(TapDownEvent event) {
    onTapped(decoration.id);
  }
}

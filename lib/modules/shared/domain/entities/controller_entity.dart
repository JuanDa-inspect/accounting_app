abstract class ControllerEntity {
  final void Function() overlayShow;
  final void Function() overlayHide;
  final bool mounted;

  ControllerEntity(
    this.overlayShow,
    this.overlayHide,
    this.mounted,
  );
}

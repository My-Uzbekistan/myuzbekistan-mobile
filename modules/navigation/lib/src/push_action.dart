part of 'navigation_paths.dart';

enum PushAction {
  openContent('open_content'),
  openWebview('open_webview');

  const PushAction(this.value);

  final String value;
}

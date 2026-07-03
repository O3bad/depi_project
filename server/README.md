# server/ — standalone Dart package

This folder is **not** part of the Flutter app. It's a separate Dart
package (its own `pubspec.yaml`), which is why it needs its own dependency
resolution step before an editor can analyze it.

## Fixing "Target of URI doesn't exist" / "Undefined class" errors

Those errors mean `dart pub get` was never run for this package, so
`shelf`/`shelf_router` aren't resolved yet — the analyzer has nothing to
point the imports at. Fix:

```bash
cd server
dart pub get
```

That downloads the packages and writes `.dart_tool/package_config.json`
inside `server/`. Once that exists, reload the Dart analyzer in your editor
(VS Code: Cmd/Ctrl+Shift+P → "Dart: Restart Analysis Server", or just close
and reopen `gateway_server.dart`) and the errors clear.

If your editor still doesn't pick it up, it's likely only watching the
Flutter app's root as a single workspace folder. Add `server/` as an
additional folder in a multi-root workspace (VS Code: File → Add Folder to
Workspace) so the editor's Dart tooling walks `server/pubspec.yaml`
instead of the Flutter app's.

## Running it

```bash
cd server
dart pub get   # first time only
dart run gateway_server.dart
```

Listens on `:8080`. Try `curl localhost:8080/api/health`.

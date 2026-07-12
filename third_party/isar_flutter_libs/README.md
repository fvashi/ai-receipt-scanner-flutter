## Local patch

Vendored from `isar_flutter_libs 3.1.0+1` (pub.dev) and referenced via
`dependency_overrides` in the app's `pubspec.yaml`. The upstream package's
`android/build.gradle` has no `namespace` and pins `compileSdkVersion 30`,
which fails to build under AGP 8+ (resource linking error on
`android:attr/lStar`). Patched here with a static `namespace` and
`compileSdkVersion 36` to match the app's `flutter.compileSdkVersion`.

If Isar ships a fixed release, drop this override and delete this
directory. If the Isar version in `pubspec.yaml` is ever bumped, this
vendored copy needs to be re-created from the new version and re-patched.

---

### Flutter binaries for the [Isar Database](https://github.com/isar/isar) please go there for documentation.
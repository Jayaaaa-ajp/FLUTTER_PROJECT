@echo off
rem Runs Ember on the USB-connected Android phone against this laptop's
rem Firebase emulators. Start `firebase emulators:start` in another terminal first.
set ADB=%LOCALAPPDATA%\Android\Sdk\platform-tools\adb.exe
"%ADB%" reverse tcp:9099 tcp:9099
"%ADB%" reverse tcp:9399 tcp:9399
flutter run --profile %*

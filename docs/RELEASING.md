# Releasing Postmark

## 1. Once: create the upload key

The upload key proves to Google Play that an update comes from you.

1. Open PowerShell and run this. It asks for a password and your name. Choose your own password.

   ```powershell
   & "$env:ProgramFiles\Android\Android Studio\jbr\bin\keytool.exe" -genkeypair -v -keystore "$HOME\postmark-upload.jks" -alias upload -keyalg RSA -keysize 2048 -validity 10000
   ```

2. Copy `postmark-upload.jks` to a safe second place, such as a USB drive, and keep the password in a password manager. You need the same key for every update.

3. In this project, create the file `android/key.properties` with these four lines. Use `/` in the path. If the password has a `\`, write it twice.

   ```properties
   storeFile=C:/Users/you/postmark-upload.jks
   storePassword=your password
   keyAlias=upload
   keyPassword=your password
   ```

Git ignores this file and the key. Never commit or send them.

4. Google Drive sign-in works only in apps whose signature Google knows. In Google Cloud Console, project Postmark, open **Clients** and create an **Android** client with the package name `com.postmark.memory` for each of these SHA-1 fingerprints:
   - your upload key: run the command below and copy the line `SHA1`
   - Google Play's own key: after the first upload, copy it in Play Console from the page about **app signing**

   ```powershell
   & "$env:ProgramFiles\Android\Android Studio\jbr\bin\keytool.exe" -list -v -keystore "$HOME\postmark-upload.jks" -alias upload
   ```

## 2. Every release

1. The first release keeps `1.0.0+1`. For every later one, raise **both** parts of the version in `pubspec.yaml`: `1.0.0+1` becomes `1.0.1+2`. People see the name before the `+`. Google Play needs the number after it to be higher every time.

2. In the project folder, run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File tool/release.ps1
   ```

   It checks the code, runs the tests, builds the app and makes a new folder:

   ```text
   releases/Postmark-1.0.1+2/Postmark-1.0.1+2.aab
   ```

3. Check that the last lines say `Signed: yes, with the upload key`.

4. In Play Console, open Postmark, choose a track under **Test and release**, create a release and upload the `.aab`.

Commit the new version in `pubspec.yaml`. The `releases` folder stays on your computer.

## If it stops

- **The folder exists already:** this version was made before. Raise the version, both parts.
- **The folder name ends in `-unsigned`:** there is no `android/key.properties`. Google Play will not accept that file.
- **The upload key could not be opened:** the password or the alias in `android/key.properties` is wrong.
- **The tests or the code check failed:** nothing was made. Fix what it lists, then run it again.

# Prism

A demo Flutter app for browsing photos from Unsplash. Built to showcase my Flutter skills, with help from Claude Code.

## Features

- Search a large photo library
- View photos
- Filter search results
- Save photos to your device
- Share photos
- View favourited photos offline

## Requirements

- Flutter SDK
- Your own Unsplash API access key. Create an app at [unsplash.com/developers](https://unsplash.com/developers) to get one. No key is included in this repo.

## Setup

1. Clone the repo and install the dependencies:

   ```bash
   git clone https://github.com/<username>/<repo>.git
   cd <repo>
   flutter pub get
   ```

2. Create a file named `env.json` in the project root and add your access key:

   ```json
   { "UNSPLASH_ACCESS_KEY": "your-access-key" }
   ```

   `env.json` is ignored by Git, so your key won't be committed.

3. Run the app:

   ```bash
   flutter run --dart-define-from-file=env.json
   ```

   The flag is required. Without it the app can't read the key.

## Running from an IDE

### VS Code

Create or edit `.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Prism",
      "request": "launch",
      "type": "dart",
      "toolArgs": ["--dart-define-from-file=env.json"]
    }
  ]
}
```

Then select **Prism** in the Run and Debug panel and start it.

### Android Studio / IntelliJ IDEA

1. Open **Run > Edit Configurations**.
2. Select your Flutter configuration (usually `main.dart`).
3. In **Additional run args**, enter `--dart-define-from-file=env.json`.
4. Click **OK** and run the app.
 
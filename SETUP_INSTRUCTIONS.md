# MyPetsa App Setup Instructions

## App Name and Icon Setup

### 1. App Name Updated ✅
The app name has been changed from `petsa_app` to `mypetsa` in the `pubspec.yaml` file.

### 2. App Icon Setup 🎨

#### Step 1: Prepare Your App Icon
1. Save your "mypetsa" logo as a **1024x1024 PNG** file
2. Name it `app_icon.png`
3. Place it in the `assets/icons/` directory

#### Step 2: Generate App Icons
After placing your icon file, run these commands:

```bash
# Install dependencies
flutter pub get

# Generate app icons for all platforms
flutter pub run flutter_launcher_icons
```

#### Step 3: Update Colors (Optional)
In `pubspec.yaml`, update the background and theme colors:
```yaml
flutter_launcher_icons:
  web:
    background_color: "#2E3A59"  # Navy blue from your logo
    theme_color: "#8BC34A"       # Green from your logo
```

### 3. App Display Name
To change the app display name on devices:

#### Android:
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<application
    android:label="MyPetsa"
    ...>
```

#### iOS:
Edit `ios/Runner/Info.plist`:
```xml
<key>CFBundleDisplayName</key>
<string>MyPetsa</string>
<key>CFBundleName</key>
<string>MyPetsa</string>
```

### 4. Brand Colors
Your logo uses these colors:
- **Navy Blue**: `#2E3A59` (house/background)
- **Green**: `#8BC34A` (animals/text)
- **White**: `#FFFFFF` (dog silhouette)

These can be used in your `AppColors` class for consistent branding.

### 5. Final Steps
1. Place your 1024x1024 PNG logo in `assets/icons/app_icon.png`
2. Run `flutter pub get`
3. Run `flutter pub run flutter_launcher_icons`
4. Update AndroidManifest.xml and Info.plist with "MyPetsa"
5. Test on device to see the new icon and name

## Logo Design Notes
Your logo beautifully represents:
- 🏠 **House shape** = Home/Care
- 🐕 **Dog silhouette** = Primary pet focus  
- 🐱 **Cat silhouette** = Multi-pet support
- 🐦 **Bird silhouette** = Comprehensive pet care
- 🌿 **Green elements** = Natural/healthy care
- 📱 **Clean design** = Modern app aesthetic

Perfect for a pet care application! 🐾

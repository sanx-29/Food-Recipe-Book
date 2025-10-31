# CookEase - Flutter Recipe Book App

A beautiful, modern Flutter recipe book application with real-time notifications, built with MobX state management and Hive local storage.

## 🌟 Features

- **Beautiful UI**: Modern pastel gradient design with smooth animations
- **Recipe Management**: Browse, search, and manage recipes with detailed information
- **Favorites System**: Save your favorite recipes with real-time updates
- **Real-time Notifications**: Get cooking reminders and recipe suggestions
- **Dark/Light Theme**: Toggle between themes with persistent settings
- **Local Storage**: All data stored locally using Hive
- **State Management**: MobX for reactive state management
- **Animations**: Lottie animations for enhanced user experience

## 🎨 Design

- **Color Palette**: Soft pastel gradients with coral pink, mint green, and soft lemon
- **Typography**: Google Fonts (Outfit) for clean, modern text
- **Animations**: Smooth transitions and micro-interactions
- **Responsive**: Works on phones and tablets

## 🛠️ Tech Stack

- **Framework**: Flutter 3.0+
- **State Management**: MobX
- **Local Storage**: Hive
- **Notifications**: flutter_local_notifications
- **Animations**: Lottie
- **HTTP**: Dio
- **UI**: Material Design 3

## 📱 Screens

1. **Splash Screen**: Animated welcome screen with cooking animation
2. **Login Screen**: Simple email/password authentication
3. **Home Screen**: Recipe grid with search and filters
4. **Recipe Detail**: Full recipe information with ingredients and instructions
5. **Favorites Screen**: Saved recipes with management options
6. **Settings Screen**: Theme toggle and app preferences

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)
- Android Studio / VS Code
- Android device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd cookease
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

### Project Structure

```
lib/
├── main.dart
├── models/
│   ├── recipe_model.dart
│   └── recipe_model.g.dart
├── stores/
│   ├── recipe_store.dart
│   └── recipe_store.g.dart
├── services/
│   ├── api_service.dart
│   └── notification_service.dart
├── views/
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── recipe_detail_screen.dart
│   ├── favorites_screen.dart
│   └── settings_screen.dart
├── widgets/
│   ├── recipe_card.dart
│   ├── ingredient_tile.dart
│   ├── search_bar.dart
│   └── rating_widget.dart
└── theme/
    └── app_theme.dart
```

## 🔧 Configuration

### Notifications

The app uses `flutter_local_notifications` for local notifications. Make sure to:

1. Add notification permissions in `android/app/src/main/AndroidManifest.xml`
2. Configure notification channels for Android
3. Request notification permissions on iOS

### API Integration

The app includes sample data and can be integrated with:
- TheMealDB API (already configured)
- Spoonacular API (requires API key)
- Custom recipe API

## 📦 Dependencies

- `mobx` & `flutter_mobx` - State management
- `hive` & `hive_flutter` - Local storage
- `flutter_local_notifications` - Push notifications
- `lottie` - Animations
- `google_fonts` - Typography
- `cached_network_image` - Image caching
- `dio` - HTTP client
- `timezone` - Timezone handling

## 🎯 Key Features Implementation

### State Management
- MobX stores for reactive state
- Observable lists for recipes and favorites
- Computed properties for filtered data
- Actions for state mutations

### Local Storage
- Hive boxes for recipes and user data
- Type adapters for model serialization
- Persistent storage across app sessions

### Notifications
- Daily recipe reminders
- Weekly suggestions
- Cooking time alerts
- Favorites notifications

### UI/UX
- Smooth page transitions
- Hero animations
- Loading states
- Error handling
- Responsive design

## 🚀 Future Enhancements

- [ ] Recipe sharing
- [ ] Meal planning
- [ ] Shopping lists
- [ ] Social features
- [ ] Recipe categories
- [ ] Advanced search filters
- [ ] Offline mode
- [ ] Recipe import/export

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📞 Support

If you have any questions or need help, please open an issue on GitHub.

---

Made with ❤️ and Flutter
# Угадай флаг (Guess the Flag)

Приложение на Flutter, которое показывает флаг случайной страны. Нажмите кнопку «Случайный флаг», чтобы увидеть новый флаг.

## Автор

Ковалев Никита, группа ИСП-243

## Стек и версии

- Flutter 3.35.0 (укажите вашу версию из `flutter --version`)
- Dart 3.9.0
- Платформа: Web (edge)
- IDE: VS Code

## Скриншот

![Скриншот приложения](img/step6_Ковалев.png)

## Структура проекта

- `lib/main.dart` — точка входа, настройка MaterialApp
- `lib/models/flag_item.dart` — модель данных флага
- `lib/widgets/flag_card.dart` — карточка отображения флага
- `lib/widgets/flag_controls.dart` — кнопка управления
- `lib/screens/home_screen.dart` — главный экран с логикой состояния

## Как запустить

```bash
git clone https://github.com/dodep12/Flutter_Lab6.git
cd guess_flag_kovalev
flutter pub get
flutter run -d chrome

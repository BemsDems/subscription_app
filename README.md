# Subscription App

Flutter-приложение с онбордингом, paywall и главным экраном. Эмулирует покупку подписки с сохранением состояния между запусками.

## Экраны

| Экран | Описание |
|---|---|
| Splash | Показывается при старте пока проверяется состояние подписки |
| Onboarding | 2 слайда с описанием приложения |
| Paywall | Выбор плана (Месяц / Год), эмуляция покупки |
| Home | Главный экран с premium-контентом |

## Архитектура

Упрощённая слоистая архитектура без стейт-менеджера:

```
lib/
├── core/
│   ├── constants.dart       # ключи SharedPreferences
│   └── theme.dart           # ThemeData, цвета, шрифты
├── models/
│   └── subscription_plan.dart
├── controller/
│   └── subscription_controller.dart  # бизнес-логика + SharedPreferences
├── screens/
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart
│   ├── paywall_screen.dart
│   └── home_screen.dart
├── widgets/
│   └── plan_card.dart
└── main.dart
```

**Поток данных:** `main.dart` создаёт `SubscriptionController` → передаёт в `SplashScreen` → пробрасывается в экраны через конструктор.  
**Навигация:** Navigator 1.0 (`pushReplacement` / `pushAndRemoveUntil`).  
**Состояние:** `setState` внутри экранов, никаких внешних стейт-менеджеров.

## Сохранение подписки

Используется `SharedPreferences`. При следующем запуске `SplashScreen` вызывает `controller.isSubscribed().then(...)` и routing-ает напрямую на `HomeScreen`.

## Что можно улучшить при большем времени

- Добавить анимации переходов между экранами
- Добавить локализацию (l10n)
- Подключить реальный биллинг через `in_app_purchase`

# Практична робота 6.1 — Базовий State Management у Flutter

**Варіант 4: «Вікторина»** (№14 у списку, якщо п'ять варіантів розподіляються циклічно).

Навчальний демонстраційний проєкт для розрізнення ефемерного та спільного стану. Вісім запитань про Flutter State Management, по чотири відповіді. Вибір підсвічується, але враховується лише після підтвердження. В AppBar — номер питання і рахунок. Після підтвердження видно правильну відповідь і пояснення. Після завершення — результат у балах, відсоток і перелік помилок. «Пройти ще раз» очищує стан без перезапуску.

## Запуск (Flutter SDK)

Перевірено з Flutter 3.24.5 / Dart 3.5.4. Потрібні Flutter SDK та Chrome або відповідний Android-пристрій.

```sh
git clone https://github.com/rlupovuy-oss/flutter-state-quiz-lypovyi.git
cd flutter-state-quiz-lypovyi
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Зовнішні пакети управління станом (Provider, BLoC, Riverpod, GetX) не використовуються. Застосунок спирається на Flutter SDK. Платформні файли Android/Web входять до репозиторію, каталог build і кеші ігноруються.

## Два етапи (Git tags)

```
git checkout stage-1-lifting
flutter pub get
flutter run -d chrome
git checkout stage-2-inherited
flutter pub get
flutter run -d chrome
```

Етап 1: _LiftedQuizScreenState володіє QuizSession. Передає дані в QuizContent та QuizProgressBadge через конструктори, дії через callback; змінює стан setState.

Етап 2: QuizModel extends ChangeNotifier зберігає QuizSession; QuizScope extends InheritedNotifier<QuizModel> надає QuizScope.of(context). QuizContent, QuizProgressBadge та QuizResult отримують стан напряму. Підписки локалізовані: QuizApp та AppShell не підписуються на зміни notifier. Власник model звільняє його через dispose().

## Таблиця стану

| Дані | Тип | Етап 1 | Етап 2 | Чому саме тут |
|---|---|---|---|---|
| Вибраний варіант до підтвердження (`int? _selected`) | Ефемерний | QuizContent State/setState | QuizContent State/setState | Потрібен лише поточному екрану, не змінює рахунок |
| Підтверджені відповіді (List<QuizAnswer>) | Стан застосунку | QuizSession у спільного предка | QuizSession у QuizModel | Рахунок, прогрес і підсумок використовують єдине джерело |
| Фаза перегляду правильної відповіді (reviewing) | Стан застосунку | QuizSession у спільного предка | QuizSession у QuizModel | Потрібна також для коректного номера в AppBar |
| Рахунок, прогрес, відсоток, помилки | Похідні | get-властивості QuizSession | get-властивості QuizSession | Обчислюються з відповідей, не дублюються |
| Питання та варіанти | Незмінні дані | lib/models/questions.dart | lib/models/questions.dart | Константний набір без стану UI |

## Структура

```
lib/
  main.dart
  models/
    question.dart
    questions.dart
    quiz_answer.dart
  state/
    quiz_session.dart
    quiz_model.dart        # етап 2
    quiz_scope.dart        # етап 2
  screens/
    quiz_content.dart
  widgets/
    quiz_progress.dart
    quiz_result.dart
test/
  quiz_test.dart
  rebuild_test.dart       # етап 2
```

## Перевірки

- Код і тести: модель перевіряє допустимість відповіді, не дозволяє повторно підтвердити поточне питання, зберігає незмінюваний список відповідей.
- Widget-сценарій: вибір, підтвердження, правильна/неправильна відповідь, зміна рахунку, проходження 8 питань, результат 7/8 і 88%, одна помилка, повторний запуск.
- Тест перебудов перевіряє фактичні виклики debugPrint, не лише візуальний результат.

## Використання ШІ

ChatGPT підготував навчальний приклад, автоматизовані тести, README та технічні знімки справжнього запуску. Це не є заявою про самостійне авторство або виконання студентом особистого захисту.

## Журнал перебудов (фактичний тест, етап 2)

```text
=== ACTION: select option before confirmation ===
build: QuizContent
=== ACTION: confirm answer ===
build: QuizContent
build: QuizProgressBadge
=== ACTION: next question ===
build: QuizContent
build: QuizProgressBadge
=== END REBUILD EVIDENCE ===
```

До підтвердження перебудувався тільки QuizContent. Після підтвердження та переходу — QuizContent і QuizProgressBadge; AppShell і QuizApp не перебудувалися. Автоматичний тест перевірив відсутність зайвих викликів build.

| Перевірка | Stage 1 | Stage 2 |
|---|---|---|
| flutter analyze | No issues found | No issues found |
| flutter test | 2/2 | 4/4 |
| Flutter Web release | Зібрано | Зібрано |
| Браузерний сценарій | 7/8, 88%, одна помилка, повторний запуск | 7/8, 88%, одна помилка, повторний запуск |
| Помилки сторінки | 0 | 0 |

Запуск перевірено на локальній Flutter Web release-збірці в Chromium. Android-платформна структура є, але APK і окремий Android-запуск у рамках цієї практичної не перевірялись. Web-збірка видає інформаційне повідомлення про невикористаний Cupertino font; аналіз Dart-коду без зауважень.

[Аналіз 1](evidence/stage1-analyze.txt) · [Тести 1](evidence/stage1-tests.txt) · [Збірка 1](evidence/stage1-web-build.txt) · [Браузер 1](evidence/stage1-browser-check.txt)

[Аналіз 2](evidence/stage2-analyze.txt) · [Тести 2](evidence/stage2-tests.txt) · [Збірка 2](evidence/stage2-web-build.txt) · [Журнал rebuild](evidence/rebuild-log.txt) · [Браузер 2](evidence/stage2-browser-check.txt)

## Реальні скриншоти запуску

Стан UI однаковий для обох реалізацій, відрізняється механізм передачі спільного стану. Нижче — скриншоти, зроблені під час окремих реальних запусків кожної вебзбірки.

| Stage 1 | Stage 2 |
|---|---|
| <img src="evidence/screens/stage1-home.png" alt="Початок / рахунок 0" width="230"> | <img src="evidence/screens/stage2-home.png" alt="Початок / рахунок 0" width="230"> |
| <img src="evidence/screens/stage1-selected.png" alt="Ефемерний вибір, рахунок 0" width="230"> | <img src="evidence/screens/stage2-selected.png" alt="Ефемерний вибір, рахунок 0" width="230"> |
| <img src="evidence/screens/stage1-correct.png" alt="Правильна відповідь, рахунок 1" width="230"> | <img src="evidence/screens/stage2-correct.png" alt="Правильна відповідь, рахунок 1" width="230"> |
| <img src="evidence/screens/stage1-incorrect.png" alt="Неправильна відповідь, підказка" width="230"> | <img src="evidence/screens/stage2-incorrect.png" alt="Неправильна відповідь, підказка" width="230"> |
| <img src="evidence/screens/stage1-result.png" alt="Результат 7/8 та список помилок" width="230"> | <img src="evidence/screens/stage2-result.png" alt="Результат 7/8 та список помилок" width="230"> |
| <img src="evidence/screens/stage1-restart.png" alt="Стан після «Пройти ще раз»" width="230"> | <img src="evidence/screens/stage2-restart.png" alt="Стан після «Пройти ще раз»" width="230"> |

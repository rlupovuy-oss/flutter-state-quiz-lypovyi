import 'question.dart';

const questions = <Question>[
  Question(
    prompt: 'Що найкраще підходить для локального стану одного віджета?',
    options: ['setState', 'HTTP-запит', 'База даних', 'Navigator'],
    correctIndex: 0,
    explanation: 'setState повідомляє Flutter про зміну локального стану.',
  ),
  Question(
    prompt: 'Де зберігати підтверджені відповіді, потрібні різним віджетам?',
    options: [
      'У Text widget',
      'У моделі стану застосунку',
      'У build()',
      'У темі'
    ],
    correctIndex: 1,
    explanation:
        'Спільні дані належать стану застосунку, а не локальним полям UI.',
  ),
  Question(
    prompt: 'Що викликає ChangeNotifier після зміни стану?',
    options: ['dispose()', 'initState()', 'notifyListeners()', 'runApp()'],
    correctIndex: 2,
    explanation: 'notifyListeners() сповіщає зареєстрованих слухачів.',
  ),
  Question(
    prompt:
        'Який віджет дає нащадкам доступ до ChangeNotifier без prop drilling?',
    options: ['Padding', 'Column', 'TextField', 'InheritedNotifier'],
    correctIndex: 3,
    explanation:
        'InheritedNotifier надає notifier підписаним на нього віджетам.',
  ),
  Question(
    prompt: 'Де має жити вибір відповіді до підтвердження?',
    options: [
      'В локальному стані екрана',
      'У незмінній базі питань',
      'У MaterialApp',
      'У файлі теми'
    ],
    correctIndex: 0,
    explanation: 'Чернетковий вибір потрібен лише поточному екрану.',
  ),
  Question(
    prompt: 'Як слід обчислювати підсумковий рахунок?',
    options: [
      'Вручну в AppBar',
      'Зі списку підтверджених відповідей',
      'З номера питання',
      'Випадковим числом'
    ],
    correctIndex: 1,
    explanation: 'Похідний результат не потребує дублювання в окремому полі.',
  ),
  Question(
    prompt: 'Що означає lifting state up?',
    options: [
      'Видалення стану',
      'Зміна дизайну',
      'Підняття стану до спільного предка',
      'Збереження в мережі'
    ],
    correctIndex: 2,
    explanation:
        'Спільний предок володіє даними, а діти отримують дані й колбеки.',
  ),
  Question(
    prompt:
        'Що потрібно зробити, коли ChangeNotifier більше не використовується?',
    options: [
      'Запустити runApp',
      'Створити ще один',
      'Очистити екран вручну',
      'Викликати dispose()'
    ],
    correctIndex: 3,
    explanation: 'Власник notifier відповідає за звільнення ресурсів.',
  ),
];

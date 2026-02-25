///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsRu = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ru,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ru>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final TranslationsCoreRu core = TranslationsCoreRu.internal(_root);
	late final TranslationsSubjectsRu subjects = TranslationsSubjectsRu.internal(_root);
	late final TranslationsQuizRu quiz = TranslationsQuizRu.internal(_root);
}

// Path: core
class TranslationsCoreRu {
	TranslationsCoreRu.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'AI-Тренажер'
	String get appTitle => 'AI-Тренажер';

	/// ru: 'Произошла непредвиденная ошибка.'
	String get unexpectedError => 'Произошла непредвиденная ошибка.';

	/// ru: 'Нет подключения к интернету.'
	String get noInternet => 'Нет подключения к интернету.';

	/// ru: 'Повторить'
	String get retry => 'Повторить';
}

// Path: subjects
class TranslationsSubjectsRu {
	TranslationsSubjectsRu.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Библиотека предметов'
	String get screenTitle => 'Библиотека предметов';

	/// ru: 'Нет подключения к интернету, данные берутся из кэша'
	String get offlineBanner => 'Нет подключения к интернету, данные берутся из кэша';

	/// ru: 'Ошибка загрузки'
	String get loadError => 'Ошибка загрузки';

	/// ru: 'Тренажер с квизами'
	String get cardSubtitle => 'Тренажер с квизами';
}

// Path: quiz
class TranslationsQuizRu {
	TranslationsQuizRu.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// ru: 'Тренажер'
	String get screenTitle => 'Тренажер';

	/// ru: 'Ошибка загрузки квиза'
	String get loadError => 'Ошибка загрузки квиза';

	/// ru: 'Поздравляем!'
	String get congratsTitle => 'Поздравляем!';

	/// ru: 'Вы прошли тренажер. Правильных ответов: $correct из $total.'
	String congratsBody({required Object correct, required Object total}) => 'Вы прошли тренажер.\nПравильных ответов: ${correct} из ${total}.';

	/// ru: 'Вернуться к предметам'
	String get backToSubjects => 'Вернуться к предметам';

	/// ru: 'Пройти ещё раз'
	String get retry => 'Пройти ещё раз';

	/// ru: 'Нет доступных вопросов'
	String get noQuestions => 'Нет доступных вопросов';

	/// ru: 'Нет подключения к интернету, вопросы загружены из кэша'
	String get offlineBanner => 'Нет подключения к интернету, вопросы загружены из кэша';

	/// ru: 'Вопрос $index из $total'
	String questionCounter({required Object index, required Object total}) => 'Вопрос ${index} из ${total}';

	/// ru: 'Подсказка ИИ'
	String get hintButton => 'Подсказка ИИ';

	/// ru: 'Не удалось получить подсказку. Попробуйте ещё раз.'
	String get hintError => 'Не удалось получить подсказку. Попробуйте ещё раз.';
}

/// The flat map containing all translations for locale <ru>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'core.appTitle' => 'AI-Тренажер',
			'core.unexpectedError' => 'Произошла непредвиденная ошибка.',
			'core.noInternet' => 'Нет подключения к интернету.',
			'core.retry' => 'Повторить',
			'subjects.screenTitle' => 'Библиотека предметов',
			'subjects.offlineBanner' => 'Нет подключения к интернету, данные берутся из кэша',
			'subjects.loadError' => 'Ошибка загрузки',
			'subjects.cardSubtitle' => 'Тренажер с квизами',
			'quiz.screenTitle' => 'Тренажер',
			'quiz.loadError' => 'Ошибка загрузки квиза',
			'quiz.congratsTitle' => 'Поздравляем!',
			'quiz.congratsBody' => ({required Object correct, required Object total}) => 'Вы прошли тренажер.\nПравильных ответов: ${correct} из ${total}.',
			'quiz.backToSubjects' => 'Вернуться к предметам',
			'quiz.retry' => 'Пройти ещё раз',
			'quiz.noQuestions' => 'Нет доступных вопросов',
			'quiz.offlineBanner' => 'Нет подключения к интернету, вопросы загружены из кэша',
			'quiz.questionCounter' => ({required Object index, required Object total}) => 'Вопрос ${index} из ${total}',
			'quiz.hintButton' => 'Подсказка ИИ',
			'quiz.hintError' => 'Не удалось получить подсказку. Попробуйте ещё раз.',
			_ => null,
		};
	}
}

extends RefCounted
class_name I18n

static var _translations: Dictionary = {}


static func set_locale(locale: String) -> void:
	TranslationServer.set_locale(locale)


static func add_translation(locale: String, index: String, value: String) -> void:
	var translation: Translation
	if _translations.has(locale):
		translation = _translations[locale]
	else:
		translation = Translation.new()
		translation.locale = locale
		_translations[locale] = translation
		TranslationServer.add_translation(translation)
	translation.add_message(index, value)


static func get_translation(locale: String) -> Translation:
	return _translations.get(locale, null)


static func add_translations(locale: String, translations: Dictionary[String, String]) -> void:
	var translation: Translation
	if _translations.has(locale):
		translation = _translations[locale]
	else:
		translation = Translation.new()
		translation.locale = locale
		_translations[locale] = translation
		TranslationServer.add_translation(translation)
	for index in translations.keys():
		translation.add_message(index, translations[index])

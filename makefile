# =================================================================
# Flutter commands
# =================================================================

gen:
	@dart run build_runner build --delete-conflicting-outputs
	@flutter pub get

run:
	@flutter run lib/main.dart --dart-define-from-file=environment/development.json

run-prod:
	@flutter run lib/main.dart --dart-define-from-file=environment/production.json

clean:
	@flutter clean
	@flutter pub get

hardClean:
	@flutter clean
	@flutter pub cache clean
	@flutter pub get

build-apk:
	@flutter build apk lib/main.dart --dart-define-from-file=environment/production.json

build-appbundle:
	@flutter build appbundle lib/main.dart --dart-define-from-file=environment/production.json

build-ipa:
	@if [ -z "$(ENV)" ]; then \
		echo "ENV is not set. Use: make build-ipa ENV=development"; \
		exit 1; \
	fi; \
	flutter build ipa lib/main.dart --dart-define-from-file=environment/$(ENV).json

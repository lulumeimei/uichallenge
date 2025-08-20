SHELL := /bin/bash

# Code generation and maintenance
gen:
	flutter pub get && flutter pub run build_runner build --delete-conflicting-outputs && dart fix --apply
fix-lints:
	dart fix --apply
clean:
	flutter clean
analyze:
	flutter analyze

# Unit tests with coverage and filtered report using lcov
test-coverage:
	flutter test --coverage
	@echo "Filtering coverage with lcov..."
	lcov --remove coverage/lcov.info \
	  'lib/l10n/*' \
	  'lib/core/routes/*' \
	  'lib/core/network/*' \
	  'lib/core/dependencies_injection/*' \
	  'lib/shared/widgets/*' \
	  'lib/features/*/presentation/pages/*' \
	  'lib/features/*/presentation/widgets/*' \
	  '**/*_remote_data_source.dart' \
	  '**/*.g.dart' \
	  '**/*.freezed.dart' \
	  '**/*.config.dart' \
	  '**/*.gr.dart' \
	  -o coverage/lcov.tmp.info --ignore-errors unused
	mv coverage/lcov.tmp.info coverage/lcov.info
	@echo "Filtered coverage written to coverage/lcov.info"

# Generate HTML report from filtered lcov
coverage-html: test-coverage
	rm -rf coverage/html
	genhtml coverage/lcov.info -o coverage/html
	@echo "HTML coverage report at coverage/html/index.html"

# Integration tests
test-integration:
	@echo "Running integration tests on macOS (default)..."
	flutter test integration_test/app_test.dart -d macos

test-integration-ios-simulator:
	@echo "Running integration tests on iOS Simulator..."
	flutter test integration_test/app_test.dart -d 'iPhone 16 Pro Max'

test-integration-android:
	@echo "Running integration tests on Android Emulator..."
	flutter drive \
		--driver=test_driver/integration_test.dart \
		--target=integration_test/app_test.dart \
		-d emulator

test-integration-macos:
	@echo "Running integration tests on macOS..."
	flutter test integration_test/app_test.dart -d macos

# Build commands
build-apk:
	flutter build apk

build-ios:
	flutter build ios

build-macos:
	flutter build macos

build-web:
	flutter build web
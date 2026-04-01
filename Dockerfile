FROM ghcr.io/cirruslabs/flutter:stable

# Install Android SDK + NDK inside container
# Using API 35 (Android 15) which is the current stable target
RUN sdkmanager --install "platforms;android-35" "build-tools;35.0.0" "ndk;25.2.9519653"

WORKDIR /app
COPY . .
RUN flutter pub get

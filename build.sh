#!/usr/bin/env bash

VERSION_CODE="7"
VERSION_NAME="0.0.7"

set -euo pipefail

# Cross-platform sed -i helper for macOS and Linux
sedi() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        sed -i '' "$@"
    else
        sed -i "$@"
    fi
}

rm -rf .git/modules/src/rebase-apply
cd src
git am --whitespace=nowarn --keep-non-patch ../patches/*.patch

cp -R ../res/. app/src/main/res/
sedi 's|applicationId = "[^"]*"|applicationId = "io.github.jqssun.btremote"|' app/build.gradle.kts
sedi "s|versionCode = [0-9]\+|versionCode = $VERSION_CODE|" app/build.gradle.kts
sedi 's|versionName = "[^"]*"|versionName = "'"$VERSION_NAME"'"|' app/build.gradle.kts
sedi 's|Android TV|macOS/iOS/iPadOS/tvOS/Windows/Linux|' app/src/main/res/values*/strings.xml
sedi 's|<string name="app_name">[^<]*</string>|<string name="app_name">Bluetooth Remote</string>|' app/src/main/res/values*/strings.xml
sedi 's|const val SOURCE_CODE_LINK = "[^"]*"|const val SOURCE_CODE_LINK = "https://github.com/jqssun/android-bt-remote"|' app/src/main/java/com/atharok/btremote/common/utils/Constants.kt
sedi 's|const val WEB_SITE_LINK = "[^"]*"|const val WEB_SITE_LINK = "https://github.com/jqssun/android-bt-remote"|' app/src/main/java/com/atharok/btremote/common/utils/Constants.kt

# git reset --hard origin/HEAD && git clean -fdx




# Create a DMG file for a macOS application
# Bundle name must match CMake app_bundle_name (PretextViewAI-<version>.app).
APP_BUNDLE="${1:-PretextViewAI-1.1.0a.app}"
APP_BASE="${APP_BUNDLE%.app}"

create-dmg \
    --volname "${APP_BASE}" \
    --window-pos 200 120 \
    --window-size 800 400 \
    --icon-size 100 \
    --app-drop-link 600 185 \
    "app/${APP_BASE}.dmg" \
    "app/${APP_BUNDLE}"

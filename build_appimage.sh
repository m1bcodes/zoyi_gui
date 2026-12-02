QT_DIR=/opt/Qt/6.12.1/gcc_64/bin
QMAKE=QT_DIR/qmake

APPIMAGE_TOOLS="$HOME/appimages"
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
BUILD_DIR="$PROJECT_DIR/build/Desktop_Qt_6_12_1_Release"
APP_NAME=zoyi_gui
APP_DIR="$PROJECT_DIR/AppDir"

export PATH="$APPIMAGE_TOOLS:$QT_DIR:$PATH"

linuxdeploy-x86_64.AppImage \
    --appdir "$APP_DIR" \
    --executable "$BUILD_DIR/$APP_NAME" \
    --desktop-file "$PROJECT_DIR/packaging/$APP_NAME.desktop" \
    --icon-file "$PROJECT_DIR/packaging/$APP_NAME.png" \
    --plugin qt \
    --output appimage

rm -rf "$APP_DIR"

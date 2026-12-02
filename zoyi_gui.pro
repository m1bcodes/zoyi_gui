TEMPLATE = app
TARGET = zoyi_gui

QT += widgets serialport network
CONFIG += c++17

INCLUDEPATH += $$PWD
DEPENDPATH += $$PWD

QMAKE_CXXFLAGS += -Wall -Wextra

SOURCES += \
    main.cpp \
    $$files(core/*.cpp) \
    $$files(ui/*.cpp)

HEADERS += \
    $$files(core/*.h) \
    $$files(ui/*.h)

DISTFILES += Makefile.linux

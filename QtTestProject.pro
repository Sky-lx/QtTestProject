QT += core gui widgets

CONFIG += c++11 console
CONFIG -= app_bundle

TARGET = QtTestProject
TEMPLATE = app

SOURCES += \
    main.cpp

# MSVC 编译器配置
win32-msvc* {
    QMAKE_CXXFLAGS += /utf-8
    CONFIG += embed_manifest_exe
}

# 输出目录
DESTDIR = $$PWD/build

# 确保控制台输出
CONFIG += console

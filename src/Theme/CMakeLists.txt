qt_add_qml_module (ThemeLib
    URI ThemeLib
    VERSION 1.0

    SOURCES
        ThemeManager.cpp
        ThemeManager.hpp

    RESOURCES
        Theme.qrc
)

target_link_libraries(ThemeLib
    PRIVATE Qt6::Core
)

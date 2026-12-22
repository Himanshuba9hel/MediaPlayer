add_library ( coreLib STATIC
     LoginAuthentication.cpp
     LoginAuthentication.hpp
)

target_link_libraries (coreLib
    PRIVATE Qt6::Core
    PRIVATE Qt6::Network
)


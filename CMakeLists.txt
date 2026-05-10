cmake_minimum_required(VERSION 3.21)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_BINARY_DIR)
    message(FATAL_ERROR
        "In-source builds are not allowed. "
        "Please create a separate build directory and run cmake from there.\n"
        "To clean up, remove CMakeCache.txt and CMakeFiles/ directory.")
endif()

project(hazkey VERSION 0.2.1)
include(GNUInstallDirs)

set(CMAKE_SKIP_INSTALL_ALL_DEPENDENCY TRUE)

add_subdirectory(fcitx5-hazkey)
add_subdirectory(hazkey-server)
add_subdirectory(hazkey-settings)

set(CPACK_PACKAGE_NAME "fcitx5-hazkey")
set(CPACK_PACKAGE_VENDOR "7ka-Hiira")
set(CPACK_PACKAGE_CONTACT "https://hazkey.hiira.dev")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Hazkey input method for fcitx5")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://hazkey.hiira.dev")
set(CPACK_PACKAGE_VERSION "${PROJECT_VERSION}")
set(CPACK_PACKAGE_FILE_NAME
    "${CPACK_PACKAGE_NAME}-${CPACK_PACKAGE_VERSION}-${CMAKE_SYSTEM_NAME}-${CMAKE_SYSTEM_PROCESSOR}")
set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE")
set(CPACK_VERBATIM_VARIABLES ON)

if(UNIX AND NOT APPLE)
    set(CPACK_GENERATOR "DEB;TGZ")
    set(CPACK_PACKAGING_INSTALL_PREFIX "/")
    set(CPACK_SET_DESTDIR ON)

    set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
    set(CPACK_DEBIAN_PACKAGE_NAME "${CPACK_PACKAGE_NAME}")
    set(CPACK_DEBIAN_PACKAGE_SECTION "utils")
    set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)
    set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS_PRIVATE_DIRS
        "${CMAKE_INSTALL_FULL_LIBDIR}/hazkey;${CMAKE_INSTALL_FULL_LIBDIR}/hazkey/libllama;${CMAKE_INSTALL_FULL_LIBDIR}/hazkey/libllama/backends")
endif()

include(CPack)

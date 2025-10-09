# deps

include(FetchContent)

# glfw
find_package(glfw 3.4 QUIET)

if (NOT glfw_FOUND)
    FetchContent_Declare(
        glfw3
        GIT_REPOSITORY git@github.com:glfw/glfw.git
        GIT_TAG 7b6aead9fb88b3623e3b3725ebb42670cbe4c579
    )
    FetchContent_MakeAvailable(glfw3)

    # cmake < 3.14, depricated in favor of FetchContent_MakeAvailable

    #FetchContent_GetProperties(glfw3)
    #if (NOT glfw3_POPULATED)
    #    set(FETCHCONTENT_QUIET NO)
    #    FetchContent_Populate(glfw3)
    #    add_subdirectory(${glfw3_SOURCE_DIR} ${glfw3_BINARY_DIR})
    #endif()
endif()

# opengl
find_package(OpenGL REQUIRED)

# glad
FetchContent_Declare(
    glad
    GIT_REPOSITORY git@github.com:Dav1dde/glad.git
    GIT_TAG 73db193f853e2ee079bf3ca8a64aa2eaf6459043
)

FetchContent_GetProperties(glad)
if (NOT glad_POPULATED)
    FetchContent_MakeAvailable(glad)

    add_subdirectory("${glad_SOURCE_DIR}/cmake" glad_cmake)
    glad_add_library(glad REPRODUCIBLE EXCLUDE_FROM_ALL LOADER API gl:core=4.6)
endif()

set_target_properties(glad PROPERTIES FOLDER "deps")

# glm
FetchContent_Declare(
    glm
    GIT_REPOSITORY git@github.com:g-truc/glm.git
    GIT_TAG 0af55ccecd98d4e5a8d1fad7de25ba429d60e863
)

FetchContent_GetProperties(glm)
if (NOT glm_POPULATED)
    FetchContent_MakeAvailable(glm)
endif()

set_target_properties(glm PROPERTIES FOLDER "deps")

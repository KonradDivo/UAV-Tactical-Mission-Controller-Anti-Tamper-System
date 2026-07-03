cmake_minimum_required(VERSION 3.18)
project(UAV_Secure_System VERSION 1.0 LANGUAGES CXX)

# Force modern C++17 standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 1. SEARCH FOR THE LUA DEVELOPMENT LIBRARY
find_package(Lua REQUIRED)

# 2. DEFINE EXECUTABLE TARGET
add_executable(uav_secure_node main.cpp)

# 3. HARDENING AND ANTI-REVERSE ENGINEERING FLAGS (PASSED AS A LIST)
# -O3: Aggressive performance optimization
# -fvisibility=hidden: Hides structural symbols
# -s: Full binary stripping (removes debug/function names)
target_compile_options(uav_secure_node PRIVATE
    -O3
    -fvisibility=hidden
    -s
)

# 4. INCLUDE AND LINK LUA ENVIRONMENT
if(Lua_FOUND)
    target_include_directories(uav_secure_node PRIVATE ${LUA_INCLUDE_DIR})
    target_link_libraries(uav_secure_node PRIVATE ${LUA_LIBRARIES})
endif()

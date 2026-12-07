cmake_minimum_required(VERSION 3.22)

# Build a universal (Apple Silicon + Intel) binary on macOS by default.
# Must be set before project().
set(CMAKE_OSX_ARCHITECTURES "arm64;x86_64" CACHE STRING "macOS architectures")
set(CMAKE_OSX_DEPLOYMENT_TARGET "11.0" CACHE STRING "Minimum macOS version")

project(SimpleEQ VERSION 1.3.0 LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Link the MSVC runtime statically so end users don't need the
# Visual C++ Redistributable installed.
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")

#-------------------------------------------------------------------------------
# JUCE
#
# By default JUCE is downloaded at the pinned tag below. To build against a
# local checkout instead, configure with:
#   -DFETCHCONTENT_SOURCE_DIR_JUCE=/path/to/JUCE
#-------------------------------------------------------------------------------
include(FetchContent)
FetchContent_Declare(
    JUCE
    GIT_REPOSITORY https://github.com/juce-framework/JUCE.git
    GIT_TAG        9.0.2
    GIT_SHALLOW    TRUE
    GIT_PROGRESS   TRUE)
FetchContent_MakeAvailable(JUCE)

#-------------------------------------------------------------------------------
# Plugin
#-------------------------------------------------------------------------------
option(SIMPLEEQ_COPY_AFTER_BUILD "Install the plugin into the system plugin folder after building" OFF)

juce_add_plugin(SimpleEQ
    PRODUCT_NAME                "SimpleEQ"
    PLUGIN_NAME                 "Nick's Simple EQ"
    DESCRIPTION                 "Simple 3-band EQ with spectrum analyzer"
    VERSION                     ${PROJECT_VERSION}
    COMPANY_NAME                "Nicolas Cunderlik"
    COMPANY_WEBSITE             "https://github.com/Nicolas-Cunderlik/SimpleEqPlugin"
    COMPANY_COPYRIGHT           "Copyright (c) Nicolas Cunderlik. Licensed under AGPLv3."
    BUNDLE_ID                   com.nicolascunderlik.simpleeq

    # These two codes form the plugin's unique ID that DAWs store in project
    # files. They match the 1.x releases: do not change them, or existing
    # sessions will no longer find the plugin.
    PLUGIN_MANUFACTURER_CODE    Manu
    PLUGIN_CODE                 Yqje

    FORMATS                     VST3 AU Standalone
    VST3_CATEGORIES             Fx EQ
    AU_MAIN_TYPE                kAudioUnitType_Effect
    IS_SYNTH                    FALSE
    NEEDS_MIDI_INPUT            FALSE
    NEEDS_MIDI_OUTPUT           FALSE
    IS_MIDI_EFFECT              FALSE
    EDITOR_WANTS_KEYBOARD_FOCUS FALSE
    COPY_PLUGIN_AFTER_BUILD     ${SIMPLEEQ_COPY_AFTER_BUILD}
    NEEDS_WEB_BROWSER           FALSE
    NEEDS_CURL                  FALSE)

juce_generate_juce_header(SimpleEQ)

target_sources(SimpleEQ
    PRIVATE
        Source/EQLookAndFeel.cpp
        Source/IIRFilter.cpp
        Source/PluginEditor.cpp
        Source/PluginProcessor.cpp
        Source/ResponseCurveComponent.cpp
        Source/SpectrumVisualizerComponent.cpp)

target_include_directories(SimpleEQ PRIVATE Source)

target_compile_definitions(SimpleEQ
    PUBLIC
        DONT_SET_USING_JUCE_NAMESPACE=1  # Code uses explicit juce:: qualification
        JUCE_WEB_BROWSER=0
        JUCE_USE_CURL=0
        JUCE_VST3_CAN_REPLACE_VST2=0)

target_link_libraries(SimpleEQ
    PRIVATE
        juce::juce_audio_utils
        juce::juce_dsp
    PUBLIC
        juce::juce_recommended_config_flags
        juce::juce_recommended_lto_flags
        juce::juce_recommended_warning_flags)

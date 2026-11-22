# smooth tools

function(smooth_add_tool target)
	add_executable(${target} WIN32 ${ARGN})
	smooth_configure_target(${target})
	set_target_properties(${target} PROPERTIES FOLDER tools)
	target_link_libraries(${target} PRIVATE smooth)
endfunction()

smooth_add_tool(designer
	designer/designer.cpp
	designer/edit_component.cpp)

smooth_add_tool(pciffman
	pciffmanager/main.cpp)

set(translator_sources
	translator/infoitem.cpp
	translator/section.cpp
	translator/stringitem.cpp
	translator/translator.cpp)

smooth_add_tool(translator ${translator_sources})

if(WIN32)
	smooth_add_resources(translator translator/resources.rc translator/binary/icon.ico)
endif()

# Installed as smooth-translator, see below.
if(NOT WIN32)
	set_target_properties(translator PROPERTIES OUTPUT_NAME smooth-translator)
	install(TARGETS translator RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
endif()

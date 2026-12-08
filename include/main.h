#ifndef FENSTER_MAIN_H
#define FENSTER_MAIN_H

#include <lua.h>

#if defined(_WIN32) && !FENSTER_HOST_HOOKS
#define FENSTER_EXPORT __declspec(dllexport)
#else
#define FENSTER_EXPORT extern
#endif

#ifdef __cplusplus
extern "C" {
#endif

FENSTER_EXPORT int luaopen_fenster(lua_State *L);

#ifdef __cplusplus
}
#endif

#endif  // FENSTER_MAIN_H

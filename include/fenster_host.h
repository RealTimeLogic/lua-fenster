/* Optional embedding hooks for a Lua host which serializes script execution.
 * before/after are called in pairs around a native wait with no Lua API access.
 * The host drains deferred window destruction on the UI thread after Lua closes.
 * All window operations and the deferred list are serialized by the host lock. */
#ifndef LUA_FENSTER_HOST_H
#define LUA_FENSTER_HOST_H
int fenster_host_is_ui_thread(void);
void fenster_host_before_wait(void);
void fenster_host_after_wait(void);
void fenster_drain_closed_windows(void);
#endif

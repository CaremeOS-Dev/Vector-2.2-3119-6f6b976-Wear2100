#pragma once

namespace vector::native::module {

/**
 * @brief Recognises an abort in system_server and says where it came from.
 *
 * Installed just before the framework is injected, and only in system_server. Everything in the
 * 7.1 port that could abort - lsplant's ART hooking, the JNI table swap, bionic's heap checks -
 * does so with no Java stack trace, no tombstone on this ROM, and (in the v7 logs) not one line
 * in logcat: the process simply disappears 130ms into bootstrap and the boot goes with it.
 *
 * Only SIGABRT is taken. SIGSEGV and SIGBUS are deliberately left alone: ART's fault manager
 * installs its own handlers on both to implement implicit null checks and read barriers, and
 * replacing those would turn a Java NullPointerException into a dead system_server.
 *
 * The handler logs the faulting thread, the signal, the program counter resolved against
 * /proc/self/maps, and a crude scan of the faulting stack for return addresses inside known
 * modules. It then restores the default disposition and re-raises, so debuggerd still gets its
 * chance and behaviour is unchanged apart from a line in the log.
 */
void InstallAbortWatcher();

}  // namespace vector::native::module

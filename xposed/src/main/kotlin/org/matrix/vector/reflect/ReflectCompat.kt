package org.matrix.vector.reflect

import java.lang.reflect.AccessibleObject
import java.lang.reflect.Constructor
import java.lang.reflect.Field
import java.lang.reflect.Member
import java.lang.reflect.Method

/**
 * The parts of `java.lang.reflect.Executable` the framework actually used, re-expressed over its
 * parent [AccessibleObject].
 *
 * <p>`Executable` was introduced in API 26 as the shared supertype of `Method` and `Constructor`;
 * on Android 7.1 those two classes have no common supertype below `AccessibleObject`, and a class
 * whose signatures mention `Executable` cannot even be loaded there. Everything the framework did
 * through `Executable` is a `Method`-or-`Constructor` question, so the accessors below dispatch on
 * the concrete type. They are deliberately named after the `Executable` members they replace, so a
 * call site that read `executable.parameterTypes` still reads the same.</p>
 *
 * <p>Note that [AccessibleObject] is also the supertype of [Field], which is not an executable.
 * [isExecutable] is what call sites should test when the old code said `instanceof Executable`.</p>
 */
val AccessibleObject.isExecutable: Boolean
    get() = this is Method || this is Constructor<*>

val AccessibleObject.parameterTypes: Array<Class<*>>
    get() =
        when (this) {
            is Method -> (this as Method).parameterTypes
            is Constructor<*> -> (this as Constructor<*>).parameterTypes
            else -> emptyArray()
        }

val AccessibleObject.parameterCount: Int
    get() = parameterTypes.size

val AccessibleObject.returnType: Class<*>
    get() = (this as? Method)?.returnType ?: Void.TYPE

val AccessibleObject.exceptionTypes: Array<Class<*>>
    get() =
        when (this) {
            is Method -> (this as Method).exceptionTypes
            is Constructor<*> -> (this as Constructor<*>).exceptionTypes
            else -> emptyArray()
        }

val AccessibleObject.isVarArgs: Boolean
    get() =
        when (this) {
            is Method -> (this as Method).isVarArgs
            is Constructor<*> -> (this as Constructor<*>).isVarArgs
            else -> false
        }

val AccessibleObject.declaringClass: Class<*>
    get() = (this as Member).declaringClass

val AccessibleObject.modifiers: Int
    get() = (this as Member).modifiers

/**
 * `Method.getName()` or the `<init>` / `<clinit>` spelling `Constructor` has no name for. Matches
 * what `Executable` handed back for either.
 */
val AccessibleObject.executableName: String
    get() =
        when (this) {
            is Method -> name
            is Constructor<*> -> "<init>"
            else -> (this as? Member)?.name ?: ""
        }

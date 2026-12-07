"""Identifier bawaan JavaScript/Rhino yang bukan API CTJS (rencana proyek bagian 7).

Identifier di sini tidak menghasilkan `class_ref`, dan akses member padanya tidak menghasilkan `call`.
Global CTJS (register, print, setTimeout, ...) TIDAK ada di sini: itu fakta global/1 di KB.
"""

# ECMAScript global objects (ES2023) + nilai/fungsi global.
ECMASCRIPT_GLOBALS = frozenset("""
globalThis Infinity NaN undefined eval isFinite isNaN parseFloat parseInt
decodeURI decodeURIComponent encodeURI encodeURIComponent escape unescape
Object Function Boolean Symbol Error AggregateError EvalError RangeError ReferenceError SyntaxError
TypeError URIError Number BigInt Math Date String RegExp Array Int8Array Uint8Array Uint8ClampedArray
Int16Array Uint16Array Int32Array Uint32Array Float32Array Float64Array BigInt64Array BigUint64Array
Map Set WeakMap WeakSet WeakRef FinalizationRegistry ArrayBuffer SharedArrayBuffer DataView Atomics JSON
Promise Proxy Reflect Intl arguments
""".split())

# Global lain yang umum di lingkungan skrip (bukan API CTJS; console juga didefinisikan CTJS, lihat global/1).
HOST_GLOBALS = frozenset("""
console require module exports
importPackage importClass JavaImporter JavaAdapter Continuation Iterator StopIteration XML XMLList Namespace QName
""".split())

# Akar paket Java di Rhino: akses lewat ini adalah java_access (rencana proyek bagian 7), bukan API CTJS.
JAVA_ROOTS = frozenset({"Packages", "java", "javax", "net", "com", "org", "edu", "jdk", "sun"})

JS_BUILTINS = ECMASCRIPT_GLOBALS | HOST_GLOBALS

# Member yang dimiliki semua objek Java/JS (java.lang.Object, Object.prototype). Tidak dicatat sebagai
# `call` karena tidak ada di source CTJS; tanpa ini R6 akan memberi UNSUPPORTED pada `item.toString()`
# (lihat pertanyaan terbuka T11/T20 di docs/PROGRESS.md).
UNIVERSAL_MEMBERS = frozenset({
    "toString", "equals", "hashCode", "getClass", "class", "wait", "notify", "notifyAll",
    "valueOf", "toLocaleString", "hasOwnProperty", "isPrototypeOf", "propertyIsEnumerable", "constructor",
})

# Package `debug.trace`

[Home](README.md) · [Packages](Packages.md)

## Files

- [src/debug/trace.ml](File-src-debug-trace-ml-1882382678.md)

## Symbols

- [`debug.trace._add`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-add-function-add-t-tid-handle-src-debug-trace-ml-205492956) — function
- [`debug.trace._context`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-context-function-context-t-write-src-debug-trace-ml-359553640) — function
- [`debug.trace._copyIn`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-copyin-extern-function-copyin-dst-as-ptr-src-as-bytes-n-as-u64-from-kernel32-dll-symbol-rtlmovememory-returns-void-src-debug-trace-ml-1557379062) — extern_function
- [`debug.trace._copyOut`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-copyout-extern-function-copyout-dst-as-bytes-src-as-ptr-n-as-u64-from-kernel32-dll-symbol-rtlmovememory-returns-void-src-debug-trace-ml-1954747838) — extern_function
- [`debug.trace._require`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-require-function-require-ok-src-debug-trace-ml-1854731233) — function
- [`debug.trace._select`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-select-function-select-t-tid-src-debug-trace-ml-1143309748) — function
- [`debug.trace._wait`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-wait-function-wait-t-src-debug-trace-ml-633335825) — function
- [`debug.trace.close`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-close-function-close-t-src-debug-trace-ml-1436261513) — function
- [`debug.trace.ContinueDebugEvent`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-continuedebugevent-extern-function-continuedebugevent-pid-as-u32-tid-as-u32-status-as-u32-from-kernel32-dll-returns-bool-src-debug-trace-ml-1179529447) — extern_function
- [`debug.trace.GetLastError`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-getlasterror-extern-function-getlasterror-from-kernel32-dll-returns-u32-src-debug-trace-ml-1686845381) — extern_function
- [`debug.trace.GetThreadContext`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-getthreadcontext-extern-function-getthreadcontext-thread-as-ptr-context-as-ptr-from-kernel32-dll-returns-bool-src-debug-trace-ml-240750366) — extern_function
- [`debug.trace.LocalAlloc`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-localalloc-extern-function-localalloc-flags-as-int-size-as-u64-from-kernel32-dll-returns-ptr-src-debug-trace-ml-156162159) — extern_function
- [`debug.trace.LocalFree`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-localfree-extern-function-localfree-mem-as-ptr-from-kernel32-dll-returns-ptr-src-debug-trace-ml-602212040) — extern_function
- [`debug.trace.ReadProcessMemory`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-readprocessmemory-extern-function-readprocessmemory-process-as-ptr-address-as-ptr-data-as-bytes-size-as-u64-count-as-ptr-from-kernel32-dll-returns-bool-src-debug-trace-ml-1274756730) — extern_function
- [`debug.trace.resume`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-resume-function-resume-t-sites-stepping-src-debug-trace-ml-918043585) — function
- [`debug.trace.returnPC`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-returnpc-function-returnpc-t-address-src-debug-trace-ml-1564241763) — function
- [`debug.trace.SetThreadContext`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-setthreadcontext-extern-function-setthreadcontext-thread-as-ptr-context-as-ptr-from-kernel32-dll-returns-bool-src-debug-trace-ml-2028935822) — extern_function
- [`debug.trace.start`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-start-function-start-state-output-args-image-src-debug-trace-ml-645232205) — function
- [`debug.trace.Target`](Type-debug-trace-target-1564971814.md) — struct
- [`debug.trace.wait`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-wait-function-wait-t-state-src-debug-trace-ml-1662708742) — function
- [`debug.trace.WaitForDebugEvent`](File-src-debug-trace-ml-1882382678.md#extern_function-extern-function-debug-trace-waitfordebugevent-extern-function-waitfordebugevent-data-as-bytes-timeout-as-u32-from-kernel32-dll-returns-bool-src-debug-trace-ml-1072309959) — extern_function
- [`debug.trace.Worker`](Type-debug-trace-worker-443236777.md) — struct

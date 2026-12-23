# Package `platform.child`

[Home](README.md) · [Packages](Packages.md)

## Files

- [src/platform/child.ml](File-src-platform-child-ml-513694659.md)

## Symbols

- [`platform.child._quote`](File-src-platform-child-ml-513694659.md#function-function-platform-child-quote-function-quote-arg-src-platform-child-ml-938914267) — function
- [`platform.child._start`](File-src-platform-child-ml-513694659.md#function-function-platform-child-start-function-start-dir-exe-args-sharedgroup-debugchild-false-src-platform-child-ml-1404433126) — function
- [`platform.child.AssignProcessToJobObject`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-assignprocesstojobobject-extern-function-assignprocesstojobobject-job-as-ptr-process-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-1111082085) — extern_function
- [`platform.child.close`](File-src-platform-child-ml-513694659.md#function-function-platform-child-close-function-close-job-src-platform-child-ml-1509066138) — function
- [`platform.child.CloseHandle`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-closehandle-extern-function-closehandle-h-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-423470275) — extern_function
- [`platform.child.CreateJobObjectW`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-createjobobjectw-extern-function-createjobobjectw-attr-as-ptr-name-as-ptr-from-kernel32-dll-returns-ptr-src-platform-child-ml-1927894545) — extern_function
- [`platform.child.CreatePipe`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-createpipe-extern-function-createpipe-reader-as-bytes-writer-as-bytes-sa-as-bytes-size-as-int-from-kernel32-dll-returns-bool-src-platform-child-ml-492047658) — extern_function
- [`platform.child.CreateProcessW`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-createprocessw-extern-function-createprocessw-app-as-ptr-command-as-wstr-pa-as-ptr-ta-as-ptr-inherit-as-bool-flags-as-int-env-as-ptr-cwd-as-wstr-si-as-bytes-pi-as-bytes-from-kernel32-dll-returns-bool-src-platform-child-ml-1965547944) — extern_function
- [`platform.child.GetExitCodeProcess`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-getexitcodeprocess-extern-function-getexitcodeprocess-h-as-ptr-code-as-bytes-from-kernel32-dll-returns-bool-src-platform-child-ml-1718439737) — extern_function
- [`platform.child.Job`](Type-platform-child-job-1677071687.md) — struct
- [`platform.child.PeekNamedPipe`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-peeknamedpipe-extern-function-peeknamedpipe-h-as-ptr-data-as-ptr-size-as-int-got-as-ptr-available-as-bytes-left-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-612928302) — extern_function
- [`platform.child.read`](File-src-platform-child-ml-513694659.md#function-function-platform-child-read-function-read-job-src-platform-child-ml-295541014) — function
- [`platform.child.ReadFile`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-readfile-extern-function-readfile-h-as-ptr-data-as-bytes-size-as-int-got-as-bytes-overlapped-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-297463285) — extern_function
- [`platform.child.ResumeThread`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-resumethread-extern-function-resumethread-thread-as-ptr-from-kernel32-dll-returns-u32-src-platform-child-ml-1757839099) — extern_function
- [`platform.child.SetHandleInformation`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-sethandleinformation-extern-function-sethandleinformation-h-as-ptr-mask-as-int-flags-as-int-from-kernel32-dll-returns-bool-src-platform-child-ml-1419534688) — extern_function
- [`platform.child.SetInformationJobObject`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-setinformationjobobject-extern-function-setinformationjobobject-h-as-ptr-kind-as-int-info-as-bytes-size-as-int-from-kernel32-dll-returns-bool-src-platform-child-ml-1850972729) — extern_function
- [`platform.child.start`](File-src-platform-child-ml-513694659.md#function-function-platform-child-start-function-start-cwd-executable-args-sharedgroup-false-src-platform-child-ml-197790808) — function
- [`platform.child.status`](File-src-platform-child-ml-513694659.md#function-function-platform-child-status-function-status-job-src-platform-child-ml-1720025638) — function
- [`platform.child.TerminateProcess`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-terminateprocess-extern-function-terminateprocess-process-as-ptr-code-as-int-from-kernel32-dll-returns-bool-src-platform-child-ml-941862490) — extern_function
- [`platform.child.WaitForSingleObject`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-waitforsingleobject-extern-function-waitforsingleobject-h-as-ptr-timeout-as-int-from-kernel32-dll-returns-u32-src-platform-child-ml-1227765375) — extern_function
- [`platform.child.write`](File-src-platform-child-ml-513694659.md#function-function-platform-child-write-function-write-job-text-src-platform-child-ml-2013436289) — function
- [`platform.child.WriteFile`](File-src-platform-child-ml-513694659.md#extern_function-extern-function-platform-child-writefile-extern-function-writefile-h-as-ptr-data-as-bytes-size-as-int-sent-as-bytes-overlapped-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-215804881) — extern_function

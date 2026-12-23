// SPDX-License-Identifier: Apache-2.0
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <glib.h>
#include <libsoup/soup.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>

typedef int64_t I;
I ide_mkdir(const char *path) { return !g_mkdir_with_parents(path, 0755); }
I ide_rmdir(const char *path) { return rmdir(path) == 0; }
const char *ide_absolute(const char *path) {
    static char *last;
    g_free(last);
    last = g_canonicalize_filename(path, NULL);
    return last;
}
I ide_mtime(const char *path) {
    struct stat s;
    if (stat(path, &s)) return -1;
    // Unix nanoseconds overflow a tagged MiniLang integer on current dates.
    return s.st_mtim.tv_sec * 1000000LL + s.st_mtim.tv_nsec / 1000;
}
I ide_reserve_private(const char *path) {
    return open(path, O_WRONLY | O_CLOEXEC | O_CREAT | O_EXCL, 0600);
}
I ide_reserve(const char *path) {
    return open(path, O_WRONLY | O_CLOEXEC | O_CREAT | O_EXCL, 0666);
}
I ide_finish(I fd, const unsigned char *data, I size) {
    while (size > 0) {
        ssize_t n = write(fd, data, size);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) { close(fd); return 0; }
        data += n;
        size -= n;
    }
    int ok = size == 0 && fsync(fd) == 0;
    return close(fd) == 0 && ok;
}
I ide_publish(const char *source, const char *path, I replace) {
    if (replace) return rename(source, path) == 0;
    if (renameat2(AT_FDCWD, source, AT_FDCWD, path, RENAME_NOREPLACE) == 0) return 1;
    // DrvFS can lack RENAME_NOREPLACE. A link publishes the complete file
    // without overwriting an existing destination, even with concurrent writers.
    if (errno != EINVAL && errno != EOPNOTSUPP && errno != ENOSYS) return 0;
    if (link(source, path) != 0) return 0;
    unlink(source);
    return 1;
}
I ide_git_sha1(const void *data, I length, void *out) {
    GChecksum *sum = g_checksum_new(G_CHECKSUM_SHA1);
    if (!sum) return 0;
    if (length) g_checksum_update(sum, data, length);
    gsize n = 20;
    g_checksum_get_digest(sum, out, &n);
    g_checksum_free(sum);
    return n == 20;
}

// Parse quoted arguments without a command shell. Only the child changes cwd.
// A separate process group keeps Stop scoped to the job and its descendants.
typedef struct { pid_t pid; int status; } Job;
Job *ide_spawn(const char *cwd, const char *command, const char *log) {
    gchar **argv = NULL;
    if (!g_shell_parse_argv(command, NULL, &argv, NULL)) return NULL;
    int fd = open(log, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0644);
    if (fd < 0) { g_strfreev(argv); return NULL; }
    gchar *binary = g_find_program_in_path(argv[0]);
    if (!binary) {
        dprintf(fd, "Executable not found: %s\n", argv[0]);
        close(fd); g_strfreev(argv); return NULL;
    }
    pid_t pid = fork();
    if (pid == 0) {
        if (setpgid(0,0) || dup2(fd,1) < 0 || dup2(fd,2) < 0) _exit(126);
        close(fd);
        int input = open("/dev/null", O_RDONLY);
        if (input >= 0) { dup2(input, 0); if (input) close(input); }
        if (!chdir(cwd)) execv(binary, argv);
        const char msg[] = "MiniIDE: launch failed (working directory or executable)\n";
        (void)!write(2, msg, sizeof msg - 1);
        _exit(126);
    }
    g_free(binary); g_strfreev(argv); close(fd);
    if (pid < 0) return NULL;
    setpgid(pid, pid);
    Job *job = g_new(Job, 1);
    *job = (Job){pid, 259};
    return job;
}
I ide_status(Job *j) {
    if (!j) return -1;
    if (j->status != 259) return j->status;
    int status;
    pid_t r = waitpid(j->pid, &status, WNOHANG);
    if (!r || (r < 0 && errno == EINTR)) return 259;
    j->status = r < 0 ? -1 : WIFEXITED(status) ? WEXITSTATUS(status) : 128 + WTERMSIG(status);
    return j->status;
}
void ide_stop(Job *j) {
    if (ide_status(j) != 259) return;
    kill(-j->pid, SIGTERM);
    g_usleep(50000);
    kill(-j->pid, SIGKILL);
    while (waitpid(j->pid, NULL, 0) < 0 && errno == EINTR) {}
    j->status = 1;
}
void ide_job_free(Job *j) { if (j) { ide_stop(j); g_free(j); } }

static gboolean allow_certificate(SoupMessage *msg, GTlsCertificate *cert,
                                  GTlsCertificateFlags flags, gpointer user) {
    return TRUE;
}
const char *ide_post(const char *url, const char *key, const char *body, I insecure, int32_t *status) {
    static char *result;
    g_clear_pointer(&result, g_free);
    *status = 0;
    if (strpbrk(key, "\r\n")) return "Invalid API key";
    SoupMessage *msg = soup_message_new("POST", url);
    if (!msg) return "Invalid provider URL";
    soup_message_add_flags(msg, SOUP_MESSAGE_NO_REDIRECT);
    if (insecure) g_signal_connect(msg, "accept-certificate", G_CALLBACK(allow_certificate), NULL);
    if (*key) {
        char *token = g_strconcat("Bearer ", key, NULL);
        soup_message_headers_replace(soup_message_get_request_headers(msg), "Authorization", token);
        g_free(token);
    }
    GBytes *payload = g_bytes_new(body, strlen(body));
    soup_message_set_request_body_from_bytes(msg, "application/json", payload);
    g_bytes_unref(payload);
    SoupSession *session = soup_session_new_with_options("timeout", 120u, NULL);
    GError *err = NULL;
    GBytes *reply = soup_session_send_and_read(session, msg, NULL, &err);
    if (reply) {
        *status = soup_message_get_status(msg);
        gsize n;
        const char *p = g_bytes_get_data(reply, &n);
        result = n ? g_utf8_make_valid(p, n) : g_strdup("");
        g_bytes_unref(reply);
    } else {
        result = g_strdup(err ? err->message : "Provider unavailable");
        g_clear_error(&err);
    }
    g_object_unref(msg);
    g_object_unref(session);
    return result;
}

// Session files are private to the desktop user. Never replace a symlink,
// a read-only source or an executable with an incorrectly permissioned file.
I ide_private_dir(const char *path) {
    struct stat st;
    if (g_mkdir_with_parents(path, 0700) || lstat(path, &st)) return 0;
    return S_ISDIR(st.st_mode) && st.st_uid == geteuid() && !(st.st_mode & 0077);
}
I ide_prepare_save(const char *temp, const char *path) {
    struct stat st;
    if (lstat(path, &st) || !S_ISREG(st.st_mode) || access(path, W_OK) || st.st_nlink != 1)
        return 0;
    return chmod(temp, st.st_mode & 0777) == 0;
}

/* NEON Trainer: schaut beim Spielstart bei GitHub nach, ob es eine neue Fassung gibt, und tauscht die vier Skripte.
 * Holt nur Dateien aus einem festen Verzeichnis und nur die vier Namen unten. Schickt nichts über den Spieler. */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <winhttp.h>
#include <bcrypt.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "vise.h"

#define PLUGIN_NUMBER 1          /* steigt, wenn eine neue Fassung auch ein neues Plugin braucht */
#define PLUGIN_VERSION "1.0"
#ifndef HOST
#define HOST L"raw.githubusercontent.com"
#define PORT INTERNET_DEFAULT_HTTPS_PORT
#define SECURE WINHTTP_FLAG_SECURE
#define BASE L"/Raicoon/NEON-Trainer/main/"
#define FIRST_WAIT 3000
#define AGAIN (30 * 60 * 1000)
#endif
#define MOST 262144

static const char *const NAMES[4] = {"neon-teile.luau", "neon-kleidung.luau", "neon-waffen.luau", "neon-trainer.luau"};
typedef struct { char version[16]; char text[400]; int plugin; int have[4]; DWORD size[4]; char sha[4][65]; } Manifest;

static HANDLE stopping, worker;
static const vise_host_api_v1 *volatile api;
static wchar_t root[MAX_PATH];

static void say(const char *text)
{
    const vise_host_api_v1 *h = api;
    char line[600];
    vise_str_view_t v;
    if (!h || !h->log) return;
    snprintf(line, sizeof line, "NEON Trainer Update: %s", text);
    v.data = line; v.len = strlen(line);
    h->log(h->ctx, VISE_LOG_INFO, v);
}

static void where(wchar_t *out, const wchar_t *dir, const char *name)
{
    _snwprintf(out, MAX_PATH, L"%ls\\%ls%hs", root, dir, name);
    out[MAX_PATH - 1] = 0;
}

static char *load(const wchar_t *path, DWORD most, DWORD *size)
{
    HANDLE f = CreateFileW(path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, NULL, OPEN_EXISTING, 0, NULL);
    LARGE_INTEGER n;
    char *data = NULL;
    DWORD got = 0;
    if (f == INVALID_HANDLE_VALUE) return NULL;
    if (GetFileSizeEx(f, &n) && n.QuadPart <= most && (data = malloc((size_t)n.QuadPart + 1)) != NULL) {
        if (!ReadFile(f, data, (DWORD)n.QuadPart, &got, NULL) || got != (DWORD)n.QuadPart) { free(data); data = NULL; }
        else { data[got] = 0; *size = got; }
    }
    CloseHandle(f);
    return data;
}

static int save(const wchar_t *path, const char *data, DWORD size)
{
    HANDLE f = CreateFileW(path, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, 0, NULL);
    DWORD put = 0;
    int ok;
    if (f == INVALID_HANDLE_VALUE) return 0;
    ok = WriteFile(f, data, size, &put, NULL) && put == size && FlushFileBuffers(f);
    CloseHandle(f);
    return ok;
}

static int swap(const wchar_t *from, const wchar_t *to)
{
    int i;
    for (i = 0; i < 20; i++) {  /* VISE liest die Datei vielleicht gerade */
        if (MoveFileExW(from, to, MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH)) return 1;
        Sleep(100);
    }
    return 0;
}

static void sha256(const char *data, DWORD size, char out[65])
{
    BCRYPT_ALG_HANDLE alg = NULL;
    BCRYPT_HASH_HANDLE hash = NULL;
    UCHAR d[32];
    int i;
    out[0] = 0;
    if (BCryptOpenAlgorithmProvider(&alg, BCRYPT_SHA256_ALGORITHM, NULL, 0) != 0) return;
    if (BCryptCreateHash(alg, &hash, NULL, 0, NULL, 0, 0) == 0) {
        if (BCryptHashData(hash, (PUCHAR)data, size, 0) == 0 && BCryptFinishHash(hash, d, 32, 0) == 0)
            for (i = 0; i < 32; i++) snprintf(out + i * 2, 3, "%02x", d[i]);
        BCryptDestroyHash(hash);
    }
    BCryptCloseAlgorithmProvider(alg, 0);
}

/* Holt eine Datei. NULL bei jedem Fehler, *status sagt dann, was GitHub geantwortet hat (0: keine Verbindung). */
static char *fetch(const char *name, DWORD most, DWORD *size, DWORD *status)
{
    wchar_t path[300];
    HINTERNET s = NULL, c = NULL, r = NULL;
    char *data = NULL;
    DWORD at = 0, n = sizeof *status;
    int ok = 0;
    *status = 0;
    _snwprintf(path, 300, L"%ls%hs", BASE, name);
    path[299] = 0;
    s = WinHttpOpen(L"NEON-Trainer", WINHTTP_ACCESS_TYPE_DEFAULT_PROXY, NULL, NULL, 0);
    if (s) { WinHttpSetTimeouts(s, 6000, 6000, 6000, 10000); c = WinHttpConnect(s, HOST, PORT, 0); }
    if (c) r = WinHttpOpenRequest(c, L"GET", path, NULL, WINHTTP_NO_REFERER, WINHTTP_DEFAULT_ACCEPT_TYPES, SECURE);
    if (r && WinHttpSendRequest(r, L"Cache-Control: no-cache", (DWORD)-1, NULL, 0, 0, 0) && WinHttpReceiveResponse(r, NULL)
        && WinHttpQueryHeaders(r, WINHTTP_QUERY_STATUS_CODE | WINHTTP_QUERY_FLAG_NUMBER, NULL, status, &n, NULL) && *status == 200
        && (data = malloc(most + 2)) != NULL) {
        for (;;) {
            DWORD got = 0;
            if (WaitForSingleObject(stopping, 0) == WAIT_OBJECT_0) break;
            if (!WinHttpReadData(r, data + at, most + 1 - at, &got)) break;
            if (got == 0) { ok = 1; break; }
            at += got;
            if (at > most) break;
        }
    }
    if (r) WinHttpCloseHandle(r);
    if (c) WinHttpCloseHandle(c);
    if (s) WinHttpCloseHandle(s);
    if (!ok) { free(data); return NULL; }
    data[at] = 0;
    *size = at;
    return data;
}

static int good_version(const char *v)
{
    int digits = 0;
    for (; *v; v++) {
        if (*v >= '0' && *v <= '9') digits++;
        else if (*v != '.') return 0;
    }
    return digits > 0;
}

static int newer(const char *a, const char *b)  /* a neuer als b */
{
    while (*a || *b) {
        long x = strtol(a, (char **)&a, 10), y = strtol(b, (char **)&b, 10);
        if (x != y) return x > y;
        if (*a == '.') a++;
        if (*b == '.') b++;
    }
    return 0;
}

static int read_manifest(char *text, Manifest *m)
{
    char *next = NULL, *line;
    int i, all = 0;
    memset(m, 0, sizeof *m);
    for (line = strtok_s(text, "\r\n", &next); line; line = strtok_s(NULL, "\r\n", &next)) {
        char name[64], sha[65];
        unsigned long size;
        if (strncmp(line, "version ", 8) == 0) snprintf(m->version, sizeof m->version, "%s", line + 8);
        else if (strncmp(line, "plugin ", 7) == 0) m->plugin = atoi(line + 7);
        else if (strncmp(line, "neu ", 4) == 0) {
            const char *p = line + 4;
            size_t k = 0;
            for (; *p && k < sizeof m->text - 5; p++)
                if ((unsigned char)*p >= 32 && *p != '"' && *p != '\\') m->text[k++] = *p;
            while (k > 0 && *p && ((unsigned char)m->text[k - 1] & 0xC0) == 0x80) k--;  /* kein halbes Zeichen */
            m->text[k] = 0;
        } else if (sscanf(line, "datei %63s %lu %64s", name, &size, sha) == 3) {
            for (i = 0; i < 4; i++)
                if (strcmp(name, NAMES[i]) == 0 && size > 0 && size <= MOST && strlen(sha) == 64) {
                    m->have[i] = 1; m->size[i] = size; memcpy(m->sha[i], sha, 65);
                }
        }
    }
    for (i = 0; i < 4; i++) all += m->have[i];
    return all == 4 && good_version(m->version);
}

static void installed(char out[16])  /* steht in der ersten Zeile des Trainers */
{
    wchar_t path[MAX_PATH];
    DWORD size;
    char *data;
    strcpy(out, "0");
    where(path, L"scripts\\", NAMES[3]);
    data = load(path, MOST, &size);
    if (data) {
        char *nl = strchr(data, '\n'), *v;
        if (nl) *nl = 0;
        v = strstr(data, "NEON Trainer ");
        if (v) {
            int k = 0;
            for (v += 13; k < 15 && ((*v >= '0' && *v <= '9') || *v == '.'); v++) out[k++] = *v;
            out[k] = 0;
            if (!good_version(out)) strcpy(out, "0");
        }
        free(data);
    }
}

/* Der Trainer fragt diese kleine Datei, VISE lädt sie bei jeder Änderung neu. */
static void tell(const char *state, const char *version, const char *text)
{
    wchar_t path[MAX_PATH], temp[MAX_PATH];
    char out[900], *old;
    DWORD size = 0;
    snprintf(out, sizeof out, "-- NEON Trainer: schreibt neon-update.asi bei jedem Spielstart neu\n"
        "vise.exports.provide(\"neon.update\", function() return \"%s\", \"%s\", \"%s\" end)\n", state, version, text);
    where(path, L"scripts\\", "neon-update.luau");
    where(temp, L"neon-update\\", "stand.tmp");
    old = load(path, 4096, &size);
    if (!(old && strcmp(old, out) == 0) && save(temp, out, (DWORD)strlen(out))) swap(temp, path);
    free(old);
}

/* Einstellungen des Trainers: was hinter "key": steht */
static int setting(const char *key, char *out, size_t most)
{
    wchar_t path[MAX_PATH];
    char mark[64], *data, *p;
    DWORD size;
    size_t k = 0;
    out[0] = 0;
    where(path, L"scripts\\.data\\", "neon-trainer.json");
    data = load(path, 1 << 20, &size);
    if (!data) return 0;
    snprintf(mark, sizeof mark, "\"%s\"", key);
    p = strstr(data, mark);
    if (p) {
        for (p += strlen(mark); *p == ' ' || *p == ':' || *p == '"'; p++) {}
        while (k < most - 1 && *p && *p != '"' && *p != ',' && *p != '}' && *p != ' ') out[k++] = *p++;
        out[k] = 0;
    }
    free(data);
    return p != NULL;
}

static int install(const Manifest *m)
{
    wchar_t path[MAX_PATH], temp[MAX_PATH], keep[MAX_PATH];
    char *data[4] = {0}, sha[65], line[120], name[80];
    int i, ok = 1, done[4] = {0}, had[4] = {0};
    for (i = 0; i < 4 && ok; i++) {
        DWORD size = 0, status = 0;
        char *old;
        where(path, L"scripts\\", NAMES[i]);
        old = load(path, MOST, &size);
        if (old) { had[i] = 1; sha256(old, size, sha); free(old); if (_stricmp(sha, m->sha[i]) == 0) continue; }
        snprintf(name, sizeof name, "scripts/%s", NAMES[i]);
        data[i] = fetch(name, MOST, &size, &status);
        if (data[i]) sha256(data[i], size, sha);
        if (!data[i] || size != m->size[i] || _stricmp(sha, m->sha[i]) != 0) {
            snprintf(line, sizeof line, "%s kam nicht richtig an (%lu)", NAMES[i], status);
            say(line);
            ok = 0;
            break;
        }
        where(temp, L"neon-update\\neu-", NAMES[i]);
        if (!save(temp, data[i], size)) { say("kann nicht auf die Platte schreiben"); ok = 0; }
    }
    for (i = 0; i < 4 && ok; i++) {  /* erst wenn alles da ist und stimmt */
        if (!data[i]) continue;
        where(path, L"scripts\\", NAMES[i]);
        where(temp, L"neon-update\\neu-", NAMES[i]);
        where(keep, L"neon-update\\alt-", NAMES[i]);
        if (had[i] && !CopyFileW(path, keep, FALSE)) ok = 0;
        else if (swap(temp, path)) done[i] = 1;
        else ok = 0;
    }
    if (!ok) {
        for (i = 0; i < 4; i++) {
            where(path, L"scripts\\", NAMES[i]);
            where(keep, L"neon-update\\alt-", NAMES[i]);
            if (done[i] && had[i]) swap(keep, path);
            where(temp, L"neon-update\\neu-", NAMES[i]);
            DeleteFileW(temp);
        }
    }
    for (i = 0; i < 4; i++) free(data[i]);
    return ok;
}

static DWORD WINAPI work(void *unused)
{
    Manifest m = {0};
    int first = 1, offer = 0;
    char mine[16], value[32], tried[32] = "", line[160];
    (void)unused;
    tell("still", "", "");
    if (WaitForSingleObject(stopping, FIRST_WAIT) == WAIT_OBJECT_0) return 0;
    for (;;) {
        ULONGLONG next;
        DWORD size = 0, status = 0;
        char *text;
        text = fetch("version.txt", 8192, &size, &status);
        installed(mine);
        if (!text) {
            snprintf(line, sizeof line, "GitHub nicht erreichbar (%lu)", status);
            if (first) { say(line); tell("offline", "", ""); }
        } else if (!read_manifest(text, &m)) {
            if (first) { say("version.txt ist nicht lesbar"); tell("offline", "", ""); }
        } else if (!newer(m.version, mine)) {
            offer = 0;
            if (first) {
                snprintf(line, sizeof line, "%s ist aktuell", mine);
                say(line);
                tell("aktuell", m.version, m.text);
            }
        } else if (m.plugin > PLUGIN_NUMBER) {
            say("die neue Fassung braucht die ZIP");
            tell("zip", m.version, m.text);
        } else {
            offer = 1;
            snprintf(line, sizeof line, "%s verfügbar, installiert ist %s", m.version, mine);
            say(line);
            tell("neu", m.version, m.text);
            /* von selbst nur beim Spielstart, später würde es mitten ins Spiel platzen */
            if (first && !(setting("updateauto", value, sizeof value) && strcmp(value, "false") == 0)) {
                if (install(&m)) { offer = 0; say("installiert"); tell("fertig", m.version, m.text); }
                else tell("fehler", m.version, m.text);
            }
        }
        free(text);
        first = 0;
        next = GetTickCount64() + AGAIN;
        while (GetTickCount64() < next) {
            if (WaitForSingleObject(stopping, 700) == WAIT_OBJECT_0) return 0;
            if (!setting("updatewunsch", value, sizeof value) || strcmp(value, m.version) != 0) { tried[0] = 0; continue; }
            if (offer && strcmp(value, tried) != 0) {
                strcpy(tried, value);
                if (install(&m)) { offer = 0; say("installiert"); tell("fertig", m.version, m.text); }
                else tell("fehler", m.version, m.text);
            }
        }
    }
}

VISE_PLUGIN_ENTRY(const vise_host_api_v1 *host, vise_plugin_info_v1 *info)
{
    static const char name[] = "NEON Trainer Update", author[] = "Raicoon";
    HMODULE self = NULL;
    wchar_t dir[MAX_PATH], *cut;
    int i;
    if (!host || !info || host->abi_major != VISE_ABI_MAJOR) return VISE_ERR_INVALID_ARG;
    info->size = sizeof *info;
    info->abi_major = VISE_ABI_MAJOR;
    info->abi_minor = 0;  /* benutzt nur das Log, läuft also auch auf älteren VISE-Versionen */
    info->name.data = name; info->name.len = sizeof name - 1;
    info->version.data = PLUGIN_VERSION; info->version.len = sizeof PLUGIN_VERSION - 1;
    info->author.data = author; info->author.len = sizeof author - 1;
    api = host;
    if (worker) return VISE_OK;
    /* bleibt geladen: der Faden darf nie in entladenem Code stehen */
    if (!GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_PIN, (LPCWSTR)&work, &self)) return VISE_OK;
    if (GetModuleFileNameW(self, root, MAX_PATH) >= MAX_PATH - 60) return VISE_OK;
    for (i = 0; i < 2; i++) if ((cut = wcsrchr(root, L'\\')) != NULL) *cut = 0;  /* plugins\neon-update.asi weg */
    _snwprintf(dir, MAX_PATH, L"%ls\\neon-update", root);
    CreateDirectoryW(dir, NULL);
    stopping = CreateEventW(NULL, TRUE, FALSE, NULL);
    if (stopping) worker = CreateThread(NULL, 0, work, NULL, 0, NULL);
    return VISE_OK;
}

VISE_PLUGIN_SHUTDOWN(const vise_host_api_v1 *host)
{
    (void)host;
    api = NULL;
    if (stopping) SetEvent(stopping);
    if (worker && WaitForSingleObject(worker, 1500) == WAIT_OBJECT_0) {
        CloseHandle(worker); CloseHandle(stopping);
        worker = stopping = NULL;
    }
}

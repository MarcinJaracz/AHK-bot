#Requires AutoHotkey v2.0
#SingleInstance Force


WERSJA := "1.1.4"
URL_SKRYPTU := "https://raw.githubusercontent.com/MarcinJaracz/AHK-bot/main/Launcher.ahk"

; Wywołaj przy starcie (w tle lub przed pokazaniem GUI)
SprawdzAktualizacje()

SprawdzAktualizacje() {
    global WERSJA, URL_SKRYPTU

    try {
        whr := ComObject("WinHttp.WinHttpRequest.5.1")
        whr.SetTimeouts(5000, 5000, 8000, 8000)
        whr.Open("GET", URL_SKRYPTU "?t=" A_TickCount, true)
        whr.SetRequestHeader("Cache-Control", "no-cache")
        whr.Send()

        if !whr.WaitForResponse(8)
            return

        if (whr.Status != 200)
            return

        stream := ComObject("ADODB.Stream")
        stream.Type := 1
        stream.Open()
        stream.Write(whr.ResponseBody)
        stream.Position := 0
        stream.Type := 2
        stream.Charset := "utf-8"
        nowyKod := stream.ReadText()
        stream.Close()

        naglowek := SubStr(nowyKod, 1, 500)

        if RegExMatch(naglowek, 'WERSJA\s*:=\s*"([^"]+)"', &dopasowanie) {
            zdalnaWersja := dopasowanie[1]

            if (VerCompare(zdalnaWersja, WERSJA) > 0) {
                opisZmian := PobierzOpisOstatniegoPusha()
                if ShowUpdateAvailableDialog(zdalnaWersja, WERSJA, opisZmian)
                    ZaktualizujSkrypt(nowyKod)
            }
        }
    } catch {
        return
    }
}

DecodeJsonEscapes(str) {
    s := str
    s := StrReplace(s, "\r\n", "`n")
    s := StrReplace(s, "\n", "`n")
    s := StrReplace(s, "\r", "`n")
    s := StrReplace(s, "\t", "    ")
    s := StrReplace(s, '\"', '"')
    s := StrReplace(s, "\/", "/")
    s := StrReplace(s, "\\", "\")

    ; Dekodowanie znaków \uXXXX (np. polskie znaki z API GitHuba)
    while RegExMatch(s, "\\u([0-9A-Fa-f]{4})", &m) {
        ch := Chr(Integer("0x" m[1]))
        s := SubStr(s, 1, m.Pos - 1) . ch . SubStr(s, m.Pos + m.Len)
    }
    return s
}

FetchGithubCommits(limit := 15) {
    apiUrl := "https://api.github.com/repos/MarcinJaracz/AHK-bot/commits?per_page=" limit "&t=" A_TickCount
    wh := ComObject("WinHttp.WinHttpRequest.5.1")
    wh.SetTimeouts(4000, 4000, 7000, 7000)
    wh.Open("GET", apiUrl, false)
    wh.SetRequestHeader("Accept", "application/vnd.github+json")
    wh.SetRequestHeader("User-Agent", "SanakanBot-AHK-Updater")
    wh.Send()

    if (wh.Status != 200)
        return []

    stream := ComObject("ADODB.Stream")
    stream.Type := 1
    stream.Open()
    stream.Write(wh.ResponseBody)
    stream.Position := 0
    stream.Type := 2
    stream.Charset := "utf-8"
    jsonText := stream.ReadText()
    stream.Close()

    commits := []
    for itemObj in SplitTopLevelJsonObjects(jsonText) {
        sha := ExtractJsonStringValue(itemObj, "sha")

        commitObj := ExtractJsonObjectByKey(itemObj, "commit")
        if (commitObj = "")
            continue

        rawMsg := ExtractJsonStringValue(commitObj, "message")
        msg := Trim(DecodeJsonEscapes(rawMsg))
        if (msg = "")
            continue

        authorObj := ExtractJsonObjectByKey(commitObj, "author")
        dateStr := (authorObj != "") ? ExtractJsonStringValue(authorObj, "date") : ""
        formattedDate := ""
        if RegExMatch(dateStr, "^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2})", &d) {
            formattedDate := d[3] "." d[2] "." d[1] " " d[4] ":" d[5]
        }

        ver := FetchScriptVersionAtCommit(sha)

        commits.Push({
            sha: sha,
            version: ver,
            date: formattedDate,
            message: msg
        })
    }
    return commits
}

FetchScriptVersionAtCommit(sha) {
    static versionCache := Map()
    cleanSha := Trim(String(sha))
    if (cleanSha = "")
        return ""

    if versionCache.Has(cleanSha)
        return versionCache[cleanSha]

    rawUrl := "https://raw.githubusercontent.com/MarcinJaracz/AHK-bot/" cleanSha "/Launcher.ahk"
    try {
        wh := ComObject("WinHttp.WinHttpRequest.5.1")
        wh.SetTimeouts(3000, 3000, 5000, 5000)
        wh.Open("GET", rawUrl, false)
        wh.SetRequestHeader("User-Agent", "SanakanBot-AHK-Updater")
        wh.Send()

        if (wh.Status = 200) {
            stream := ComObject("ADODB.Stream")
            stream.Type := 1
            stream.Open()
            stream.Write(wh.ResponseBody)
            stream.Position := 0
            stream.Type := 2
            stream.Charset := "utf-8"
            txt := SubStr(stream.ReadText(), 1, 600)
            stream.Close()

            if RegExMatch(txt, 'WERSJA\s*:=\s*"([^"]+)"', &m) {
                versionCache[cleanSha] := m[1]
                return m[1]
            }
        }
    } catch {
        ; Ignorujemy błąd dla starszych commitów, w których nie było jeszcze zmiennej WERSJA
    }

    versionCache[cleanSha] := ""
    return ""
}

PobierzOpisOstatniegoPusha() {
    try {
        commits := FetchGithubCommits(1)
        if (commits.Length > 0) {
            c := commits[1]
            naglowek := (c.date != "") ? ("Ostatnia zmiana (" c.date "):`r`n") : "Co nowego:`r`n"
            return naglowek . RegExReplace(c.message, "\r?\n", "`r`n")
        }
    }
    return "Brak szczegółowego opisu zmian (nie udało się połączyć z GitHub API)."
}

ShowUpdateAvailableDialog(newVer, curVer, changelogText) {
    global iconPath

    userAccepted := false
    updGui := Gui("+AlwaysOnTop", "Dostępna aktualizacja — v" newVer)
    updGui.SetFont("s10", "Segoe UI")
    updGui.MarginX := 16
    updGui.MarginY := 14
    ApplyWindowIcon(updGui, iconPath)

    updGui.SetFont("s11 Bold", "Segoe UI")
    updGui.Add("Text", "xm ym w440", "Dostępna jest nowa wersja programu (" newVer ")")
    updGui.SetFont("s9.5 Norm", "Segoe UI")
    updGui.Add("Text", "xm y+4 w440 c555555", "Twoja obecna wersja to: " curVer)

    updGui.SetFont("s10 Bold", "Segoe UI")
    updGui.Add("Text", "xm y+12 w440", "Opis zmian z ostatniego pusha:")
    updGui.SetFont("s9.5 Norm", "Segoe UI")

    reNotes := updGui.Add("Custom", "ClassRichEdit50W xm y+6 w440 h140 +ReadOnly +VScroll -Tabstop +0x4 +0x1000 +0x0040")
    SendMessage(0x0443, 0, 0x00FBF9F7, reNotes.Hwnd)
    DllCall("SetWindowTextW", "Ptr", reNotes.Hwnd, "Str", changelogText)

    updGui.Add("Text", "xm y+12 w440", "Czy chcesz zaktualizować i zrestartować program teraz?")

    btnYes := updGui.Add("Button", "xm y+12 w215 h34 +Default", "Tak, aktualizuj")
    btnNo  := updGui.Add("Button", "x+10 yp w215 h34", "Później")

    reNotes.OnEvent("Focus", (*) => LockStaticTextBox(reNotes.Hwnd, btnYes.Hwnd))
    btnYes.OnEvent("Click", (*) => (userAccepted := true, updGui.Destroy()))
    btnNo.OnEvent("Click", (*) => updGui.Destroy())
    updGui.OnEvent("Close", (*) => updGui.Destroy())

    updGui.Show("AutoSize Center")
    FinalizeRichEditTop(reNotes.Hwnd)
    LockStaticTextBox(reNotes.Hwnd, btnYes.Hwnd)
    btnYes.Focus()
    WinWaitClose("ahk_id " updGui.Hwnd)

    return userAccepted
}

LockStaticTextBox(hwnd, fallbackFocusHwnd) {
    if !DllCall("IsWindow", "Ptr", hwnd)
        return
    DllCall("HideCaret", "Ptr", hwnd)
    SendMessage(0x00B1, -1, 0, hwnd) ; EM_SETSEL (-1, 0) - brak zaznaczenia
    if DllCall("IsWindow", "Ptr", fallbackFocusHwnd)
        DllCall("SetFocus", "Ptr", fallbackFocusHwnd)
}

ShowChangelogWindow(*) {
    global WERSJA, iconPath

    clGui := Gui("", "Changelog — Historia zmian (v" WERSJA ")")
    clGui.SetFont("s10", "Segoe UI")
    clGui.MarginX := 16
    clGui.MarginY := 14
    ApplyWindowIcon(clGui, iconPath)

    clGui.SetFont("s11 Bold", "Segoe UI")
    clGui.Add("Text", "xm ym w520", "Historia zmian w repozytorium (ostatnie aktualizacje)")
    clGui.SetFont("s9 Norm", "Segoe UI")
    txtSub := clGui.Add("Text", "xm y+4 w520 c555555", "Pobieranie listy zmian z GitHub...")

    ; Kontrolka RichEdit bez migającego kursora i bez zaznaczania tekstu
    reLog := clGui.Add("Custom", "ClassRichEdit50W xm y+10 w520 h320 +ReadOnly +VScroll -Tabstop +0x4 +0x1000 +0x0040")
    SendMessage(0x0443, 0, 0x00FBF9F7, reLog.Hwnd) ; EM_SETBKGNDCOLOR (#F7F9FB w formacie BGR)

    btnRefresh := clGui.Add("Button", "xm y+12 w160 h32", "Odśwież")
    btnClose   := clGui.Add("Button", "x+10 yp w350 h32 +Default", "Zamknij")

    ; EN_SETFOCUS (0x0100) przez OnCommand zamiast OnEvent("Focus") dla kontrolki Custom
    reLog.OnCommand(0x0100, (*) => LockStaticTextBox(reLog.Hwnd, btnClose.Hwnd))

    SetLogText(textVal) {
        DllCall("SetWindowTextW", "Ptr", reLog.Hwnd, "Str", textVal)
        FinalizeRichEditTop(reLog.Hwnd)
        LockStaticTextBox(reLog.Hwnd, btnClose.Hwnd)
    }

    RenderFormattedChangelog(commits) {
        DllCall("SetWindowTextW", "Ptr", reLog.Hwnd, "Str", "")
        cDark := 0x1E1E1E
        cBlue := 0xC06515
        cGray := 0x666666

        for idx, c in commits {
            if (idx > 1)
                AppendStyledRun(reLog.Hwnd, "`r`n`r`n", cDark)

            verLabel := (c.version != "") ? ("v" c.version) : "Aktualizacja"
            AppendStyledRun(reLog.Hwnd, verLabel, cBlue, true, false, false, false)

            if (c.date != "")
                AppendStyledRun(reLog.Hwnd, "  •  " c.date, cGray, false, false, false, false)

            msgFormatted := RegExReplace(c.message, "\r?\n", "`r`n    ")
            AppendStyledRun(reLog.Hwnd, "`r`n    " msgFormatted, cDark, false, false, false, false)
        }

        FinalizeRichEditTop(reLog.Hwnd)
        LockStaticTextBox(reLog.Hwnd, btnClose.Hwnd)
    }

    LoadLog(*) {
        btnRefresh.Enabled := false
        txtSub.Text := "Pobieranie listy zmian z GitHub..."
        SetLogText("Ładowanie historii zmian...")
        try {
            commits := FetchGithubCommits(15)
            if (commits.Length = 0) {
                SetLogText("Nie udało się pobrać listy zmian z GitHub API (brak połączenia lub limit zapytań).")
                txtSub.Text := "Błąd pobierania danych."
            } else {
                RenderFormattedChangelog(commits)
                txtSub.Text := "Aktualna zainstalowana wersja: v" WERSJA "  |  Wyświetlono ostatnich zmian: " commits.Length
            }
        } catch as err {
            SetLogText("Błąd: " err.Message)
            txtSub.Text := "Nie udało się pobrać changeloga."
        }
        btnRefresh.Enabled := true
        btnClose.Focus()
    }

    btnRefresh.OnEvent("Click", LoadLog)
    btnClose.OnEvent("Click", (*) => clGui.Destroy())
    clGui.OnEvent("Close", (*) => clGui.Destroy())

    clGui.Show("AutoSize Center")
    btnClose.Focus()
    SetTimer(LoadLog, -50)
}

global iconPath := EnsureAppIcon()
if (iconPath != "" && FileExist(iconPath)) {
    try TraySetIcon(iconPath)
}

EnsureAppIcon() {
    localIcon := A_ScriptDir "\ikona.ico"
    if FileExist(localIcon) && (FileGetSize(localIcon) > 0)
        return localIcon

    iconUrl := "https://raw.githubusercontent.com/MarcinJaracz/AHK-bot/main/ikona.ico"
    try {
        Download(iconUrl, localIcon)
        if FileExist(localIcon) && (FileGetSize(localIcon) > 0)
            return localIcon
    } catch {
        ; W razie braku internetu ignorujemy błąd — program użyje domyślnej ikony AHK
    }
    return ""
}

ApplyWindowIcon(guiObj, icoFile) {
    if (icoFile = "" || !FileExist(icoFile) || !IsObject(guiObj))
        return
    try {
        ; 0x1 = IMAGE_ICON, 0x10 = LR_LOADFROMFILE
        hIconSmall := DllCall("LoadImage", "Ptr", 0, "Str", icoFile, "UInt", 1, "Int", 16, "Int", 16, "UInt", 0x10, "Ptr")
        hIconBig   := DllCall("LoadImage", "Ptr", 0, "Str", icoFile, "UInt", 1, "Int", 32, "Int", 32, "UInt", 0x10, "Ptr")
        ; 0x0080 = WM_SETICON (0 = mała ikona w rogu okna, 1 = duża ikona na pasku zadań / Alt+Tab)
        if hIconSmall
            SendMessage(0x0080, 0, hIconSmall, guiObj.Hwnd)
        if hIconBig
            SendMessage(0x0080, 1, hIconBig, guiObj.Hwnd)
    }
}

; Sprzątanie kopii zapasowej po udanej aktualizacji
if FileExist(A_ScriptFullPath ".bak")
    try FileDelete(A_ScriptFullPath ".bak")

ZaktualizujSkrypt(nowyKod) {
    if (StrLen(nowyKod) < 100 || !InStr(nowyKod, "#Requires AutoHotkey")) {
        MsgBox("Pobrany plik aktualizacji jest niekompletny. Aktualizacja przerwana.", "Błąd", "Iconx")
        return
    }

    plikTmp := A_ScriptFullPath ".tmp"
    plikBak := A_ScriptFullPath ".bak"

    try {
        if FileExist(plikTmp)
            FileDelete(plikTmp)
        FileOpen(plikTmp, "w", "UTF-8").Write(nowyKod)
        FileCopy(A_ScriptFullPath, plikBak, true)
        FileMove(plikTmp, A_ScriptFullPath, true)

        MsgBox("Aktualizacja zakończona sukcesem! Program zostanie uruchomiony ponownie.", "Gotowe", "Iconi")
        Reload()
    } catch as err {
        MsgBox("Nie udało się zapisać aktualizacji:`n" err.Message, "Błąd", "Iconx")
    }
}


if !DllCall("LoadLibrary", "Str", "Msftedit.dll", "Ptr") {
    MsgBox("Nie udało się załadować biblioteki Msftedit.dll.", "Błąd", "Icon!")
    ExitApp()
}

; =====================================================================
; WSPÓLNA KONFIGURACJA – PLIK INI W APPDATA\ROAMING I TABELE FIGURKI
; =====================================================================

global configDir := A_AppData "\SanakanBot"
global configIniPath := configDir "\config.ini"
global tempAssetsDir := A_Temp "\SanakanBotAssets"
global defaultAvatarBorderHex := "#9B30FF"


global rawUrl := IniRead(configDir, "Expeditions", "ProfileUrl", "")
global profileUrl := StrReplace(rawUrl, "/expeditions", "/profile")

global favBtnControls := []


OpenProfileUrl(url) {
    if (url != "") {
        Run(url)
    } else {
        MsgBox("Brak adresu profilu w config.ini.", "Błąd", "Icon!")
    }
}

BuildProfilePageUrl(profileInput) {
    userId := ExtractExpeditionUserId(profileInput)
    if (userId = "")
        return ""
    return "https://alter.sanakan.pl/user/" userId "/profile"
}

EnsureConfigDir() {
    global configDir
    if !DirExist(configDir)
        DirCreate(configDir)
}

EnsureTempAssetsDir() {
    global tempAssetsDir
    if !DirExist(tempAssetsDir)
        DirCreate(tempAssetsDir)
    return tempAssetsDir
}

ReadIniInt(section, key, defaultValue) {
    global configIniPath
    EnsureConfigDir()
    try {
        raw := Trim(String(IniRead(configIniPath, section, key)))
        if RegExMatch(raw, "^-?\d+$")
            return Integer(raw)
    }
    try IniWrite(String(defaultValue), configIniPath, section, key)
    return defaultValue
}

WriteIniInt(section, key, value) {
    global configIniPath
    EnsureConfigDir()
    IniWrite(String(Integer(value)), configIniPath, section, key)
}

ReadIniStr(section, key, defaultValue) {
    global configIniPath
    EnsureConfigDir()
    try {
        val := Trim(String(IniRead(configIniPath, section, key)))
        if (val != "")
            return val
    }
    try IniWrite(defaultValue, configIniPath, section, key)
    return defaultValue
}

WriteIniStr(section, key, value) {
    global configIniPath
    EnsureConfigDir()
    IniWrite(Trim(String(value)), configIniPath, section, key)
}

ReadItemID(name, defaultValue) {
    return ReadIniInt("ItemIDs", name, defaultValue)
}

ReadExpProfileUrl() {
    return ReadIniStr("Expeditions", "ProfileUrl", "")
}

SaveExpProfileUrl(profileInput) {
    clean := Trim(profileInput)
    WriteIniStr("Expeditions", "ProfileUrl", clean)
    userId := ExtractExpeditionUserId(clean)
    if (userId != "") {
        try WriteIniInt("Expeditions", "UserId", Integer(userId))
    }
}

ReadBgExpWatch() {
    return ReadIniInt("Expeditions", "BgWatchEnabled", 1) != 0
}

SaveBgExpWatch(enabled) {
    WriteIniInt("Expeditions", "BgWatchEnabled", enabled ? 1 : 0)
}

ExtractExpeditionUserId(inputStr) {
    s := Trim(inputStr)
    if RegExMatch(s, "i)/user/(\d+)", &m)
        return m[1]
    if RegExMatch(s, "i)/api/profile/(\d+)", &m)
        return m[1]
    if RegExMatch(s, "^\d+$", &m)
        return m[0]
    if RegExMatch(s, "(\d+)", &m)
        return m[1]
    return ""
}

BuildExpeditionsUrl(profileInput) {
    userId := ExtractExpeditionUserId(profileInput)
    if (userId = "")
        return ""
    return "https://alter.sanakan.pl/user/" userId "/expeditions"
}

BuildProfileApiUrl(profileInput) {
    userId := ExtractExpeditionUserId(profileInput)
    if (userId = "")
        return ""
    return "https://alter.sanakan.pl/api/profile/" userId
}

global tortCzekoladowyID := ReadItemID("tortCzekoladowyID", 3)
global wielkaFontannaID := ReadItemID("wielkaFontannaID", 7)
global tortIlosc := ReadItemID("tortIlosc", 40)
global pierscionekID := ReadItemID("pierscionekID", 4)
global mlekoTruskawkoweID := ReadItemID("mlekoTruskawkoweID", 11)
global goracaczekoladaID := ReadItemID("goracaczekoladaID", 12)
global bukietKwiatowID := ReadItemID("bukietKwiatowID", 6)

global Qualities := ["α", "β", "γ", "Δ", "ε", "ζ", "η", "Θ", "ι", "λ", "Σ", "Ω"]
global QualityNames := Map(
    "α", "Alpha",
    "β", "Beta",
    "γ", "Gamma",
    "Δ", "Delta",
    "ε", "Epsilon",
    "ζ", "Zeta",
    "η", "Eta",
    "Θ", "Theta",
    "ι", "Jota",
    "λ", "Lambda",
    "Σ", "Sigma",
    "Ω", "Omega"
)

global PartReqPK := Map(
    "α", 130,
    "β", 300,
    "γ", 450,
    "Δ", 680,
    "ε", 850,
    "ζ", 1020,
    "η", 1190,
    "Θ", 1360,
    "ι", 1530,
    "λ", 2090,
    "Σ", 3420,
    "Ω", 5040
)

global PKMatrix := Map(
    "α", Map("α", 1.000, "β", 0.476, "γ", 0.455, "Δ", 0.435, "ε", 0.417, "ζ", 0.400, "η", 0.385, "Θ", 0.370, "ι", 0.357, "λ", 0.333, "Σ", 0.270, "Ω", 0.233),
    "β", Map("α", 1.367, "β", 1.000, "γ", 0.476, "Δ", 0.455, "ε", 0.435, "ζ", 0.417, "η", 0.400, "Θ", 0.385, "ι", 0.370, "λ", 0.345, "Σ", 0.278, "Ω", 0.238),
    "γ", Map("α", 2.028, "β", 1.514, "γ", 1.000, "Δ", 0.476, "ε", 0.455, "ζ", 0.435, "η", 0.417, "Θ", 0.400, "ι", 0.385, "λ", 0.357, "Σ", 0.286, "Ω", 0.244),
    "Δ", Map("α", 2.983, "β", 2.322, "γ", 1.661, "Δ", 1.000, "ε", 0.476, "ζ", 0.455, "η", 0.435, "Θ", 0.417, "ι", 0.400, "λ", 0.370, "Σ", 0.294, "Ω", 0.250),
    "ε", Map("α", 4.232, "β", 3.424, "γ", 2.616, "Δ", 1.808, "ε", 1.000, "ζ", 0.476, "η", 0.455, "Θ", 0.435, "ι", 0.417, "λ", 0.385, "Σ", 0.303, "Ω", 0.256),
    "ζ", Map("α", 5.775, "β", 4.820, "γ", 3.865, "Δ", 2.910, "ε", 1.955, "ζ", 1.000, "η", 0.476, "Θ", 0.455, "ι", 0.435, "λ", 0.400, "Σ", 0.313, "Ω", 0.263),
    "η", Map("α", 7.612, "β", 6.510, "γ", 5.408, "Δ", 4.306, "ε", 3.204, "ζ", 2.102, "η", 1.000, "Θ", 0.476, "ι", 0.455, "λ", 0.417, "Σ", 0.323, "Ω", 0.270),
    "Θ", Map("α", 9.743, "β", 8.494, "γ", 7.245, "Δ", 5.996, "ε", 4.747, "ζ", 3.498, "η", 2.249, "Θ", 1.000, "ι", 0.476, "λ", 0.435, "Σ", 0.333, "Ω", 0.278),
    "ι", Map("α", 12.168, "β", 10.772, "γ", 9.376, "Δ", 7.980, "ε", 6.584, "ζ", 5.188, "η", 3.792, "Θ", 2.396, "ι", 1.000, "λ", 0.455, "Σ", 0.345, "Ω", 0.286),
    "λ", Map("α", 17.900, "β", 16.210, "γ", 14.520, "Δ", 12.830, "ε", 11.140, "ζ", 9.450, "η", 7.760, "Θ", 6.070, "ι", 4.380, "λ", 1.000, "Σ", 0.370, "Ω", 0.303),
    "Σ", Map("α", 47.223, "β", 44.504, "γ", 41.785, "Δ", 39.066, "ε", 36.347, "ζ", 33.628, "η", 30.909, "Θ", 28.190, "ι", 25.471, "λ", 20.033, "Σ", 1.000, "Ω", 0.385),
    "Ω", Map("α", 83.823, "β", 80.222, "γ", 76.621, "Δ", 73.020, "ε", 69.419, "ζ", 65.818, "η", 62.217, "Θ", 58.616, "ι", 55.015, "λ", 47.813, "Σ", 22.606, "Ω", 1.000)
)

global FigureParts := [
    "Głowa",
    "Prawa ręka",
    "Lewa ręka",
    "Tułów",
    "Prawa noga",
    "Lewa noga",
    "Ciuchy"
]

; =====================================================================
; ZMIENNE STANU APLIKACJI I PROFILU / KAFELKÓW
; =====================================================================

global activeMode := ""      ; "SSS", "RESTARTER", "FIGURKA", "WYPRAWY"
global running := false
global sendCount := 0
global commands := []

global launcher := Map()
global favDrawerPinned := ReadIniInt("LauncherUI", "DrawerPinned", 0) != 0
global launcherExpanded := favDrawerPinned
global favEditMode := false
global favChannels := ["komendy-1", "komendy-2", "przygody", "komendowe-kasyno", "pojedynkownia"]
global favMaxItems := 10
global favItems := LoadFavoriteCommands()


LoadFavoriteCommands() {
    global favMaxItems, favChannels
    items := []
    Loop favMaxItems {
        idx := A_Index
        label := Trim(ReadIniStr("FavoriteCommands", "Slot" idx "_Label", ""))
        cmd := Trim(ReadIniStr("FavoriteCommands", "Slot" idx "_Cmd", ""))
        ch := SanitizeChannelName(ReadIniStr("FavoriteCommands", "Slot" idx "_Channel", favChannels[1]))
        if (ch = "")
            ch := favChannels[1]

        if (label != "" || cmd != "") {
            if (label = "")
                label := cmd
            items.Push({ label: label, cmd: cmd, channel: ch })
        }
    }

    ; Przykładowy wpis na start, gdy w INI nie ma jeszcze żadnego zapisanego przycisku
    if (items.Length = 0) {
        items.Push({ label: "hourly", cmd: "s.hourly", channel: favChannels[4] })
        items.Push({ label: "daily", cmd: "s.daily", channel: favChannels[4] })
        items.Push({ label: "karta+", cmd: "s.karta+", channel: favChannels[1] })
        items.Push({ label: "rynek (dodaj WID karty)", cmd: "s.rynek ", channel: favChannels[2] })
        items.Push({ label: "pojedynek", cmd: "s.duel", channel: favChannels[5] })
		items.Push({ label: "druty", cmd: "s.druciarstwo 8", channel: favChannels[3] })
		items.Push({ label: "przykład xyz", cmd: "s.tag empty kosz", channel: favChannels[3] })
    }
    return items
}

SaveFavoriteCommands() {
    global favMaxItems, favItems
    Loop favMaxItems {
        idx := A_Index
        if (idx <= favItems.Length) {
            it := favItems[idx]
            WriteIniStr("FavoriteCommands", "Slot" idx "_Label", it.label)
            WriteIniStr("FavoriteCommands", "Slot" idx "_Cmd", it.cmd)
            WriteIniStr("FavoriteCommands", "Slot" idx "_Channel", SanitizeChannelName(it.channel))
        } else {
            WriteIniStr("FavoriteCommands", "Slot" idx "_Label", "")
            WriteIniStr("FavoriteCommands", "Slot" idx "_Cmd", "")
            WriteIniStr("FavoriteCommands", "Slot" idx "_Channel", "")
        }
    }
}

SanitizeChannelName(channelName) {
    clean := Trim(String(channelName))
    clean := RegExReplace(clean, "^#+", "")
    return Trim(clean)
}

FindChannelIndex(choices, channelName) {
    target := StrLower(SanitizeChannelName(channelName))
    if (target = "")
        return 1
    for idx, ch in choices {
        if (StrLower(SanitizeChannelName(ch)) = target)
            return idx
    }
    return 1
}

ShowFavItemEditor(slotIndex := 0) {
    global launcherGui, favItems, favChannels, favMaxItems

    isEdit := (slotIndex >= 1 && slotIndex <= favItems.Length)
    if (!isEdit && favItems.Length >= favMaxItems) {
        MsgBox("Osiągnięto limit " favMaxItems " przycisków ulubionych.", "Limit", "Icon! Owner" launcherGui.Hwnd)
        return
    }

    curLabel := isEdit ? favItems[slotIndex].label : ""
    curCmd := isEdit ? favItems[slotIndex].cmd : ""
    curChannel := isEdit ? SanitizeChannelName(favItems[slotIndex].channel) : favChannels[1]
    if (curChannel = "")
        curChannel := favChannels[1]

    selectedIdx := FindChannelIndex(favChannels, curChannel)

    editGui := Gui("+Owner" launcherGui.Hwnd, isEdit ? "Edytuj przycisk" : "Dodaj przycisk")
    editGui.SetFont("s10", "Segoe UI")
    editGui.MarginX := 16
    editGui.MarginY := 14

    editGui.Add("Text", "xm ym w95", "Etykieta:")
    edtLabel := editGui.Add("Edit", "x+8 yp-3 w230", curLabel)
    DllCall("User32\SendMessageW", "Ptr", edtLabel.Hwnd, "UInt", 0x1501, "Ptr", 1, "Str", "np. Wyprawa")

    editGui.Add("Text", "xm y+14 w95", "Komenda:")
    edtCmd := editGui.Add("Edit", "x+8 yp-3 w230", curCmd)
    DllCall("User32\SendMessageW", "Ptr", edtCmd.Hwnd, "UInt", 0x1501, "Ptr", 1, "Str", "np. s.komenda")

    editGui.Add("Text", "xm y+14 w95", "Gdzie wysłać:")
    ddlChannel := editGui.Add("DropDownList", "x+8 yp-3 w230 Choose" selectedIdx, favChannels)

    btnSave := editGui.Add("Button", "xm y+18 w155 h32 +Default", "Zapisz")
    btnCancel := editGui.Add("Button", "x+23 yp w155 h32", "Anuluj")

    btnSave.OnEvent("Click", OnSaveFavItem)
    btnCancel.OnEvent("Click", (*) => editGui.Destroy())
    editGui.OnEvent("Close", (*) => editGui.Destroy())

    editGui.Show("AutoSize Center")
    edtLabel.Focus()

    OnSaveFavItem(*) {
        newLabel := Trim(edtLabel.Value)
        newCmd := Trim(edtCmd.Value)
        newCh := SanitizeChannelName(ddlChannel.Text)

        if (newCmd = "") {
            MsgBox("Wpisz treść komendy.", "Brak komendy", "Icon! Owner" editGui.Hwnd)
            edtCmd.Focus()
            return
        }

        if (newLabel = "")
            newLabel := newCmd

        if (newCh = "")
            newCh := favChannels[1]

        entry := { label: newLabel, cmd: newCmd, channel: newCh }
        if isEdit
            favItems[slotIndex] := entry
        else
            favItems.Push(entry)

        SaveFavoriteCommands()
        editGui.Destroy()
        RenderFavoriteButtons()
    }
}

global profileUsername := ReadIniStr("LauncherProfile", "Username", "")
global profileUrl := ReadIniStr("LauncherProfile", "profileUrl", "")
global profileAvatarUrl := ReadIniStr("LauncherProfile", "AvatarUrl", "")
global profileColorHex := NormalizeHexColor(ReadIniStr("LauncherProfile", "ColorHex", defaultAvatarBorderHex), defaultAvatarBorderHex)
global profileAvatarCachedPath := ""
global profileStats := Map(
    "KARMA", ReadIniStr("LauncherStats", "KARMA", "—"),
    "AC",    ReadIniStr("LauncherStats", "AC", "—"),
    "TC",    ReadIniStr("LauncherStats", "TC", "—"),
    "CT",    ReadIniStr("LauncherStats", "CT", "—"),
    "PC",    ReadIniStr("LauncherStats", "PC", "—"),
    "SC",    ReadIniStr("LauncherStats", "SC", "—")
)
global launcherStatsRefreshing := false

global profileApiCache := Map()
global profileApiCacheTtlMs := 30000

; Stan wypraw
global expReadyCommands := []
global expReadyCount := 0
global bgExpWatchEnabled := ReadBgExpWatch()
global bgExpChecking := false
global lastNotifiedSig := ""
global pendingExpNotify := false
global firstBgCheckDone := false

; Stan kalkulatora figurki
global ParsedItems := []
global RawInventoryText := ""
global FigInvIsPlaceholder := false
global FigInvPlaceholderText := (
    ". . .`r`n"
    "@UserName twoje przedmioty (2/3):`r`n`r`n"
    "[51] Lewa ręka figurki Δ x2`r`n"
    "[52] Lewa ręka figurki ε x13`r`n"
    "[53] Lewa ręka figurki ζ x6`r`n"
    "[54] Lewa ręka figurki η x17`r`n"
    "[55] Lewa ręka figurki Θ x20`r`n"
    "[56] Lewa ręka figurki ι x5`r`n"
    "[57] Prawa ręka figurki β x19`r`n"
    "[58] Prawa ręka figurki γ x5`r`n"
    "[59] Prawa ręka figurki Δ x19`r`n"
    ". . .`r`n"
)
global SelectedTargetQual := "β"
global FigGeneratedCommands := []
global FigCanBuildAll := false
global SkippedFigureParts := Map()
global FigStep2SkipChecks := Map()

; Zmienne dla komunikatu końcowego (tryb SSS)
global completedWid := ""
global completedTag := ""
global completedOffer := false
global completedTagEnabled := false

; Podpowiedzi (ToolTip)
global controlTooltips := Map()
global lastHoveredControlHwnd := 0

RegisterControlTooltip(ctrl, text) {
    global controlTooltips
    controlTooltips[ctrl.Hwnd] := text
}

ClearHoverTooltip() {
    global lastHoveredControlHwnd
    lastHoveredControlHwnd := 0
    ToolTip()
}

OnGuiMouseHover(wParam, lParam, msg, hwnd) {
    global controlTooltips, lastHoveredControlHwnd, launcher, wypRows

    MouseGetPos(, , &winHwnd, &ctrlHwnd, 2)

    static handCursor := DllCall("LoadCursor", "Ptr", 0, "Ptr", 32649, "Ptr")

    ; Sprawdź czy najechaliśmy na klikalny WID lub Nazwę w tabeli wypraw
    if IsObject(wypRows) {
        for _, row in wypRows {
            if (row.widUrl != "" && ctrlHwnd = row.wid.Hwnd) {
                DllCall("SetCursor", "Ptr", handCursor)
                if (ctrlHwnd != lastHoveredControlHwnd) {
                    lastHoveredControlHwnd := ctrlHwnd
                    ToolTip("Otwórz kartę na Alterze: " row.widUrl)
                }
                return true
            }
            if (row.charUrl != "" && ctrlHwnd = row.name.Hwnd) {
                DllCall("SetCursor", "Ptr", handCursor)
                if (ctrlHwnd != lastHoveredControlHwnd) {
                    lastHoveredControlHwnd := ctrlHwnd
                    ToolTip("Otwórz postać na Shinden: " row.charUrl)
                }
                return true
            }
        }
    }

    if (IsObject(launcher) && launcher.Has("avatarPic")
        && ctrlHwnd = launcher["avatarPic"].Hwnd) {

        DllCall("SetCursor", "Ptr", handCursor)

        if (ctrlHwnd != lastHoveredControlHwnd) {
            lastHoveredControlHwnd := ctrlHwnd
            ToolTip("Przejdź na altera")
        }

        return true
    }

    if (ctrlHwnd && controlTooltips.Has(ctrlHwnd)) {
        if (ctrlHwnd != lastHoveredControlHwnd) {
            lastHoveredControlHwnd := ctrlHwnd
            ToolTip(controlTooltips[ctrlHwnd])
        }
    } else if (lastHoveredControlHwnd != 0) {
        ClearHoverTooltip()
    }
}

OnMessage(0x0020, OnGuiMouseHover)


; =====================================================================
; POMOCNIKI PROFILU (/api/profile/{id}) I AVATARA W PODFOLDERZE TEMP
; =====================================================================

FormatStatNumber(val) {
    if IsObject(val)
        return "—"
    str := Trim(String(val))
    if (str = "" || str = "null")
        return "—"
    if RegExMatch(str, "^(-?\d+)(?:\.(\d+))?$", &m) {
        sign := ""
        digits := m[1]
        if SubStr(digits, 1, 1) = "-" {
            sign := "-"
            digits := SubStr(digits, 2)
        }
        grouped := ""
        len := StrLen(digits)
        pos := len
        while (pos > 0) {
            chunkLen := (pos >= 3) ? 3 : pos
            part := SubStr(digits, pos - chunkLen + 1, chunkLen)
            grouped := (grouped = "") ? part : (part " " grouped)
            pos -= chunkLen
        }
        return sign grouped
    }
    return str
}

ExtractUsernameFromProfileJson(jsonText) {
    if (Trim(String(jsonText)) = "")
        return ""

    waifuObj := ExtractJsonObjectByKey(jsonText, "waifu")
    if (waifuObj != "") {
        nick := Trim(ExtractJsonStringValue(waifuObj, "username"))
        if (nick != "")
            return nick
    }

    for _, cardKey in ["cardWithMostRestarts", "mostPowerfulCard"] {
        cardObj := ExtractJsonObjectByKey(jsonText, cardKey)
        if (cardObj != "") {
            nick := Trim(ExtractJsonStringValue(cardObj, "username"))
            if (nick != "")
                return nick
        }
    }

    galleryArr := ExtractJsonArrayByKey(jsonText, "gallery")
    if (galleryArr != "") {
        galleryObjs := SplitTopLevelJsonObjects(galleryArr)
        if (galleryObjs.Length > 0) {
            nick := Trim(ExtractJsonStringValue(galleryObjs[1], "username"))
            if (nick != "")
                return nick
        }
    }

    nick := Trim(ExtractJsonStringValue(jsonText, "username"))
    if (nick != "")
        return nick

    return ""
}

ExtractColorFromProfileJson(jsonText) {
    if (Trim(String(jsonText)) = "")
        return ""

    colorKeys := ["foregroundColor", "color", "profileColor", "accentColor", "borderColor", "userColor"]

    for _, keyName in colorKeys {
        rawVal := Trim(ExtractJsonStringValue(jsonText, keyName))
        if (rawVal != "" && StrLower(rawVal) != "null" && RegExMatch(rawVal, "^#?[0-9A-Fa-f]{6}$"))
            return NormalizeHexColor(rawVal, "")
    }

    for _, subKey in ["user", "profile", "settings", "waifu"] {
        subObj := ExtractJsonObjectByKey(jsonText, subKey)
        if (subObj != "") {
            for _, keyName in colorKeys {
                rawVal := Trim(ExtractJsonStringValue(subObj, keyName))
                if (rawVal != "" && StrLower(rawVal) != "null" && RegExMatch(rawVal, "^#?[0-9A-Fa-f]{6}$"))
                    return NormalizeHexColor(rawVal, "")
            }
        }
    }

    return ""
}

ExtractJsonStringValue(jsonText, keyName) {
    if RegExMatch(jsonText, '"' EscapeRegex(keyName) '"\s*:\s*"((?:\\.|[^"\\])*)"', &m) {
        v := m[1]
        v := StrReplace(v, '\"', '"')
        v := StrReplace(v, '\\', '\')
        v := StrReplace(v, "\/", "/")
        return v
    }
    return ""
}

ExtractJsonNumberOrStringValue(jsonText, keyName) {
    if RegExMatch(jsonText, '"' EscapeRegex(keyName) '"\s*:\s*([+-]?\d+(?:\.\d+)?)', &m)
        return m[1]
    return ExtractJsonStringValue(jsonText, keyName)
}

ParseWalletMapFromJson(jsonText) {
    walletMap := Map()
    walletObj := ExtractJsonObjectByKey(jsonText, "wallet")
    if (walletObj != "") {
        for _, key in ["AC", "TC", "CT", "PC", "SC"] {
            if RegExMatch(walletObj, 'i)"' EscapeRegex(key) '"\s*:\s*([+-]?\d+(?:\.\d+)?)', &m)
                walletMap[key] := FormatStatNumber(m[1])
        }
        pos := 1
        while RegExMatch(walletObj, '"([^"]+)"\s*:\s*([+-]?\d+(?:\.\d+)?)', &m, pos) {
            kUpper := StrUpper(Trim(m[1]))
            if !walletMap.Has(kUpper)
                walletMap[kUpper] := FormatStatNumber(m[2])
            pos := m.Pos + m.Len
        }
        return walletMap
    }

    walletArr := ExtractJsonArrayByKey(jsonText, "wallet")
    if (walletArr != "") {
        for obj in SplitTopLevelJsonObjects(walletArr) {
            curKey := StrUpper(Trim(ExtractJsonStringValue(obj, "currency")))
            if (curKey = "")
                curKey := StrUpper(Trim(ExtractJsonStringValue(obj, "type")))
            if (curKey = "")
                curKey := StrUpper(Trim(ExtractJsonStringValue(obj, "name")))
            curVal := ExtractJsonNumberOrStringValue(obj, "amount")
            if (curVal = "")
                curVal := ExtractJsonNumberOrStringValue(obj, "value")
            if (curVal = "")
                curVal := ExtractJsonNumberOrStringValue(obj, "count")
            if (curKey != "" && curVal != "")
                walletMap[curKey] := FormatStatNumber(curVal)
        }
    }
    return walletMap
}

GetFnv1a32Hex(str) {
    hash := 0x811C9DC5
    loop parse, str {
        code := Ord(A_LoopField) & 0xFF
        hash := (hash ^ code) * 0x01000193
        hash := hash & 0xFFFFFFFF
    }
    return Format("{:08X}", hash)
}

NormalizeHexColor(hexStr, fallback := "#9B30FF") {
    s := Trim(String(hexStr))
    if RegExMatch(s, "^#?([0-9A-Fa-f]{6})$", &m)
        return "#" StrUpper(m[1])
    return fallback
}

ResolveAvatarUserId() {
    global wyp
    rawInput := ""
    try {
        if IsObject(wyp) && wyp.Has("urlInput")
            rawInput := Trim(wyp["urlInput"].Value)
    }
    if (rawInput = "")
        rawInput := ReadExpProfileUrl()

    userId := ExtractExpeditionUserId(rawInput)
    if (userId != "")
        return userId

    iniUserId := ReadIniInt("Expeditions", "UserId", 0)
    return (iniUserId > 0) ? String(iniUserId) : ""
}

BuildShindenAvatarUrl(userId) {
    cleanId := Trim(String(userId))
    if !RegExMatch(cleanId, "^\d+$")
        return ""
    return "https://cdn.shinden.eu/cdn1/avatars/225x350/" cleanId ".jpg"
}

EnsureCircularAvatarCache(avatarUrl, colorHex, sizePx := 56, borderPx := 3, avatarId := "") {
    global defaultAvatarBorderHex
    colClean := NormalizeHexColor(colorHex, defaultAvatarBorderHex)
    idClean := Trim(String(avatarId))
    if (idClean = "")
        idClean := ResolveAvatarUserId()

    urlClean := BuildShindenAvatarUrl(idClean)
    if (urlClean = "")
        urlClean := Trim(String(avatarUrl))
    if (urlClean = "")
        return ""

    assetsDir := EnsureTempAssetsDir()
    cacheKey := GetFnv1a32Hex(idClean "|" urlClean "|" colClean "|" sizePx "|" borderPx)
    outPath := assetsDir "\sanakan_avatar_" idClean "_" cacheKey ".png"
    if FileExist(outPath) && (FileGetSize(outPath) > 0)
        return outPath

    rawPath := assetsDir "\sanakan_avatar_raw_" idClean "_" cacheKey ".jpg"
    psScriptPath := assetsDir "\sanakan_make_avatar_" idClean "_" cacheKey ".ps1"

    try {
        wh := ComObject("WinHttp.WinHttpRequest.5.1")
        wh.SetTimeouts(4000, 4000, 8000, 8000)
        wh.Open("GET", urlClean, false)
        wh.SetRequestHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64)")
        wh.SetRequestHeader("Referer", "https://shinden.eu/")
        wh.Send()

        if (wh.Status != 200)
            return FileExist(outPath) ? outPath : ""

        if FileExist(rawPath)
            FileDelete(rawPath)

        stream := ComObject("ADODB.Stream")
        stream.Type := 1
        stream.Open()
        stream.Write(wh.ResponseBody)
        stream.SaveToFile(rawPath, 2)
        stream.Close()

        if !FileExist(rawPath) || (FileGetSize(rawPath) = 0)
            return FileExist(outPath) ? outPath : ""

        psScript := "param([string]$InFile, [string]$OutFile, [int]$Size, [int]$Border, [string]$HexCol)`n"
            . "$ErrorActionPreference = 'Stop'`n"
            . "Add-Type -AssemblyName PresentationCore, WindowsBase`n"
            . "$uri = [Uri]::new([System.IO.Path]::GetFullPath($InFile))`n"
            . "$bmp = New-Object System.Windows.Media.Imaging.BitmapImage`n"
            . "$bmp.BeginInit()`n"
            . "$bmp.UriSource = $uri`n"
            . "$bmp.CacheOption = [System.Windows.Media.Imaging.BitmapCacheOption]::OnLoad`n"
            . "$bmp.EndInit()`n"
            . "$bmp.Freeze()`n"
            . "$hexClean = $HexCol.TrimStart('#')`n"
            . "$r = [Convert]::ToByte($hexClean.Substring(0, 2), 16)`n"
            . "$g = [Convert]::ToByte($hexClean.Substring(2, 2), 16)`n"
            . "$b = [Convert]::ToByte($hexClean.Substring(4, 2), 16)`n"
            . "$ringColor = [System.Windows.Media.Color]::FromRgb($r, $g, $b)`n"
            . "$half = $Size / 2.0`n"
            . "$innerRadius = [Math]::Max(4.0, $half - $Border)`n"
            . "$imgRect = New-Object System.Windows.Rect(0, 0, $Size, $Size)`n"
            . "$imgBrush = New-Object System.Windows.Media.ImageBrush($bmp)`n"
            . "$imgBrush.Stretch = [System.Windows.Media.Stretch]::UniformToFill`n"
            . "$clipGeo = New-Object System.Windows.Media.EllipseGeometry((New-Object System.Windows.Point($half, $half)), $innerRadius, $innerRadius)`n"
            . "$ringPen = New-Object System.Windows.Media.Pen((New-Object System.Windows.Media.SolidColorBrush($ringColor)), [double]$Border)`n"
            . "$ringPen.Freeze()`n"
            . "$dv = New-Object System.Windows.Media.DrawingVisual`n"
            . "$dc = $dv.RenderOpen()`n"
            . "$dc.PushClip($clipGeo)`n"
            . "$dc.DrawRectangle($imgBrush, $null, $imgRect)`n"
            . "$dc.Pop()`n"
            . "$dc.DrawEllipse($null, $ringPen, (New-Object System.Windows.Point($half, $half)), $innerRadius, $innerRadius)`n"
            . "$dc.Close()`n"
            . "$rtb = New-Object System.Windows.Media.Imaging.RenderTargetBitmap($Size, $Size, 96, 96, [System.Windows.Media.PixelFormats]::Pbgra32)`n"
            . "$rtb.Render($dv)`n"
            . "$enc = New-Object System.Windows.Media.Imaging.PngBitmapEncoder`n"
            . "$enc.Frames.Add([System.Windows.Media.Imaging.BitmapFrame]::Create($rtb))`n"
            . "$fs = [System.IO.File]::Open($OutFile, [System.IO.FileMode]::Create)`n"
            . "try { $enc.Save($fs) } finally { $fs.Dispose() }"

        if FileExist(psScriptPath)
            FileDelete(psScriptPath)
        FileAppend(psScript, psScriptPath, "UTF-8")

        psExe := A_WinDir . "\System32\WindowsPowerShell\v1.0\powershell.exe"
        sysnative := A_WinDir . "\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
        if (A_PtrSize = 4 && FileExist(sysnative))
            psExe := sysnative

        cmd := '"' . psExe . '" -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "'
            . psScriptPath . '" "' . rawPath . '" "' . outPath . '" ' . sizePx . ' ' . borderPx . ' "' . colClean . '"'
        RunWait(cmd, , "Hide")

        try FileDelete(rawPath)
        try FileDelete(psScriptPath)
    } catch {
        try FileDelete(rawPath)
        try FileDelete(psScriptPath)
        return FileExist(outPath) ? outPath : ""
    }

    return (FileExist(outPath) && FileGetSize(outPath) > 0) ? outPath : ""
}

ApplyLauncherHeaderAndStatsToUi() {
    global launcher, profileUsername, profileAvatarUrl, profileColorHex, profileAvatarCachedPath, profileStats, defaultAvatarBorderHex

    if !IsObject(launcher) || !launcher.Has("nickText") || !launcher.Has("greetText")
        return

    cleanNick := (Trim(profileUsername) != "") ? Trim(profileUsername) : "—"
    launcher["greetText"].Text := "Witaj"
    launcher["nickText"].Text := cleanNick

    effectiveColor := NormalizeHexColor(profileColorHex, defaultAvatarBorderHex)

    if launcher.Has("avatarPic") {
		avatarId := ResolveAvatarUserId()
		cached := EnsureCircularAvatarCache(profileAvatarUrl, effectiveColor, 56, 3, avatarId)
		if (cached != "" && cached != profileAvatarCachedPath) {
			profileAvatarCachedPath := cached
			try launcher["avatarPic"].Value := ""
			try launcher["avatarPic"].Value := cached
		}
	}

    if launcher.Has("statValueControls") {
        for _, key in ["KARMA", "AC", "TC", "CT", "PC", "SC"] {
            if launcher["statValueControls"].Has(key) {
                valText := profileStats.Has(key) ? profileStats[key] : "—"
                launcher["statValueControls"][key].Text := valText
            }
        }
    }
}

ParseProfileData(jsonText) {
    data := {
        username: ExtractUsernameFromProfileJson(jsonText),
        color: ExtractColorFromProfileJson(jsonText),
        karma: ExtractJsonNumberOrStringValue(jsonText, "karma"),
        wallet: ParseWalletMapFromJson(jsonText),
        tags: ExtractTagNamesFromJson(jsonText)
    }
    return data
}

SaveProfileDataToIni(data) {
    if (data.username != "")
        WriteIniStr("LauncherProfile", "Username", data.username)

    if (data.color != "")
        WriteIniStr("LauncherProfile", "ColorHex", data.color)

    if (data.karma != "")
        WriteIniStr("LauncherStats", "KARMA", FormatStatNumber(data.karma))

    for _, key in ["AC", "TC", "CT", "PC", "SC"] {
        if data.wallet.Has(key)
            WriteIniStr("LauncherStats", key, data.wallet[key])
    }
}

ApplyProfileData(data) {
    global profileUsername, profileColorHex, profileAvatarCachedPath, profileStats
    global defaultAvatarBorderHex

    if (data.username != "")
        profileUsername := data.username

    if (data.color != "") {
        newColor := NormalizeHexColor(data.color, defaultAvatarBorderHex)
        if (newColor != profileColorHex) {
            profileColorHex := newColor
            profileAvatarCachedPath := ""
        }
    }

    if (data.karma != "")
        profileStats["KARMA"] := FormatStatNumber(data.karma)

    for _, key in ["AC", "TC", "CT", "PC", "SC"] {
        if data.wallet.Has(key)
            profileStats[key] := data.wallet[key]
    }
}

RefreshLauncherProfileAndStats(forceAvatarRebuild := false) {
    global launcherStatsRefreshing, profileUsername, profileAvatarUrl, profileColorHex
    global profileAvatarCachedPath, profileStats, defaultAvatarBorderHex, profileUrl

    if launcherStatsRefreshing
        return
    launcherStatsRefreshing := true

    try {
        rawProfileInput := ""
        try {
            global wyp
            if IsObject(wyp) && wyp.Has("urlInput") && Trim(wyp["urlInput"].Value) != ""
                rawProfileInput := Trim(wyp["urlInput"].Value)
        }
        if (rawProfileInput = "")
            rawProfileInput := ReadExpProfileUrl()

        apiUrl := BuildProfileApiUrl(rawProfileInput)
        if (apiUrl != "") {
            try {
                profJson := FetchProfileApiJson(apiUrl, forceAvatarRebuild)
                profileData := ParseProfileData(profJson)
                ApplyProfileData(profileData)
                SaveProfileDataToIni(profileData)
            } catch {
                ; Przy błędzie API zachowujemy ostatnie poprawne dane.
            }
        }

        avatarId := ResolveAvatarUserId()
        shindenUrl := BuildShindenAvatarUrl(avatarId)
        if (shindenUrl != "") {
            profileAvatarUrl := shindenUrl
            WriteIniStr("LauncherProfile", "AvatarUrl", profileAvatarUrl)
        }

        computedProfileUrl := BuildProfilePageUrl(avatarId)
        if (computedProfileUrl != "") {
            profileUrl := computedProfileUrl
            WriteIniStr("LauncherProfile", "profileUrl", profileUrl)
        }

        if (Trim(profileColorHex) = "")
            profileColorHex := defaultAvatarBorderHex

        if forceAvatarRebuild
            profileAvatarCachedPath := ""

        ApplyLauncherHeaderAndStatsToUi()
    } finally {
        launcherStatsRefreshing := false
    }
}

; =====================================================================
; ROZWIJANY PANEL BOCZNY LAUNCHERA (PRZYCISK >> W PRAWYM DOLNYM ROGU)
; =====================================================================

InitFavoriteButtonPool() {
    global launcherGui, favBtnControls, favMaxItems, drawerY, favInnerX, favInnerW

    favBtnControls := []
    startY := drawerY + 44
    btnH := 28
    btnGap := 6
    delW := 26
    delGap := 6
    mainBtnW := Max(80, favInnerW - delW - delGap)
    delBtnX := favInnerX + mainBtnW + delGap

    Loop favMaxItems {
        idx := A_Index
        yPos := startY + (idx - 1) * (btnH + btnGap)

        launcherGui.SetFont("s9.5 Norm", "Segoe UI")
        btn := launcherGui.Add(
            "Button",
            "x" favInnerX " y" yPos " w" mainBtnW " h" btnH " Hidden",
            ""
        )
        btn.OnEvent("Click", OnFavoriteSlotClick.Bind(idx))

        launcherGui.SetFont("s10 Bold", "Segoe UI")
        delBtn := launcherGui.Add(
            "Button",
            "x" delBtnX " y" yPos " w" delW " h" btnH " Hidden",
            "-"
        )
        delBtn.OnEvent("Click", OnDeleteFavoriteSlotClick.Bind(idx))

        favBtnControls.Push({ btn: btn, delBtn: delBtn })
    }
    launcherGui.SetFont("s10 Norm", "Segoe UI")
}

RenderFavoriteButtons() {
    global launcherGui, launcher, favItems, favBtnControls, launcherExpanded, favEditMode
    global drawerX, drawerY, drawerW, drawerH, favInnerX, favInnerW, controlTooltips

    if (!IsObject(favBtnControls) || favBtnControls.Length = 0)
        InitFavoriteButtonPool()

    startY := drawerY + 44
    btnH := 28
    btnGap := 6
    delW := 26
    delGap := 6

    showDrawer := launcherExpanded ? true : false
    showDel := (showDrawer && favEditMode)

    maxRowRight := drawerX + drawerW - 10
    mainBtnW := favEditMode ? (favInnerW - delW - delGap) : favInnerW
    if (mainBtnW < 80)
        mainBtnW := 80
    delBtnX := favInnerX + mainBtnW + delGap
    if (delBtnX + delW > maxRowRight) {
        delBtnX := maxRowRight - delW
        mainBtnW := Max(60, delBtnX - delGap - favInnerX)
    }

    for idx, row in favBtnControls {
        yPos := startY + (idx - 1) * (btnH + btnGap)

        if (idx <= favItems.Length) {
            item := favItems[idx]
            chClean := SanitizeChannelName(item.channel)
            if (chClean = "")
                chClean := "komendy-1"

            row.btn.Text := item.label
            row.btn.Move(favInnerX, yPos, mainBtnW, btnH)
            row.btn.Visible := showDrawer
            RegisterControlTooltip(row.btn, item.cmd "  →  #" chClean)

            row.delBtn.Move(delBtnX, yPos, delW, btnH)
            row.delBtn.Visible := showDel
            RegisterControlTooltip(row.delBtn, "Usuń przycisk: " item.label)
        } else {
            row.btn.Visible := false
            row.delBtn.Visible := false
            if controlTooltips.Has(row.btn.Hwnd)
                controlTooltips.Delete(row.btn.Hwnd)
            if controlTooltips.Has(row.delBtn.Hwnd)
                controlTooltips.Delete(row.delBtn.Hwnd)
        }
    }

    contentBottomY := startY + Max(1, favItems.Length) * (btnH + btnGap) + 26
    if launcher.Has("favPanelBg") {
        launcher["favPanelBg"].Move(drawerX, drawerY, drawerW, Max(drawerH, contentBottomY - drawerY))
    }

    statusY := startY + Max(1, favItems.Length) * (btnH + btnGap) + 4
    if launcher.Has("favModeStatus") {
        launcher["favModeStatus"].Move(favInnerX, statusY, favInnerW, 20)
    }

    if IsObject(launcherGui) {
        try DllCall("RedrawWindow", "Ptr", launcherGui.Hwnd, "Ptr", 0, "Ptr", 0, "UInt", 0x0085)
    }
}

OnDeleteFavoriteSlotClick(slotIndex, *) {
    global favItems, favEditMode, launcher, launcherGui

    if (slotIndex < 1 || slotIndex > favItems.Length)
        return

    ClearHoverTooltip()
    item := favItems[slotIndex]
    chClean := SanitizeChannelName(item.channel)
    if (chClean = "")
        chClean := "komendy-1"

    confirm := MsgBox(
        "Czy na pewno chcesz usunąć przycisk:`n`nEtykieta: " item.label "`nKomenda: " item.cmd "`nKanał: #" chClean,
        "Potwierdź usunięcie",
        "YesNo Icon? Owner" launcherGui.Hwnd
    )
    if (confirm != "Yes")
        return

    favItems.RemoveAt(slotIndex)
    SaveFavoriteCommands()
    RenderFavoriteButtons()

    if favEditMode && launcher.Has("favModeStatus") {
        launcher["favModeStatus"].Text := "Usunięto: " item.label
    }

    if IsObject(launcherGui) {
        launcherGui.GetPos(&curX, &curY)
        launcherGui.Show("AutoSize x" curX " y" curY)
    }
}

OnFavoriteSlotClick(slotIndex, *) {
    global favEditMode, favItems, favChannels, running

    if (slotIndex < 1 || slotIndex > favItems.Length)
        return

    if favEditMode {
        ShowFavItemEditor(slotIndex)
        return
    }

    if running {
        ToolTip("Makro jest już uruchomione! (F9 aby zatrzymać)")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    item := favItems[slotIndex]
    cmdToSend := Trim(item.cmd)
    if (cmdToSend = "") {
        MsgBox("Ten przycisk nie ma przypisanej komendy.", "Brak komendy", "Icon!")
        return
    }

    chToSend := SanitizeChannelName(item.channel)
    if (chToSend = "")
        chToSend := favChannels[1]

    running := true
    SetFavoriteControlsState(false)
    ToolTip("Wysyłanie #" chToSend ": " cmdToSend)
    SetTimer(() => ToolTip(), -1500)

    try {
        SendToChannel(chToSend, cmdToSend)
    } finally {
        running := false
        SetFavoriteControlsState(true)
    }
}

SetFavoriteControlsState(enabled) {
    global launcher, favBtnControls

    if IsObject(launcher) {
        for ctrlKey in ["favPinBtn", "favEditBtn", "favAddBtn", "expandBtn"] {
            if launcher.Has(ctrlKey)
                launcher[ctrlKey].Enabled := enabled
        }
    }

    if IsObject(favBtnControls) {
        for _, row in favBtnControls {
            if IsObject(row) {
                row.btn.Enabled := enabled
                row.delBtn.Enabled := enabled
            }
        }
    }
}

OnFavAddClick(*) {
    ShowFavItemEditor(0)
}

ToggleFavDrawerPin(*) {
    global favDrawerPinned, launcher, favEditMode

    favDrawerPinned := !favDrawerPinned
    WriteIniInt("LauncherUI", "DrawerPinned", favDrawerPinned ? 1 : 0)

    if launcher.Has("favPinBtn") {
        launcher["favPinBtn"].Text := favDrawerPinned ? Chr(0xE718) : Chr(0xE77A)
        RegisterControlTooltip(
            launcher["favPinBtn"],
            favDrawerPinned ? "Odepnij panel boczny (nie będzie otwarty przy starcie)" : "Przypnij panel boczny na stałe"
        )
    }

    if launcher.Has("favModeStatus") {
        launcher["favModeStatus"].Text := favDrawerPinned ? "Panel przypięty na stałe" : "Panel odpięty"
        SetTimer(() => (launcher.Has("favModeStatus") && !favEditMode ? launcher["favModeStatus"].Text := "" : ""), -1500)
    }
}

SetLauncherDrawerVisible(visible) {
    global launcher, favEditMode

    if !IsObject(launcher)
        return

    if !visible {
        favEditMode := false
        if launcher.Has("favEditBtn")
            launcher["favEditBtn"].Text := "✎"
        if launcher.Has("favModeStatus")
            launcher["favModeStatus"].Text := ""
    }

    for ctrlKey in ["favPanelBg", "favPanelTitle", "favPinBtn", "favEditBtn", "favAddBtn", "favModeStatus"] {
        if launcher.Has(ctrlKey)
            launcher[ctrlKey].Visible := visible
    }

    RenderFavoriteButtons()

    if launcher.Has("expandBtn")
        launcher["expandBtn"].Text := visible ? Chr(0x25C4) : Chr(0x25BA)
}

ShowLauncherWindow(posOpt := "Center") {
    global launcherGui, launcherExpanded

    ApplyLauncherHeaderAndStatsToUi()
    SetLauncherDrawerVisible(launcherExpanded)
    launcherGui.Show("AutoSize " posOpt)
    SetTimer(() => RefreshLauncherProfileAndStats(false), -100)
}

ToggleLauncherDrawer(*) {
    global launcherGui, launcherExpanded

    ClearHoverTooltip()
    launcherExpanded := !launcherExpanded

    launcherGui.GetPos(&curX, &curY)
    SetLauncherDrawerVisible(launcherExpanded)
    launcherGui.Show("AutoSize x" curX " y" curY)
}

ToggleFavEditMode(*) {
    global favEditMode, launcher, launcherGui, launcherExpanded

    favEditMode := !favEditMode
    if launcher.Has("favEditBtn")
        launcher["favEditBtn"].Text := favEditMode ? "✓" : "✎"
    if launcher.Has("favModeStatus")
        launcher["favModeStatus"].Text := favEditMode ? "Tryb edycji: kliknij przycisk lub [-]" : ""

    RenderFavoriteButtons()

    if launcherExpanded && IsObject(launcherGui) {
        launcherGui.GetPos(&curX, &curY)
        launcherGui.Show("AutoSize x" curX " y" curY)
    }
}

; =====================================================================
; TWORZENIE WSZYSTKICH OKIEN (GUI)
; =====================================================================

; --- 1. OKNO GŁÓWNE (LAUNCHER) ---
global launcherGui := ""
global drawerGap := 16
global drawerW := 280
global drawerX := 18 + 376 + drawerGap
global drawerY := 16
global drawerH := 360
global favInnerX := drawerX + 12
global favInnerW := drawerW - 24

InitLauncherGui()

InitLauncherGui() {
    global launcherGui, launcher, profileAvatarUrl, profileColorHex, profileAvatarCachedPath
    global profileUsername, profileStats, WERSJA, launcherExpanded, favDrawerPinned, iconPath
    global drawerGap, drawerW, drawerX, drawerY, drawerH, favInnerX, favInnerW

    launcherGui := Gui(, "Sanakan Bot - Wybór trybu")
    launcherGui.SetFont("s10", "Segoe UI")
    launcherGui.MarginX := 18
    launcherGui.MarginY := 16

    panelW := 376
    avatarSize := 56
    headerTextW := panelW - avatarSize - 10

    borderPx := 5
    btnW := 260
    btnH := 42
    btnCenterX := 18 + (panelW - btnW) // 2

    initialAvatarPath := EnsureCircularAvatarCache(profileAvatarUrl, profileColorHex, avatarSize, 3)
    profileAvatarCachedPath := initialAvatarPath

    launcher["avatarPic"] := launcherGui.Add(
        "Picture",
        "xm ym w" avatarSize " h" avatarSize,
        initialAvatarPath
    )
    launcher["avatarPic"].GetPos(&avX, &avY)
    launcher["avatarPic"].OnEvent("Click", (*) => OpenProfileUrl(profileUrl))

    RegisterControlTooltip(launcher["avatarPic"], "Przejdź na altera")
    initialNickDisplay := (Trim(profileUsername) != "") ? Trim(profileUsername) : "—"

    launcherGui.SetFont("s14 Bold", "Segoe UI")
    launcher["greetText"] := launcherGui.Add(
        "Text",
        "x" (avX + avatarSize + 10) " y" (avY + 2) " w" headerTextW " h26",
        "Witaj"
    )

    launcher["nickText"] := launcherGui.Add(
        "Text",
        "x" (avX + avatarSize + 10) " y" (avY + 28) " w" headerTextW " h28",
        initialNickDisplay
    )

    ; --- 6 prostokątów w 2 rzędach (2 x 3) wyrównanych do szerokości przycisków (260 px) ---
    statCols := 3
    statRows := 2
    statGapX := 5
    statGapY := 5
    statW := (btnW - statGapX * (statCols - 1)) // statCols ; (260 - 10) // 3 = 83 px
    actualStatsW := statCols * statW + (statCols - 1) * statGapX ; 259 px
    statsBlockX := btnCenterX + (btnW - actualStatsW) // 2
    statH := 38
    statStartY := avY + avatarSize + 12

    statKeys := ["KARMA", "AC", "TC", "CT", "PC", "SC"]
    statTooltips := Map(
        "KARMA", "Karma z profilu",
        "AC", "Portfel: AC",
        "TC", "Portfel: TC",
        "CT", "Portfel: CT",
        "PC", "Portfel: PC",
        "SC", "Portfel: SC"
    )
    launcher["statValueControls"] := Map()

    statColors := Map(
        "KARMA", ["444444", "444444"],
        "SC", ["D6A900", "B8860B"],
        "TC", ["9B59B6", "8E44AD"],
        "AC", ["2EAD58", "218838"],
        "CT", ["E74C3C", "C0392B"],
        "PC", ["29A9D6", "168AAD"]
    )

    for idx, key in statKeys {
        colIdx := Mod(idx - 1, statCols)
        rowIdx := (idx - 1) // statCols
        boxX := statsBlockX + colIdx * (statW + statGapX)
        boxY := statStartY + rowIdx * (statH + statGapY)

        colors := statColors.Has(key) ? statColors[key] : ["CCCCCC", "555555"]
        borderColor := colors[1]
        headerColor := colors[2]

        launcherGui.Add(
            "Text",
            "x" boxX " y" boxY
            " w" statW " h" statH
            " Background" borderColor,
            ""
        )

        launcherGui.Add(
            "Text",
            "x" (boxX + 2) " y" (boxY + 2)
            " w" (statW - 4) " h" (statH - 4)
            " BackgroundF7F9FB",
            ""
        )

        launcherGui.SetFont("s7.5 Bold", "Segoe UI")
        lblCtrl := launcherGui.Add(
            "Text",
            "x" (boxX + 2) " y" (boxY + 3)
            " w" (statW - 4) " h13 Center BackgroundTrans c" headerColor,
            key
        )
        RegisterControlTooltip(lblCtrl, statTooltips[key])

        launcherGui.SetFont("s8.5 Bold", "Segoe UI")
        valStr := profileStats.Has(key) ? profileStats[key] : "—"
        valCtrl := launcherGui.Add(
            "Text",
            "x" (boxX + 2) " y" (boxY + 16)
            " w" (statW - 4) " h18 Center BackgroundTrans c1E1E1E",
            valStr
        )

        RegisterControlTooltip(valCtrl, statTooltips[key])
        launcher["statValueControls"][key] := valCtrl
    }

    totalStatsH := statRows * statH + (statRows - 1) * statGapY

    launcherGui.SetFont("s10 Norm", "Segoe UI")
    launcherGui.SetFont("Bold")
    launcherGui.Add("Text", "xm y" (statStartY + totalStatsH + 14) " w" panelW " Center", "Wybierz program do uruchomienia:")
    launcherGui.SetFont("Norm")

    resBorderImg := CreateGradientBorderImage(btnW, btnH, borderPx, "res_border")
    resFramePic := launcherGui.Add("Picture", "x" btnCenterX " y+12 w" btnW " h" btnH, resBorderImg)
    resFramePic.GetPos(&resX, &resY)
    btnOpenRestarter := launcherGui.Add(
        "Button",
        "x" (resX + borderPx) " y" (resY + borderPx) " w" (btnW - borderPx * 2) " h" (btnH - borderPx * 2),
        "Restarter"
    )
    btnOpenRestarter.OnEvent("Click", (*) => SwitchWindow("RESTARTER"))

    sssBorderImg := CreateGradientBorderImage(btnW, btnH, borderPx, "sss_border")
    sssFramePic := launcherGui.Add("Picture", "x" btnCenterX " y+10 w" btnW " h" btnH, sssBorderImg)
    sssFramePic.GetPos(&sssX, &sssY)
    btnOpenSSS := launcherGui.Add(
        "Button",
        "x" (sssX + borderPx) " y" (sssY + borderPx) " w" (btnW - borderPx * 2) " h" (btnH - borderPx * 2),
        "Ulepszenie do SSS"
    )
    btnOpenSSS.OnEvent("Click", (*) => SwitchWindow("SSS"))

    figBorderImg := CreateGradientBorderImage(btnW, btnH, borderPx, "fig_border")
    figFramePic := launcherGui.Add("Picture", "x" btnCenterX " y+10 w" btnW " h" btnH, figBorderImg)
    figFramePic.GetPos(&figX, &figY)
    btnOpenFigurka := launcherGui.Add(
        "Button",
        "x" (figX + borderPx) " y" (figY + borderPx) " w" (btnW - borderPx * 2) " h" (btnH - borderPx * 2),
        "Kalkulator figurki"
    )
    btnOpenFigurka.OnEvent("Click", (*) => SwitchWindow("FIGURKA"))

    wypBorderImg := CreateGradientBorderImage(btnW, btnH, borderPx, "wyp_border")
    wypFramePic := launcherGui.Add("Picture", "x" btnCenterX " y+10 w" btnW " h" btnH, wypBorderImg)
    wypFramePic.GetPos(&wypX, &wypY, , &wypH)
    btnOpenWyprawy := launcherGui.Add(
        "Button",
        "x" (wypX + borderPx) " y" (wypY + borderPx) " w" (btnW - borderPx * 2) " h" (btnH - borderPx * 2),
        "Wyprawy"
    )
    btnOpenWyprawy.OnEvent("Click", (*) => SwitchWindow("WYPRAWY"))

    ; --- Znak wodny z numerem wersji w lewym dolnym rogu ---
    expandBtnW := 34
    expandBtnH := 24
    expandBtnX := 18 + panelW - expandBtnW
    expandBtnY := wypY + wypH + 10

    launcherGui.SetFont("s8 Norm", "Segoe UI")
    launcher["versionWatermark"] := launcherGui.Add(
        "Text",
        "xm y" (expandBtnY + 5) " w120 h18 cB0B5BC BackgroundTrans",
        "v" WERSJA
    )
    launcherGui.SetFont("s10 Norm", "Segoe UI")

    ; --- Strzałka >> w prawym dolnym rogu głównego okna ---
    launcher["expandBtn"] := launcherGui.Add(
        "Button",
        "x" expandBtnX " y" expandBtnY " w" expandBtnW " h" expandBtnH,
        launcherExpanded ? Chr(0x25C4) : Chr(0x25BA)
    )
    RegisterControlTooltip(launcher["expandBtn"], "Rozwiń lub zwiń dodatkowy panel")
    launcher["expandBtn"].OnEvent("Click", ToggleLauncherDrawer)

    ; --- Panel rozwijany po prawej stronie z przyciskami pineski, edycji i + ---
    drawerGap := 16
    drawerW := 280
    drawerX := 18 + panelW + drawerGap
    drawerY := 16
    drawerH := (expandBtnY + expandBtnH) - drawerY
    favInnerX := drawerX + 12
    favInnerW := drawerW - 24

    launcher["favPanelBg"] := launcherGui.Add(
        "Text",
        "x" drawerX " y" drawerY " w" drawerW " h" drawerH " BackgroundF7F9FB Hidden",
        ""
    )

    miniBtnW := 26
    miniBtnH := 24
    miniGap := 5
    titleW := favInnerW - (miniBtnW * 3 + miniGap * 2 + 6)

    launcherGui.SetFont("s10.5 Bold", "Segoe UI")
    launcher["favPanelTitle"] := launcherGui.Add(
        "Text",
        "x" favInnerX " y" (drawerY + 11) " w" titleW " h22 BackgroundTrans Hidden",
        "Ulubione komendy"
    )

    pinBtnX := favInnerX + titleW + 6
    editBtnX := pinBtnX + miniBtnW + miniGap
    addBtnX := editBtnX + miniBtnW + miniGap

    launcherGui.SetFont("s10 Norm", "Segoe MDL2 Assets")
    launcher["favPinBtn"] := launcherGui.Add(
        "Button",
        "x" pinBtnX " y" (drawerY + 10) " w" miniBtnW " h" miniBtnH " Hidden",
        favDrawerPinned ? Chr(0xE718) : Chr(0xE77A)
    )
    RegisterControlTooltip(
        launcher["favPinBtn"],
        favDrawerPinned ? "Odepnij panel boczny (nie będzie otwarty przy starcie)" : "Przypnij panel boczny na stałe"
    )
    launcher["favPinBtn"].OnEvent("Click", ToggleFavDrawerPin)

    launcherGui.SetFont("s9.5 Bold", "Segoe UI")
    launcher["favEditBtn"] := launcherGui.Add(
        "Button",
        "x" editBtnX " y" (drawerY + 10) " w" miniBtnW " h" miniBtnH " Hidden",
        "✎"
    )
    RegisterControlTooltip(launcher["favEditBtn"], "Edytuj przyciski")
    launcher["favEditBtn"].OnEvent("Click", ToggleFavEditMode)

    launcher["favAddBtn"] := launcherGui.Add(
        "Button",
        "x" addBtnX " y" (drawerY + 10) " w" miniBtnW " h" miniBtnH " Hidden",
        "+"
    )
    RegisterControlTooltip(launcher["favAddBtn"], "Dodaj nowy przycisk")
    launcher["favAddBtn"].OnEvent("Click", OnFavAddClick)

    launcherGui.SetFont("s8.5 Norm", "Segoe UI")
    launcher["favModeStatus"] := launcherGui.Add(
        "Text",
        "x" favInnerX " y" (drawerY + 80) " w" favInnerW " h20 c555555 BackgroundTrans Hidden",
        ""
    )
    RenderFavoriteButtons()
    launcherGui.SetFont("s10 Norm", "Segoe UI")

    launcherGui.OnEvent("Close", (*) => ExitApp())
    ApplyWindowIcon(launcherGui, iconPath)
}

OnSSSTagChkClick(*) {
    global sss
    if (sss["tagChk"].Value = 1) {
        RefreshSSSTagsFromProfile(false)
    } else {
        sss["tagSelect"].Value := 1
    }
}

; --- 2. OKNO: ULEPSZENIE DO SSS ---
global sssGui := Gui(, "Ulepszanie kart do SSS")
sssGui.SetFont("s10", "Segoe UI")
sssGui.MenuBar := CreateSharedMenuBar()

global sss := Map()
rowTopY := 16

sssGui.Add("Text", "xm y" (rowTopY + 3), "WID karty:")
sss["widInput"] := sssGui.Add("Edit", "x+6 y" rowTopY " w92", "")
DllCall("User32\SendMessageW", "Ptr", sss["widInput"].Hwnd, "UInt", 0x1501, "Ptr", 1, "Str", "np. 2109691")

sssGui.Add("Text", "x+10 y" (rowTopY + 3), "Ranga karty:")
sss["rankList"] := sssGui.Add("DropDownList", "x+6 y" (rowTopY - 1) " w48 Choose1", ["E", "D", "C", "B", "A", "S"])

sss["tsundereChk"] := sssGui.Add("CheckBox", "xm y+16", "Zmień charakter na Tsundere")
sss["tsundereChk"].GetPos(&leftX, &chkY)

chkY += 30
sss["dokarm"] := sssGui.Add("CheckBox", "xm y" chkY, "Dokarm kartę")
RegisterControlTooltip(
    sss["dokarm"],
    "przed ofiarowaniem możesz dać karcie więcej jedzonka"
)
sss["czymDokarmic"] := sssGui.Add("DropDownList", "x+2 y" (chkY - 2) " w105 Choose1", ["tortami", "fontannami"])
sssGui.Add("Text", "x+6 y" (chkY + 1), "w ilości")
sss["dokarmIlosc"] := sssGui.Add("Edit", "x+6 y" (chkY - 2) " w42 Number", "")

sss["dokarmIlosc"].GetPos(&lastX, , &lastW)
rightEdge := lastX + lastW
contentW := rightEdge - leftX
halfGap := 10
halfBtnW := (contentW - halfGap) // 2

chkY += 30
sss["offerChk"] := sssGui.Add("CheckBox", "xm y" chkY, "Ofiaruj pod koniec")

chkY += 30
sss["tagChk"] := sssGui.Add("CheckBox", "xm y" chkY, "Otaguj kartę na koniec:")
sss["tagSelect"] := sssGui.Add("DropDownList", "x+2 y" (chkY - 2) " w100 Choose1", [""])
sss["tagSelect"].GetPos(&tagX)
tagW := Max(60, rightEdge - tagX)
sss["tagSelect"].Move(, , tagW)
sss["tagChk"].OnEvent("Click", OnSSSTagChkClick)

chkY += 30
sss["noHotChoco"] := sssGui.Add("CheckBox", "xm y" chkY, "nie mam gorącej czekolady")
RegisterControlTooltip(
    sss["noHotChoco"],
    "zamiast gorącej czekolady korzystamy tylko z mleko truskawkowego"
)

sss["startBtn"] := sssGui.Add("Button", "xm y+20 w" halfBtnW " h30 Default", "Uruchom")
sss["stopBtn"] := sssGui.Add("Button", "x+" halfGap " yp w" halfBtnW " h30 Disabled", "Zatrzymaj")
sss["backBtn"] := sssGui.Add("Button", "xm y+10 w" contentW " h28", "← Powrót do menu głównego")

sss["startBtn"].OnEvent("Click", StartSSSMacro)
sss["stopBtn"].OnEvent("Click", StopCurrentMacro)
sss["backBtn"].OnEvent("Click", (*) => SwitchWindow("LAUNCHER"))
sssGui.OnEvent("Close", (*) => ExitApp())

; --- 3. OKNO: RESTARTER ---
global resGui := Gui(, "Restarter")
resGui.SetFont("s10", "Segoe UI")
resGui.MenuBar := CreateSharedMenuBar()

global res := Map()
resRowY := 16

lblWid := resGui.Add("Text", "xm y" (resRowY + 3), "WID karty:")
lblWid.GetPos(&resLeftX)

res["widInput"] := resGui.Add("Edit", "x+6 y" resRowY " w88", "")
DllCall("User32\SendMessageW", "Ptr", res["widInput"].Hwnd, "UInt", 0x1501, "Ptr", 0, "Str", "np. 2357574")

resGui.Add("Text", "x+12 y" (resRowY + 3), "Powtórzeń:")
res["repInput"] := resGui.Add("Edit", "x+6 y" resRowY " w45 Number", "3")

res["repInput"].GetPos(&resLastX, , &resLastW)
resRightEdge := resLastX + resLastW
resContentW := resRightEdge - resLeftX
resHalfGap := 10
resHalfBtnW := (resContentW - resHalfGap) // 2

res["noHotChoco"] := resGui.Add("CheckBox", "xm y+16", "nie mam gorącej czekolady")
RegisterControlTooltip(
    res["noHotChoco"],
    "zamiast gorącej czekolady korzystamy tylko z mleko truskawkowego"
)

res["startBtn"] := resGui.Add("Button", "xm y+20 w" resHalfBtnW " h30 Default", "Uruchom")
res["stopBtn"] := resGui.Add("Button", "x+" resHalfGap " yp w" resHalfBtnW " h30 Disabled", "Zatrzymaj")
res["backBtn"] := resGui.Add("Button", "xm y+10 w" resContentW " h28", "← Powrót do menu głównego")

res["startBtn"].OnEvent("Click", StartRestarterMacro)
res["stopBtn"].OnEvent("Click", StopCurrentMacro)
res["backBtn"].OnEvent("Click", BackToMenu)
resGui.OnEvent("Close", (*) => ExitApp())

; --- 4. OKNO: KALKULATOR FIGURKI (KROK 1/3 - EKWIPUNEK) ---
global figGui := Gui(, "Kalkulator figurki — Krok 1/3: Ekwipunek")
figGui.SetFont("s10", "Segoe UI")

global fig := Map()
figGui.Add("Text", "xm ym w560", "Wklej wiadomości z ekwipunkiem z gry (1, 2 lub 3 części):")
fig["invEdit"] := figGui.Add("Edit", "xm y+8 w560 h250 +Multi +WantReturn +HScroll", "")
fig["invEdit"].OnEvent("Focus", OnFigInvFocus)
fig["invEdit"].OnEvent("LoseFocus", OnFigInvLoseFocus)

figGui.Add("Text", "xm y+8 w560 c555555", "Program chroni zapas pod założenie części (w jakości figurki) i przy wyzerowaniu elementu aktualizuje ID wyższych pozycji.")

figContainerW := 560
figBtnGap := 10
figMenuBtnW := (figContainerW - figBtnGap * 2) // 2
figRemainingW := figContainerW - figMenuBtnW - figBtnGap * 2
figClearBtnW := figRemainingW // 2
figNextBtnW := figRemainingW - figClearBtnW

fig["backBtn"] := figGui.Add("Button", "xm y+14 w" figMenuBtnW " h32", "← Menu główne")
fig["clearBtn"] := figGui.Add("Button", "x+" figBtnGap " yp w" figClearBtnW " h32", "Wyczyść")
fig["nextBtn"] := figGui.Add("Button", "x+" figBtnGap " yp w" figNextBtnW " h32", "Dalej >>")

fig["backBtn"].OnEvent("Click", (*) => SwitchWindow("LAUNCHER"))
fig["clearBtn"].OnEvent("Click", OnFigClearClick)
fig["nextBtn"].OnEvent("Click", OnFigStep1Next)
figGui.OnEvent("Close", (*) => ExitApp())

SyncFigInventoryEditor("")

; --- 5. OKNO: WYPRAWY ---
global wypGui := ""
global wyp := Map()
global wypRows := []

InitExpeditionsGui()

InitExpeditionsGui() {
    global wypGui, wyp, wypRows, bgExpWatchEnabled

    wypGui := Gui(, "Wyprawy — sprawdzanie i odbiór kart")
    wypGui.SetFont("s10", "Segoe UI")
    wypGui.MenuBar := CreateSharedMenuBar()
    wypGui.MarginX := 16
    wypGui.MarginY := 14

    wyp := Map()
    wypRows := []
    wypTableW := 640

    wyp["bgWatchChk"] := wypGui.Add("CheckBox", "xm ym w" wypTableW, "Sprawdzaj w tle czy jakaś karta zakończyła wyprawę i otrzymuj powiadomienia")
    wyp["bgWatchChk"].Value := bgExpWatchEnabled ? 1 : 0
    wyp["bgWatchChk"].OnEvent("Click", ToggleBgExpWatchAction)

    wypBtnW := (wypTableW - 10) // 2
    wyp["checkBtn"] := wypGui.Add("Button", "xm y+10 w" wypBtnW " h32 Default", "Sprawdź wyprawy")
    wyp["pullBtn"] := wypGui.Add("Button", "x+10 yp w" wypBtnW " h32 Disabled", "Ściągnij wszystkie gotowe")

    wyp["statusText"] := wypGui.Add("Text", "xm y+10 w" wypTableW " c333333", "Status: jeszcze nie sprawdzono. Kanał: #przygody")

    ; --- Nagłówek tabeli (ciepły, stonowany beż) ---
    tblX := 16
    tblY := 124
    rowH := 28

    wypGui.Add("Text", "x" tblX " y" tblY " w" wypTableW " h26 BackgroundEDE6DA", "")
    wypGui.Add("Text", "x" tblX " y" (tblY + 25) " w" wypTableW " h1 BackgroundD6CEC0", "")
    wypGui.SetFont("s8.5 Bold", "Segoe UI")
    wypGui.Add("Text", "x" (tblX + 8)   " y" (tblY + 5) " w68  h16 c4A443B BackgroundTrans", "WID")
    wypGui.Add("Text", "x" (tblX + 80)  " y" (tblY + 5) " w155 h16 c4A443B BackgroundTrans", "NAZWA")
    wypGui.Add("Text", "x" (tblX + 240) " y" (tblY + 5) " w105 h16 c4A443B BackgroundTrans", "TYP")
    wypGui.Add("Text", "x" (tblX + 350) " y" (tblY + 5) " w75  h16 c4A443B BackgroundTrans", "DOCELOWO")
    wypGui.Add("Text", "x" (tblX + 430) " y" (tblY + 5) " w75  h16 c4A443B BackgroundTrans", "ZOSTAŁO")
    wypGui.Add("Text", "x" (tblX + 510) " y" (tblY + 5) " w72  h16 c4A443B BackgroundTrans", "KONIEC")

    ; --- Pula 10 wierszy na wyprawy ---
    Loop 10 {
        idx := A_Index
        ry := tblY + 26 + (idx - 1) * (rowH + 1)
        bgHex := Mod(idx, 2) = 1 ? "F4F6F9" : "EAEFF5"

        bgCtrl := wypGui.Add("Text", "x" tblX " y" ry " w" wypTableW " h" rowH " Background" bgHex, "")

        wypGui.SetFont("s9 Norm", "Segoe UI")
        cWid  := wypGui.Add("Text", "x" (tblX + 8)   " y" (ry + 6) " w68  h18 c333333 BackgroundTrans", "—")
        wypGui.SetFont("s9 Bold", "Segoe UI")
        cName := wypGui.Add("Text", "x" (tblX + 80)  " y" (ry + 6) " w155 h18 c0078D7 BackgroundTrans +0x4000", "")
        wypGui.SetFont("s9 Norm", "Segoe UI")
        cType := wypGui.Add("Text", "x" (tblX + 240) " y" (ry + 6) " w105 h18 c444444 BackgroundTrans +0x4000", "")
        cDur  := wypGui.Add("Text", "x" (tblX + 350) " y" (ry + 6) " w75  h18 c444444 BackgroundTrans", "")
        wypGui.SetFont("s9 Bold", "Segoe UI")
        cRem  := wypGui.Add("Text", "x" (tblX + 430) " y" (ry + 6) " w75  h18 c1E1E1E BackgroundTrans", "")
        wypGui.SetFont("s9 Norm", "Segoe UI")
        cEnd  := wypGui.Add("Text", "x" (tblX + 510) " y" (ry + 6) " w72  h18 c444444 BackgroundTrans", "")

        wypGui.SetFont("s8.5 Norm", "Segoe UI")
        cCopy := wypGui.Add("Button", "x" (tblX + 585) " y" (ry + 3) " w50 h22 Hidden", "Kopiuj")

        cWid.OnEvent("Click", OpenExpRowWidUrl.Bind(idx))
        cName.OnEvent("Click", OpenExpRowCharUrl.Bind(idx))
        cCopy.OnEvent("Click", CopySingleExpRowCmd.Bind(idx))

        wypRows.Push({
            bg: bgCtrl,
            defaultBg: bgHex,
            wid: cWid,
            name: cName,
            type: cType,
            dur: cDur,
            rem: cRem,
            end: cEnd,
            copyBtn: cCopy,
            cmd: "",
            widUrl: "",
            charUrl: ""
        })
    }

    wypGui.SetFont("s10 Norm", "Segoe UI")
    bottomY := tblY + 26 + 10 * (rowH + 1) + 12
    wyp["stopBtn"] := wypGui.Add("Button", "x" tblX " y" bottomY " w160 h30 Disabled", "Zatrzymaj (F9)")
    wyp["backBtn"] := wypGui.Add("Button", "x+10 yp w" (wypTableW - 170) " h30", "← Powrót do menu głównego")

    wyp["checkBtn"].OnEvent("Click", CheckExpeditionsAction)
    wyp["pullBtn"].OnEvent("Click", StartExpeditionsMacro)
    wyp["stopBtn"].OnEvent("Click", StopCurrentMacro)
    wyp["backBtn"].OnEvent("Click", (*) => SwitchWindow("LAUNCHER"))
    wypGui.OnEvent("Close", (*) => ExitApp())
}

; Start aplikacji - pokazujemy tylko okno główne
ApplyWindowIcon(sssGui, iconPath)
ApplyWindowIcon(resGui, iconPath)
ApplyWindowIcon(figGui, iconPath)
ApplyWindowIcon(wypGui, iconPath)

SwitchWindow("LAUNCHER")
CheckAndPromptFirstRunSetup()

; Pierwsze sprawdzenie wypraw w tle krótko po starcie, a kolejne co 1 minut (60 000 ms)
SetTimer(RunInitialBgExpCheck, -500)
SetTimer(BackgroundExpeditionCheck, 60000)

RunInitialBgExpCheck() {
    global firstBgCheckDone
    firstBgCheckDone := true
    BackgroundExpeditionCheck(true)
}

OnMessage(0x404, OnTrayIconMessage)

; =====================================================================
; PŁYNNE PRZEŁĄCZANIE OKIEN (SEAMLESS)
; =====================================================================

CheckAndPromptFirstRunSetup() {
    global launcherGui, wyp, iconPath

    ; Jeśli w config.ini (sekcja [Expeditions], klucz ProfileUrl) jest już zapisany link — nic nie robimy
    if (Trim(ReadExpProfileUrl()) != "")
        return

    setupGui := Gui("+Owner" launcherGui.Hwnd, "Witaj w Sanakan Bot — Pierwsza konfiguracja")
    setupGui.SetFont("s10", "Segoe UI")
    setupGui.MarginX := 18
    setupGui.MarginY := 16
    ApplyWindowIcon(setupGui, iconPath)

    setupGui.SetFont("s11 Bold", "Segoe UI")
    setupGui.Add("Text", "xm ym w430", "Konfiguracja profilu użytkownika")
    setupGui.SetFont("s10 Norm", "Segoe UI")

    setupGui.Add(
        "Text",
        "xm y+8 w430 c333333",
        "Wygląda na to, że uruchamiasz program po raz pierwszy.`n"
        "Wklej poniżej link do swojego profilu na alter.sanakan.pl lub samo ID użytkownika, aby program mógł pobierać Twoje statystyki, tagi oraz sprawdzać wyprawy:"
    )

    edtProfile := setupGui.Add("Edit", "xm y+12 w430", "")
    DllCall("User32\SendMessageW", "Ptr", edtProfile.Hwnd, "UInt", 0x1501, "Ptr", 1, "Str", "np. https://alter.sanakan.pl/user/123456/profile lub 123456")

    btnSave := setupGui.Add("Button", "xm y+16 w210 h34 +Default", "Zapisz i kontynuuj")
    btnSkip := setupGui.Add("Button", "x+10 yp w210 h34", "Pomiń na razie")

    btnSave.OnEvent("Click", OnSaveFirstRunProfile)
    btnSkip.OnEvent("Click", (*) => setupGui.Destroy())
    setupGui.OnEvent("Close", (*) => setupGui.Destroy())

    setupGui.Show("AutoSize Center")
    edtProfile.Focus()

    OnSaveFirstRunProfile(*) {
        rawVal := Trim(edtProfile.Value)
        userId := ExtractExpeditionUserId(rawVal)

        if (userId = "") {
            MsgBox(
                "Nie rozpoznano prawidłowego numeru ID w podanym tekście.`n"
                "Wklej pełny link do profilu (np. https://alter.sanakan.pl/user/123456/profile) lub samo ID.",
                "Nieprawidłowy link lub ID",
                "Icon! Owner" setupGui.Hwnd
            )
            edtProfile.Focus()
            return
        }

        fullExpUrl := BuildExpeditionsUrl(rawVal)
        SaveExpProfileUrl(fullExpUrl)

        if IsObject(wyp) && wyp.Has("urlInput")
            wyp["urlInput"].Value := fullExpUrl

        setupGui.Destroy()

        RefreshLauncherProfileAndStats(true)
        SetTimer(() => BackgroundExpeditionCheck(true), -200)
    }
}

SwitchWindow(target) {
    global running, activeMode, launcherGui, sssGui, resGui, figGui, wypGui, RawInventoryText, sss, res, fig, wyp, bgExpWatchEnabled

    if running {
        MsgBox("Zatrzymaj najpierw aktywne makro przed zmianą okna!", "Makro w trakcie", "Icon!")
        return
    }

    ClearHoverTooltip()

    posOpt := "Center"
    for guiObj in [launcherGui, sssGui, resGui, figGui, wypGui] {
        if IsObject(guiObj) && WinExist("ahk_id " guiObj.Hwnd) && DllCall("IsWindowVisible", "Ptr", guiObj.Hwnd) {
            guiObj.GetPos(&x, &y)
            posOpt := "x" x " y" y
            break
        }
    }

    launcherGui.Hide()
    sssGui.Hide()
    resGui.Hide()
    figGui.Hide()
    wypGui.Hide()

    activeMode := target

    switch target {
        case "LAUNCHER":
            launcherGui.MenuBar := CreateSharedMenuBar()
            ShowLauncherWindow(posOpt)
        case "SSS":
            sssGui.MenuBar := CreateSharedMenuBar()
            RefreshSSSTagsFromProfile(false)
            sssGui.Show("AutoSize " posOpt)
            sss["startBtn"].Focus()
        case "RESTARTER":
            resGui.MenuBar := CreateSharedMenuBar()
            resGui.Show("AutoSize " posOpt)
            res["startBtn"].Focus()
        case "FIGURKA":
            figGui.MenuBar := CreateSharedMenuBar()
            SyncFigInventoryEditor(RawInventoryText)
            figGui.Show("AutoSize " posOpt)
            fig["clearBtn"].Focus()
        case "WYPRAWY":
            wypGui.MenuBar := CreateSharedMenuBar()
            wyp["bgWatchChk"].Value := bgExpWatchEnabled ? 1 : 0
            wypGui.Show("AutoSize " posOpt)
            wyp["checkBtn"].Focus()
    }
}

; =====================================================================
; FUNKCJA POWROTU DO MENU
; =====================================================================

BackToMenu(*) {
    global running, launcherGui, sssGui, resGui, figGui, wypGui, activeMode

    if running {
        msgResult := MsgBox(
            "Makro jest oznaczone jako uruchomione. Czy zatrzymać je i wrócić do menu głównego?",
            "Powrót do menu",
            "YesNo Icon?"
        )
        if (msgResult != "Yes")
            return
        running := false
        SetRestarterControlsState(true)
        SetSSSControlsState(true)
        SetFigSendControlsState(true)
        SetWypControlsState(true)
        SetFavoriteControlsState(true)
    }

    ClearHoverTooltip()
    resGui.Hide()
    sssGui.Hide()
    figGui.Hide()
    wypGui.Hide()
    activeMode := "LAUNCHER"
    ShowLauncherWindow("Center")
}

; =====================================================================
; WSPÓLNE MENU GÓRNE I USTAWIENIA ID
; =====================================================================

CreateSharedMenuBar() {
    settingsMenu := Menu()
    settingsMenu.Add("ID przedmiotów", ShowSettings)
    settingsMenu.Add("Profil", ShowProfileSettings)

    helpMenu := Menu()
    helpMenu.Add("Changelog (historia zmian)", ShowChangelogWindow)

    topMenuBar := MenuBar()
    topMenuBar.Add("Ustawienia", settingsMenu)
    topMenuBar.Add("Pomoc", helpMenu)
    return topMenuBar
}

ShowSettings(*) {
    global tortCzekoladowyID, wielkaFontannaID, pierscionekID, mlekoTruskawkoweID
    global goracaczekoladaID, bukietKwiatowID, tortIlosc

    settingsGui := Gui("", "Ustawienia przedmiotów")
    settingsGui.SetFont("s10", "Segoe UI")

    settingsGui.SetFont("Bold")
    settingsGui.Add("Text", "xm ym w210", "Nazwa przedmiotu")
    settingsGui.Add("Text", "x+10 w100", "ID przedmiotu")
    settingsGui.SetFont("Norm")

    inputs := Map()
    orderedItems := [
        { key: "tortCzekoladowyID", label: "Tort czekoladowy", val: tortCzekoladowyID },
        { key: "pierscionekID", label: "Pierścionek zaręczynowy", val: pierscionekID },
        { key: "bukietKwiatowID", label: "Bukiet kwiatów", val: bukietKwiatowID },
        { key: "wielkaFontannaID", label: "Wielka fontanna czekolady", val: wielkaFontannaID },
        { key: "mlekoTruskawkoweID", label: "Mleko truskawkowe", val: mlekoTruskawkoweID },
        { key: "goracaczekoladaID", label: "Gorąca czekolada", val: goracaczekoladaID },
        { key: "tortIlosc", label: "Ilość tortu czekoladowego", val: tortIlosc }
    ]

    for _, item in orderedItems {
        settingsGui.Add("Text", "xm y+12 w210", item.label)
        inputs[item.key] := settingsGui.Add("Edit", "x+10 w100 Number", item.val)
    }

    saveBtn := settingsGui.Add("Button", "xm y+20 w155 h32", "Zapisz")
    cancelBtn := settingsGui.Add("Button", "x+10 yp w155 h32", "Anuluj")

    saveBtn.OnEvent("Click", (*) => SaveItemSettings(inputs, settingsGui))
    cancelBtn.OnEvent("Click", (*) => settingsGui.Destroy())

    settingsGui.Show()
    saveBtn.Focus()
}

SaveItemSettings(inputs, settingsGui) {
    global tortCzekoladowyID, wielkaFontannaID, pierscionekID, mlekoTruskawkoweID
    global goracaczekoladaID, bukietKwiatowID, tortIlosc

    for name, input in inputs {
        value := Trim(input.Value)

        if (value = "") {
            MsgBox("Żadne pole ID ani ilości nie może być puste. Zmiany nie zostały zapisane.", "Brak wartości", "Icon! Owner" settingsGui.Hwnd)
            input.Focus()
            return
        }

        if !RegExMatch(value, "^\d+$") {
            MsgBox("Wszystkie wartości muszą być liczbami całkowitymi. Zmiany nie zostały zapisane.", "Błąd", "Icon! Owner" settingsGui.Hwnd)
            input.Focus()
            return
        }
    }

    tortCzekoladowyID := Integer(Trim(inputs["tortCzekoladowyID"].Value))
    wielkaFontannaID := Integer(Trim(inputs["wielkaFontannaID"].Value))
    pierscionekID := Integer(Trim(inputs["pierscionekID"].Value))
    mlekoTruskawkoweID := Integer(Trim(inputs["mlekoTruskawkoweID"].Value))
    goracaczekoladaID := Integer(Trim(inputs["goracaczekoladaID"].Value))
    bukietKwiatowID := Integer(Trim(inputs["bukietKwiatowID"].Value))
    tortIlosc := Integer(Trim(inputs["tortIlosc"].Value))

    WriteIniInt("ItemIDs", "tortCzekoladowyID", tortCzekoladowyID)
    WriteIniInt("ItemIDs", "wielkaFontannaID", wielkaFontannaID)
    WriteIniInt("ItemIDs", "tortIlosc", tortIlosc)
    WriteIniInt("ItemIDs", "pierscionekID", pierscionekID)
    WriteIniInt("ItemIDs", "mlekoTruskawkoweID", mlekoTruskawkoweID)
    WriteIniInt("ItemIDs", "goracaczekoladaID", goracaczekoladaID)
    WriteIniInt("ItemIDs", "bukietKwiatowID", bukietKwiatowID)

    MsgBox("Ustawienia zostały zapisane w pliku config.ini.", "Zapisano", "Iconi Owner" settingsGui.Hwnd)
    settingsGui.Destroy()
}

ShowProfileSettings(*) {
    global iconPath

    currentUrl := ReadExpProfileUrl()
    currentId := ExtractExpeditionUserId(currentUrl)

    profGui := Gui("", "Ustawienia — Profil")
    profGui.SetFont("s10", "Segoe UI")
    profGui.MarginX := 16
    profGui.MarginY := 14
    ApplyWindowIcon(profGui, iconPath)

    profGui.Add("Text", "xm ym w420", "Link do profilu na alter.sanakan.pl lub samo ID użytkownika:")
    edtUrl := profGui.Add("Edit", "xm y+8 w420", currentUrl)
    DllCall("User32\SendMessageW", "Ptr", edtUrl.Hwnd, "UInt", 0x1501, "Ptr", 1, "Str", "np. https://alter.sanakan.pl/user/630219/profile lub 630219")

    idInfo := (currentId != "") ? ("Aktualnie zapisane ID użytkownika: " currentId) : "Nie zapisano jeszcze żadnego profilu."
    txtIdInfo := profGui.Add("Text", "xm y+8 w420 c555555", idInfo)

    saveBtn := profGui.Add("Button", "xm y+16 w205 h32 Default", "Zapisz")
    cancelBtn := profGui.Add("Button", "x+10 yp w205 h32", "Anuluj")

    saveBtn.OnEvent("Click", SaveProfileFromSettings)
    cancelBtn.OnEvent("Click", (*) => profGui.Destroy())
    profGui.OnEvent("Close", (*) => profGui.Destroy())

    profGui.Show("AutoSize Center")
    edtUrl.Focus()

    SaveProfileFromSettings(*) {
        rawVal := Trim(edtUrl.Value)
        userId := ExtractExpeditionUserId(rawVal)

        if (userId = "") {
            MsgBox(
                "Wpisz prawidłowy link do profilu (np. https://alter.sanakan.pl/user/630219/profile) lub samo ID.",
                "Nieprawidłowy link lub ID",
                "Icon! Owner" profGui.Hwnd
            )
            edtUrl.Focus()
            return
        }

        fullExpUrl := BuildExpeditionsUrl(rawVal)
        SaveExpProfileUrl(fullExpUrl)

        MsgBox("Zapisano profil (ID: " userId ") w pliku config.ini.", "Zapisano", "Iconi Owner" profGui.Hwnd)
        profGui.Destroy()

        ; Odśwież dane w launcherze, tagach SSS oraz sprawdź wyprawy dla nowego profilu
        RefreshLauncherProfileAndStats(true)
        RefreshSSSTagsFromProfile(true)
        SetTimer(() => BackgroundExpeditionCheck(true), -150)
    }
}

; =====================================
; FUNKCJA TWORZENIA RAMKI Z GRADIENTU
; =====================================

CreateGradientBorderImage(width, height, thickness, prefix := "grad_border") {
    assetsDir := EnsureTempAssetsDir()
    outPath := assetsDir . "\" . prefix . "_" . width . "x" . height . "_t" . thickness . ".png"
    if FileExist(outPath)
        return outPath

    psScriptPath := assetsDir . "\make_" . prefix . ".ps1"

    psScript := "param([string]$OutFile, [int]$W, [int]$H, [int]$T)`n"
        . "$ErrorActionPreference = 'Stop'`n"
        . "Add-Type -AssemblyName PresentationCore, WindowsBase`n"
        . "`n"
        . "$brush = New-Object System.Windows.Media.LinearGradientBrush`n"
        . "$brush.StartPoint = New-Object System.Windows.Point(0, 0)`n"
        . "$brush.EndPoint = New-Object System.Windows.Point(1, 1)`n"
        . "$stops = @(`n"
        . "  @{ o=0.00; r=255; g=153; b=153 },`n"
        . "  @{ o=0.14; r=255; g=153; b=204 },`n"
        . "  @{ o=0.28; r=221; g=153; b=255 },`n"
        . "  @{ o=0.42; r=153; g=170; b=255 },`n"
        . "  @{ o=0.52; r=153; g=204; b=255 },`n"
        . "  @{ o=0.63; r=153; g=232; b=221 },`n"
        . "  @{ o=0.74; r=153; g=240; b=176 },`n"
        . "  @{ o=0.86; r=204; g=240; b=153 },`n"
        . "  @{ o=1.00; r=255; g=238; b=153 }`n"
        . ")`n"
        . "foreach ($s in $stops) {`n"
        . "  $col = [System.Windows.Media.Color]::FromRgb([byte]$s.r, [byte]$s.g, [byte]$s.b)`n"
        . "  $brush.GradientStops.Add((New-Object System.Windows.Media.GradientStop($col, [double]$s.o))) | Out-Null`n"
        . "}`n"
        . "`n"
        . "$outerGeo = New-Object System.Windows.Media.RectangleGeometry((New-Object System.Windows.Rect(0, 0, $W, $H)))`n"
        . "$innerW = [Math]::Max(1, $W - (2 * $T))`n"
        . "$innerH = [Math]::Max(1, $H - (2 * $T))`n"
        . "$innerGeo = New-Object System.Windows.Media.RectangleGeometry((New-Object System.Windows.Rect($T, $T, $innerW, $innerH)))`n"
        . "$frameGeo = New-Object System.Windows.Media.CombinedGeometry([System.Windows.Media.GeometryCombineMode]::Exclude, $outerGeo, $innerGeo)`n"
        . "`n"
        . "$dv = New-Object System.Windows.Media.DrawingVisual`n"
        . "$dc = $dv.RenderOpen()`n"
        . "$dc.DrawGeometry($brush, $null, $frameGeo)`n"
        . "$dc.Close()`n"
        . "`n"
        . "$rtb = New-Object System.Windows.Media.Imaging.RenderTargetBitmap($W, $H, 96, 96, [System.Windows.Media.PixelFormats]::Pbgra32)`n"
        . "$rtb.Render($dv)`n"
        . "$enc = New-Object System.Windows.Media.Imaging.PngBitmapEncoder`n"
        . "$enc.Frames.Add([System.Windows.Media.Imaging.BitmapFrame]::Create($rtb))`n"
        . "$fs = [System.IO.File]::Open($OutFile, [System.IO.FileMode]::Create)`n"
        . "try { $enc.Save($fs) } finally { $fs.Dispose() }"

    try {
        if FileExist(psScriptPath)
            FileDelete(psScriptPath)
        FileAppend(psScript, psScriptPath, "UTF-8")

        psExe := A_WinDir . "\System32\WindowsPowerShell\v1.0\powershell.exe"
        sysnative := A_WinDir . "\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
        if (A_PtrSize = 4 && FileExist(sysnative))
            psExe := sysnative

        cmd := '"' . psExe . '" -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "'
            . psScriptPath . '" "' . outPath . '" ' . width . ' ' . height . ' ' . thickness
        RunWait(cmd, , "Hide")
        try FileDelete(psScriptPath)
    } catch {
        return ""
    }

    return FileExist(outPath) ? outPath : ""
}

; =====================================
; SKRÓTY KLAWIATUROWE (KONTEKSTOWE)
; =====================================

F8:: {
    global activeMode
    if (activeMode = "SSS")
        StartSSSMacro()
    else if (activeMode = "RESTARTER")
        StartRestarterMacro()
    else if (activeMode = "FIGURKA")
        StartFigureCommandsMacro()
    else if (activeMode = "WYPRAWY")
        StartExpeditionsMacro()
}

F9::StopCurrentMacro()

; =====================================================================
; LOGIKA 4: WYPRAWY (API, TŁO I ŚCIĄGANIE KART)
; =====================================================================

global sssLoadedTagUserId := ""
global sssTagNames := []
global sssLastRenderedTagChoices := []

GetActiveProfileInputForTags() {
    global wyp
    if IsObject(wyp) && wyp.Has("urlInput") {
        val := Trim(wyp["urlInput"].Value)
        if (val != "")
            return val
    }
    return ReadExpProfileUrl()
}

ExtractTagNamesFromJson(jsonText) {
    names := []
    seen := Map()
    tagArrayContent := ExtractJsonArrayByKey(jsonText, "tagList")
    if (tagArrayContent = "")
        return names

    for itemObj in SplitTopLevelJsonObjects(tagArrayContent) {
        if RegExMatch(itemObj, '"name"\s*:\s*"((?:\\.|[^"\\])*)"', &m) {
            rawName := m[1]
            rawName := StrReplace(rawName, '\"', '"')
            rawName := StrReplace(rawName, '\\', '\')
            cleanName := Trim(rawName)
            if (cleanName != "" && !seen.Has(cleanName)) {
                seen[cleanName] := true
                names.Push(cleanName)
            }
        }
    }
    return names
}

RefreshSSSTagsFromProfile(forceReload := false) {
    global sss, sssLoadedTagUserId, sssTagNames

    rawInput := GetActiveProfileInputForTags()
    userId := ExtractExpeditionUserId(rawInput)
    apiUrl := BuildProfileApiUrl(rawInput)

    if (userId = "" || apiUrl = "") {
        sssLoadedTagUserId := ""
        sssTagNames := []
        ApplyTagChoicesToDropdown([])
        return false
    }

    if (!forceReload && sssLoadedTagUserId = userId && sssTagNames.Length > 0) {
        ApplyTagChoicesToDropdown(sssTagNames)
        return true
    }

    try {
        jsonText := FetchProfileApiJson(apiUrl, forceReload)
        profileData := ParseProfileData(jsonText)
        sssTagNames := profileData.tags
        sssLoadedTagUserId := userId

        ApplyProfileData(profileData)
        SaveProfileDataToIni(profileData)

        ApplyTagChoicesToDropdown(sssTagNames)
        return true
    } catch {
        ApplyTagChoicesToDropdown(sssTagNames)
        return false
    }
}

AreStringArraysEqual(arrA, arrB) {
    if (arrA.Length != arrB.Length)
        return false
    for idx, val in arrA {
        if (arrB[idx] != val)
            return false
    }
    return true
}

ApplyTagChoicesToDropdown(tagNames) {
    global sss, sssLastRenderedTagChoices
    if !IsObject(sss) || !sss.Has("tagSelect")
        return

    currentVal := Trim(sss["tagSelect"].Text)
    choices := [""]
    for _, tName in tagNames {
        choices.Push(tName)
    }

    if !AreStringArraysEqual(sssLastRenderedTagChoices, choices) {
        sss["tagSelect"].Delete()
        sss["tagSelect"].Add(choices)
        sssLastRenderedTagChoices := choices
    }

    if (currentVal != "") {
        idx := FindChoiceIndex(choices, currentVal)
        sss["tagSelect"].Value := (idx > 0) ? idx : 1
    } else {
        sss["tagSelect"].Value := 1
    }
}

FindChoiceIndex(choices, targetText) {
    for idx, item in choices {
        if (item = targetText)
            return idx
    }
    return 0
}

ToggleBgExpWatchAction(*) {
    global wyp, bgExpWatchEnabled, lastNotifiedSig
    bgExpWatchEnabled := (wyp["bgWatchChk"].Value = 1)
    SaveBgExpWatch(bgExpWatchEnabled)
    if !bgExpWatchEnabled
        lastNotifiedSig := ""
}

IsAppMinimizedOrHidden() {
    global launcherGui, sssGui, resGui, figGui, wypGui

    for guiObj in [launcherGui, sssGui, resGui, figGui, wypGui] {
        if IsObject(guiObj) && WinExist("ahk_id " guiObj.Hwnd) {
            if DllCall("IsWindowVisible", "Ptr", guiObj.Hwnd) {
                minMax := WinGetMinMax("ahk_id " guiObj.Hwnd)
                if (minMax != -1)
                    return false
            }
        }
    }
    return true
}

RestoreExpeditionsWindow(*) {
    global wypGui, activeMode, running, pendingExpNotify

    pendingExpNotify := false

    if IsObject(wypGui) && WinExist("ahk_id " wypGui.Hwnd) {
        if (WinGetMinMax("ahk_id " wypGui.Hwnd) = -1)
            WinRestore("ahk_id " wypGui.Hwnd)
    }

    if !running {
        if (activeMode != "WYPRAWY")
            SwitchWindow("WYPRAWY")
        else
            wypGui.Show("AutoSize")
    }

    if IsObject(wypGui) && WinExist("ahk_id " wypGui.Hwnd) {
        try WinSetAlwaysOnTop(true, "ahk_id " wypGui.Hwnd)
        WinActivate("ahk_id " wypGui.Hwnd)
        try WinSetAlwaysOnTop(false, "ahk_id " wypGui.Hwnd)
    }
}

OnTrayIconMessage(wParam, lParam, msg, hwnd) {
    global pendingExpNotify

    if (lParam = 0x0405) || (pendingExpNotify && lParam = 0x0202) {
        SetTimer(() => RestoreExpeditionsWindow(), -10)
    }
}

BackgroundExpeditionCheck(ignoreMinState := false) {
    global wyp, expReadyCommands, expReadyCount
    global bgExpWatchEnabled, bgExpChecking, lastNotifiedSig, pendingExpNotify, running

    if !bgExpWatchEnabled || bgExpChecking || running
        return

    if (!ignoreMinState && !IsAppMinimizedOrHidden())
        return

    rawVal := ReadExpProfileUrl()
    userId := ExtractExpeditionUserId(rawVal)
    apiUrl := BuildProfileApiUrl(rawVal)
    if (userId = "" || apiUrl = "")
        return

    bgExpChecking := true
    try {
        jsonText := FetchProfileApiJson(apiUrl, ignoreMinState)
        result := ParseAllExpeditionsFromApi(jsonText)

        expReadyCommands := result.commands
        expReadyCount := result.commands.Length
        RenderExpeditionsTable(result.allRows)

        if (expReadyCount > 0) {
            sigParts := ""
            for _, cmd in expReadyCommands
                sigParts .= cmd "|"

            if IsObject(wyp) && wyp.Has("statusText") && wyp.Has("pullBtn") {
                wyp["statusText"].Text := "Aktywnych: " result.allRows.Length "/10 | Gotowe do odbioru: " expReadyCount " | Kanał: #przygody"
                wyp["pullBtn"].Enabled := true
            }

            if (sigParts != lastNotifiedSig) {
                lastNotifiedSig := sigParts
                pendingExpNotify := true

                kartPhrase := (expReadyCount = 1)
                    ? "Gotowa jest 1 karta"
                    : "Gotowych jest " expReadyCount " kart"

                TrayTip(
                    kartPhrase "`n`nkliknij aby otworzyć okno z wyprawami.",
                    "# Wyprawy",
                    "Mute"
                )
            }
        } else {
            lastNotifiedSig := ""
            pendingExpNotify := false
            if IsObject(wyp) && wyp.Has("statusText") && wyp.Has("pullBtn") {
                wyp["statusText"].Text := "Aktywnych: " result.allRows.Length "/10 | Nie ma nic do odebrania | Kanał: #przygody"
                wyp["pullBtn"].Enabled := false
            }
        }
    } catch {
        ; Cichy błąd w tle — ponowna próba przy kolejnym cyklu
    } finally {
        bgExpChecking := false
    }
}
SaveExpeditionsUrlAction(*) {
    global wyp
    rawVal := ReadExpProfileUrl()
    userId := ExtractExpeditionUserId(rawVal)
    if (userId = "") {
        MsgBox("Wpisz poprawny link do profilu lub numer ID użytkownika.", "Błąd", "Icon!")
        return
    }
    fullUrl := BuildExpeditionsUrl(rawVal)
    wyp["urlInput"].Value := fullUrl
    SaveExpProfileUrl(fullUrl)
    ToolTip("Zapisano profil w pliku konfiguracyjnym (ID: " userId ")")
    SetTimer(() => ToolTip(), -1500)
    SetTimer(() => RefreshLauncherProfileAndStats(false), -100)
}

CopySingleExpRowCmd(rowIndex, *) {
    global wypRows
    if (rowIndex < 1 || rowIndex > wypRows.Length)
        return
    cmd := wypRows[rowIndex].cmd
    if (cmd = "")
        return
    A_Clipboard := cmd
    ToolTip("Skopiowano: " cmd)
    SetTimer(() => ToolTip(), -1500)
}

OpenExpRowWidUrl(rowIndex, *) {
    global wypRows
    if (rowIndex >= 1 && rowIndex <= wypRows.Length && wypRows[rowIndex].widUrl != "")
        Run(wypRows[rowIndex].widUrl)
}

OpenExpRowCharUrl(rowIndex, *) {
    global wypRows
    if (rowIndex >= 1 && rowIndex <= wypRows.Length && wypRows[rowIndex].charUrl != "")
        Run(wypRows[rowIndex].charUrl)
}

NormalizeShindenCharacterUrl(rawUrl, charId := "") {
    u := Trim(String(rawUrl))
    if (u != "" && StrLower(u) != "null") {
        if RegExMatch(u, "i)^https?://")
            return u
        if (SubStr(u, 1, 1) = "/")
            return "https://shinden.eu" u
        return "https://shinden.eu/" u
    }
    if RegExMatch(Trim(String(charId)), "^\d+$")
        return "https://shinden.eu/character/" Trim(String(charId))
    return ""
}

FormatExpeditionType(rawType) {
    t := StrLower(Trim(String(rawType)))
    switch t {
        case "normal", "zwykla", "zwykła": return "zwykła"
        case "hard", "trudna": return "trudna"
        case "impossible", "niemozliwa", "niemożliwa": return "niemożliwa"
        case "heroic", "heroiczna": return "heroiczna"
        case "unusual", "niezwykla", "niezwykła": return "niezwykła"
        case "demonic", "nikczemna": return "nikczemna"
        case "ultimate", "ostateczna": return "ostateczna"
        default: return (rawType != "") ? rawType : "wyprawa"
    }
}

FormatDurationMinutes(totalMinutes) {
    mins := Max(0, Round(totalMinutes))
    d := mins // 1440
    h := Mod(mins, 1440) // 60
    m := Mod(mins, 60)
    if (d > 0)
        return d "d " h "h " m "m"
    if (h > 0)
        return h "h " m "m"
    return m "m"
}

FormatEndDateLabel(endLocalTs) {
    todayStr := SubStr(A_Now, 1, 8)
    tomorrowStr := SubStr(DateAdd(A_Now, 1, "Days"), 1, 8)
    endDayStr := SubStr(endLocalTs, 1, 8)
    timePart := FormatTime(endLocalTs, "HH:mm")

    if (endDayStr = todayStr)
        return "Dzisiaj, " timePart
    if (endDayStr = tomorrowStr)
        return "Jutro, " timePart
    return FormatTime(endLocalTs, "dd.MM, HH:mm")
}

RenderExpeditionsTable(allRows) {
    global wypRows
    if !IsObject(wypRows) || (wypRows.Length = 0)
        return

    Loop wypRows.Length {
        idx := A_Index
        row := wypRows[idx]

        if (idx <= allRows.Length) {
            item := allRows[idx]
            row.cmd := item.cmd
            row.widUrl := item.widUrl
            row.charUrl := item.charUrl

            row.wid.Text := item.wid
            row.name.Text := item.name
            row.type.Text := item.type
            row.dur.Text := item.durText
            row.rem.Text := item.remText
            row.end.Text := item.endText
            row.copyBtn.Visible := true

            row.wid.SetFont("s9 Underline", "Segoe UI")
            row.name.SetFont("s9 Bold Underline", "Segoe UI")

            if item.isReady {
                row.bg.Opt("BackgroundDFF6DD")
                row.wid.Opt("c107C10")
                row.name.Opt("c0B5A0B")
                row.type.Opt("c107C10")
                row.dur.Opt("c107C10")
                row.rem.Opt("c107C10")
                row.end.Opt("c107C10")
            } else {
                row.bg.Opt("Background" row.defaultBg)
                row.wid.Opt("c333333")
                row.name.Opt("c0078D7")
                row.type.Opt("c444444")
                row.dur.Opt("c444444")
                row.rem.Opt("c1E1E1E")
                row.end.Opt("c444444")
            }
        } else {
            row.cmd := ""
            row.widUrl := ""
            row.charUrl := ""
            row.wid.SetFont("s9 Norm", "Segoe UI")
            row.name.SetFont("s9 Bold", "Segoe UI")

            row.wid.Text := "—"
            row.name.Text := ""
            row.type.Text := ""
            row.dur.Text := ""
            row.rem.Text := ""
            row.end.Text := ""
            row.copyBtn.Visible := false
            row.bg.Opt("Background" row.defaultBg)
            row.wid.Opt("c999999")
        }

        ; Wymuszenie natychmiastowego odmalowania tła wiersza i etykiet
        row.bg.Text := ""
        row.bg.Redraw()
        row.wid.Redraw()
        row.name.Redraw()
        row.type.Redraw()
        row.dur.Redraw()
        row.rem.Redraw()
        row.end.Redraw()
    }
}

CheckExpeditionsAction(*) {
    global wyp, expReadyCommands, expReadyCount, lastNotifiedSig, pendingExpNotify

    rawVal := ReadExpProfileUrl()
    userId := ExtractExpeditionUserId(rawVal)
    apiUrl := BuildProfileApiUrl(rawVal)

    if (userId = "" || apiUrl = "") {
        ans := MsgBox("Nie skonfigurowano jeszcze linku do profilu.`nCzy chcesz otworzyć Ustawienia → Profil teraz?", "Brak profilu", "YesNo Icon!")
        if (ans = "Yes")
            ShowProfileSettings()
        return
    }

    wyp["checkBtn"].Enabled := false
    wyp["pullBtn"].Enabled := false
    wyp["statusText"].Text := "Status: pobieranie danych z API dla ID " userId "..."

    try {
        jsonText := FetchProfileApiJson(apiUrl, true)
        result := ParseAllExpeditionsFromApi(jsonText)

        expReadyCommands := result.commands
        expReadyCount := result.commands.Length
        RenderExpeditionsTable(result.allRows)

        if (expReadyCount > 0) {
            wyp["statusText"].Text := "Aktywnych: " result.allRows.Length "/10 | Gotowe do odbioru: " expReadyCount " | Kanał: #przygody"
            wyp["pullBtn"].Enabled := true
            sigParts := ""
            for _, cmd in expReadyCommands
                sigParts .= cmd "|"
            lastNotifiedSig := sigParts
            pendingExpNotify := false
        } else {
            wyp["statusText"].Text := "Aktywnych: " result.allRows.Length "/10 | Nie ma nic do odebrania | Kanał: #przygody"
            wyp["pullBtn"].Enabled := false
            lastNotifiedSig := ""
            pendingExpNotify := false
        }

    } catch as err {
        expReadyCount := 0
        expReadyCommands := []
        RenderExpeditionsTable([])
        wyp["pullBtn"].Enabled := false
        wyp["statusText"].Text := "Status: błąd sprawdzania API — " err.Message
    }

    wyp["checkBtn"].Enabled := true
    SetTimer(() => RefreshLauncherProfileAndStats(false), -100)
}

FetchProfileApiJson(apiUrl, forceRefresh := false) {
    global profileApiCache, profileApiCacheTtlMs

    if (Trim(apiUrl) = "")
        throw Error("Nie podano adresu API profilu.")

    now := A_TickCount
    if (!forceRefresh && profileApiCache.Has(apiUrl)) {
        cached := profileApiCache[apiUrl]
        age := now - cached.tick
        if (age >= 0 && age < profileApiCacheTtlMs)
            return cached.json
    }

    wh := ComObject("WinHttp.WinHttpRequest.5.1")
    wh.SetTimeouts(5000, 5000, 10000, 10000)
    wh.Open("GET", apiUrl, false)
    wh.SetRequestHeader("Accept", "application/json")
    wh.SetRequestHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64)")
    wh.Send()

    if (wh.Status != 200)
        throw Error("Błąd HTTP " wh.Status)

    responseText := ""
    try {
        stream := ComObject("ADODB.Stream")
        stream.Type := 1
        stream.Open()
        stream.Write(wh.ResponseBody)
        stream.Position := 0
        stream.Type := 2
        stream.Charset := "utf-8"
        responseText := stream.ReadText()
        stream.Close()
    }

    if (Trim(responseText) = "")
        responseText := wh.ResponseText

    if (Trim(responseText) = "")
        throw Error("API zwróciło pustą odpowiedź.")

    profileApiCache[apiUrl] := {json: responseText, tick: A_TickCount}
    return responseText
}

ParseAllExpeditionsFromApi(jsonText) {
    if (Trim(jsonText) = "")
        return { readyCount: 0, commands: [], allRows: [] }

    expArrayContent := ExtractJsonArrayByKey(jsonText, "expeditions")
    if (expArrayContent = "")
        return { readyCount: 0, commands: [], allRows: [] }

    items := SplitTopLevelJsonObjects(expArrayContent)
    allRows := []

    for itemObj in items {
        if !RegExMatch(itemObj, '"startTime"\s*:\s*"([^"]+)"', &mStart)
            continue
        if !RegExMatch(itemObj, '"maxTime"\s*:\s*([+-]?\d+(?:\.\d+)?)', &mMax)
            continue

        cardObj := ExtractJsonObjectByKey(itemObj, "card")
        if (cardObj = "")
            continue
        if !RegExMatch(cardObj, '"id"\s*:\s*(\d+)', &mCardId)
            continue

        cardId := mCardId[1]
        widUrl := "https://alter.sanakan.pl/card/" cardId

        rawCharUrl := ExtractJsonStringValue(cardObj, "characterUrl")
        rawCharId  := ExtractJsonNumberOrStringValue(cardObj, "character")
        charUrl := NormalizeShindenCharacterUrl(rawCharUrl, rawCharId)

        charName := ExtractJsonStringValue(cardObj, "name")
        if (charName = "")
            charName := "Karta #" cardId

        rawExpType := ExtractJsonStringValue(itemObj, "type")
        if (rawExpType = "")
            rawExpType := ExtractJsonStringValue(itemObj, "expedition")

        startTimeStr := mStart[1]
        maxMinutes := Number(mMax[1])

        timing := AnalyzeExpeditionTiming(startTimeStr, maxMinutes)
        if !IsObject(timing)
            continue

        allRows.Push({
            widUrl: widUrl,
            charUrl: charUrl,
            wid: cardId,
            name: charName,
            type: FormatExpeditionType(rawExpType),
            durText: FormatDurationMinutes(maxMinutes),
            remText: timing.isReady ? "GOTOWA" : FormatDurationMinutes(timing.remSec / 60.0),
            endText: FormatEndDateLabel(timing.endLocalTs),
            isReady: timing.isReady,
            remSec: timing.remSec,
            cmd: "s.wyprawa koniec " cardId
        })
    }

    n := allRows.Length
    loop n {
        i := A_Index
        loop (n - i) {
            j := A_Index
            if (allRows[j].remSec > allRows[j + 1].remSec) {
                tmp := allRows[j]
                allRows[j] := allRows[j + 1]
                allRows[j + 1] := tmp
            }
        }
    }

    cmds := []
    seen := Map()
    for _, r in allRows {
        if (r.isReady && !seen.Has(r.cmd)) {
            seen[r.cmd] := true
            cmds.Push(r.cmd)
        }
    }

    return {
        readyCount: cmds.Length,
        commands: cmds,
        allRows: allRows
    }
}

AnalyzeExpeditionTiming(isoStartTime, maxMinutes) {
    if !RegExMatch(
        isoStartTime,
        "^(\d{4})-(\d{2})-(\d{2})[T\s](\d{2}):(\d{2}):(\d{2})(?:\.\d+)?(Z|[+-]\d{2}:?\d{2})?$",
        &m
    ) {
        return ""
    }

    startTs := m[1] m[2] m[3] m[4] m[5] m[6]
    tzPart := m[7]
    durationSec := Round(maxMinutes * 60)
    endTs := DateAdd(startTs, durationSec, "Seconds")

    if (tzPart = "Z") {
        nowTs := A_NowUTC
        diffLocalUtc := DateDiff(A_Now, A_NowUTC, "Seconds")
        endLocalTs := DateAdd(endTs, diffLocalUtc, "Seconds")
    } else if RegExMatch(tzPart, "^([+-])(\d{2}):?(\d{2})$", &tz) {
        sign := (tz[1] = "+") ? -1 : 1
        offsetSec := sign * (Integer(tz[2]) * 3600 + Integer(tz[3]) * 60)
        endUtcTs := DateAdd(endTs, offsetSec, "Seconds")
        nowTs := A_NowUTC
        endTs := endUtcTs
        diffLocalUtc := DateDiff(A_Now, A_NowUTC, "Seconds")
        endLocalTs := DateAdd(endUtcTs, diffLocalUtc, "Seconds")
    } else {
        nowTs := A_Now
        endLocalTs := endTs
    }

    remSec := DateDiff(endTs, nowTs, "Seconds")
    return {
        isReady: (remSec <= 0),
        remSec: remSec,
        endLocalTs: endLocalTs
    }
}

ExtractJsonArrayByKey(jsonText, keyName) {
    if !RegExMatch(jsonText, '"' EscapeRegex(keyName) '"\s*:\s*\[', &m)
        return ""

    startIdx := m.Pos + m.Len
    depth := 1
    inString := false
    escapeNext := false
    len := StrLen(jsonText)
    pos := startIdx

    while (pos <= len) {
        ch := SubStr(jsonText, pos, 1)
        if escapeNext {
            escapeNext := false
        } else if (ch = "\") {
            if inString
                escapeNext := true
        } else if (ch = '"') {
            inString := !inString
        } else if !inString {
            if (ch = "[")
                depth += 1
            else if (ch = "]") {
                depth -= 1
                if (depth = 0)
                    return SubStr(jsonText, startIdx, pos - startIdx)
            }
        }
        pos += 1
    }
    return ""
}

ExtractJsonObjectByKey(jsonText, keyName) {
    if !RegExMatch(jsonText, '"' EscapeRegex(keyName) '"\s*:\s*\{', &m)
        return ""

    startIdx := m.Pos + m.Len - 1
    depth := 0
    inString := false
    escapeNext := false
    len := StrLen(jsonText)
    pos := startIdx

    while (pos <= len) {
        ch := SubStr(jsonText, pos, 1)
        if escapeNext {
            escapeNext := false
        } else if (ch = "\") {
            if inString
                escapeNext := true
        } else if (ch = '"') {
            inString := !inString
        } else if !inString {
            if (ch = "{")
                depth += 1
            else if (ch = "}") {
                depth -= 1
                if (depth = 0)
                    return SubStr(jsonText, startIdx, pos - startIdx + 1)
            }
        }
        pos += 1
    }
    return ""
}

SplitTopLevelJsonObjects(arrayInnerText) {
    objs := []
    depth := 0
    inString := false
    escapeNext := false
    objStart := 0
    len := StrLen(arrayInnerText)
    pos := 1

    while (pos <= len) {
        ch := SubStr(arrayInnerText, pos, 1)
        if escapeNext {
            escapeNext := false
        } else if (ch = "\") {
            if inString
                escapeNext := true
        } else if (ch = '"') {
            inString := !inString
        } else if !inString {
            if (ch = "{") {
                if (depth = 0)
                    objStart := pos
                depth += 1
            } else if (ch = "}") {
                depth -= 1
                if (depth = 0 && objStart > 0) {
                    objs.Push(SubStr(arrayInnerText, objStart, pos - objStart + 1))
                    objStart := 0
                }
            }
        }
        pos += 1
    }
    return objs
}

SetWypControlsState(enabled) {
    global wyp, expReadyCommands
    wyp["checkBtn"].Enabled := enabled
    wyp["bgWatchChk"].Enabled := enabled
    wyp["backBtn"].Enabled := enabled
    wyp["stopBtn"].Enabled := !enabled
    wyp["pullBtn"].Enabled := (enabled && expReadyCommands.Length > 0)
}

StartExpeditionsMacro(*) {
    global running, sendCount, commands, expReadyCommands

    if running {
        ToolTip("Makro jest już uruchomione!")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    if (expReadyCommands.Length = 0) {
        MsgBox("Brak komend 's.wyprawa koniec WID' do wysłania.", "Brak kart", "Icon!")
        return
    }

    commands := expReadyCommands.Clone()
    running := true
    sendCount := 0
    SetWypControlsState(false)

    ToolTip("ŚCIĄGANIE KART Z WYPRAWY (#przygody) URUCHOMIONE (" commands.Length ")")
    SetTimer(() => ToolTip(), -2000)

    SetTimer(RunExpeditionsMacro, -10)
}

RunExpeditionsMacro() {
    global running, commands, sendCount

    for command in commands {
        if !running
            break

        if !SendToChannel("przygody", command)
            break

        sendCount++

        if sendCount < commands.Length {
            if !Wait(10000)
                break
        }
    }

    wasRunning := running
    running := false
    SetWypControlsState(true)

    if wasRunning
        MsgBox("Wysłano komendy ściągnięcia dla " sendCount " kart na #przygody.", "Wyprawy ukończone", "Iconi")
}

; =====================================
; POMOCNICZA ZAMIANA GORĄCEJ CZEKOLADY
; =====================================

ReplaceHotChocoCommand(cmd, wid, mlekoTruskawkoweID, goracaczekoladaID, noHotChoco) {
    if !noHotChoco
        return cmd

    if (cmd = "s.use " . goracaczekoladaID . " " . wid . " 10")
        return "s.use " . mlekoTruskawkoweID . " " . wid . " 34"

    if (cmd = "s.use " . goracaczekoladaID . " " . wid . " 20")
        return "s.use " . mlekoTruskawkoweID . " " . wid . " 67"

    return cmd
}

; =====================================
; LOGIKA 1: ULEPSZENIE DO SSS
; =====================================

StartSSSMacro(*) {
    global running, sendCount, commands, sss, bukietKwiatowID, tortCzekoladowyID, wielkaFontannaID
    global completedWid, completedTag, completedOffer, completedTagEnabled

    if running {
        ToolTip("Makro jest już uruchomione!")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    wid := Trim(sss["widInput"].Value)
    rank := sss["rankList"].Text
    offer := (sss["offerChk"].Value = 1)
    tagEnabled := (sss["tagChk"].Value = 1)
    tag := Trim(sss["tagSelect"].Text)
    tsundere := (sss["tsundereChk"].Value = 1)
    noHotChoco := (sss["noHotChoco"].Value = 1)
    dokarm := (sss["dokarm"].Value = 1)
    dokarmIlosc := Trim(sss["dokarmIlosc"].Value)
    czymDokarmic := Trim(sss["czymDokarmic"].Text)

    if !RegExMatch(wid, "^\d+$") {
        MsgBox("Wpisz prawidłowy numer WID (same cyfry).")
        return
    }

    dokarmCmd := ""
    if dokarm {
        if !RegExMatch(dokarmIlosc, "^[1-9]\d*$") {
            MsgBox("Wpisz poprawną ilość dokarmienia (liczba większa od zera).")
            sss["dokarmIlosc"].Focus()
            return
        }

        feedItemId := (czymDokarmic = "fontannami") ? wielkaFontannaID : tortCzekoladowyID
        dokarmCmd := "s.use " . feedItemId . " " . wid . " " . Integer(dokarmIlosc)
    }

    commands := BuildSSSCommands(wid, rank, noHotChoco)
    if commands.Length = 0 {
        MsgBox("Nie znaleziono scenariusza dla wybranej rangi.")
        return
    }

    if tsundere
        commands.InsertAt(1, "s.use " . bukietKwiatowID . " " . wid . " tsundere")

    if dokarm
        commands.Push(dokarmCmd)

    if offer
        commands.Push("s.ofiaruj " . wid)

    if tagEnabled {
        if (tag = "") {
            MsgBox("Wybierz swój tag z listy")
            return
        }
        commands.Push("s.tag " . tag . " " . wid)
    }

    completedWid := wid
    completedTag := tag
    completedOffer := offer
    completedTagEnabled := tagEnabled

    running := true
    sendCount := 0
    SetSSSControlsState(false)

    ToolTip("MAKRO SSS URUCHOMIONE - RANGA " rank)
    SetTimer(() => ToolTip(), -2000)

    SetTimer(RunSSSMacro, -10)
}

SetSSSControlsState(enabled) {
    global sss
    sss["startBtn"].Enabled := enabled
    sss["stopBtn"].Enabled := !enabled
    sss["backBtn"].Enabled := enabled
    sss["widInput"].Enabled := enabled
    sss["rankList"].Enabled := enabled
    sss["tsundereChk"].Enabled := enabled
    sss["offerChk"].Enabled := enabled
    sss["tagChk"].Enabled := enabled
    sss["tagSelect"].Enabled := enabled
    sss["noHotChoco"].Enabled := enabled
    sss["dokarm"].Enabled := enabled
    sss["czymDokarmic"].Enabled := enabled
    sss["dokarmIlosc"].Enabled := enabled
}

BuildSSSCommands(wid, rank, noHotChoco := false) {
    global mlekoTruskawkoweID, tortCzekoladowyID, tortIlosc, pierscionekID, goracaczekoladaID

    rawCmds := []
    switch rank {
        case "E":
            rawCmds := [
                "s.waifu " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 20", "s.ulepsz " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 23", "s.ulepsz " . wid,
                "s.use " . tortCzekoladowyID . " " . wid . " " . tortIlosc,
                "s.use " . pierscionekID . " " . wid . " 4",
                "s.use " . mlekoTruskawkoweID . " " . wid . " 26", "s.ulepsz " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 28", "s.ulepsz " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 31", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 10", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 20",
                "s.use " . pierscionekID . " " . wid . " 5", "s.ulepsz " . wid
            ]
        case "D":
            rawCmds := [
                "s.waifu " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 23", "s.ulepsz " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 26", "s.ulepsz " . wid,
                "s.use " . tortCzekoladowyID . " " . wid . " " . tortIlosc,
                "s.use " . pierscionekID . " " . wid . " 3",
                "s.use " . mlekoTruskawkoweID . " " . wid . " 28", "s.ulepsz " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 31", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 10", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 20",
                "s.use " . pierscionekID . " " . wid . " 5", "s.ulepsz " . wid
            ]
        case "C":
            rawCmds := [
                "s.waifu " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 26", "s.ulepsz " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 28", "s.ulepsz " . wid,
                "s.use " . tortCzekoladowyID . " " . wid . " " . tortIlosc,
                "s.use " . pierscionekID . " " . wid . " 2",
                "s.use " . mlekoTruskawkoweID . " " . wid . " 31", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 10", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 20",
                "s.use " . pierscionekID . " " . wid . " 5", "s.ulepsz " . wid
            ]
        case "B":
            rawCmds := [
                "s.waifu " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 28", "s.ulepsz " . wid,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 31", "s.ulepsz " . wid,
                "s.use " . tortCzekoladowyID . " " . wid . " " . tortIlosc,
                "s.use " . pierscionekID . " " . wid . " 1",
                "s.use " . goracaczekoladaID . " " . wid . " 10", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 20",
                "s.use " . pierscionekID . " " . wid . " 5", "s.ulepsz " . wid
            ]
        case "A":
            rawCmds := [
                "s.waifu " . wid,
                "s.use " . tortCzekoladowyID . " " . wid . " " . tortIlosc,
                "s.use " . mlekoTruskawkoweID . " " . wid . " 31", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 10", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 20",
                "s.use " . pierscionekID . " " . wid . " 5", "s.ulepsz " . wid
            ]
        case "S":
            rawCmds := [
                "s.waifu " . wid,
                "s.use " . tortCzekoladowyID . " " . wid . " " . tortIlosc,
                "s.use " . goracaczekoladaID . " " . wid . " 10", "s.ulepsz " . wid,
                "s.use " . goracaczekoladaID . " " . wid . " 20",
                "s.use " . pierscionekID . " " . wid . " 4", "s.ulepsz " . wid
            ]
    }

    result := []
    for cmd in rawCmds {
        result.Push(ReplaceHotChocoCommand(cmd, wid, mlekoTruskawkoweID, goracaczekoladaID, noHotChoco))
    }
    return result
}

RunSSSMacro() {
    global running, commands, sendCount
    global completedWid, completedTag, completedOffer, completedTagEnabled

    for command in commands {
        if !running
            break

        channel := Mod(sendCount, 2) = 0 ? "Komendy-1" : "Komendy-2"
        if !SendToChannel(channel, command)
            break

        sendCount++

        if sendCount < commands.Length {
            if !Wait(10000)
                break
        }
    }

    wasRunning := running
    running := false
    SetSSSControlsState(true)

    if wasRunning {
        message := Format("Karta {1} została ulepszona do rangi SSS.", completedWid)
        if completedOffer
            message .= "`n + Karta została ofiarowana."
        if completedTagEnabled
            message .= Format("`n + Karta została otagowana jako {1}.", completedTag)

        ShowCompletionGui(completedWid, message)
    }
}

; =====================================
; LOGIKA 2: RESTARTER
; =====================================

StartRestarterMacro(*) {
    global running, sendCount, commands, res
    global tortCzekoladowyID, tortIlosc, pierscionekID, mlekoTruskawkoweID, goracaczekoladaID

    if running {
        ToolTip("Makro jest już uruchomione!")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    wid := Trim(res["widInput"].Value)
    repetitionsText := Trim(res["repInput"].Value)
    noHotChoco := (res["noHotChoco"].Value = 1)

    if !RegExMatch(wid, "^\d+$") {
        MsgBox("Wpisz prawidłowy numer WID (same cyfry).")
        res["widInput"].Focus()
        return
    }

    if !RegExMatch(repetitionsText, "^[1-9]\d*$") {
        MsgBox("Podaj poprawną liczbę powtórzeń większą od zera.")
        res["repInput"].Focus()
        return
    }

    repetitions := Integer(repetitionsText)
    if repetitions > 10000 {
        MsgBox("Maksymalna liczba powtórzeń to 10000.")
        res["repInput"].Focus()
        return
    }

    rawCmds := [
        "s.restart " . wid,
        "s.use " . mlekoTruskawkoweID . " " . wid . " 20", "s.ulepsz " . wid,
        "s.use " . mlekoTruskawkoweID . " " . wid . " 23", "s.ulepsz " . wid,
        "s.use " . tortCzekoladowyID . " " . wid . " " . tortIlosc,
        "s.use " . pierscionekID . " " . wid . " 4",
        "s.use " . mlekoTruskawkoweID . " " . wid . " 26", "s.ulepsz " . wid,
        "s.use " . mlekoTruskawkoweID . " " . wid . " 28", "s.ulepsz " . wid,
        "s.use " . mlekoTruskawkoweID . " " . wid . " 31", "s.ulepsz " . wid,
        "s.use " . goracaczekoladaID . " " . wid . " 10", "s.ulepsz " . wid,
        "s.use " . goracaczekoladaID . " " . wid . " 20",
        "s.use " . pierscionekID . " " . wid . " 5", "s.ulepsz " . wid
    ]

    commands := []
    for cmd in rawCmds {
        commands.Push(ReplaceHotChocoCommand(cmd, wid, mlekoTruskawkoweID, goracaczekoladaID, noHotChoco))
    }

    running := true
    sendCount := 0
    SetRestarterControlsState(false)

    ToolTip("RESTARTER URUCHOMIONY")
    SetTimer(() => ToolTip(), -1500)

    SetTimer(() => RunRestarterMacro(repetitions), -10)
}

SetRestarterControlsState(enabled) {
    global res
    res["startBtn"].Enabled := enabled
    res["stopBtn"].Enabled := !enabled
    res["backBtn"].Enabled := enabled
    res["widInput"].Enabled := enabled
    res["repInput"].Enabled := enabled
    res["noHotChoco"].Enabled := enabled
}

RunRestarterMacro(repetitions) {
    global running, commands, sendCount

    Loop repetitions {
        if !running
            break

        for command in commands {
            if !running
                break

            channel := Mod(sendCount, 2) = 0 ? "komendy-1" : "komendy-2"
            if !SendToChannel(channel, command)
                break

            sendCount++

            if !Wait(10000)
                break
        }

        if !running
            break
    }

    wasRunning := running
    running := false
    SetRestarterControlsState(true)

    if wasRunning
        MsgBox("Zadanie ukończone.", "Komunikat od bota", "Iconi")
}

; =====================================
; POMOCNIKI RICHEDIT (FORMATOWANIE RAPORTU)
; =====================================

FinalizeRichEditTop(hwnd) {
    if !DllCall("IsWindow", "Ptr", hwnd)
        return
    SendMessage(0x00B1, 0, 0, hwnd)
    SendMessage(0x0115, 6, 0, hwnd)
}

GetRichEditText(hwnd) {
    txtLen := SendMessage(0x000E, 0, 0, hwnd)
    if (txtLen <= 0)
        return ""
    buf := Buffer((txtLen + 1) * 2, 0)
    SendMessage(0x000D, txtLen + 1, buf.Ptr, hwnd)
    return StrGet(buf)
}

AppendStyledRun(hwnd, text, colorBgr := 0x1E1E1E, bold := false, underline := false, strikeout := false, italic := false) {
    if (text = "")
        return

    endDoc := SendMessage(0x000E, 0, 0, hwnd)
    SendMessage(0x00B1, endDoc, endDoc, hwnd)

    mask := 0x40000000
    effects := 0
    if bold {
        mask |= 0x01
        effects |= 0x01
    }
    if italic {
        mask |= 0x02
        effects |= 0x02
    }
    if underline {
        mask |= 0x04
        effects |= 0x04
    }
    if strikeout {
        mask |= 0x08
        effects |= 0x08
    }

    cf := Buffer(116, 0)
    NumPut("UInt", 116, cf, 0)
    NumPut("UInt", mask, cf, 4)
    NumPut("UInt", effects, cf, 8)
    NumPut("UInt", colorBgr & 0x00FFFFFF, cf, 20)
    SendMessage(0x0444, 0x0001, cf.Ptr, hwnd)

    SendMessage(0x00C2, false, StrPtr(text), hwnd)
}

RenderReportRichEdit(hwnd, rawText) {
    if !DllCall("IsWindow", "Ptr", hwnd)
        return
    SendMessage(0x00B1, 0, 0, hwnd)
    SendMessage(0x0115, 6, 0, hwnd)

    cDark  := 0x1E1E1E
    cGreen := 0x3B7F1B
    cRed   := 0x2828C6
    cBlue  := 0xC06515
    cGray  := 0x666666

    normText := RegExReplace(rawText, "\r?\n", "`r`n")
    firstLine := true

    loop parse, normText, "`n", "`r" {
        line := A_LoopField
        if !firstLine
            AppendStyledRun(hwnd, "`r`n", cDark, false, false, false, false)
        firstLine := false

        if (line = "")
            continue

        if RegExMatch(line, "^(FIGURKA DOCELOWA:\s*)(.+)$", &sub) {
            AppendStyledRun(hwnd, sub[1], cDark, true, false, false, false)
            AppendStyledRun(hwnd, sub[2], cBlue, true, true, false, true)
        } else if RegExMatch(line, "^(POMINIĘTO JUŻ ZAŁOŻONYCH ELEMENTÓW:\s*)(.+)$", &sub) {
            AppendStyledRun(hwnd, sub[1], cDark, true, false, false, false)
            AppendStyledRun(hwnd, sub[2], cBlue, true, false, false, false)
        } else if RegExMatch(line, "^(STATUS:\s*)(.+)$", &sub) {
            AppendStyledRun(hwnd, sub[1], cDark, true, false, false, false)
            isOk := InStr(sub[2], "MOŻNA ZŁOŻYĆ") || (!InStr(sub[2], "NIE WYSTARCZY") && !InStr(sub[2], "BRAK"))
            AppendStyledRun(hwnd, sub[2], isOk ? cGreen : cRed, true, true, false, false)
        } else if RegExMatch(line, "^(KOMENDY DO WYSŁANIA / SKOPIOWANIA:.*)$", &sub) {
            AppendStyledRun(hwnd, sub[1], cBlue, true, true, false, false)
        } else if RegExMatch(line, "^(={4,}|-{4,})$") {
            AppendStyledRun(hwnd, line, cGray, false, false, false, false)
        } else if RegExMatch(line, "^---\s+(.+?)\s+\(cel:\s*([^|]+?)\s*\|\s*zebrano:\s*([^)]+?)\)\s+---$", &sub) {
            partTitle := sub[1]
            goalStr := Trim(sub[2])
            gotStr := Trim(sub[3])

            RegExMatch(goalStr, "([\d.]+)", &gNum)
            RegExMatch(gotStr, "([\d.]+)", &cNum)
            metGoal := (IsObject(gNum) && IsObject(cNum)) ? (Number(cNum[1]) + 0.0001 >= Number(gNum[1])) : false

            AppendStyledRun(hwnd, "--- ", cGray, false, false, false, false)
            AppendStyledRun(hwnd, partTitle, cDark, true, true, false, false)
            AppendStyledRun(hwnd, " (cel: " goalStr " | zebrano: ", cDark, false, false, false, false)
            AppendStyledRun(hwnd, gotStr, metGoal ? cGreen : cRed, true, false, false, false)
            AppendStyledRun(hwnd, ") ---", cGray, false, false, false, false)
        } else if RegExMatch(line, "^(---\s+.+?\s+\(pominięto — element już założony\)\s+---)$", &sub) {
            AppendStyledRun(hwnd, sub[1], cGray, true, false, false, true)
        } else if RegExMatch(line, "^(?:-|\s+•)\s+\[(\d+)\]\s+(.+?)\s+(\(\+[\d.]+\s+PK\))$", &sub) {
            AppendStyledRun(hwnd, "  • [" sub[1] "] " sub[2] " ", cGray, false, false, false, false)
            AppendStyledRun(hwnd, sub[3], cGreen, false, false, false, false)
        } else if RegExMatch(line, "^(\s+\[OK\])(.*)$", &sub) {
            AppendStyledRun(hwnd, sub[1], cGreen, true, false, false, false)
            AppendStyledRun(hwnd, sub[2], cGreen, false, false, false, false)
        } else if RegExMatch(line, "^(\s+\[POMINIĘTO\])(.*)$", &sub) {
            AppendStyledRun(hwnd, sub[1], cBlue, true, false, false, false)
            AppendStyledRun(hwnd, sub[2], cGray, false, false, false, true)
        } else if RegExMatch(line, "^(\s+\[!\])(.*)$", &sub) {
            AppendStyledRun(hwnd, sub[1], cRed, true, true, false, false)
            AppendStyledRun(hwnd, sub[2], cRed, true, false, false, false)
        } else if RegExMatch(line, "^(\s+\[\s*założenie:\s*)(.+?)(\s*\])$", &sub) {
            AppendStyledRun(hwnd, sub[1], cBlue, false, false, false, false)
            AppendStyledRun(hwnd, sub[2], cBlue, true, false, false, false)
            AppendStyledRun(hwnd, sub[3], cBlue, false, false, false, false)
        } else if RegExMatch(line, "^(\d+\.\s+)(.+)$", &sub) {
            AppendStyledRun(hwnd, sub[1], cGray, false, false, false, false)
            AppendStyledRun(hwnd, sub[2], cDark, true, false, false, false)
        } else {
            AppendStyledRun(hwnd, line, cDark, false, false, false, false)
        }
    }

    FinalizeRichEditTop(hwnd)
}

; =====================================
; LOGIKA 3: KALKULATOR FIGURKI (KROKI 1/3 -> 2/3 -> 3/3)
; =====================================

SyncFigInventoryEditor(textValue := "") {
    global fig, FigInvIsPlaceholder, FigInvPlaceholderText

    if !IsObject(fig) || !fig.Has("invEdit")
        return

    if (textValue = "") {
        fig["invEdit"].SetFont("c7A7A7A")
        fig["invEdit"].Value := FigInvPlaceholderText
        FigInvIsPlaceholder := true
    } else {
        fig["invEdit"].SetFont("cDefault")
        fig["invEdit"].Value := textValue
        FigInvIsPlaceholder := false
    }
}

OnFigInvFocus(*) {
    global fig, FigInvIsPlaceholder
    if FigInvIsPlaceholder {
        fig["invEdit"].SetFont("cDefault")
        fig["invEdit"].Value := ""
        FigInvIsPlaceholder := false
    }
}

OnFigInvLoseFocus(*) {
    global fig, FigInvIsPlaceholder, RawInventoryText
    if !FigInvIsPlaceholder && Trim(fig["invEdit"].Value) = "" {
        RawInventoryText := ""
        SyncFigInventoryEditor("")
    }
}

OnFigClearClick(*) {
    global RawInventoryText
    RawInventoryText := ""
    SyncFigInventoryEditor("")
}

OnFigStep1Next(*) {
    global RawInventoryText, ParsedItems, fig, FigInvIsPlaceholder

    if FigInvIsPlaceholder {
        RawInventoryText := ""
    } else {
        RawInventoryText := fig["invEdit"].Value
        if (Trim(RawInventoryText) = "") {
            RawInventoryText := ""
            SyncFigInventoryEditor("")
        }
    }

    items := ParseInventory(RawInventoryText)
    if (items.Length = 0) {
        MsgBox("Nie wykryto żadnych części figurek ani szkieletów w wklejonym tekście.", "Brak części", "Icon!")
        return
    }

    ParsedItems := items
    ShowFigStep2()
}

ShowFigStep2(*) {
    global Qualities, QualityNames, PartReqPK, ParsedItems, SelectedTargetQual, FigureParts
    global SkippedFigureParts, FigStep2SkipChecks, launcherGui, sssGui, resGui, figGui, wypGui, iconPath

    launcherGui.Hide()
    sssGui.Hide()
    resGui.Hide()
    figGui.Hide()
    wypGui.Hide()

    step2Gui := Gui(, "Kalkulator figurki — Krok 2/3: Wybór figurki")
    step2Gui.SetFont("s10", "Segoe UI")
    step2Gui.MenuBar := CreateSharedMenuBar()
    ApplyWindowIcon(step2Gui, iconPath)

    partCount := 0
    univCount := 0
    for _, it in ParsedItems {
        if (it.kind = "part")
            partCount += 1
        else
            univCount += 1
    }

    step2Gui.Add("Text", "xm ym w500", "Wykryto pozycji w ekwipunku: " ParsedItems.Length " (części dedykowane: " partCount ", szkielety/uniwersalne: " univCount ")")
    step2Gui.Add("Text", "xm y+14 w500", "Wybierz docelową jakość figurki:")

    ddlChoices := []
    defaultIdx := 1
    for idx, q in Qualities {
        ddlChoices.Push(QualityNames[q] " (" q ") — " PartReqPK[q] " PK / część")
        if (q = SelectedTargetQual)
            defaultIdx := idx
    }

    ddlTarget := step2Gui.Add("DropDownList", "xm y+6 w340 Choose" defaultIdx, ddlChoices)
    txtReqDetail := step2Gui.Add("Text", "xm y+10 w500 c333333", "")

    UpdateReqText(*) {
        q := Qualities[ddlTarget.Value]
        reqPart := PartReqPK[q]
        reqTotal := reqPart * FigureParts.Length
        txtReqDetail.Text := "Wymagania dla " QualityNames[q] " (" q "): " reqPart " PK na każdą z 7 części (" reqTotal " PK łącznie)."
    }
    UpdateReqText()
    ddlTarget.OnEvent("Change", UpdateReqText)

    step2Gui.Add("Text", "xm y+14 w500", "Odznacz elementy figurki już założone (zostaną pominięte przy budowie):")
    FigStep2SkipChecks := Map()
    for idx, pName in FigureParts {
        opt := (idx = 1) ? "xm y+6 w160" : (Mod(idx - 1, 3) = 0 ? "xm y+6 w160" : "x+10 yp w160")
        chk := step2Gui.Add("CheckBox", opt, pName)
        if (SkippedFigureParts.Has(pName) && SkippedFigureParts[pName])
            chk.Value := 1
        FigStep2SkipChecks[pName] := chk
    }

    btnBack := step2Gui.Add("Button", "xm y+22 w130 h34", "<< Wstecz")
    btnCalc := step2Gui.Add("Button", "x+12 yp w170 h34 +Default", "Oblicz")

    btnBack.OnEvent("Click", (*) => (step2Gui.Destroy(), SwitchWindow("FIGURKA")))
    btnCalc.OnEvent("Click", OnCalcClick)
    step2Gui.OnEvent("Close", (*) => ExitApp())

    step2Gui.Show("AutoSize Center")

    OnCalcClick(*) {
        global SelectedTargetQual, ParsedItems, FigGeneratedCommands, FigCanBuildAll, activeMode
        global SkippedFigureParts, FigStep2SkipChecks, FigureParts

        SelectedTargetQual := Qualities[ddlTarget.Value]
        SkippedFigureParts := Map()
        for _, pName in FigureParts {
            SkippedFigureParts[pName] := (FigStep2SkipChecks.Has(pName) && FigStep2SkipChecks[pName].Value = 1)
        }

        sim := SimulateFigureBuild(ParsedItems, SelectedTargetQual, SkippedFigureParts)
        FigGeneratedCommands := sim.commands
        FigCanBuildAll := sim.canBuildAll
        step2Gui.Destroy()
        activeMode := "FIGURKA"
        ShowFigStep3(sim.report, SelectedTargetQual, sim.commands, sim.canBuildAll)
    }
}

ShowFigStep3(reportText, targetQual, genCmds, canBuildAll) {
    global QualityNames, activeMode, iconPath

    activeMode := "FIGURKA"
    step3Gui := Gui("+Resize", "Kalkulator figurki — Krok 3/3: Wynik (" QualityNames[targetQual] " " targetQual ")")
    step3Gui.SetFont("s10", "Segoe UI")
    step3Gui.MenuBar := CreateSharedMenuBar()
    ApplyWindowIcon(step3Gui, iconPath)

    step3Gui.Add("Text", "xm ym w660", "Raport budowy oraz lista komend dla bota (z uwzględnieniem zmian ID po wyzerowaniu sztuk):")
    reOut := step3Gui.Add("Custom", "ClassRichEdit50W xm y+8 w660 h380 +ReadOnly +HScroll +VScroll +0x4 +0x1000 +0x0040")
    step3Gui.SetFont("s9.5", "Consolas")
    RenderReportRichEdit(reOut.Hwnd, reportText)
    step3Gui.SetFont("s10", "Segoe UI")

    btnCopyCmds := step3Gui.Add("Button", "xm y+14 w155 h34", "Kopiuj komendy")
    btnSendCmds := step3Gui.Add("Button", "x+10 yp w175 h34", "Wyślij na Discorda (F8)")
    btnStopCmds := step3Gui.Add("Button", "x+10 yp w115 h34 Disabled", "Zatrzymaj")

    btnChangeFig := step3Gui.Add("Button", "xm y+10 w155 h32", "Zmień figurkę")
    btnNewInv := step3Gui.Add("Button", "x+10 yp w155 h32", "Nowy ekwipunek")
    btnMenu := step3Gui.Add("Button", "x+10 yp w140 h32", "← Menu główne")

    if (!canBuildAll || genCmds.Length = 0) {
        btnCopyCmds.Enabled := false
        btnSendCmds.Enabled := false
    }

    global figResultUi := Map(
        "copyBtn", btnCopyCmds,
        "sendBtn", btnSendCmds,
        "stopBtn", btnStopCmds,
        "changeBtn", btnChangeFig,
        "newBtn", btnNewInv,
        "menuBtn", btnMenu,
        "canBuildAll", canBuildAll,
        "hasCmds", genCmds.Length > 0
    )

    btnCopyCmds.OnEvent("Click", CopyGeneratedFigureCommands)
    btnSendCmds.OnEvent("Click", StartFigureCommandsMacro)
    btnStopCmds.OnEvent("Click", StopCurrentMacro)
    btnChangeFig.OnEvent("Click", (*) => (step3Gui.Destroy(), ShowFigStep2()))
    btnNewInv.OnEvent("Click", (*) => (step3Gui.Destroy(), SwitchWindow("FIGURKA")))
    btnMenu.OnEvent("Click", (*) => (step3Gui.Destroy(), BackToMenu()))
    step3Gui.OnEvent("Close", (*) => ExitApp())

    step3Gui.Show("AutoSize Center")
    FinalizeRichEditTop(reOut.Hwnd)
    SetTimer(() => FinalizeRichEditTop(reOut.Hwnd), -50)
}

SetFigSendControlsState(enabled) {
    global figResultUi
    try {
        canSend := enabled && figResultUi["canBuildAll"] && figResultUi["hasCmds"]
        figResultUi["copyBtn"].Enabled := canSend
        figResultUi["sendBtn"].Enabled := canSend
        figResultUi["stopBtn"].Enabled := !enabled
        figResultUi["changeBtn"].Enabled := enabled
        figResultUi["newBtn"].Enabled := enabled
        figResultUi["menuBtn"].Enabled := enabled
    }
}

CopyGeneratedFigureCommands(*) {
    global FigGeneratedCommands
    if (FigGeneratedCommands.Length = 0) {
        MsgBox("Brak wygenerowanych komend do skopiowania.")
        return
    }
    text := ""
    for _, cmd in FigGeneratedCommands {
        text .= cmd "`r`n"
    }
    A_Clipboard := Trim(text, "`r`n")
    ToolTip("Skopiowano " FigGeneratedCommands.Length " komend do schowka!")
    SetTimer(() => ToolTip(), -1500)
}

StartFigureCommandsMacro(*) {
    global running, sendCount, commands, FigGeneratedCommands, FigCanBuildAll

    if running {
        ToolTip("Makro jest już uruchomione!")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    if (!FigCanBuildAll || FigGeneratedCommands.Length = 0) {
        MsgBox("Nie można wysłać komend — figurka nie ma kompletnych zasobów lub brak komend.")
        return
    }

    commands := FigGeneratedCommands.Clone()
    running := true
    sendCount := 0
    SetFigSendControlsState(false)

    ToolTip("WYSYŁANIE KOMEND FIGURKI URUCHOMIONE")
    SetTimer(() => ToolTip(), -2000)

    SetTimer(RunFigureCommandsMacro, -10)
}

RunFigureCommandsMacro() {
    global running, commands, sendCount

    for command in commands {
        if !running
            break

        channel := Mod(sendCount, 2) = 0 ? "Komendy-1" : "Komendy-2"
        if !SendToChannel(channel, command)
            break

        sendCount++

        if sendCount < commands.Length {
            if !Wait(10000)
                break
        }
    }

    wasRunning := running
    running := false
    SetFigSendControlsState(true)

    if wasRunning
        MsgBox("Wysłano wszystkie komendy budowy figurki.", "Komunikat od bota", "Iconi")
}

; =====================================================================
; PARSER I WIRTUALNY STAN EKWIPUNKU (Z KOREKTĄ ID)
; =====================================

ParseInventory(rawText) {
    global Qualities, FigureParts
    result := []

    loop parse, rawText, "`n", "`r" {
        line := Trim(A_LoopField)
        if (line = "")
            continue

        if !RegExMatch(line, "^\[(\d+)\]\s+(.+?)\s+x(\d+)\s*$", &m)
            continue

        invId := Integer(m[1])
        itemName := Trim(m[2])
        totalQty := Integer(m[3])

        qual := ExtractQuality(itemName)
        if (qual = "")
            continue

        kind := ""
        partName := ""

        if InStr(itemName, "Szkielet figurki") {
            kind := "skeleton"
        } else if InStr(itemName, "Uniwersalna część figurki") {
            kind := "universal"
        } else {
            for _, p in FigureParts {
                if InStr(itemName, p " figurki") {
                    kind := "part"
                    partName := p
                    break
                }
            }
        }

        if (kind = "")
            continue

        result.Push({
            id: invId,
            origId: invId,
            name: itemName,
            qual: qual,
            qualRank: QualityRank(qual),
            kind: kind,
            part: partName,
            qty: totalQty
        })
    }

    return result
}

ExtractQuality(name) {
    global Qualities
    for _, q in Qualities {
        if RegExMatch(name, "(?:^|\s)" EscapeRegex(q) "(?:\s|$)")
            return q
    }
    return ""
}

QualityRank(q) {
    global Qualities
    for idx, item in Qualities {
        if (item = q)
            return idx
    }
    return 999
}

EscapeRegex(str) {
    return RegExReplace(str, "[.\\+*?\[\](){}^$|]", "\$0")
}

ConsumeVirtualItem(vInv, itemObj, amount) {
    if (amount <= 0)
        return
    if (amount > itemObj.qty)
        amount := itemObj.qty

    itemObj.qty -= amount

    if (itemObj.qty <= 0) {
        removedId := itemObj.id
        idxToRemove := 0
        for idx, entry in vInv {
            if (entry = itemObj) {
                idxToRemove := idx
                break
            }
        }
        if (idxToRemove > 0)
            vInv.RemoveAt(idxToRemove)

        for _, entry in vInv {
            if (entry.id > removedId)
                entry.id -= 1
        }
    }
}

FindEquipCandidate(vInv, partName, targetQual) {
    best := ""
    for _, entry in vInv {
        if (entry.qual != targetQual || entry.qty < 1)
            continue
        isDedicated := (entry.kind = "part" && entry.part = partName)
        isUniversal := (entry.kind = "universal")
        if (!isDedicated && !isUniversal)
            continue

        if !IsObject(best) {
            best := entry
        } else {
            entryIsDed := (entry.kind = "part" && entry.part = partName)
            bestIsDed := (best.kind = "part" && best.part = partName)
            if (entryIsDed && !bestIsDed)
                best := entry
        }
    }
    return best
}

; =====================================
; SYMULACJA BUDOWY FIGURKI I OPTYMALIZACJA PK
; =====================================

SimulateFigureBuild(items, targetQual, skippedParts := "") {
    global FigureParts, PartReqPK, PKMatrix, QualityNames

    if !IsObject(skippedParts)
        skippedParts := Map()

    reqPK := PartReqPK[targetQual]

    vInv := []
    for _, it in items {
        vInv.Push({
            id: it.id,
            origId: it.origId,
            name: it.name,
            qual: it.qual,
            qualRank: it.qualRank,
            kind: it.kind,
            part: it.part,
            qty: it.qty
        })
    }

    canBuildAll := true
    totalMissingPK := 0.0
    genCommands := []
    partSections := []
    activePartsCount := 0
    skippedCount := 0

    for _, partName in FigureParts {
        if (skippedParts.Has(partName) && skippedParts[partName]) {
            skippedCount += 1
            sec := "--- " partName " (pominięto — element już założony) ---`r`n"
            sec .= "  [POMINIĘTO] Nie generuje komend ani zużycia zasobów.`r`n"
            partSections.Push(sec)
            continue
        }

        activePartsCount += 1
        currentPK := 0.0
        usedLog := []
        partCmds := []

        equipSlot := FindEquipCandidate(vInv, partName, targetQual)
        reservedForEquip := IsObject(equipSlot) ? 1 : 0

        currentPK := FillPartFromVInv(vInv, partName, "dedicated", targetQual, reqPK, currentPK, equipSlot, reservedForEquip, usedLog, partCmds)

        if (currentPK + 0.00001 < reqPK) {
            currentPK := FillPartFromVInv(vInv, partName, "shared", targetQual, reqPK, currentPK, equipSlot, reservedForEquip, usedLog, partCmds)
        }

        missingPK := currentPK + 0.00001 < reqPK ? Round(reqPK - currentPK, 2) : 0.0
        hasEquipReady := IsObject(equipSlot) && (equipSlot.qty >= 1)

        if (missingPK > 0 || !hasEquipReady) {
            canBuildAll := false
            if (missingPK > 0)
                totalMissingPK += missingPK
        }

        if (missingPK = 0 && hasEquipReady) {
            if (activePartsCount > 1 || skippedCount > 0)
                genCommands.Push("s.wybierz element " StrLower(partName))
            for _, c in partCmds
                genCommands.Push(c)
            genCommands.Push("s.usewc " equipSlot.id)
            ConsumeVirtualItem(vInv, equipSlot, 1)
        }

        sec := "--- " partName " (cel: " reqPK " PK | zebrano: " Round(currentPK, 2) " PK) ---`r`n"
        if (usedLog.Length = 0) {
            sec .= "  Brak użytych przedmiotów do PK.`r`n"
        } else {
            for _, u in usedLog {
                sec .= "  • [" u.id "] " u.name " x" u.qty " (+" Round(u.gained, 2) " PK)`r`n"
            }
        }

        if (missingPK > 0) {
            sec .= "  [!] BRAKUJE: " missingPK " PK`r`n"
        } else {
            sec .= "  [OK] Próg osiągnięty (nadwyżka: " Round(currentPK - reqPK, 2) " PK)`r`n"
        }

        if !hasEquipReady {
            sec .= "  [!] BRAK ELEMENTU DO ZAŁOŻENIA: min. 1 szt. (" partName " lub Uniwersalna) o jakości " targetQual "`r`n"
        } else {
            sec .= "  [ założenie: [" equipSlot.id "] " equipSlot.name " x1 ]`r`n"
        }

        partSections.Push(sec)
    }

    if (activePartsCount = 0)
        canBuildAll := false

    header := "FIGURKA DOCELOWA: " QualityNames[targetQual] " (" targetQual ")`r`n"
    if (skippedCount > 0)
        header .= "POMINIĘTO JUŻ ZAŁOŻONYCH ELEMENTÓW: " skippedCount " / " FigureParts.Length "`r`n"

    if canBuildAll {
        header .= "STATUS: MOŻNA ZŁOŻYĆ POZOSTAŁE ELEMENTY (" activePartsCount " aktywnych)! Wygenerowano " genCommands.Length " komend.`r`n"
    } else if (activePartsCount = 0) {
        header .= "STATUS: WSZYSTKIE ELEMENTY SĄ JUŻ OZNACZONE JAKO ZAŁOŻONE — brak komend do wysłania.`r`n"
    } else {
        header .= "STATUS: NIE WYSTARCZY ZASOBÓW — brakuje łącznie " Round(totalMissingPK, 2) " PK (lub elementu jakości " targetQual " do założenia).`r`n"
    }
    header .= "====================================================================`r`n`r`n"

    cmdBlock := ""
    if (canBuildAll && genCommands.Length > 0) {
        cmdBlock .= "KOMENDY DO WYSŁANIA / SKOPIOWANIA:`r`n"
        cmdBlock .= "--------------------------------------------------------------------`r`n"
        for idx, cmd in genCommands {
            cmdBlock .= idx ". " cmd "`r`n"
        }
        cmdBlock .= "====================================================================`r`n`r`n"
    }

    body := ""
    for _, s in partSections {
        body .= s "`r`n"
    }

    return {
        canBuildAll: canBuildAll,
        commands: genCommands,
        report: header body cmdBlock
    }
}

FillPartFromVInv(vInv, partName, mode, targetQual, reqPK, currentPK, equipSlot, reservedForEquip, usedLog, partCmds) {
    global PKMatrix

    candidates := []
    for _, entry in vInv {
        if (mode = "dedicated") {
            if (entry.kind != "part" || entry.part != partName)
                continue
        } else {
            if (entry.kind != "skeleton" && entry.kind != "universal")
                continue
        }

        availQty := entry.qty
        if (IsObject(equipSlot) && entry = equipSlot)
            availQty -= reservedForEquip

        if (availQty <= 0)
            continue

        pkPerUnit := PKMatrix[entry.qual][targetQual]
        if (pkPerUnit <= 0)
            continue

        candidates.Push({
            entry: entry,
            availQty: availQty,
            pkPerUnit: pkPerUnit
        })
    }

    n := candidates.Length
    loop n {
        i := A_Index
        loop (n - i) {
            j := A_Index
            if (candidates[j].pkPerUnit > candidates[j + 1].pkPerUnit) {
                tmp := candidates[j]
                candidates[j] := candidates[j + 1]
                candidates[j + 1] := tmp
            }
        }
    }

    for _, cand in candidates {
        if (currentPK + 0.00001 >= reqPK)
            break

        maxAllowed := cand.entry.qty
        if (IsObject(equipSlot) && cand.entry = equipSlot)
            maxAllowed -= reservedForEquip

        if (maxAllowed <= 0)
            continue

        neededPK := reqPK - currentPK
        idealQty := Ceil((neededPK - 0.000001) / cand.pkPerUnit)
        if (idealQty < 1)
            idealQty := 1

        takeQty := idealQty < maxAllowed ? idealQty : maxAllowed
        if (takeQty > 0) {
            curId := cand.entry.id
            curName := cand.entry.name
            gained := takeQty * cand.pkPerUnit
            currentPK += gained

            usedLog.Push({
                id: curId,
                name: curName,
                qty: takeQty,
                gained: gained
            })

            partCmds.Push("s.usewc " curId " " takeQty " 1")
            ConsumeVirtualItem(vInv, cand.entry, takeQty)
        }
    }

    return currentPK
}

; =====================================
; WSPÓLNE ZATRZYMYWANIE I WYSYŁANIE
; =====================================

StopCurrentMacro(*) {
    global running, activeMode

    if !running
        return

    running := false

    if (activeMode = "SSS")
        SetSSSControlsState(true)
    else if (activeMode = "RESTARTER")
        SetRestarterControlsState(true)
    else if (activeMode = "FIGURKA")
        SetFigSendControlsState(true)
    else if (activeMode = "WYPRAWY")
        SetWypControlsState(true)

    SetFavoriteControlsState(true)

    ToolTip("MAKRO ZATRZYMANE")
    SetTimer(() => ToolTip(), -1500)
}

SendToChannel(channel, command) {
    global running

    if !running
        return false

    if !WinExist("ahk_exe Discord.exe") {
        running := false
        ToolTip("Nie znaleziono Discorda!")
        SetTimer(() => ToolTip(), -2000)
        return false
    }

    WinActivate("ahk_exe Discord.exe")
    Sleep(400)
    if !running
        return false

    Send("^k")
    Sleep(500)
    SendText("#" channel)
    Sleep(800)
    if !running
        return false

    Send("{Enter}")
    Sleep(700)
    if !running
        return false

    SendText(command)
    Sleep(500)
    Send("{Enter}")
    Sleep(700)

    return true
}

Wait(ms) {
    global running
    elapsed := 0
    while elapsed < ms {
        if !running
            return false
        Sleep(100)
        elapsed += 100
    }
    return true
}

; =====================================
; KOŃCOWE OKNO INFORMACYJNE (DLA SSS)
; =====================================

ShowCompletionGui(wid, message) {
    assetsDir := EnsureTempAssetsDir()
    imageUrl := "https://cdn2.shinden.eu/profile/" . wid . ".webp"
    webpPath := assetsDir . "\card_" . wid . ".webp"
    pngPath := assetsDir . "\card_" . wid . ".png"
    psScriptPath := assetsDir . "\convert_webp_" . wid . ".ps1"
    imageReady := false

    try {
        http := ComObject("WinHttp.WinHttpRequest.5.1")
        http.Open("GET", imageUrl, false)
        http.Send()

        if (http.Status = 200) {
            stream := ComObject("ADODB.Stream")
            stream.Type := 1
            stream.Open()
            stream.Write(http.ResponseBody)
            stream.SaveToFile(webpPath, 2)
            stream.Close()

            psScript := "param([string]$SourcePath,[string]$DestinationPath)`n"
                . "$ErrorActionPreference = 'Stop'; Add-Type -AssemblyName PresentationCore;`n"
                . "$decoder = [System.Windows.Media.Imaging.BitmapDecoder]::Create([Uri]::new($SourcePath), [System.Windows.Media.Imaging.BitmapCreateOptions]::PreservePixelFormat, [System.Windows.Media.Imaging.BitmapCacheOption]::OnLoad);`n"
                . "$encoder = New-Object System.Windows.Media.Imaging.PngBitmapEncoder; $encoder.Frames.Add($decoder.Frames[0]);`n"
                . "$outputStream = [System.IO.File]::Open($DestinationPath, [System.IO.FileMode]::Create);`n"
                . "try { $encoder.Save($outputStream) } finally { $outputStream.Dispose() }"

            FileAppend(psScript, psScriptPath, "UTF-8")

            powershellPath := A_WinDir . "\System32\WindowsPowerShell\v1.0\powershell.exe"
            sysnativePath := A_WinDir . "\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
            if (A_PtrSize = 4 && FileExist(sysnativePath))
                powershellPath := sysnativePath

            if FileExist(powershellPath) && FileExist(webpPath) {
                commandLine := '"' . powershellPath . '" -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "'
                    . psScriptPath . '" "' . webpPath . '" "' . pngPath . '"'
                exitCode := RunWait(commandLine, , "Hide")
                imageReady := (exitCode = 0 && FileExist(pngPath))
            }
        }
    } catch {
        imageReady := false
    }

    completionGui := Gui(, "Zadanie ukończone")
    completionGui.SetFont("s10", "Segoe UI")
    completionGui.MarginX := 10
    completionGui.MarginY := 10

    completionGui.Add("Text", "xm w475 Center", message)

    if imageReady {
        completionGui.Add("Picture", "xm y+12 w475 h667", pngPath)
    } else {
        completionGui.Add(
            "Text",
            "xm y+15 w475 Center",
            "Nie udało się pobrać lub odczytać zdjęcia karty.`nSprawdź, czy Windows ma WebP Image Extensions."
        )
    }

    okButton := completionGui.Add("Button", "xm y+12 w475 h30 Default", "OK")

    closeGui := (*) => CloseCompletionGui(completionGui, webpPath, pngPath, psScriptPath)
    okButton.OnEvent("Click", closeGui)
    completionGui.OnEvent("Close", closeGui)
    completionGui.Show("AutoSize")
}

CloseCompletionGui(gui, webpPath, pngPath, psScriptPath) {
    gui.Destroy()
    try FileDelete(webpPath)
    try FileDelete(pngPath)
    try FileDelete(psScriptPath)
}
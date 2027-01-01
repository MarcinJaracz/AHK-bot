#Requires AutoHotkey v2.0
#SingleInstance Force

WERSJA := "1.4.9"
URL_SKRYPTU := "https://raw.githubusercontent.com/MarcinJaracz/AHK-bot/main/Launcher.ahk"

; =====================================================================
; SYSTEM MOTYWÓW (27 MOTYWÓW KOLORYSTYCZNYCH + OBSŁUGA WIN32 / DWM)
; =====================================================================

global customThemedControls := Map()

global ThemeOrder := [
    "Light", "SolarizedLight", "OneLight",
    "SakuraLight", "LavenderMist", "SkyBreeze", "MintFresh", "Buttercup",
    "PeachSunset", "CoralPop", "TealLagoon", "RoseQuartz", "MatchaCream",
    "Dark", "Discord", "Midnight", "Sanakan", "Dracula", "Nord", "Catppuccin",
    "Gruvbox", "TokyoNight", "OneDark", "MonokaiPro", "RosePine", "Kanagawa", "Everforest"
]

global Themes := Map(
    "Light", {
		btnBg: "E1E1E1",
		btnHoverBg: "D0E4F7",
		btnBorder: "ADADAD",
        key: "Light",
        name: "Jasny (Klasyczny)",
        isDark: false,
        bg: "F0F0F0",
        panelBg: "F7F9FB",
        inputBg: "FFFFFF",
        text: "1E1E1E",
        mutedText: "555555",
        watermark: "B0B5BC",
        linkText: "0078D7",
        tblHeaderBg: "EDE6DA",
        tblHeaderBorder: "D6CEC0",
        tblHeaderText: "4A443B",
        tblRowOdd: "F4F6F9",
        tblRowEven: "EAEFF5",
        tblEmptyText: "999999",
        tblReadyBg: "DFF6DD",
        tblReadyText: "107C10",
        tblReadyName: "0B5A0B",
        reBgBgr: 0x00FBF9F7,
        reTextBgr: 0x001E1E1E,
        reGreenBgr: 0x003B7F1B,
        reRedBgr: 0x002828C6,
        reBlueBgr: 0x00C06515,
        reGrayBgr: 0x00666666
    },
    "Dark", {
		btnBg: "333337",
		btnHoverBg: "45454A",
		btnBorder: "55555B",
        key: "Dark",
        name: "Ciemny (Grafitowy)",
        isDark: true,
        bg: "1E1E1E",
		panelBg: "252526",
		inputBg: "3C3C40",
        text: "EAEAEA",
        mutedText: "A6A6A6",
        watermark: "6E737D",
        linkText: "4CC2FF",
        tblHeaderBg: "323236",
        tblHeaderBorder: "45454B",
        tblHeaderText: "DCDCDC",
        tblRowOdd: "242426",
        tblRowEven: "2B2B2E",
        tblEmptyText: "6E6E73",
        tblReadyBg: "1E3A29",
        tblReadyText: "6CCB5F",
        tblReadyName: "8EE082",
        reBgBgr: 0x00262525,
        reTextBgr: 0x00EAEAEA,
        reGreenBgr: 0x005FCB6C,
        reRedBgr: 0x006B6BFF,
        reBlueBgr: 0x00FFC24C,
        reGrayBgr: 0x009E9E9E
    },
    "Discord", {
		btnBg: "3B3E45",
		btnHoverBg: "4E525B",
		btnBorder: "585C66",
        key: "Discord",
        name: "Discord Dark (Onyx)",
        isDark: true,
        bg: "313338",
        panelBg: "2B2D31",
        inputBg: "1E1F22",
        text: "F2F3F5",
        mutedText: "B5BAC1",
        watermark: "72767D",
        linkText: "5865F2",
        tblHeaderBg: "232428",
        tblHeaderBorder: "3F4147",
        tblHeaderText: "DBDEE1",
        tblRowOdd: "2B2D31",
        tblRowEven: "35373C",
        tblEmptyText: "6D6F78",
        tblReadyBg: "1F3B2C",
        tblReadyText: "57F287",
        tblReadyName: "80F5A4",
        reBgBgr: 0x00312D2B,
        reTextBgr: 0x00F5F3F2,
        reGreenBgr: 0x0087F257,
        reRedBgr: 0x006865ED,
        reBlueBgr: 0x00F2A558,
        reGrayBgr: 0x00A8A39B
    },
    "Midnight", {
		btnBg: "23304A",
		btnHoverBg: "2F4164",
		btnBorder: "3E547E",
        key: "Midnight",
        name: "Midnight Blue (Nocny Granat)",
        isDark: true,
        bg: "141B29",
        panelBg: "1C2538",
        inputBg: "101622",
        text: "E6EEF8",
        mutedText: "94A3B8",
        watermark: "5C6D85",
        linkText: "38BDF8",
        tblHeaderBg: "222E46",
        tblHeaderBorder: "334466",
        tblHeaderText: "CBD5E1",
        tblRowOdd: "182132",
        tblRowEven: "1F2A40",
        tblEmptyText: "5B6B82",
        tblReadyBg: "153B33",
        tblReadyText: "4ADE80",
        tblReadyName: "86EFAC",
        reBgBgr: 0x0038251C,
        reTextBgr: 0x00F8EEE6,
        reGreenBgr: 0x0080DE4A,
        reRedBgr: 0x007171F8,
        reBlueBgr: 0x00F8BD38,
        reGrayBgr: 0x00B8A394
    },
    "Sanakan", {
		btnBg: "31273F",
		btnHoverBg: "423554",
		btnBorder: "5A4872",
        key: "Sanakan",
        name: "Sakura / Amethyst (Sanakan Dark)",
        isDark: true,
        bg: "1D1824",
        panelBg: "262030",
        inputBg: "17131D",
        text: "F3EAF8",
        mutedText: "B3A2C2",
        watermark: "766585",
        linkText: "C77DFF",
        tblHeaderBg: "31283E",
        tblHeaderBorder: "493B5C",
        tblHeaderText: "E2D4F0",
        tblRowOdd: "221C2B",
        tblRowEven: "2A2335",
        tblEmptyText: "6F5F7D",
        tblReadyBg: "223A2E",
        tblReadyText: "6EE7B7",
        tblReadyName: "A7F3D0",
        reBgBgr: 0x00302026,
        reTextBgr: 0x00F8EAF3,
        reGreenBgr: 0x00B7E76E,
        reRedBgr: 0x008571FB,
        reBlueBgr: 0x00FF7DC7,
        reGrayBgr: 0x00C2A2B3
    },
	"Dracula", {
        key: "Dracula",
        name: "Dracula (Fioletowy Neon)",
        isDark: true,
        bg: "282A36",
        panelBg: "21222C",
        inputBg: "343746",
        btnBg: "383A59",
        btnHoverBg: "484B70",
        btnBorder: "6272A4",
        text: "F8F8F2",
        mutedText: "9AA2C6",
        watermark: "6272A4",
        linkText: "BD93F9",
        tblHeaderBg: "1E1F29",
        tblHeaderBorder: "44475A",
        tblHeaderText: "F8F8F2",
        tblRowOdd: "282A36",
        tblRowEven: "2E303E",
        tblEmptyText: "6272A4",
        tblReadyBg: "213B30",
        tblReadyText: "50FA7B",
        tblReadyName: "8BE9FD",
        reBgBgr: 0x002C2221,
        reTextBgr: 0x00F2F8F8,
        reGreenBgr: 0x007BFA50,
        reRedBgr: 0x005555FF,
        reBlueBgr: 0x00F993BD,
        reGrayBgr: 0x00A47262
    },
    "Nord", {
        key: "Nord",
        name: "Nord (Arktyczny Błękit)",
        isDark: true,
        bg: "2E3440",
        panelBg: "272C36",
        inputBg: "3B4252",
        btnBg: "3B4252",
        btnHoverBg: "4C566A",
        btnBorder: "5E81AC",
        text: "ECEFF4",
        mutedText: "A5B1C2",
        watermark: "616E88",
        linkText: "88C0D0",
        tblHeaderBg: "242933",
        tblHeaderBorder: "434C5E",
        tblHeaderText: "E5E9F0",
        tblRowOdd: "2E3440",
        tblRowEven: "353C4A",
        tblEmptyText: "616E88",
        tblReadyBg: "2B3E38",
        tblReadyText: "A3BE8C",
        tblReadyName: "8FBCBB",
        reBgBgr: 0x00362C27,
        reTextBgr: 0x00F4EFEC,
        reGreenBgr: 0x008CBEA3,
        reRedBgr: 0x006A61BF,
        reBlueBgr: 0x00D0C088,
        reGrayBgr: 0x00886E61
    },
    "Catppuccin", {
        key: "Catppuccin",
        name: "Catppuccin Mocha (Pastelowy Ciemny)",
        isDark: true,
        bg: "1E1E2E",
        panelBg: "181825",
        inputBg: "313244",
        btnBg: "313244",
        btnHoverBg: "45475A",
        btnBorder: "585B70",
        text: "CDD6F4",
        mutedText: "A6ADC8",
        watermark: "6C7086",
        linkText: "89B4FA",
        tblHeaderBg: "11111B",
        tblHeaderBorder: "313244",
        tblHeaderText: "BAC2DE",
        tblRowOdd: "1E1E2E",
        tblRowEven: "242437",
        tblEmptyText: "6C7086",
        tblReadyBg: "1E382D",
        tblReadyText: "A6E3A1",
        tblReadyName: "94E2D5",
        reBgBgr: 0x00251818,
        reTextBgr: 0x00F4D6CD,
        reGreenBgr: 0x00A1E3A6,
        reRedBgr: 0x00A88BF3,
        reBlueBgr: 0x00FAB489,
        reGrayBgr: 0x0086706C
    },
    "Gruvbox", {
        key: "Gruvbox",
        name: "Gruvbox Dark (Ciepły Retro)",
        isDark: true,
        bg: "282828",
        panelBg: "1D2021",
        inputBg: "3C3836",
        btnBg: "3C3836",
        btnHoverBg: "504945",
        btnBorder: "665C54",
        text: "EBDBB2",
        mutedText: "BDAE93",
        watermark: "7C6F64",
        linkText: "FABD2F",
        tblHeaderBg: "1D2021",
        tblHeaderBorder: "504945",
        tblHeaderText: "D5C4A1",
        tblRowOdd: "282828",
        tblRowEven: "32302F",
        tblEmptyText: "7C6F64",
        tblReadyBg: "2D3A24",
        tblReadyText: "B8BB26",
        tblReadyName: "8EC07C",
        reBgBgr: 0x0021201D,
        reTextBgr: 0x00B2DBEB,
        reGreenBgr: 0x0026BBB8,
        reRedBgr: 0x003449FB,
        reBlueBgr: 0x002FFDFA,
        reGrayBgr: 0x00646F7C
    },
    "TokyoNight", {
        key: "TokyoNight",
        name: "Tokyo Night (Cyberpunk Indygowy)",
        isDark: true,
        bg: "1A1B26",
        panelBg: "16161E",
        inputBg: "292E42",
        btnBg: "292E42",
        btnHoverBg: "3B4261",
        btnBorder: "545C7E",
        text: "C0CAF5",
        mutedText: "9AA5CE",
        watermark: "565F89",
        linkText: "7AA2F7",
        tblHeaderBg: "13131A",
        tblHeaderBorder: "292E42",
        tblHeaderText: "A9B1D6",
        tblRowOdd: "1A1B26",
        tblRowEven: "202230",
        tblEmptyText: "565F89",
        tblReadyBg: "1C3832",
        tblReadyText: "9ECE6A",
        tblReadyName: "7DCFFF",
        reBgBgr: 0x001E1616,
        reTextBgr: 0x00F5CAC0,
        reGreenBgr: 0x006ACE9E,
        reRedBgr: 0x008E7AF7,
        reBlueBgr: 0x00F7A27A,
        reGrayBgr: 0x00895F56
    },
    "SolarizedLight", {
        key: "SolarizedLight",
        name: "Solarized Light (Kremowy Pergamin)",
        isDark: false,
        bg: "FDF6E3",
        panelBg: "EEE8D5",
        inputBg: "FFFDF7",
        btnBg: "EEE8D5",
        btnHoverBg: "E2DBC4",
        btnBorder: "93A1A1",
        text: "586E75",
        mutedText: "839496",
        watermark: "93A1A1",
        linkText: "268BD2",
        tblHeaderBg: "E6DFC8",
        tblHeaderBorder: "D3CBB3",
        tblHeaderText: "475B62",
        tblRowOdd: "FDF6E3",
        tblRowEven: "F5EEDB",
        tblEmptyText: "93A1A1",
        tblReadyBg: "E2F0D9",
        tblReadyText: "6B8E23",
        tblReadyName: "2AA198",
        reBgBgr: 0x00D5E8EE,
        reTextBgr: 0x00756E58,
        reGreenBgr: 0x00009985,
        reRedBgr: 0x002F32DC,
        reBlueBgr: 0x00D28B26,
        reGrayBgr: 0x00A1A193
    },
	"OneDark", {
        key: "OneDark",
        name: "One Dark Pro (Klasyk Atom / VS Code)",
        isDark: true,
        bg: "282C34",
        panelBg: "21252B",
        inputBg: "323842",
        btnBg: "323842",
        btnHoverBg: "3E4451",
        btnBorder: "528BFF",
        text: "ABB2BF",
        mutedText: "828997",
        watermark: "5C6370",
        linkText: "61AFEF",
        tblHeaderBg: "1E2227",
        tblHeaderBorder: "3E4451",
        tblHeaderText: "D7DAE0",
        tblRowOdd: "282C34",
        tblRowEven: "2C313A",
        tblEmptyText: "5C6370",
        tblReadyBg: "253B2E",
        tblReadyText: "98C379",
        tblReadyName: "56B6C2",
        reBgBgr: 0x002B2521,
        reTextBgr: 0x00BFB2AB,
        reGreenBgr: 0x0079C398,
        reRedBgr: 0x00756CE0,
        reBlueBgr: 0x00EFAF61,
        reGrayBgr: 0x0070635C
    },
    "MonokaiPro", {
        key: "MonokaiPro",
        name: "Monokai Pro (Sublime / Złoto i Róż)",
        isDark: true,
        bg: "2D2A2E",
        panelBg: "221F22",
        inputBg: "3B373D",
        btnBg: "3B373D",
        btnHoverBg: "4B464E",
        btnBorder: "727072",
        text: "FCFCFA",
        mutedText: "A5A3A6",
        watermark: "727072",
        linkText: "FFD866",
        tblHeaderBg: "19181A",
        tblHeaderBorder: "49464B",
        tblHeaderText: "FCFCFA",
        tblRowOdd: "2D2A2E",
        tblRowEven: "353136",
        tblEmptyText: "727072",
        tblReadyBg: "293E2D",
        tblReadyText: "A9DC76",
        tblReadyName: "78DCE8",
        reBgBgr: 0x00221F22,
        reTextBgr: 0x00FAFCFC,
        reGreenBgr: 0x0076DCA9,
        reRedBgr: 0x008861FF,
        reBlueBgr: 0x0066D8FF,
        reGrayBgr: 0x00727072
    },
    "RosePine", {
        key: "RosePine",
        name: "Rosé Pine (Aksamitny Róż i Śliwka)",
        isDark: true,
        bg: "191724",
        panelBg: "1F1D2E",
        inputBg: "2A273F",
        btnBg: "26233A",
        btnHoverBg: "363252",
        btnBorder: "6E6A86",
        text: "E0DEF4",
        mutedText: "908CAA",
        watermark: "6E6A86",
        linkText: "EBBCBA",
        tblHeaderBg: "15131E",
        tblHeaderBorder: "2A273F",
        tblHeaderText: "E0DEF4",
        tblRowOdd: "191724",
        tblRowEven: "211E30",
        tblEmptyText: "6E6A86",
        tblReadyBg: "1F343D",
        tblReadyText: "9CCFD8",
        tblReadyName: "EBBCBA",
        reBgBgr: 0x002E1D1F,
        reTextBgr: 0x00F4DEE0,
        reGreenBgr: 0x00D8CF9C,
        reRedBgr: 0x00926FEB,
        reBlueBgr: 0x00BABCEB,
        reGrayBgr: 0x00866A6E
    },
    "Kanagawa", {
        key: "Kanagawa",
        name: "Kanagawa (Japoński Atrament Sumi)",
        isDark: true,
        bg: "1F1F28",
        panelBg: "16161D",
        inputBg: "2A2A37",
        btnBg: "2A2A37",
        btnHoverBg: "363646",
        btnBorder: "54546D",
        text: "DCD7BA",
        mutedText: "A6A69C",
        watermark: "727169",
        linkText: "7E9CD8",
        tblHeaderBg: "16161D",
        tblHeaderBorder: "363646",
        tblHeaderText: "C8C093",
        tblRowOdd: "1F1F28",
        tblRowEven: "262631",
        tblEmptyText: "727169",
        tblReadyBg: "25372A",
        tblReadyText: "98BB6C",
        tblReadyName: "7FB4CA",
        reBgBgr: 0x001D1616,
        reTextBgr: 0x00BAD7DC,
        reGreenBgr: 0x006CBB98,
        reRedBgr: 0x00625DE4,
        reBlueBgr: 0x00D89C7E,
        reGrayBgr: 0x00697172
    },
    "Everforest", {
        key: "Everforest",
        name: "Everforest Dark (Leśna Zieleń i Mech)",
        isDark: true,
        bg: "2D353B",
        panelBg: "232A2E",
        inputBg: "3A454A",
        btnBg: "343F44",
        btnHoverBg: "425056",
        btnBorder: "56635F",
        text: "D3C6AA",
        mutedText: "9DA9A0",
        watermark: "7A8478",
        linkText: "A7C080",
        tblHeaderBg: "1E2326",
        tblHeaderBorder: "475258",
        tblHeaderText: "D3C6AA",
        tblRowOdd: "2D353B",
        tblRowEven: "343F44",
        tblEmptyText: "7A8478",
        tblReadyBg: "334535",
        tblReadyText: "A7C080",
        tblReadyName: "83C092",
        reBgBgr: 0x002E2A23,
        reTextBgr: 0x00AAC6D3,
        reGreenBgr: 0x0080C0A7,
        reRedBgr: 0x00807EE6,
        reBlueBgr: 0x00BBB77F,
        reGrayBgr: 0x0078847A
    },
    "OneLight", {
        key: "OneLight",
        name: "One Light (Chłodny Jasny Szary)",
        isDark: false,
        bg: "FAFAFA",
        panelBg: "F0F0F2",
        inputBg: "FFFFFF",
        btnBg: "EAEAEF",
        btnHoverBg: "DCE4F2",
        btnBorder: "C2C4CC",
        text: "383A42",
        mutedText: "696C77",
        watermark: "A0A1A7",
        linkText: "4078F2",
        tblHeaderBg: "E5E5E6",
        tblHeaderBorder: "D0D0D4",
        tblHeaderText: "383A42",
        tblRowOdd: "FAFAFA",
        tblRowEven: "F2F2F4",
        tblEmptyText: "A0A1A7",
        tblReadyBg: "E1F3E4",
        tblReadyText: "50A14F",
        tblReadyName: "0184BC",
        reBgBgr: 0x00F2F0F0,
        reTextBgr: 0x00423A38,
        reGreenBgr: 0x004FA150,
        reRedBgr: 0x004956E4,
        reBlueBgr: 0x00F27840,
        reGrayBgr: 0x00A7A1A0
    },
	"SakuraLight", {
        key: "SakuraLight",
        name: "Sakura Light (Kwitnąca Wiśnia)",
        isDark: false,
        bg: "FFF0F5",
        panelBg: "FCE0EA",
        inputBg: "FFFFFF",
        btnBg: "F9D2E0",
        btnHoverBg: "F4B8CE",
        btnBorder: "E09AB4",
        text: "3D1E2E",
        mutedText: "7A4E63",
        watermark: "C797AD",
        linkText: "D63384",
        tblHeaderBg: "F7CBE0",
        tblHeaderBorder: "E0A6BE",
        tblHeaderText: "4A1D33",
        tblRowOdd: "FFF5F8",
        tblRowEven: "FCE8EF",
        tblEmptyText: "B88BA0",
        tblReadyBg: "DCFCE7",
        tblReadyText: "15803D",
        tblReadyName: "14532D",
        reBgBgr: 0x00EAE0FC,
        reTextBgr: 0x002E1E3D,
        reGreenBgr: 0x003D8015,
        reRedBgr: 0x00391EE1,
        reBlueBgr: 0x008433D6,
        reGrayBgr: 0x00634E7A
    },
    "LavenderMist", {
        key: "LavenderMist",
        name: "Lavender Mist (Fioletowy Pastel)",
        isDark: false,
        bg: "F3E8FF",
        panelBg: "E9D5FF",
        inputBg: "FFFFFF",
        btnBg: "DFC4FE",
        btnHoverBg: "D2ABFD",
        btnBorder: "B886E8",
        text: "2E1065",
        mutedText: "6B21A8",
        watermark: "A882D6",
        linkText: "7E22CE",
        tblHeaderBg: "DEC4FC",
        tblHeaderBorder: "C09BEB",
        tblHeaderText: "3B0764",
        tblRowOdd: "F7F0FF",
        tblRowEven: "EFE2FF",
        tblEmptyText: "9D7AC7",
        tblReadyBg: "D1FAE5",
        tblReadyText: "047857",
        tblReadyName: "064E3B",
        reBgBgr: 0x00FFD5E9,
        reTextBgr: 0x0065102E,
        reGreenBgr: 0x00577804,
        reRedBgr: 0x00481DE1,
        reBlueBgr: 0x00CE227E,
        reGrayBgr: 0x00A8216B
    },
    "SkyBreeze", {
        key: "SkyBreeze",
        name: "Sky Breeze (Pełny Błękit)",
        isDark: false,
        bg: "E0F2FE",
        panelBg: "BAE6FD",
        inputBg: "FFFFFF",
        btnBg: "A8DDFB",
        btnHoverBg: "84CCF7",
        btnBorder: "5AAEE0",
        text: "0C4A6E",
        mutedText: "0369A1",
        watermark: "6AA4C9",
        linkText: "0284C7",
        tblHeaderBg: "B3E2FC",
        tblHeaderBorder: "7DC4EC",
        tblHeaderText: "082F49",
        tblRowOdd: "EDF8FF",
        tblRowEven: "D6EEFE",
        tblEmptyText: "6B9EC0",
        tblReadyBg: "DCFCE7",
        tblReadyText: "15803D",
        tblReadyName: "14532D",
        reBgBgr: 0x00FDE6BA,
        reTextBgr: 0x006E4A0C,
        reGreenBgr: 0x003D8015,
        reRedBgr: 0x002626DC,
        reBlueBgr: 0x00C78402,
        reGrayBgr: 0x00A16903
    },
    "MintFresh", {
        key: "MintFresh",
        name: "Mint Fresh (Świeża Mięta)",
        isDark: false,
        bg: "DCFCE7",
        panelBg: "BBF7D0",
        inputBg: "FFFFFF",
        btnBg: "A3F0BF",
        btnHoverBg: "80E4A5",
        btnBorder: "4CC47B",
        text: "064E3B",
        mutedText: "047857",
        watermark: "5FA882",
        linkText: "059669",
        tblHeaderBg: "A9F2C3",
        tblHeaderBorder: "68D491",
        tblHeaderText: "053B2C",
        tblRowOdd: "EBFFF2",
        tblRowEven: "D3F9E0",
        tblEmptyText: "64A683",
        tblReadyBg: "CCFBF1",
        tblReadyText: "0F766E",
        tblReadyName: "134E4A",
        reBgBgr: 0x00D0F7BB,
        reTextBgr: 0x003B4E06,
        reGreenBgr: 0x00468015,
        reRedBgr: 0x002626DC,
        reBlueBgr: 0x00699605,
        reGrayBgr: 0x00577804
    },
    "Buttercup", {
        key: "Buttercup",
        name: "Buttercup (Słoneczny Żółty)",
        isDark: false,
        bg: "FEF9C3",
        panelBg: "FEF08A",
        inputBg: "FFFDF5",
        btnBg: "FDE668",
        btnHoverBg: "FBD840",
        btnBorder: "D9B226",
        text: "422006",
        mutedText: "713F12",
        watermark: "B89D52",
        linkText: "B45309",
        tblHeaderBg: "FCE762",
        tblHeaderBorder: "DFBE3A",
        tblHeaderText: "361904",
        tblRowOdd: "FEFCE0",
        tblRowEven: "FDF3A6",
        tblEmptyText: "A68C48",
        tblReadyBg: "DCFCE7",
        tblReadyText: "15803D",
        tblReadyName: "14532D",
        reBgBgr: 0x008AF0FE,
        reTextBgr: 0x00062042,
        reGreenBgr: 0x003D8015,
        reRedBgr: 0x001C1CB9,
        reBlueBgr: 0x000953B4,
        reGrayBgr: 0x00123F71
    },
    "PeachSunset", {
        key: "PeachSunset",
        name: "Peach Sunset (Brzoskwiniowy)",
        isDark: false,
        bg: "FFEDD5",
        panelBg: "FED7AA",
        inputBg: "FFFBF5",
        btnBg: "FDCB92",
        btnHoverBg: "FBB970",
        btnBorder: "E0954B",
        text: "431407",
        mutedText: "7C2D12",
        watermark: "C48966",
        linkText: "EA580C",
        tblHeaderBg: "FDCC94",
        tblHeaderBorder: "E4A462",
        tblHeaderText: "3A1105",
        tblRowOdd: "FFF4E5",
        tblRowEven: "FFE2BF",
        tblEmptyText: "B57B59",
        tblReadyBg: "DCFCE7",
        tblReadyText: "15803D",
        tblReadyName: "14532D",
        reBgBgr: 0x00AAD7FE,
        reTextBgr: 0x00071443,
        reGreenBgr: 0x003D8015,
        reRedBgr: 0x001C1CB9,
        reBlueBgr: 0x000C58EA,
        reGrayBgr: 0x00122D7C
    },
    "CoralPop", {
        key: "CoralPop",
        name: "Coral Pop (Koralowy Czerwony)",
        isDark: false,
        bg: "FFE4E6",
        panelBg: "FECDD3",
        inputBg: "FFFFFF",
        btnBg: "FDB4BE",
        btnHoverBg: "FB95A4",
        btnBorder: "E17082",
        text: "4C0519",
        mutedText: "881337",
        watermark: "C47A8D",
        linkText: "E11D48",
        tblHeaderBg: "FDB9C2",
        tblHeaderBorder: "E68B98",
        tblHeaderText: "400415",
        tblRowOdd: "FFF0F2",
        tblRowEven: "FFD9DE",
        tblEmptyText: "B56B7D",
        tblReadyBg: "D1FAE5",
        tblReadyText: "047857",
        tblReadyName: "064E3B",
        reBgBgr: 0x00D3CDFE,
        reTextBgr: 0x0019054C,
        reGreenBgr: 0x00577804,
        reRedBgr: 0x00481DE1,
        reBlueBgr: 0x00481DE1,
        reGrayBgr: 0x00371388
    },
    "TealLagoon", {
        key: "TealLagoon",
        name: "Teal Lagoon (Morski Turkus)",
        isDark: false,
        bg: "CCFBF1",
        panelBg: "99F6E4",
        inputBg: "F7FFFD",
        btnBg: "7AEED9",
        btnHoverBg: "52DFC6",
        btnBorder: "2BB5A0",
        text: "134E4A",
        mutedText: "0F766E",
        watermark: "4D9E96",
        linkText: "0D9488",
        tblHeaderBg: "8CF2DF",
        tblHeaderBorder: "4ACAB6",
        tblHeaderText: "0D3D3A",
        tblRowOdd: "E3FDF8",
        tblRowEven: "B8F7EB",
        tblEmptyText: "52948D",
        tblReadyBg: "DCFCE7",
        tblReadyText: "15803D",
        tblReadyName: "14532D",
        reBgBgr: 0x00E4F699,
        reTextBgr: 0x004A4E13,
        reGreenBgr: 0x003D8015,
        reRedBgr: 0x002626DC,
        reBlueBgr: 0x0088940D,
        reGrayBgr: 0x006E760F
    },
    "RoseQuartz", {
        key: "RoseQuartz",
        name: "Rose Quartz (Cukierkowy Róż)",
        isDark: false,
        bg: "FCE7F3",
        panelBg: "FBCFE8",
        inputBg: "FFFFFF",
        btnBg: "F9B4DA",
        btnHoverBg: "F694CA",
        btnBorder: "DC6CA8",
        text: "500724",
        mutedText: "9D174D",
        watermark: "C77DA0",
        linkText: "DB2777",
        tblHeaderBg: "FABCE0",
        tblHeaderBorder: "E08BB8",
        tblHeaderText: "45061F",
        tblRowOdd: "FDF2F8",
        tblRowEven: "FADAE9",
        tblEmptyText: "B56B91",
        tblReadyBg: "DCFCE7",
        tblReadyText: "15803D",
        tblReadyName: "14532D",
        reBgBgr: 0x00E8CFFB,
        reTextBgr: 0x00240750,
        reGreenBgr: 0x003D8015,
        reRedBgr: 0x00481DE1,
        reBlueBgr: 0x007727DB,
        reGrayBgr: 0x004D179D
    },
    "MatchaCream", {
        key: "MatchaCream",
        name: "Matcha Cream (Limonkowa Matcha)",
        isDark: false,
        bg: "ECFCCB",
        panelBg: "D9F99D",
        inputBg: "FBFFF2",
        btnBg: "C9F47A",
        btnHoverBg: "B5EB54",
        btnBorder: "8BC32B",
        text: "1A2E05",
        mutedText: "3F6212",
        watermark: "7D994F",
        linkText: "4D7C0F",
        tblHeaderBg: "CEF786",
        tblHeaderBorder: "A2D644",
        tblHeaderText: "162604",
        tblRowOdd: "F4FDE0",
        tblRowEven: "E0F8AE",
        tblEmptyText: "748C4D",
        tblReadyBg: "DCFCE7",
        tblReadyText: "15803D",
        tblReadyName: "14532D",
        reBgBgr: 0x009DF9D9,
        reTextBgr: 0x00052E1A,
        reGreenBgr: 0x003D8015,
        reRedBgr: 0x001C1CB9,
        reBlueBgr: 0x000F7C4D,
        reGrayBgr: 0x0012623F
    }
)

MarkCustomThemed(ctrl) {
    global customThemedControls
    if IsObject(ctrl)
        customThemedControls[ctrl.Hwnd] := true
    return ctrl
}

SetWindowDarkTitleBar(hwnd, enableDark) {
    if !DllCall("IsWindow", "Ptr", hwnd)
        return
    val := Buffer(4, 0)
    NumPut("Int", enableDark ? 1 : 0, val, 0)
    DllCall("dwmapi\DwmSetWindowAttribute", "Ptr", hwnd, "UInt", 20, "Ptr", val.Ptr, "UInt", 4)
    DllCall("dwmapi\DwmSetWindowAttribute", "Ptr", hwnd, "UInt", 19, "Ptr", val.Ptr, "UInt", 4)
}

ApplyThemeToGui(guiObj, theme := "") {
    global customThemedControls
    if !IsObject(guiObj)
        return
    if !IsObject(theme)
        theme := GetTheme()

    guiObj.BackColor := theme.bg
    SetWindowDarkTitleBar(guiObj.Hwnd, theme.isDark)

    for ctrl in guiObj {
        ctrlType := ctrl.Type
        isCustom := customThemedControls.Has(ctrl.Hwnd)

        if (ctrlType = "Text" || ctrlType = "CheckBox" || ctrlType = "Radio" || ctrlType = "GroupBox") {
            if !isCustom {
                try ctrl.SetFont("c" theme.text)
            }
            if (ctrlType = "CheckBox" || ctrlType = "Radio") {
                try DllCall("uxtheme\SetWindowTheme", "Ptr", ctrl.Hwnd, "Str", theme.isDark ? "DarkMode_Explorer" : "", "Ptr", 0)
            }
        } else if (ctrlType = "Edit") {
            try ctrl.Opt("Background" theme.inputBg)
            try ctrl.SetFont("c" theme.text)
            try DllCall("uxtheme\SetWindowTheme", "Ptr", ctrl.Hwnd, "Str", theme.isDark ? "DarkMode_Explorer" : "", "Ptr", 0)
            SyncSinglePlaceholder(ctrl.Hwnd)
        } else if (ctrlType = "DropDownList" || ctrlType = "ComboBox") {
            try ctrl.SetFont("c" theme.text)
            try DllCall("uxtheme\SetWindowTheme", "Ptr", ctrl.Hwnd, "Str", theme.isDark ? "DarkMode_CFD" : "", "Ptr", 0)

            cbi := Buffer(40 + A_PtrSize * 3, 0)
            NumPut("UInt", cbi.Size, cbi, 0)
            if DllCall("user32\GetComboBoxInfo", "Ptr", ctrl.Hwnd, "Ptr", cbi.Ptr) {
                hwndList := NumGet(cbi, 40 + A_PtrSize * 2, "Ptr")
                if hwndList
                    try DllCall("uxtheme\SetWindowTheme", "Ptr", hwndList, "Str", theme.isDark ? "DarkMode_Explorer" : "", "Ptr", 0)
            }
        } else if (ctrlType = "Button") {
            if theme.isDark {
                try DllCall("uxtheme\SetWindowTheme", "Ptr", ctrl.Hwnd, "Str", "", "Str", "")
            } else {
                try DllCall("uxtheme\SetWindowTheme", "Ptr", ctrl.Hwnd, "Ptr", 0, "Ptr", 0)
            }
        } else if (ctrlType = "Custom") {
            try SendMessage(0x0443, 0, theme.reBgBgr, ctrl.Hwnd)
            try DllCall("uxtheme\SetWindowTheme", "Ptr", ctrl.Hwnd, "Str", theme.isDark ? "DarkMode_Explorer" : "", "Ptr", 0)
        }
        try ctrl.Redraw()
    }

    SyncThemedMenuBar(guiObj)
    try DllCall("RedrawWindow", "Ptr", guiObj.Hwnd, "Ptr", 0, "Ptr", 0, "UInt", 0x0085)
}

global customPlaceholders := Map()

SetEditPlaceholder(editCtrl, placeholderText) {
    global customPlaceholders
    hwnd := editCtrl.Hwnd
    customPlaceholders[hwnd] := {
        ctrl: editCtrl,
        text: placeholderText,
        isShowing: false
    }

    DllCall("User32\SendMessageW", "Ptr", hwnd, "UInt", 0x1501, "Ptr", 1, "Str", "")

    editCtrl.OnEvent("Focus", (*) => OnCustomPlaceholderFocus(hwnd))
    editCtrl.OnEvent("LoseFocus", (*) => OnCustomPlaceholderLoseFocus(hwnd))
    SyncSinglePlaceholder(hwnd)
}

OnCustomPlaceholderFocus(hwnd) {
    global customPlaceholders
    if !customPlaceholders.Has(hwnd)
        return
    item := customPlaceholders[hwnd]
    if item.isShowing {
        item.isShowing := false
        item.ctrl.SetFont("c" GetTheme().text)
        item.ctrl.Value := ""
    }
}

OnCustomPlaceholderLoseFocus(hwnd) {
    global customPlaceholders
    if !customPlaceholders.Has(hwnd)
        return
    item := customPlaceholders[hwnd]
    if (!item.isShowing && Trim(item.ctrl.Value) = "") {
        SyncSinglePlaceholder(hwnd)
    }
}

SyncSinglePlaceholder(hwnd) {
    global customPlaceholders
    if !customPlaceholders.Has(hwnd)
        return
    item := customPlaceholders[hwnd]
    if !DllCall("IsWindow", "Ptr", hwnd)
        return

    theme := GetTheme()
    if (item.isShowing || Trim(item.ctrl.Value) = "") {
        item.isShowing := true
        phColor := theme.isDark ? "FFFFFF" : theme.mutedText
        item.ctrl.SetFont("c" phColor)
        item.ctrl.Value := item.text
    } else {
        item.ctrl.SetFont("c" theme.text)
    }
}

GetRealEditValue(editCtrl) {
    global customPlaceholders
    if customPlaceholders.Has(editCtrl.Hwnd) && customPlaceholders[editCtrl.Hwnd].isShowing
        return ""
    return editCtrl.Value
}

RefreshAllPlaceholders() {
    global customPlaceholders
    for hwnd, _ in customPlaceholders {
        SyncSinglePlaceholder(hwnd)
    }
}

; =====================================================================
; SYSTEM CHANGELOGA (PLIK changelog.json + GRUPOWANIE PO WERSJI)
; =====================================================================

global URL_CHANGELOG := "https://raw.githubusercontent.com/MarcinJaracz/AHK-bot/main/changelog.json"
global localChangelogCachePath := A_AppData "\SanakanBot\changelog.json"
global repoChangelogPath := A_ScriptDir "\changelog.json"

Cl_ExtractJsonStringValue(jsonText, keyName) {
    escapedKey := RegExReplace(keyName, "[.\\+*?\[\](){}^$|]", "\$0")
    if RegExMatch(jsonText, '"' escapedKey '"\s*:\s*"((?:\\.|[^"\\])*)"', &m)
        return m[1]
    return ""
}

Cl_ExtractJsonArrayByKey(jsonText, keyName) {
    escapedKey := RegExReplace(keyName, "[.\\+*?\[\](){}^$|]", "\$0")
    if !RegExMatch(jsonText, '"' escapedKey '"\s*:\s*\[', &m)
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

Cl_SplitTopLevelJsonObjects(arrayInnerText) {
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

EscapeJsonString(str) {
    s := String(str)
    s := StrReplace(s, "\", "\\")
    s := StrReplace(s, '"', '\"')
    s := StrReplace(s, "`r", "")
    s := StrReplace(s, "`n", "\n")
    s := StrReplace(s, "`t", "\t")
    return s
}

ParseChangelogJson(jsonText) {
    entries := []
    if (Trim(String(jsonText)) = "")
        return entries

    for itemObj in Cl_SplitTopLevelJsonObjects(jsonText) {
        ver := Trim(DecodeJsonEscapes(Cl_ExtractJsonStringValue(itemObj, "version")))
        if (ver = "")
            continue

        dt := Trim(DecodeJsonEscapes(Cl_ExtractJsonStringValue(itemObj, "date")))
        changesArrRaw := Cl_ExtractJsonArrayByKey(itemObj, "changes")
        changes := []

        if (changesArrRaw != "") {
            pos := 1
            while RegExMatch(changesArrRaw, '"((?:\\.|[^"\\])*)"', &m, pos) {
                line := Trim(DecodeJsonEscapes(m[1]))
                if (line != "")
                    changes.Push(line)
                pos := m.Pos + m.Len
            }
        }

        if (changes.Length > 0) {
            entries.Push({
                version: ver,
                date: dt,
                changes: changes
            })
        }
    }

    n := entries.Length
    loop n {
        i := A_Index
        loop (n - i) {
            j := A_Index
            if (VerCompare(entries[j].version, entries[j + 1].version) < 0) {
                tmp := entries[j]
                entries[j] := entries[j + 1]
                entries[j + 1] := tmp
            }
        }
    }

    return entries
}

SerializeChangelogJson(entries) {
    out := "[`r`n"
    for idx, entry in entries {
        out .= "  {`r`n"
        out .= '    "version": "' EscapeJsonString(entry.version) '",`r`n'
        out .= '    "date": "' EscapeJsonString(entry.date) '",`r`n'
        out .= '    "changes": [`r`n'

        for cIdx, chText in entry.changes {
            comma := (cIdx < entry.changes.Length) ? "," : ""
            out .= '      "' EscapeJsonString(chText) '"' comma "`r`n"
        }

        out .= "    ]`r`n"
        entryComma := (idx < entries.Length) ? "," : ""
        out .= "  }" entryComma "`r`n"
    }
    out .= "]`r`n"
    return out
}

BumpPatchVersion(verStr) {
    if RegExMatch(Trim(verStr), "^(\d+)\.(\d+)\.(\d+)$", &m)
        return m[1] "." m[2] "." (Integer(m[3]) + 1)
    return verStr
}

UpdateScriptVersionLine(newVer) {
    try {
        code := FileRead(A_ScriptFullPath, "UTF-8")
        updatedCode := RegExReplace(code, 'm)^(WERSJA\s*:=\s*")[^"]+(")', "${1}" newVer "${2}", &count, 1)
        if (count = 1 && updatedCode != code) {
            f := FileOpen(A_ScriptFullPath, "w", "UTF-8")
            f.Write(updatedCode)
            f.Close()
            return true
        }
    } catch as err {
        MsgBox("Nie udało się zaktualizować zmiennej WERSJA w pliku skryptu:`n" err.Message, "Błąd zapisu", "Iconx")
    }
    return false
}

PushChangelog(changeText, targetVersion := "", customDate := "") {
    global WERSJA, repoChangelogPath, localChangelogCachePath

    cleanText := Trim(String(changeText))
    if (cleanText = "")
        return false

    ver := (Trim(String(targetVersion)) != "") ? Trim(String(targetVersion)) : WERSJA
    dt  := (Trim(String(customDate)) != "") ? Trim(String(customDate)) : FormatTime(A_Now, "dd.MM.yyyy")

    entries := []
    sourceFile := FileExist(repoChangelogPath) ? repoChangelogPath : (FileExist(localChangelogCachePath) ? localChangelogCachePath : "")
    if (sourceFile != "") {
        try {
            rawJson := FileRead(sourceFile, "UTF-8")
            entries := ParseChangelogJson(rawJson)
        }
    }

    foundIdx := 0
    for idx, entry in entries {
        if (entry.version = ver) {
            foundIdx := idx
            break
        }
    }

    if (foundIdx > 0) {
        alreadyExists := false
        for _, existingLine in entries[foundIdx].changes {
            if (existingLine = cleanText) {
                alreadyExists := true
                break
            }
        }
        if !alreadyExists
            entries[foundIdx].changes.InsertAt(1, cleanText)
        entries[foundIdx].date := dt
    } else {
        entries.InsertAt(1, {
            version: ver,
            date: dt,
            changes: [cleanText]
        })
    }

    entries := ParseChangelogJson(SerializeChangelogJson(entries))
    finalJson := SerializeChangelogJson(entries)

    try {
        fRepo := FileOpen(repoChangelogPath, "w", "UTF-8-RAW")
        fRepo.Write(finalJson)
        fRepo.Close()
    } catch as err {
        MsgBox("Nie udało się zapisać pliku changelog.json w folderze skryptu:`n" err.Message, "Błąd zapisu", "Iconx")
        return false
    }

    try {
        EnsureConfigDir()
        fCache := FileOpen(localChangelogCachePath, "w", "UTF-8-RAW")
        fCache.Write(finalJson)
        fCache.Close()
    }

    return true
}

LoadChangelogEntries(forceRemote := true) {
    global URL_CHANGELOG, repoChangelogPath, localChangelogCachePath

    jsonText := ""

    if forceRemote {
        try {
            wh := ComObject("WinHttp.WinHttpRequest.5.1")
            wh.SetTimeouts(4000, 4000, 7000, 7000)
            wh.Open("GET", URL_CHANGELOG "?t=" A_TickCount, false)
            wh.SetRequestHeader("Cache-Control", "no-cache, no-store, must-revalidate")
            wh.SetRequestHeader("Pragma", "no-cache")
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
                jsonText := stream.ReadText()
                stream.Close()

                if (Trim(jsonText) != "") {
                    try {
                        EnsureConfigDir()
                        fCache := FileOpen(localChangelogCachePath, "w", "UTF-8-RAW")
                        fCache.Write(jsonText)
                        fCache.Close()
                    }
                }
            }
        } catch {
        }
    }

    if (Trim(jsonText) = "") {
        if FileExist(repoChangelogPath) {
            try jsonText := FileRead(repoChangelogPath, "UTF-8")
        } else if FileExist(localChangelogCachePath) {
            try jsonText := FileRead(localChangelogCachePath, "UTF-8")
        }
    }

    return ParseChangelogJson(jsonText)
}

; =====================================================================
; SPRAWDZANIE AKTUALIZACJI Z GITHUBA
; =====================================================================

global updHttpReq := ""
global updCheckStartTick := 0
global updCheckShowErrors := false
global updCheckOwnerHwnd := 0
global updCheckTimeoutMs := 5000

SprawdzAktualizacjeAsync(showErrors := false, ownerHwnd := 0) {
    global URL_SKRYPTU, updHttpReq, updCheckStartTick, updCheckShowErrors, updCheckOwnerHwnd

    ; Jeśli jedno sprawdzanie już trwa — nie dublujemy
    if IsObject(updHttpReq)
        return

    updCheckShowErrors := showErrors
    updCheckOwnerHwnd := ownerHwnd
    updCheckStartTick := A_TickCount

    try {
        whr := ComObject("WinHttp.WinHttpRequest.5.1")
        whr.SetTimeouts(2000, 2000, 5000, 5000)
        whr.Open("GET", URL_SKRYPTU "?t=" A_TickCount, true) ; true = asynchronicznie
        whr.SetRequestHeader("Cache-Control", "no-cache, no-store, must-revalidate")
        whr.SetRequestHeader("Pragma", "no-cache")
        whr.Send()

        updHttpReq := whr
        SetTimer(PollUpdateCheck, 150) ; sprawdzaj co 150 ms bez blokowania GUI
    } catch as err {
        updHttpReq := ""
        if showErrors
            MsgBox("Błąd uruchamiania sprawdzania aktualizacji: " err.Message)
    }
}

PollUpdateCheck() {
    global WERSJA, updHttpReq, updCheckStartTick, updCheckShowErrors, updCheckOwnerHwnd, updCheckTimeoutMs

    if !IsObject(updHttpReq) {
        SetTimer(PollUpdateCheck, 0)
        return
    }

    try {
        ; WaitForResponse(0) NIE blokuje wątku — zwraca od razu true/false
        if !updHttpReq.WaitForResponse(0) {
            if (A_TickCount - updCheckStartTick >= updCheckTimeoutMs) {
                SetTimer(PollUpdateCheck, 0)
                try updHttpReq.Abort()
                updHttpReq := ""
                if updCheckShowErrors
                    MsgBox("Timeout: serwer nie odpowiedział w czasie.")
            }
            return
        }

        ; Odpowiedź przyszła — zatrzymujemy timer
        SetTimer(PollUpdateCheck, 0)
        whr := updHttpReq
        updHttpReq := ""

        if (whr.Status != 200) {
            if updCheckShowErrors
                MsgBox("Błąd HTTP: " whr.Status)
            return
        }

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
                zalegleZmiany := []
                try {
                    zalegleZmiany := PobierzZmianyMiedzyWersjami(WERSJA, zdalnaWersja)
                } catch {
                    zalegleZmiany := "Dostępna jest nowa wersja v" zdalnaWersja " (nie udało się pobrać listy zmian)."
                }

                if ShowUpdateAvailableDialog(zdalnaWersja, WERSJA, zalegleZmiany, updCheckOwnerHwnd)
                    ZaktualizujSkrypt(nowyKod, WERSJA, zdalnaWersja)
            }
        }
    } catch as err {
        SetTimer(PollUpdateCheck, 0)
        updHttpReq := ""
        if updCheckShowErrors
            MsgBox("Błąd sprawdzania aktualizacji: " err.Message)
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

    while RegExMatch(s, "\\u([0-9A-Fa-f]{4})", &m) {
        ch := Chr(Integer("0x" m[1]))
        s := SubStr(s, 1, m.Pos - 1) . ch . SubStr(s, m.Pos + m.Len)
    }
    return s
}

PobierzZmianyMiedzyWersjami(fromVer, toVer, maxVersions := 20) {
    matched := []
    try {
        allEntries := LoadChangelogEntries(true)
        for _, entry in allEntries {
            if (entry.version != "") {
                if ((fromVer = "" || VerCompare(entry.version, fromVer) > 0)
                 && (toVer = ""   || VerCompare(entry.version, toVer) <= 0)) {
                    matched.Push(entry)
                    if (matched.Length >= maxVersions)
                        break
                }
            }
        }

        if (matched.Length = 0 && allEntries.Length > 0)
            matched.Push(allEntries[1])
    } catch {
    }
    return matched
}

; Ustawia wcięcie akapitu i wiszący punktor (hanging indent) w RichEdit50W (x64)
; Jednostki w twipsach (1 px ≈ 15 twipsów przy 96 DPI)
SetRichEditParagraphIndent(hwnd, firstLineTwips := 0, wrapOffsetTwips := 0) {
    if !DllCall("IsWindow", "Ptr", hwnd)
        return

    pf := Buffer(188, 0)
    NumPut("UInt", 188, pf, 0)
    NumPut("UInt", 0x15, pf, 4) ; PFM_STARTINDENT | PFM_OFFSET | PFM_TABSTOPS
    NumPut("Int", firstLineTwips, pf, 12)
    NumPut("Int", wrapOffsetTwips, pf, 20)

    if (wrapOffsetTwips > 0) {
        NumPut("Short", 1, pf, 24)
        NumPut("Int", firstLineTwips + wrapOffsetTwips, pf, 28)
    } else {
        NumPut("Short", 0, pf, 24)
    }

    SendMessage(0x0447, 0, pf.Ptr, hwnd) ; EM_SETPARAFORMAT
}

; Renderowanie zgrupowanych wersji z idealnie wyrównanym wiszącym punktorem "•"
RenderGroupedChangelogToRichEdit(hwnd, versionEntries, fallbackText := "") {
    if !DllCall("IsWindow", "Ptr", hwnd)
        return

    t := GetTheme()
    SendMessage(0x0443, 0, t.reBgBgr, hwnd)
    DllCall("SetWindowTextW", "Ptr", hwnd, "Str", "")

    cDark  := t.reTextBgr
    cBlue  := t.reBlueBgr
    cGray  := t.reGrayBgr
    cGreen := t.reGreenBgr

    if (!IsObject(versionEntries) || versionEntries.Length = 0) {
        SetRichEditParagraphIndent(hwnd, 0, 0)
        msg := (fallbackText != "")
            ? fallbackText
            : "Brak szczegółowego opisu zmian (nie udało się odczytać pliku changelog.json)."
        AppendStyledRun(hwnd, msg, cDark, false, false, false, false)
        FinalizeRichEditTop(hwnd)
        return
    }

    for idx, entry in versionEntries {
        if (idx > 1) {
            AppendStyledRun(hwnd, "`r`n`r`n", cDark)
        }

        ; Nagłówek wersji (np. v1.2.8 • 15.12.2026) — bez wcięcia
        SetRichEditParagraphIndent(hwnd, 0, 0)

        verLabel := (entry.version != "") ? ("v" entry.version) : "Aktualizacja"
        AppendStyledRun(hwnd, verLabel, cBlue, true, false, false, false)

        if (entry.date != "")
            AppendStyledRun(hwnd, "  •  " entry.date, cGray, false, false, false, false)

        ; Punkty zmian:
        ; Kropka zaczyna się na 225 twipsach (15 px), tekst na 420 twipsach (28 px)
        for _, changeLine in entry.changes {
            AppendStyledRun(hwnd, "`r`n", cDark)
            SetRichEditParagraphIndent(hwnd, 0, 240)
            AppendStyledRun(hwnd, "•`t", cGreen, true, false, false, false)

            msgFormatted := RegExReplace(changeLine, "\r?\n", "`r`n")
            AppendStyledRun(hwnd, msgFormatted, cDark, false, false, false, false)
        }
    }

    ; Nie wywołujemy już SetRichEditParagraphIndent na samym końcu,
    ; żeby nie nadpisać wcięcia ostatniego punktu w v1.0.0!
    FinalizeRichEditTop(hwnd)
}

CheckAndShowPostUpdateNotes() {
    global WERSJA, configIniPath, launcherGui, iconPath

    EnsureConfigDir()
    fromVer := ""
    toVer   := ""
	lastKnownVer := ""
    didAutoUpdate := false

    try {
        fromVer := Trim(String(IniRead(configIniPath, "Update", "PendingFromVer", "")))
        toVer   := Trim(String(IniRead(configIniPath, "Update", "PendingToVer", "")))
        didAutoUpdate := (IniRead(configIniPath, "Update", "AutoUpdated", "0") = "1")
    }

    if (fromVer != "" || toVer != "" || didAutoUpdate) {
        try IniWrite("", configIniPath, "Update", "PendingFromVer")
        try IniWrite("", configIniPath, "Update", "PendingToVer")
        try IniWrite("0", configIniPath, "Update", "AutoUpdated")
    }
	
	if (lastKnownVer != "" && ReadIniInt("Update", "InstallTelemetrySent", 0) = 0) {
        WriteIniInt("Update", "InstallTelemetrySent", 1)
    }
	
    try IniWrite(WERSJA, configIniPath, "Update", "LastKnownVersion")

    if (!didAutoUpdate || toVer = "" || fromVer = "" || VerCompare(WERSJA, toVer) != 0)
        return

    theme := GetTheme()
    versionRange := PobierzZmianyMiedzyWersjami(fromVer, WERSJA)

    totalBulletCount := 0
    for _, vEntry in versionRange
        totalBulletCount += vEntry.changes.Length

    postGui := Gui("+AlwaysOnTop +Owner" launcherGui.Hwnd, "Zaktualizowano do wersji v" WERSJA)
    postGui.SetFont("s10", "Segoe UI")
    postGui.MarginX := 16
    postGui.MarginY := 14
    ApplyWindowIcon(postGui, iconPath)

    postGui.SetFont("s11 Bold", "Segoe UI")
    postGui.Add("Text", "xm ym w480", "Zaktualizowano aplikację do wersji v" WERSJA "!")
    postGui.SetFont("s9.5 Norm", "Segoe UI")

    subText := (fromVer != "" && fromVer != WERSJA)
        ? ("Zaktualizowano z wersji v" fromVer " → v" WERSJA " (liczba zmian po drodze: " totalBulletCount "):")
        : "Oto lista wprowadzonych zmian:"
    MarkCustomThemed(postGui.Add("Text", "xm y+4 w480 c" theme.mutedText, subText))

    reNotes := postGui.Add("Custom", "ClassRichEdit50W xm y+10 w480 h220 +ReadOnly +VScroll -Tabstop +0x4 +0x1000 +0x0040")
    SetRichEditMargins(reNotes.Hwnd, 12, 12, 8, 8)
    RenderGroupedChangelogToRichEdit(reNotes.Hwnd, versionRange)

    btnChangelog := postGui.Add("Button", "xm y+14 w235 h34", "Pełna historia zmian")
    btnOk        := postGui.Add("Button", "x+10 yp w235 h34 +Default", "Super, dzięki!")

    ApplyThemeToGui(postGui, theme)

    reNotes.OnCommand(0x0100, (*) => LockStaticTextBox(reNotes.Hwnd, btnOk.Hwnd))
    btnChangelog.OnEvent("Click", (*) => (postGui.Destroy(), ShowChangelogWindow()))
    btnOk.OnEvent("Click", (*) => postGui.Destroy())
    postGui.OnEvent("Close", (*) => postGui.Destroy())

    postGui.Show("AutoSize Center")
    FinalizeRichEditTop(reNotes.Hwnd)
    LockStaticTextBox(reNotes.Hwnd, btnOk.Hwnd)
    btnOk.Focus()
}

SendUpdateTelemetry(fromVer, toVer) {
    global profileUsername, currentThemeKey, bgExpWatchEnabled

	webhookUrl := "https://discordwebhookurl.mj24up.workers.dev/telemetry"
	
    ; Pobierz sam nick gracza (z pamięci, INI lub bezpośrednio z API)
    userNick := Trim(profileUsername)
    if (userNick = "")
        userNick := Trim(ReadIniStr("LauncherProfile", "Username", ""))

    if (userNick = "") {
        apiUrl := BuildProfileApiUrl(ReadExpProfileUrl())
        if (apiUrl != "") {
            try {
                profJson := FetchProfileApiJson(apiUrl, false)
                pData := ParseProfileData(profJson)
                if (pData.username != "") {
                    userNick := pData.username
                    ApplyProfileData(pData)
                    SaveProfileDataToIni(pData)
                }
            }
        }
    }

    if (userNick = "") {
        userId := ExtractExpeditionUserId(ReadExpProfileUrl())
        userNick := (userId != "") ? ("Gracz #" userId) : "Nieznany gracz"
    }

    installId := GetFnv1a32Hex(A_ComputerName "|" A_UserName)
    isNewInstall := (StrUpper(Trim(String(fromVer))) = "NOWA INSTALACJA")

    titleText  := isNewInstall ? "✨ Nowa instalacja aplikacji" : "🔄 Zaktualizowano aplikację"
    embedColor := isNewInstall ? 5763719 : 5793266 ; zielony dla nowej instalacji, niebieski dla aktualizacji

    ; Nagłówek Markdown "# Nick" w description embeda wyświetli duży napis na Discordzie
    descText := "# " userNick

    verFromRaw := Trim(String(fromVer))
    verFromLabel := RegExMatch(verFromRaw, "^\d") ? ("v" verFromRaw) : verFromRaw
    verText := isNewInstall
        ? ("**v" Trim(String(toVer)) "** (pierwsze uruchomienie)")
        : (verFromLabel " → **v" Trim(String(toVer)) "**")

    bgWatch := bgExpWatchEnabled ? "Włączone" : "Wyłączone"
    osInfo  := A_OSVersion " (" (A_Is64bitOS ? "x64" : "x86") ")"
    nowStr  := FormatTime(A_Now, "dd.MM.yyyy HH:mm")

    payload := Format(
        '{"username":"AHK Bot • Telemetria","embeds":[{"title":"{1}","description":"{2}","color":{3},"fields":['
        . '{"name":"Wersja","value":"{4}","inline":true},'
        . '{"name":"ID instalacji","value":"{5}","inline":true},'
        . '{"name":"Motyw","value":"{6}","inline":true},'
        . '{"name":"Wyprawy w tle","value":"{7}","inline":true},'
        . '{"name":"System","value":"{8}","inline":true}'
        . '],"footer":{"text":"AHK-bot • {9}"}}]}',
        EscapeJsonString(titleText),
        EscapeJsonString(descText),
        embedColor,
        EscapeJsonString(verText),
        EscapeJsonString(installId),
        EscapeJsonString(currentThemeKey),
        EscapeJsonString(bgWatch),
        EscapeJsonString(osInfo),
        EscapeJsonString(nowStr)
    )

    try {
        wh := ComObject("WinHttp.WinHttpRequest.5.1")
        wh.SetTimeouts(4000, 4000, 6000, 6000)
        wh.Open("POST", webhookUrl, false)
        wh.SetRequestHeader("Content-Type", "application/json; charset=utf-8")
        wh.Send(payload)
        return (wh.Status >= 200 && wh.Status < 300)
    } catch {
        return false
    }
}

TrySendNewInstallTelemetry() {
    global WERSJA
    if (ReadIniInt("Update", "InstallTelemetrySent", 0) = 1)
        return false

    if SendUpdateTelemetry("NOWA INSTALACJA", WERSJA) {
        WriteIniInt("Update", "InstallTelemetrySent", 1)
        return true
    }
    return false
}

SendExpeditionWebhook(readyCount, readyRows) {
    global profileUsername

    workerUrl := "https://discordwebhookurl.mj24up.workers.dev/expeditions"

    discordUserId := ReadDiscordUserId()

    if RegExMatch(discordUserId, "^\d{15,21}$") {
        mentionText := "<@" discordUserId ">"
    } else {
        ; Fallback: jeśli użytkownik nie wpisał Discord ID, pokaż sam nick (bez pingu)
        userNick := Trim(profileUsername)
        if (userNick = "")
            userNick := Trim(ReadIniStr("LauncherProfile", "Username", ""))
        if (userNick = "")
            userNick := "Nieznany gracz"
        mentionText := "@" userNick
    }

    ; Budowa listy gotowych kart
    cardsList := ""
    for _, row in readyRows {
        if row.isReady {
            cardsList .= "• **" row.name "** (``" row.wid "``) — ``" row.cmd "``" "`n"
        }
    }
    if (cardsList = "")
        cardsList := "Brak szczegółów."

    kartPhrase := (readyCount = 1)
        ? "1 karta jest gotowa do odbioru!"
        : (readyCount " kart jest gotowych do odbioru!")

    nowStr := FormatTime(A_Now, "dd.MM.yyyy HH:mm")

    payload := Format(
        '{"username":"AHK Bot • Wyprawy","content":"{1}","embeds":[{"title":"✅ {2}","description":"{3}","color":5763719,"footer":{"text":"AHK-bot • {4}"}}]}',
        EscapeJsonString(mentionText),
        EscapeJsonString(kartPhrase),
        EscapeJsonString(Trim(cardsList, "`n")),
        EscapeJsonString(nowStr)
    )

    try {
        wh := ComObject("WinHttp.WinHttpRequest.5.1")
        wh.SetTimeouts(4000, 4000, 6000, 6000)
        wh.Open("POST", workerUrl, false)
        wh.SetRequestHeader("Content-Type", "application/json; charset=utf-8")
        wh.Send(payload)
        return (wh.Status >= 200 && wh.Status < 300)
    } catch {
        return false
    }
}

SyncExpeditionSubscription(enabled) {
    global profileUsername

    workerUrl := "https://expeditions.mj24up.workers.dev/subscribe"

    userId := ExtractExpeditionUserId(ReadExpProfileUrl())
    if (userId = "")
        return false

    discordUserId := ReadDiscordUserId()
    userNick := Trim(profileUsername)
    if (userNick = "")
        userNick := Trim(ReadIniStr("LauncherProfile", "Username", ""))
    if (userNick = "")
        userNick := "Gracz #" userId

    payload := Format(
        '{"userId":"{1}","discordId":"{2}","username":"{3}","enabled":{4}}',
        EscapeJsonString(userId),
        EscapeJsonString(discordUserId),
        EscapeJsonString(userNick),
        enabled ? "true" : "false"
    )

    try {
        wh := ComObject("WinHttp.WinHttpRequest.5.1")
        wh.SetTimeouts(4000, 4000, 6000, 6000)
        wh.Open("POST", workerUrl, false)
        wh.SetRequestHeader("Content-Type", "application/json; charset=utf-8")
        wh.Send(payload)
        return (wh.Status >= 200 && wh.Status < 300)
    } catch {
        return false
    }
}

BuildSortedExpSignature(readyCommands) {
    wids := []
    seen := Map()
    for _, cmd in readyCommands {
        if RegExMatch(cmd, "(\d+)\s*$", &m) {
            id := m[1]
            if !seen.Has(id) {
                seen[id] := true
                wids.Push(id)
            }
        }
    }

    ; Sortowanie bąbelkowe (takie samo jak w reszcie Twojego skryptu)
    n := wids.Length
    loop n {
        i := A_Index
        loop (n - i) {
            j := A_Index
            if (Integer(wids[j]) > Integer(wids[j + 1])) {
                tmp := wids[j]
                wids[j] := wids[j + 1]
                wids[j + 1] := tmp
            }
        }
    }

    sig := ""
    for _, id in wids
        sig .= (sig = "" ? "" : "|") . id
    return sig
}

; =====================================================================
; DZIENNE STATYSTYKI AKTYWNOŚCI (RAPORT RAZ NA DOBĘ)
; =====================================================================

TrackDailyStat(statKey, amount := 1) {
    if (amount <= 0)
        return

    CheckAndSendDailyReport()

    todayStr := SubStr(A_Now, 1, 8)
    savedDate := ReadIniStr("DailyStats", "Date", "")
    if (savedDate = "")
        WriteIniStr("DailyStats", "Date", todayStr)

    curVal := ReadIniInt("DailyStats", statKey, 0)
    WriteIniInt("DailyStats", statKey, curVal + amount)
}

CheckAndSendDailyReport() {
    todayStr  := SubStr(A_Now, 1, 8)
    savedDate := ReadIniStr("DailyStats", "Date", "")

    if (savedDate = "") {
        WriteIniStr("DailyStats", "Date", todayStr)
        return
    }

    ; Ten sam dzień — nic nie wysyłamy
    if (savedDate = todayStr)
        return

    sssCount     := ReadIniInt("DailyStats", "SSS_Count", 0)
    restartCount := ReadIniInt("DailyStats", "Restart_Count", 0)
    expPulled    := ReadIniInt("DailyStats", "Exp_Pulled", 0)
    figCalc      := ReadIniInt("DailyStats", "Fig_Calc", 0)
    figBuilt     := ReadIniInt("DailyStats", "Fig_Built", 0)
    favClicks    := ReadIniInt("DailyStats", "Fav_Clicks", 0)
	releaseCount := ReadIniInt("DailyStats", "Release_Count", 0)

    totalActivity := sssCount + restartCount + expPulled + figCalc + figBuilt + favClicks + releaseCount

    ; Użytkownik nie korzystał z programu — po cichu przesuwamy datę bez wysyłania spamu
    if (totalActivity = 0) {
        WriteIniStr("DailyStats", "Date", todayStr)
        return
    }

    reportDate := SubStr(savedDate, 7, 2) "." SubStr(savedDate, 5, 2) "." SubStr(savedDate, 1, 4)

    lines := ""
    if (sssCount > 0)
        lines .= "• Ulepszył do SSS: **" sssCount "** kart`n"
    if (restartCount > 0)
        lines .= "• Wykonał restartów kart: **" restartCount "**`n"
    if (favClicks > 0)
        lines .= "• Kliknął ulubionych przycisków: **" favClicks "**`n"
    if (expPulled > 0)
        lines .= "• Odebrał z wyprawy: **" expPulled "** kart`n"
    if (figCalc > 0)
        lines .= "• Sprawdzeń w kalkulatorze figurki: **" figCalc "**`n"
    if (figBuilt > 0)
        lines .= "• Wykonał pełne złożenie figurki: **" figBuilt "**`n"
	if (releaseCount > 0)
        lines .= "• Wyzwolił kart: **" releaseCount "**`n"
		
    if SendDailyReportWebhook(reportDate, Trim(lines, "`n")) {
        WriteIniStr("DailyStats", "Date", todayStr)
        WriteIniInt("DailyStats", "SSS_Count", 0)
        WriteIniInt("DailyStats", "Restart_Count", 0)
        WriteIniInt("DailyStats", "Exp_Pulled", 0)
        WriteIniInt("DailyStats", "Fig_Calc", 0)
        WriteIniInt("DailyStats", "Fig_Built", 0)
        WriteIniInt("DailyStats", "Fav_Clicks", 0)
		WriteIniInt("DailyStats", "Release_Count", 0)
    }
}

SendDailyReportWebhook(reportDate, activityLines) {
    global profileUsername, WERSJA

    webhookUrl := "https://discordwebhookurl.mj24up.workers.dev/telemetry"

    userNick := Trim(profileUsername)
    if (userNick = "")
        userNick := Trim(ReadIniStr("LauncherProfile", "Username", ""))
    if (userNick = "")
        userNick := "Nieznany gracz"

    userId    := ExtractExpeditionUserId(ReadExpProfileUrl())
    installId := GetFnv1a32Hex(A_ComputerName "|" A_UserName)
    nowStr    := FormatTime(A_Now, "dd.MM.yyyy HH:mm")

    headerLine := (userId != "")
        ? Format("# {1}`n**ID gracza:** ``{2}``", userNick, userId)
        : ("# " userNick)

    descText := headerLine "`n`n" activityLines

    payload := Format(
        '{"username":"AHK Bot • Statystyki","embeds":[{"title":"📊 Raport aktywności za {1}","description":"{2}","color":10181046,"fields":['
        . '{"name":"Wersja bota","value":"v{3}","inline":true},'
        . '{"name":"ID instalacji","value":"{4}","inline":true}'
        . '],"footer":{"text":"AHK-bot • {5}"}}]}',
        EscapeJsonString(reportDate),
        EscapeJsonString(descText),
        EscapeJsonString(WERSJA),
        EscapeJsonString(installId),
        EscapeJsonString(nowStr)
    )

    try {
        wh := ComObject("WinHttp.WinHttpRequest.5.1")
        wh.SetTimeouts(4000, 4000, 6000, 6000)
        wh.Open("POST", webhookUrl, false)
        wh.SetRequestHeader("Content-Type", "application/json; charset=utf-8")
        wh.Send(payload)
        return (wh.Status >= 200 && wh.Status < 300)
    } catch {
        return false
    }
}



ShowUpdateAvailableDialog(newVer, curVer, entriesOrText, ownerHwnd := 0) {
    global iconPath
    theme := GetTheme()

    userAccepted := false
    ownerOpt := (ownerHwnd && DllCall("IsWindow", "Ptr", ownerHwnd)) ? (" +Owner" ownerHwnd) : ""
    updGui := Gui("+AlwaysOnTop" ownerOpt, "Dostępna aktualizacja — v" newVer)
    updGui.SetFont("s10", "Segoe UI")
    updGui.MarginX := 16
    updGui.MarginY := 14
    ApplyWindowIcon(updGui, iconPath)

    updGui.SetFont("s11 Bold", "Segoe UI")
    updGui.Add("Text", "xm ym w460", "Dostępna jest nowa wersja programu (" newVer ")")
    updGui.SetFont("s9.5 Norm", "Segoe UI")
    MarkCustomThemed(updGui.Add("Text", "xm y+4 w460 c" theme.mutedText, "Twoja obecna wersja to: " curVer))

    updGui.SetFont("s10 Bold", "Segoe UI")
    totalChanges := 0
    if IsObject(entriesOrText) {
        for _, e in entriesOrText
            totalChanges += e.changes.Length
    }
    countInfo := IsObject(entriesOrText) ? (" (" totalChanges "):") : ":"
    updGui.Add("Text", "xm y+12 w460", "Co nowego od Twojej wersji" countInfo)
    updGui.SetFont("s9.5 Norm", "Segoe UI")

    reNotes := updGui.Add("Custom", "ClassRichEdit50W xm y+6 w460 h180 +ReadOnly +VScroll -Tabstop +0x4 +0x1000 +0x0040")
    SetRichEditMargins(reNotes.Hwnd, 12, 12, 8, 8)
    if IsObject(entriesOrText)
        RenderGroupedChangelogToRichEdit(reNotes.Hwnd, entriesOrText)
    else
        RenderGroupedChangelogToRichEdit(reNotes.Hwnd, [], String(entriesOrText))

    updGui.Add("Text", "xm y+12 w460", "Czy chcesz zaktualizować i zrestartować program teraz?")

    btnYes := updGui.Add("Button", "xm y+12 w225 h34 +Default", "Tak, aktualizuj")
    btnNo  := updGui.Add("Button", "x+10 yp w225 h34", "Później")

    ApplyThemeToGui(updGui, theme)

    reNotes.OnCommand(0x0100, (*) => LockStaticTextBox(reNotes.Hwnd, btnYes.Hwnd))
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
    SendMessage(0x00B1, -1, 0, hwnd)
    if DllCall("IsWindow", "Ptr", fallbackFocusHwnd)
        DllCall("SetFocus", "Ptr", fallbackFocusHwnd)
}

ShowChangelogWindow(*) {
    global WERSJA, iconPath
    theme := GetTheme()

    parentGui := GetActiveParentGui()
    ownerOpt := IsObject(parentGui) ? ("+Owner" parentGui.Hwnd) : ""

    clGui := Gui(ownerOpt, "Changelog — Historia zmian (v" WERSJA ")")
    clHwnd := clGui.Hwnd
    closeModal := MakeModalDialog(clGui, parentGui)
    clGui.SetFont("s10", "Segoe UI")
    clGui.MarginX := 16
    clGui.MarginY := 14
    ApplyWindowIcon(clGui, iconPath)

    clGui.SetFont("s11 Bold", "Segoe UI")
    clGui.Add("Text", "xm ym w520", "Historia zmian w aplikacji")

    clGui.SetFont("s9 Norm", "Segoe UI")
    txtSub := MarkCustomThemed(clGui.Add("Text", "xm y+6 w355 h20", "Wczytywanie historii zmian..."))
    txtSub.SetFont("c" theme.mutedText)

    btnCheckUpd := clGui.Add("Button", "x+8 yp-4 w157 h26", "Sprawdź aktualizacje")

    clGui.SetFont("s8.5 Norm", "Segoe UI")
    txtUpdStatus := MarkCustomThemed(clGui.Add("Text", "xm y+2 w520 h16 Right", ""))
    txtUpdStatus.SetFont("c" theme.tblReadyText)

    clGui.SetFont("s10 Norm", "Segoe UI")
    reLog := clGui.Add("Custom", "ClassRichEdit50W xm y+6 w520 h310 +ReadOnly +VScroll -Tabstop +0x4 +0x1000 +0x0040")
    reLogHwnd := reLog.Hwnd
    SendMessage(0x0443, 0, theme.reBgBgr, reLogHwnd)
    SetRichEditMargins(reLogHwnd, 12, 12, 8, 8)

    btnRefresh := clGui.Add("Button", "xm y+12 w160 h32", "Odśwież")
    btnClose   := clGui.Add("Button", "x+10 yp w350 h32 +Default", "Zamknij")
    btnCloseHwnd := btnClose.Hwnd

    ApplyThemeToGui(clGui, theme)
    txtSub.SetFont("c" theme.mutedText)
    txtUpdStatus.SetFont("c" theme.tblReadyText)

    reLog.OnCommand(0x0100, (*) => LockStaticTextBox(reLogHwnd, btnCloseHwnd))

    ClearUpdStatus() {
        if DllCall("IsWindow", "Ptr", clHwnd)
            txtUpdStatus.Text := ""
    }

    CheckUpdatesFromChangelog(*) {
        if !DllCall("IsWindow", "Ptr", clHwnd)
            return

        SetTimer(ClearUpdStatus, 0)
        t := GetTheme()
        btnCheckUpd.Enabled := false
        txtUpdStatus.SetFont("c" t.mutedText)
        txtUpdStatus.Text := "Sprawdzanie dostępności aktualizacji..."

        res := SprawdzAktualizacjeAsync(false, clHwnd)
        if !DllCall("IsWindow", "Ptr", clHwnd)
            return

        if (res.status = "up_to_date") {
            txtUpdStatus.SetFont("c" t.tblReadyText)
            txtUpdStatus.Text := "Obecnie posiadasz najnowszą wersję"
            SetTimer(ClearUpdStatus, -5000)
        } else if (res.status = "error") {
            txtUpdStatus.SetFont("c" t.linkText)
            txtUpdStatus.Text := "Nie udało się sprawdzić (" res.message ")"
            SetTimer(ClearUpdStatus, -5000)
        } else {
            txtUpdStatus.Text := ""
        }

        btnCheckUpd.Enabled := true
    }

    SetLogText(textVal) {
        if !DllCall("IsWindow", "Ptr", reLogHwnd)
            return
        t := GetTheme()
        SendMessage(0x0443, 0, t.reBgBgr, reLogHwnd)
        DllCall("SetWindowTextW", "Ptr", reLogHwnd, "Str", "")
        AppendStyledRun(reLogHwnd, textVal, t.reTextBgr)
        FinalizeRichEditTop(reLogHwnd)
        LockStaticTextBox(reLogHwnd, btnCloseHwnd)
    }

    LoadLog(*) {
        if !DllCall("IsWindow", "Ptr", clHwnd)
            return
        btnRefresh.Enabled := false
        txtSub.Text := "Pobieranie listy zmian..."
        SetLogText("Ładowanie historii zmian...")
        try {
            entries := LoadChangelogEntries(true)
            if !DllCall("IsWindow", "Ptr", clHwnd)
                return
            if (entries.Length = 0) {
                SetLogText("Brak wpisów w pliku changelog.json (upewnij się, że plik znajduje się w repozytorium).")
                txtSub.Text := "Brak danych changeloga."
            } else {
                RenderGroupedChangelogToRichEdit(reLogHwnd, entries)
                LockStaticTextBox(reLogHwnd, btnCloseHwnd)
                totalChanges := 0
                for _, e in entries
                    totalChanges += e.changes.Length
                txtSub.Text := "Aktualna wersja: v" WERSJA "  |  Wersji: " entries.Length " (łącznie zmian: " totalChanges ")"
            }
        } catch as err {
            if DllCall("IsWindow", "Ptr", clHwnd) {
                SetLogText("Błąd: " err.Message)
                txtSub.Text := "Nie udało się wczytać changeloga."
            }
        }
        if DllCall("IsWindow", "Ptr", clHwnd) {
            btnRefresh.Enabled := true
            btnClose.Focus()
        }
    }

    CloseChangelog(*) {
        SetTimer(LoadLog, 0)
        SetTimer(ClearUpdStatus, 0)
        closeModal()
    }

    btnCheckUpd.OnEvent("Click", CheckUpdatesFromChangelog)
    btnRefresh.OnEvent("Click", LoadLog)
    btnClose.OnEvent("Click", CloseChangelog)
    clGui.OnEvent("Close", CloseChangelog)

    clGui.Show("AutoSize Center")
    btnClose.Focus()
    SetTimer(LoadLog, -50)
}

; =====================================================================
; SYSTEM PORADNIKÓW / TUTORIALI (PRZYCISKI "i" W PROGRAMACH)
; =====================================================================

global ModuleGuides := Map(
    "FAVORITES", {
        title: "Ulubione komendy — Poradnik",
        sections: [
            {
                heading: "Do czego służy ten panel?",
                lines: [
                    "Panel ulubionych komend pozwala zapisać do 10 najczęściej używanych poleceń (np. s.hourly, s.daily, s.duel) i wysyłać je jednym kliknięciem na wybrany kanał Discorda."
                ]
            },
            {
                heading: "Obsługa panelu krok po kroku",
                lines: [
                    "• Wysyłanie: Kliknij wybrany przycisk — aplikacja przełączy się na Discorda, otworzy przypisany kanał (Ctrl+K) i wyśle komendę.",
                    "• Dodawanie (+): Kliknij przycisk '+', wpisz etykietę (nazwę przycisku), treść komendy oraz wybierz kanał docelowy.",
                    "• Edycja i kolejność (✎): Włącz tryb edycji, aby zmieniać kolejność przycisków (▲ / ▼), usuwać je (-) lub kliknąć przycisk w celu edycji jego treści.",
                    "• Przypinanie (pineska): Przypnij panel na stałe, aby był automatycznie otwarty przy każdym uruchomieniu programu."
                ]
            },
            {
                heading: "Wskazówka",
                lines: [
                    "Najedź kursorem myszy na dowolny przycisk ulubionych komend, aby w dymku podejrzeć dokładną treść komendy oraz kanał, na który zostanie wysłana."
                ]
            },
			{
                heading: "Porada",
                lines: [
                    "Jeżeli z jakiegoś powodu zdecydujesz się usunąć wszystkie przyciski, nie martw się, po prostu uruchom program ponownie a przykładowe przyciski wrócą na swoje miejsce."
                ]
            }
        ]
    },
    "SSS", {
        title: "Ulepszanie kart do SSS — Poradnik",
        warning: {
            heading: "⚠ WAŻNE PRZED URUCHOMIENIEM",
            lines: [
                "Przed kliknięciem 'Uruchom' upewnij się, że wybrana karta posiada:",
                "• Dokładnie 2 ulepszenia (nie więcej i nie mniej),",
                "• Relację na poziomie Nienawiść.",
                "Niespełnienie tych warunków zaburzy sekwencję karmienia i może zmarnować przedmioty lub zepsuć ulepszanie!"
            ]
        },
        sections: [
            {
                heading: "Co robi ten moduł?",
                lines: [
                    "Automatycznie przeprowadza pełną sekwencję karmienia, podnoszenia relacji i ulepszania karty z wybranej rangi początkowej (od E do S) aż do najwyższej rangi SSS."
                ]
            },
            {
                heading: "Jak używać krok po kroku",
                lines: [
                    "1. Wpisz numer WID karty (same cyfry, np. 2109691).",
                    "2. Wybierz obecną rangę karty z listy rozwijanej (E, D, C, B, A lub S).",
                    "3. Opcjonalnie zaznacz dodatkowe akcje:",
                    "   • Zmień charakter na Tsundere — użyje bukietu kwiatów na samym początku.",
                    "   • Dokarm kartę — poda wybraną liczbę tortów lub fontann po osiągnięciu SSS.",
                    "   • Ofiaruj pod koniec — wyśle komendę s.ofiaruj na zakończenie.",
                    "   • Otaguj kartę na koniec — przypisze wybrany tag z listy pobranej z Twojego profilu.",
                    "   • Nie mam gorącej czekolady — zastąpi gorącą czekoladę odpowiednią ilością mleka truskawkowego.",
                    "4. Kliknij 'Uruchom' (lub naciśnij F8). Aby awaryjnie przerwać, kliknij 'Zatrzymaj' lub naciśnij F9."
                ]
            },
            {
                heading: "Ważne informacje",
                lines: [
                    "• Komendy są wysyłane naprzemiennie na kanały #Komendy-1 oraz #Komendy-2 w odstępach co 10 sekund.",
                    "• Upewnij się przed startem, że masz w ekwipunku odpowiedni zapas mleka, tortów, czekolady i pierścionków (ID przedmiotów skonfigurujesz w menu Ustawienia → ID przedmiotów)."
                ]
            }
        ]
    },
    "RESTARTER", {
        title: "Restarter — Poradnik",
		warning: {
            heading: "⚠ WAŻNE PRZED URUCHOMIENIEM",
            lines: [
                "Przed kliknięciem 'Uruchom' upewnij się, że wybrana karta posiada:",
                "• Rangę SSS,",
                "• Relację na poziomie Obsesyjna miłość."
            ]
        },
        sections: [
            {
                heading: "Co robi ten moduł?",
                lines: [
                    "Automatyzuje wielokrotne restartowanie karty (komenda s.restart) oraz jej ponowne ulepszanie z powrotem do rangi SSS w zaprogramowanej pętli."
                ]
            },
            {
                heading: "Jak używać krok po kroku",
                lines: [
                    "1. Wpisz numer WID karty, którą chcesz restartować.",
                    "2. Podaj liczbę powtórzeń cyklu (od 1 do 10 000).",
                    "3. Jeśli nie posiadasz gorącej czekolady, zaznacz opcję zamiany jej na mleko truskawkowe.",
                    "4. Kliknij 'Uruchom' (lub klawisz F8). Zatrzymanie w dowolnym momencie: przycisk 'Zatrzymaj' lub klawisz F9."
                ]
            },
            {
                heading: "Wskazówka",
                lines: [
                    "Jeden pełny cykl restartu zawiera kilkanaście komend wysyłanych co 10 sekund na przemian na #komendy-1 i #komendy-2 — zaplanuj odpowiednio dużą ilość przedmiotów w ekwipunku."
                ]
            }
        ]
    },
    "FIGURKA", {
        title: "Kalkulator figurki — Poradnik",
        sections: [
            {
                heading: "Co robi ten moduł?",
                lines: [
                    "Analizuje Twój ekwipunek z częściami figurek, wylicza optymalne zużycie elementów na podstawie punktów konstrukcji (PK) i generuje gotowe komendy budowy."
                ]
            },
            {
                heading: "Proces w 3 krokach",
                lines: [
                    "• Krok 1/3 (Ekwipunek): Skopiuj z Discorda wiadomości z listą przedmiotów (1, 2 lub 3 strony ekwipunku) i wklej je w pole tekstowe, po czym kliknij 'Dalej >>'.",
                    "• Krok 2/3 (Wybór figurki): Wybierz docelową jakość figurki (od Alpha α do Omega Ω) i zaznacz części, które masz już założone na figurce.",
                    "• Krok 3/3 (Wynik): Sprawdź raport braków/nadwyżek. Jeśli zasobów wystarcza, możesz skopiować listę komend lub wysłać je automatycznie na Discorda (F8)."
                ]
            },
            {
                heading: "Korekta ID przedmiotów",
                lines: [
                    "Program automatycznie przelicza przesunięcia numerów ID w ekwipunku w trakcie zużywania kolejnych pozycji do zera."
                ]
            },
			{
                heading: "Ochrona przedmiotów",
                lines: [
                    "Program chroni zapas pod założenie części (w jakości figurki) i przy wyzerowaniu elementu aktualizuje ID wyższych pozycji."
                ]
            }
        ]
    },
    "WYPRAWY", {
        title: "Wyprawy — Poradnik",
        sections: [
            {
                heading: "Co robi ten moduł?",
                lines: [
                    "Pobiera z API profilu listę Twoich aktywnych wypraw, pokazuje pozostały czas każdej karty i pozwala jednym kliknięciem odebrać wszystkie gotowe karty."
                ]
            },
            {
                heading: "Jak używać krok po kroku",
                lines: [
                    "1. Upewnij się, że w menu Ustawienia → Profil masz zapisany swój link lub ID użytkownika.",
                    "2. Kliknij 'Sprawdź wyprawy', aby pobrać aktualny stan (wiersze podświetlone na zielono oznaczają karty gotowe do odbioru).",
                    "3. Kliknij 'Ściągnij wszystkie gotowe' (lub F8), aby bot wysłał komendy s.wyprawa koniec WID na kanał #przygody.",
                    "4. Możesz też skopiować pojedynczą komendę przyciskiem 'Kopiuj' obok wybranego wiersza."
                ]
            },
            {
                heading: "Monitoring w tle i linki",
                lines: [
                    "• Zaznacz opcję sprawdzania w tle, aby aplikacja co 60 sekund kontrolowała wyprawy po zminimalizowaniu i wyświetlała powiadomienie w zasobniku systemowym.",
                    "• Kliknięcie numeru WID otwiera kartę na Alterze, a kliknięcie nazwy postaci otwiera jej profil na Shindenie."
                ]
            }
        ]
    },
	"TAGOWANIE", {
        title: "Tagowanie kart — Poradnik",
        sections: [
            {
                heading: "Do czego służy ten moduł?",
                lines: [
                    "Pozwala masowo dodawać oraz usuwać wiele tagów jednocześnie dla podanej listy kart. Program generuje zbiorcze komendy s.tag <tag> WIDs oraz s.tag remove <tag> WIDs i wysyła je naprzemiennie na kanały #komendy-1 i #komendy-2 co 10 sekund."
                ]
            },
            {
                heading: "Jak używać krok po kroku",
                lines: [
                    "1. Wklej listę numerów WID do pola tekstowego.",
                    "2. Wybierz tag z listy rozwijanej (pobieranej z API Twojego profilu — przycisk ↻ odświeża listę).",
                    "3. Kliknij '+ Dodaj', aby dodać tag do zielonej listy tagów przypisywanych (s.tag).",
                    "4. Kliknij '- Usuń', aby dodać tag do czerwonej listy tagów usuwanych (s.tag remove).",
                    "5. Aby zdjąć tag z listy przed startem, kliknij ✕ na odpowiednim kafelku.",
                    "6. Kliknij 'Uruchom (F8)', aby rozpocząć. Zatrzymanie w dowolnym momencie: 'Zatrzymaj (F9)'."
                ]
            },
            {
                heading: "Ważne informacje",
                lines: [
                    "• Program automatycznie usuwa duplikaty numerów WID.",
                    "• Jeśli lista kart dla jednego tagu przekroczy limit znaków wiadomości na Discordzie, zostanie automatycznie podzielona na kilka komend.",
                    "• W pierwszej kolejności wysyłane są wszystkie komendy dodawania tagów, a następnie komendy ich usuwania."
                ]
            }
        ]
    },
	"WYZWALACZ", {
        title: "Wyzwalacz — Poradnik",
        sections: [
            {
                heading: "Do czego służy ten moduł?",
                lines: [
                    "Pozwala masowo wyzwalać karty z podanej listy numerów WID. Program wysyła komendy s.wyzwol WID (po jednej karcie na komendę) naprzemiennie na kanały #komendy-1 i #komendy-2 w odstępach co 10 sekund."
                ]
            },
            {
                heading: "Koszt wyzwolenia i karma",
                lines: [
                    "• Standardowy koszt wyzwolenia jednej karty to 200 CT.",
                    "• Jeśli Twoja karma wynosi -2000 lub mniej, koszt spada do 150 CT.",
                    "• Jeśli Twoja karma wynosi 2000 lub więcej, koszt również spada do 150 CT."
                ]
            },
            {
                heading: "Jak używać krok po kroku",
                lines: [
                    "1. Wklej listę numerów WID do pola tekstowego (program automatycznie usuwa duplikaty).",
                    "2. Sprawdź wyliczony koszt CT oraz swoje aktualne saldo nad przyciskiem.",
                    "3. Jeśli saldo CT wystarcza, kliknij 'Wyzwól je wszystkie!' (lub F8).",
                    "4. Aby przerwać w dowolnym momencie, kliknij 'Zatrzymaj (F9)'."
                ]
            }
        ]
    }
)

MeasureControlTextSize(ctrl, text) {
    hdc := DllCall("user32\GetDC", "Ptr", ctrl.Hwnd, "Ptr")
    hFont := SendMessage(0x0031, 0, 0, ctrl.Hwnd) ; WM_GETFONT
    oldFont := hFont ? DllCall("gdi32\SelectObject", "Ptr", hdc, "Ptr", hFont, "Ptr") : 0

    sz := Buffer(8, 0)
    DllCall("gdi32\GetTextExtentPoint32W", "Ptr", hdc, "Str", text, "Int", StrLen(text), "Ptr", sz.Ptr)

    if oldFont
        DllCall("gdi32\SelectObject", "Ptr", hdc, "Ptr", oldFont)
    DllCall("user32\ReleaseDC", "Ptr", ctrl.Hwnd, "Ptr", hdc)

    return { w: NumGet(sz, 0, "Int"), h: NumGet(sz, 4, "Int") }
}

SetRichEditMargins(hwnd, leftPx := 14, rightPx := 14, topPx := 10, bottomPx := 10) {
    if !DllCall("IsWindow", "Ptr", hwnd)
        return
    lParam := (rightPx << 16) | (leftPx & 0xFFFF)
    SendMessage(0x00D3, 3, lParam, hwnd)
}

AddModuleHeaderWithInfo(guiObj, titleText, guideKey, containerWidth := 460, topMargin := 18, bottomMargin := 18) {
    guiObj.SetFont("s14 Bold", "Segoe UI")
    lblTitle := guiObj.Add("Text", "xm y" topMargin " Center", titleText)

    txtSize := MeasureControlTextSize(lblTitle, titleText)
    textW := txtSize.w + 6
    textH := Max(28, txtSize.h + 4)

    infoBtnSize := 26
    gap := 10
    totalBlockW := textW + gap + infoBtnSize

    startX := guiObj.MarginX + Max(0, (containerWidth - totalBlockW) // 2)
    titleY := topMargin
    infoBtnX := startX + textW + gap
    infoBtnY := titleY + ((textH - infoBtnSize) // 2)

    lblTitle.Move(startX, titleY, textW, textH)

    guiObj.SetFont("s10 Bold Italic", "Georgia")
    btnInfo := guiObj.Add("Button", "x" infoBtnX " y" infoBtnY " w" infoBtnSize " h" infoBtnSize, "i")
    RegisterControlTooltip(btnInfo, "Pokaż poradnik / instrukcję obsługi")
    btnInfo.OnEvent("Click", (*) => ShowModuleGuide(guideKey, guiObj))

    ; Niewidoczny element dystansowy wymuszający dokładny margines pod nagłówkiem dla kolejnej kontrolki (y+0)
    bottomY := Max(titleY + textH, infoBtnY + infoBtnSize)
    guiObj.Add("Text", "xm y" (bottomY + bottomMargin) " w1 h0 Hidden", "")

    guiObj.SetFont("s10 Norm", "Segoe UI")
    return { title: lblTitle, infoBtn: btnInfo, bottomY: bottomY }
}

ShowModuleGuide(guideKey, parentGui := "") {
    global ModuleGuides, iconPath

    if !ModuleGuides.Has(guideKey)
        return

    guide := ModuleGuides[guideKey]
    theme := GetTheme()

    if !IsObject(parentGui)
        parentGui := GetActiveParentGui()

    ownerOpt := (IsObject(parentGui) && WinExist("ahk_id " parentGui.Hwnd)) ? ("+Owner" parentGui.Hwnd) : ""

    gGui := Gui(ownerOpt, guide.title)
    closeModal := MakeModalDialog(gGui, parentGui)
    gGui.SetFont("s10", "Segoe UI")
    gGui.MarginX := 18
    gGui.MarginY := 16
    ApplyWindowIcon(gGui, iconPath)

    gGui.SetFont("s12 Bold", "Segoe UI")
    gGui.Add("Text", "xm ym w530", guide.title)
    gGui.SetFont("s9.5 Norm", "Segoe UI")
    MarkCustomThemed(gGui.Add("Text", "xm y+4 w530 c" theme.mutedText, "Instrukcja obsługi i najważniejsze wskazówki:"))

    reGuide := gGui.Add("Custom", "ClassRichEdit50W xm y+12 w530 h320 +ReadOnly +VScroll -Tabstop +0x4 +0x1000 +0x0040")
    btnClose := gGui.Add("Button", "xm y+14 w530 h34 +Default", "Rozumiem, zamknij")

    ApplyThemeToGui(gGui, theme)
    SetRichEditMargins(reGuide.Hwnd, 16, 16, 12, 12)
    RenderModuleGuideToRichEdit(reGuide.Hwnd, guide)

    reGuide.OnCommand(0x0100, (*) => LockStaticTextBox(reGuide.Hwnd, btnClose.Hwnd))
    btnClose.OnEvent("Click", closeModal)

    gGui.Show("AutoSize Center")
    SetRichEditMargins(reGuide.Hwnd, 16, 16, 12, 12)
    FinalizeRichEditTop(reGuide.Hwnd)
    LockStaticTextBox(reGuide.Hwnd, btnClose.Hwnd)
    btnClose.Focus()
}

RenderModuleGuideToRichEdit(hwnd, guide) {
    if !DllCall("IsWindow", "Ptr", hwnd)
        return

    t := GetTheme()
    SendMessage(0x0443, 0, t.reBgBgr, hwnd)
    DllCall("SetWindowTextW", "Ptr", hwnd, "Str", "")

    cDark  := t.reTextBgr
    cBlue  := t.reBlueBgr
    cGreen := t.reGreenBgr
    cRed   := t.reRedBgr

    AppendStyledRun(hwnd, "`r`n", cDark)

    ; --- OSTRZEŻENIE Z CZERWONYM NAGŁÓWKIEM (BEZ TŁA) ---
    if guide.HasOwnProp("warning") && IsObject(guide.warning) {
        w := guide.warning
        AppendStyledRun(hwnd, w.heading, cRed, true, true, false, false)

        for _, wLine in w.lines {
            AppendStyledRun(hwnd, "`r`n", cDark)
            if RegExMatch(wLine, "^(•\s+)(.+)$", &wm) {
                AppendStyledRun(hwnd, wm[1], cRed, true, false, false, false)
                AppendStyledRun(hwnd, wm[2], cDark, true, false, false, false)
            } else {
                AppendStyledRun(hwnd, wLine, cDark, false, false, false, false)
            }
        }
        AppendStyledRun(hwnd, "`r`n`r`n", cDark)
    }

    ; --- STANDARDOWE SEKCJE PORADNIKA ---
    for sIdx, sec in guide.sections {
        if (sIdx > 1)
            AppendStyledRun(hwnd, "`r`n`r`n", cDark)

        AppendStyledRun(hwnd, sec.heading, cBlue, true, true, false, false)

        for _, line in sec.lines {
            AppendStyledRun(hwnd, "`r`n", cDark)
            if RegExMatch(line, "^(\d+\.\s+|•\s+|\s+•\s+)(.+)$", &m) {
                AppendStyledRun(hwnd, m[1], cGreen, true, false, false, false)
                AppendStyledRun(hwnd, m[2], cDark, false, false, false, false)
            } else {
                AppendStyledRun(hwnd, line, cDark, false, false, false, false)
            }
        }
    }

    AppendStyledRun(hwnd, "`r`n`r`n", cDark)
    FinalizeRichEditTop(hwnd)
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
    }
    return ""
}

ApplyWindowIcon(guiObj, icoFile) {
    if (icoFile = "" || !FileExist(icoFile) || !IsObject(guiObj))
        return
    try {
        hIconSmall := DllCall("LoadImage", "Ptr", 0, "Str", icoFile, "UInt", 1, "Int", 16, "Int", 16, "UInt", 0x10, "Ptr")
        hIconBig   := DllCall("LoadImage", "Ptr", 0, "Str", icoFile, "UInt", 1, "Int", 32, "Int", 32, "UInt", 0x10, "Ptr")
        if hIconSmall
            SendMessage(0x0080, 0, hIconSmall, guiObj.Hwnd)
        if hIconBig
            SendMessage(0x0080, 1, hIconBig, guiObj.Hwnd)
    }
}

if FileExist(A_ScriptFullPath ".bak")
    try FileDelete(A_ScriptFullPath ".bak")

ZaktualizujSkrypt(nowyKod, staraWersja := "", nowaWersja := "") {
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

		if (nowaWersja != "") {
			SendUpdateTelemetry(staraWersja, nowaWersja) ; <-- wysyłka tylko po realnym FileMove!
			WriteIniStr("Update", "PendingFromVer", staraWersja)
			WriteIniStr("Update", "PendingToVer", nowaWersja)
		}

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

; Odczyt aktualnego motywu z config.ini
global currentThemeKey := LoadSavedThemeKey()
SetAppThemeMode(GetTheme().isDark)

LoadSavedThemeKey() {
    global Themes
    saved := ReadIniStr("Appearance", "Theme", "Light")
    if Themes.Has(saved)
        return saved
    WriteIniStr("Appearance", "Theme", "Light")
    return "Light"
}

GetTheme() {
    global Themes, currentThemeKey
    if Themes.Has(currentThemeKey)
        return Themes[currentThemeKey]
    return Themes["Light"]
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

ReadBgExpWebhook() {
    return ReadIniInt("Expeditions", "BgWebhookEnabled", 0) != 0
}

SaveBgExpWebhook(enabled) {
    WriteIniInt("Expeditions", "BgWebhookEnabled", enabled ? 1 : 0)
}

EnsureBgExpWebhookMigratedToWorker() {
    global bgExpWebhookEnabled, lastWebhookSig
    if (ReadIniInt("Expeditions", "WebhookMigratedToWorker", 0) = 1)
        return

    bgExpWebhookEnabled := false
    lastWebhookSig := ""
    SaveBgExpWebhook(false)
    WriteIniStr("Expeditions", "LastWebhookSig", "")
    WriteIniInt("Expeditions", "WebhookMigratedToWorker", 1)
}

ReadDiscordUserId() {
    return Trim(ReadIniStr("Expeditions", "DiscordUserId", ""))
}

SaveDiscordUserId(discordId) {
    clean := RegExReplace(Trim(String(discordId)), "\D", "")
    WriteIniStr("Expeditions", "DiscordUserId", clean)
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

GetActiveParentGui() {
    global launcherGui, sssGui, resGui, figGui, wypGui, tagGui, wyzGui
    for g in [launcherGui, sssGui, resGui, figGui, wypGui, tagGui, wyzGui] {
        if IsObject(g) && WinExist("ahk_id " g.Hwnd) && DllCall("IsWindowVisible", "Ptr", g.Hwnd)
            return g
    }
    return ""
}

MakeModalDialog(childGui, parentGui := "") {
    if !IsObject(parentGui)
        parentGui := GetActiveParentGui()

    if !IsObject(parentGui)
        return () => childGui.Destroy()

    parentGui.Opt("+Disabled")

    closeModal(*) {
        if IsObject(parentGui) && WinExist("ahk_id " parentGui.Hwnd) {
            parentGui.Opt("-Disabled")
            WinActivate("ahk_id " parentGui.Hwnd)
        }
        if IsObject(childGui) && WinExist("ahk_id " childGui.Hwnd)
            childGui.Destroy()
    }

    childGui.OnEvent("Close", closeModal)
    return closeModal
}

global activeMode := ""
global running := false
global sendCount := 0
global commands := []

global launcher := Map()
global favDrawerPinned := ReadIniInt("LauncherUI", "DrawerPinned", 0) != 0
global minimizeToTray := ReadIniInt("LauncherUI", "MinimizeToTray", 0) != 0
global launcherExpanded := favDrawerPinned
global favEditMode := false
global favChannels := ["komendy-1", "komendy-2", "przygody", "komendowe-kasyno", "pojedynkownia"]
global favMaxItems := 10
global favItems := LoadFavoriteCommands()

global favChannelCooldowns := Map() ; klucz: StrLower(kanał) -> wartość: A_TickCount końca blokady
global favCooldownTimerActive := false

GetChannelCooldownSeconds(channelName) {
    ch := StrLower(SanitizeChannelName(channelName))
    if (ch = "pojedynkownia")
        return 120
    return 10
}

GetChannelRemainingCooldownSec(channelName) {
    global favChannelCooldowns
    key := StrLower(SanitizeChannelName(channelName))
    if (key = "" || !favChannelCooldowns.Has(key))
        return 0

    remMs := favChannelCooldowns[key] - A_TickCount
    if (remMs <= 0) {
        favChannelCooldowns.Delete(key)
        return 0
    }
    return Ceil(remMs / 1000.0)
}

StartChannelCooldown(channelName) {
    global favChannelCooldowns, favCooldownTimerActive
    key := StrLower(SanitizeChannelName(channelName))
    if (key = "")
        return

    cdSec := GetChannelCooldownSeconds(key)
    favChannelCooldowns[key] := A_TickCount + (cdSec * 1000)

    if !favCooldownTimerActive {
        favCooldownTimerActive := true
        SetTimer(UpdateFavoriteCooldownsTick, 250) ; 250ms daje płynne i punktualne przeskoki sekund
    }
    UpdateFavoriteCooldownsTick()
}

UpdateFavoriteCooldownsTick() {
    global favChannelCooldowns, favCooldownTimerActive, favItems, favBtnControls
    global launcherExpanded, favEditMode, running

    ; Usuń wygasłe wpisy
    expiredKeys := []
    now := A_TickCount
    for key, endTick in favChannelCooldowns {
        if (endTick <= now)
            expiredKeys.Push(key)
    }
    for _, key in expiredKeys
        favChannelCooldowns.Delete(key)

    ; Odśwież teksty i stan przycisków (tylko gdy panel jest otwarty i nie trwa inne makro)
    if (launcherExpanded && IsObject(favBtnControls) && favBtnControls.Length > 0) {
        for idx, row in favBtnControls {
            if (idx > favItems.Length)
                continue

            item := favItems[idx]
            remSec := GetChannelRemainingCooldownSec(item.channel)

            if favEditMode {
                if (row.btn.Text != item.label) {
                    row.btn.Text := item.label
                    row.btn.Redraw()
                }
                if (!running && !row.btn.Enabled)
                    row.btn.Enabled := true
            } else {
                if (remSec > 0) {
                    newText := item.label " (" remSec "s)"
                    if (row.btn.Text != newText) {
                        row.btn.Text := newText
                        row.btn.Redraw()
                    }
                    if row.btn.Enabled
                        row.btn.Enabled := false
                } else {
                    if (row.btn.Text != item.label) {
                        row.btn.Text := item.label
                        row.btn.Redraw()
                    }
                    if (!running && !row.btn.Enabled)
                        row.btn.Enabled := true
                }
            }
        }
    }

    if (favChannelCooldowns.Count = 0) {
        SetTimer(UpdateFavoriteCooldownsTick, 0)
        favCooldownTimerActive := false
    }
}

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
    global launcherGui, favItems, favChannels, favMaxItems, iconPath
    theme := GetTheme()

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
    closeModal := MakeModalDialog(editGui, launcherGui)
    editGui.SetFont("s10", "Segoe UI")
    editGui.MarginX := 16
    editGui.MarginY := 14
    ApplyWindowIcon(editGui, iconPath)

    editGui.Add("Text", "xm ym w95", "Etykieta:")
    edtLabel := editGui.Add("Edit", "x+8 yp-3 w230", curLabel)
    SetEditPlaceholder(edtLabel, "np. Wyprawa")

    editGui.Add("Text", "xm y+14 w95", "Komenda:")
    edtCmd := editGui.Add("Edit", "x+8 yp-3 w230", curCmd)
    SetEditPlaceholder(edtCmd, "np. s.misje t")

    editGui.Add("Text", "xm y+14 w95", "Gdzie wysłać:")
    ddlChannel := editGui.Add("DropDownList", "x+8 yp-3 w230 Choose" selectedIdx, favChannels)

    btnSave := editGui.Add("Button", "xm y+18 w155 h32 +Default", "Zapisz")
    btnCancel := editGui.Add("Button", "x+23 yp w155 h32", "Anuluj")

    ApplyThemeToGui(editGui, theme)

    btnSave.OnEvent("Click", OnSaveFavItem)
    btnCancel.OnEvent("Click", closeModal)
    editGui.OnEvent("Escape", closeModal)

    editGui.Show("AutoSize Center")
    edtLabel.Focus()

    OnSaveFavItem(*) {
        newLabel := Trim(GetRealEditValue(edtLabel))
        newCmd := Trim(GetRealEditValue(edtCmd))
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
        closeModal()
        RenderFavoriteButtons()
    }
}

SaveMinimizeToTray(enabled) {
    global minimizeToTray
    minimizeToTray := enabled ? true : false
    WriteIniInt("LauncherUI", "MinimizeToTray", minimizeToTray ? 1 : 0)
}

HideLauncherToTray() {
    global launcherGui
    ClearHoverTooltip()
    launcherGui.Hide()
    TrayTip("AHK Bot działa w tle.`nKliknij ikonę w zasobniku, aby przywrócić okno.", "Zminimalizowano do zasobnika", "Mute")
}

RestoreFromTray(*) {
    global activeMode, launcherGui, sssGui, resGui, figGui, wypGui, tagGui, wyzGui
    switch activeMode {
        case "SSS":
            sssGui.Show()
            WinActivate("ahk_id " sssGui.Hwnd)
        case "RESTARTER":
            resGui.Show()
            WinActivate("ahk_id " resGui.Hwnd)
        case "FIGURKA":
            figGui.Show()
            WinActivate("ahk_id " figGui.Hwnd)
        case "WYPRAWY":
            wypGui.Show()
            WinActivate("ahk_id " wypGui.Hwnd)
        case "TAGOWANIE":
            tagGui.Show()
            WinActivate("ahk_id " tagGui.Hwnd)
        case "WYZWALACZ":
            wyzGui.Show()
            WinActivate("ahk_id " wyzGui.Hwnd)
        default:
            ShowLauncherWindow()
            WinActivate("ahk_id " launcherGui.Hwnd)
    }
}

SetupCustomTrayMenu() {
    A_TrayMenu.Delete()
    A_TrayMenu.Add("Pokaż AHK Bot", RestoreFromTray)
    A_TrayMenu.Add()
    A_TrayMenu.Add("Minimalizuj do traya", ToggleTrayMenuOption)
    A_TrayMenu.Add()
    A_TrayMenu.Add("Zamknij całkowicie", (*) => ExitApp())
    A_TrayMenu.Default := "Pokaż AHK Bot"
    A_TrayMenu.ClickCount := 1
    SyncTrayMenuCheckmark()
}

ToggleTrayMenuOption(*) {
    global minimizeToTray
    SaveMinimizeToTray(!minimizeToTray)
    SyncTrayMenuCheckmark()
}

SyncTrayMenuCheckmark() {
    global minimizeToTray
    if minimizeToTray
        A_TrayMenu.Check("Minimalizuj do traya")
    else
        A_TrayMenu.Uncheck("Minimalizuj do traya")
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
global bgExpWebhookEnabled := ReadBgExpWebhook()
EnsureBgExpWebhookMigratedToWorker()
global lastWebhookSig := ReadIniStr("Expeditions", "LastWebhookSig", "")
global lastNotifiedSig := ReadIniStr("Expeditions", "LastNotifiedSig", "")
global pendingExpNotify := false
global firstBgCheckDone := false

; Cache odebranych kart (WID -> A_TickCount wysłania komendy)
global recentlyPulledCards := Map()
global pulledCardCacheTtlMs := 300000 ; 5 minut (5 * 60 * 1000 ms)

MarkCardAsRecentlyPulled(cardId) {
    global recentlyPulledCards
    cleanId := Trim(String(cardId))
    if (cleanId != "")
        recentlyPulledCards[cleanId] := A_TickCount
}

IsCardRecentlyPulled(cardId) {
    global recentlyPulledCards, pulledCardCacheTtlMs
    cleanId := Trim(String(cardId))
    if !recentlyPulledCards.Has(cleanId)
        return false

    age := A_TickCount - recentlyPulledCards[cleanId]
    if (age >= 0 && age < pulledCardCacheTtlMs)
        return true

    ; Czas minął — zwalniamy pamięć dla tego wpisu
    recentlyPulledCards.Delete(cleanId)
    return false
}

CleanupPulledCardsCache() {
    global recentlyPulledCards, pulledCardCacheTtlMs
    now := A_TickCount
    expired := []
    for cardId, tick in recentlyPulledCards {
        if (now - tick >= pulledCardCacheTtlMs || now < tick)
            expired.Push(cardId)
    }
    for _, cardId in expired
        recentlyPulledCards.Delete(cardId)
}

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
global completedDokarm := false
global completedDokarmCzym := ""
global completedDokarmIlosc := 0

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

OnMessage(0x0020, OnGuiMouseHover)

OnGuiMouseHover(wParam, lParam, msg, hwnd) {
    global controlTooltips, lastHoveredControlHwnd, launcher, wypRows

    MouseGetPos(, , &winHwnd, &ctrlHwnd, 2)

    static handCursor := DllCall("LoadCursor", "Ptr", 0, "Ptr", 32649, "Ptr")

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

OnMessage(0x0134, OnCtlColorListBox) ; WM_CTLCOLORLISTBOX

OnCtlColorListBox(wParam, lParam, msg, hwnd) {
    static hBrushDark := 0
    static lastBgHex := ""

    theme := GetTheme()
    if !theme.isDark
        return

    bgHex := theme.inputBg
    r := Integer("0x" SubStr(bgHex, 1, 2))
    g := Integer("0x" SubStr(bgHex, 3, 2))
    b := Integer("0x" SubStr(bgHex, 5, 2))
    bgBgr := (b << 16) | (g << 8) | r

    txtHex := theme.text
    tr := Integer("0x" SubStr(txtHex, 1, 2))
    tg := Integer("0x" SubStr(txtHex, 3, 2))
    tb := Integer("0x" SubStr(txtHex, 5, 2))
    txtBgr := (tb << 16) | (tg << 8) | tr

    if (!hBrushDark || lastBgHex != bgHex) {
        if hBrushDark
            DllCall("gdi32\DeleteObject", "Ptr", hBrushDark)
        hBrushDark := DllCall("gdi32\CreateSolidBrush", "UInt", bgBgr, "Ptr")
        lastBgHex := bgHex
    }

    DllCall("gdi32\SetTextColor", "Ptr", wParam, "UInt", txtBgr)
    DllCall("gdi32\SetBkColor", "Ptr", wParam, "UInt", bgBgr)
    return hBrushDark
}

OnMessage(0x004E, OnButtonCustomDraw) ; WM_NOTIFY (NM_CUSTOMDRAW = -12)

OnButtonCustomDraw(wParam, lParam, msg, hwnd) {
    try {
        if !lParam
            return

        code := NumGet(lParam, A_PtrSize * 2, "Int")
        if (code != -12) ; NM_CUSTOMDRAW
            return

        ctrlHwnd := NumGet(lParam, 0, "Ptr")
        if (!ctrlHwnd || !DllCall("IsWindow", "Ptr", ctrlHwnd))
            return

        classBuf := Buffer(64, 0)
        DllCall("user32\GetClassNameW", "Ptr", ctrlHwnd, "Ptr", classBuf.Ptr, "Int", 32)
        if (StrGet(classBuf, "UTF-16") != "Button")
            return

        style := DllCall("user32\GetWindowLongW", "Ptr", ctrlHwnd, "Int", -16, "UInt")
        btnType := style & 0xF
        if (btnType != 0 && btnType != 1)
            return

        if (btnType = 1) {
            DllCall("user32\SetWindowLongW", "Ptr", ctrlHwnd, "Int", -16, "Int", (style & ~0xF))
        }

        theme := GetTheme()
        if !theme.isDark
            return

        drawStage := NumGet(lParam, A_PtrSize * 3, "UInt")
        if (drawStage = 1) { ; CDDS_PREPAINT
            hdc := NumGet(lParam, A_PtrSize * 4, "Ptr")
            rc := lParam + A_PtrSize * 5
            left := NumGet(rc, 0, "Int")
            top := NumGet(rc, 4, "Int")
            right := NumGet(rc, 8, "Int")
            bottom := NumGet(rc, 12, "Int")
            itemState := NumGet(lParam, A_PtrSize * 5 + 16 + A_PtrSize, "UInt")

            isDisabled := (itemState & 0x04)
            isSelected := (itemState & 0x01)
            isFocused  := (itemState & 0x10)
            isHot      := (itemState & 0x40)

            bgHex := isSelected ? theme.btnBorder : (isHot ? theme.btnHoverBg : theme.btnBg)
            txtHex := isDisabled ? theme.mutedText : theme.text
            brdHex := (isHot || isFocused) ? theme.linkText : theme.btnBorder

            bgBgr  := HexToBgrColor(bgHex)
            txtBgr := HexToBgrColor(txtHex)
            brdBgr := HexToBgrColor(brdHex)

            parentBgBgr := HexToBgrColor(theme.bg)
            hParentBrush := DllCall("gdi32\CreateSolidBrush", "UInt", parentBgBgr, "Ptr")
            DllCall("user32\FillRect", "Ptr", hdc, "Ptr", rc, "Ptr", hParentBrush)
            DllCall("gdi32\DeleteObject", "Ptr", hParentBrush)

            hBrush := DllCall("gdi32\CreateSolidBrush", "UInt", bgBgr, "Ptr")
            hPen   := DllCall("gdi32\CreatePen", "Int", 0, "Int", 1, "UInt", brdBgr, "Ptr")
            oldBrush := DllCall("gdi32\SelectObject", "Ptr", hdc, "Ptr", hBrush, "Ptr")
            oldPen   := DllCall("gdi32\SelectObject", "Ptr", hdc, "Ptr", hPen, "Ptr")

            DllCall("gdi32\RoundRect", "Ptr", hdc, "Int", left, "Int", top, "Int", right, "Int", bottom, "Int", 6, "Int", 6)

            DllCall("gdi32\SelectObject", "Ptr", hdc, "Ptr", oldBrush)
            DllCall("gdi32\SelectObject", "Ptr", hdc, "Ptr", oldPen)
            DllCall("gdi32\DeleteObject", "Ptr", hBrush)
            DllCall("gdi32\DeleteObject", "Ptr", hPen)

            hFont := SendMessage(0x0031, 0, 0, ctrlHwnd)
            oldFont := hFont ? DllCall("gdi32\SelectObject", "Ptr", hdc, "Ptr", hFont, "Ptr") : 0

            DllCall("gdi32\SetBkMode", "Ptr", hdc, "Int", 1)
            DllCall("gdi32\SetTextColor", "Ptr", hdc, "UInt", txtBgr)

            txtLen := DllCall("user32\GetWindowTextLengthW", "Ptr", ctrlHwnd, "Int")
            if (txtLen > 0) {
                txtBuf := Buffer((txtLen + 1) * 2, 0)
                DllCall("user32\GetWindowTextW", "Ptr", ctrlHwnd, "Ptr", txtBuf.Ptr, "Int", txtLen + 1)
                DllCall("user32\DrawTextW", "Ptr", hdc, "Ptr", txtBuf.Ptr, "Int", -1, "Ptr", rc, "UInt", 0x25)
            }

            if oldFont
                DllCall("gdi32\SelectObject", "Ptr", hdc, "Ptr", oldFont)

            return 0x04 ; CDRF_SKIPDEFAULT
        }
    } catch {
        return
    }
}

HexToBgrColor(hexStr) {
    r := Integer("0x" SubStr(hexStr, 1, 2))
    g := Integer("0x" SubStr(hexStr, 3, 2))
    b := Integer("0x" SubStr(hexStr, 5, 2))
    return (b << 16) | (g << 8) | r
}


; =====================================================================
; ODŚWIEŻANIE MOTYWU WE WSZYSTKICH OTWARTYCH / UTWORZONYCH OKNACH
; =====================================================================

RefreshAllWindowsTheme() {
	global launcherGui, sssGui, resGui, figGui, wypGui, tagGui, wyzGui, launcher, wyp, wypRows, fig, RawInventoryText

    theme := GetTheme()
    SetAppThemeMode(theme.isDark)

    for guiObj in [launcherGui, sssGui, resGui, figGui, wypGui, tagGui, wyzGui] {
        if IsObject(guiObj)
            ApplyThemeToGui(guiObj, theme)
    }

    if IsObject(launcher) {
        if launcher.Has("statInnerControls") {
            for _, bgCtrl in launcher["statInnerControls"] {
                bgCtrl.Opt("Background" theme.panelBg)
                bgCtrl.Redraw()
            }
        }
        if launcher.Has("statValueControls") {
            for _, valCtrl in launcher["statValueControls"] {
                valCtrl.SetFont("c" theme.text)
                valCtrl.Redraw()
            }
        }
        if launcher.Has("versionWatermark") {
            launcher["versionWatermark"].SetFont("c" theme.watermark)
            launcher["versionWatermark"].Redraw()
        }
        if launcher.Has("favPanelBg") {
            launcher["favPanelBg"].Opt("Background" theme.panelBg)
            launcher["favPanelBg"].Redraw()
        }
        if launcher.Has("favModeStatus") {
            launcher["favModeStatus"].SetFont("c" theme.mutedText)
            launcher["favModeStatus"].Redraw()
        }
    }

    if IsObject(fig) {
        if fig.Has("hintText") {
            fig["hintText"].SetFont("c" theme.mutedText)
            fig["hintText"].Redraw()
        }
        SyncFigInventoryEditor(RawInventoryText)
    }

    if IsObject(wyp) {
        if wyp.Has("statusText") {
            wyp["statusText"].SetFont("c" theme.text)
            wyp["statusText"].Redraw()
        }
        if wyp.Has("tblHeaderBg") {
            wyp["tblHeaderBg"].Opt("Background" theme.tblHeaderBg)
            wyp["tblHeaderBg"].Redraw()
        }
        if wyp.Has("tblHeaderLine") {
            wyp["tblHeaderLine"].Opt("Background" theme.tblHeaderBorder)
            wyp["tblHeaderLine"].Redraw()
        }
        if wyp.Has("tblHeaderLabels") {
            for _, lbl in wyp["tblHeaderLabels"] {
                lbl.SetFont("c" theme.tblHeaderText)
                lbl.Redraw()
            }
        }
    }

    if IsObject(wypRows) && wypRows.Length > 0 {
        Loop wypRows.Length {
            idx := A_Index
            row := wypRows[idx]
            row.defaultBg := (Mod(idx, 2) = 1) ? theme.tblRowOdd : theme.tblRowEven
            if (row.cmd = "") {
                row.bg.Opt("Background" row.defaultBg)
                row.wid.Opt("c" theme.tblEmptyText)
                row.bg.Redraw()
                row.wid.Redraw()
            } else {
                isReady := (row.rem.Text = "GOTOWA")
                if isReady {
                    row.bg.Opt("Background" theme.tblReadyBg)
                    row.wid.Opt("c" theme.tblReadyText)
                    row.name.Opt("c" theme.tblReadyName)
                    row.type.Opt("c" theme.tblReadyText)
                    row.dur.Opt("c" theme.tblReadyText)
                    row.rem.Opt("c" theme.tblReadyText)
                    row.end.Opt("c" theme.tblReadyText)
                } else {
                    row.bg.Opt("Background" row.defaultBg)
                    row.wid.Opt("c" theme.text)
                    row.name.Opt("c" theme.linkText)
                    row.type.Opt("c" theme.mutedText)
                    row.dur.Opt("c" theme.mutedText)
                    row.rem.Opt("c" theme.text)
                    row.end.Opt("c" theme.mutedText)
                }
                row.bg.Redraw()
                row.wid.Redraw()
                row.name.Redraw()
                row.type.Redraw()
                row.dur.Redraw()
                row.rem.Redraw()
                row.end.Redraw()
            }
        }
    }
	UpdateWyzwalaczCostPreview()
	RefreshAllPlaceholders()
}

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

ExtractDiscordIdFromProfileJson(jsonText) {
    if (Trim(String(jsonText)) = "")
        return ""

    ; Główny klucz na szczycie JSON-a jest stringiem (pełna precyzja snowflake ID),
    ; w przeciwieństwie do zaokrąglonych liczb wewnątrz obiektów kart (np. waifu).
    if RegExMatch(jsonText, '"discordId"\s*:\s*"(\d{15,21})"', &m)
        return m[1]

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

EnsureTagEmojiPng(tagKey, emojiChar, sizePx := 18) {
    assetsDir := EnsureTempAssetsDir()
    outPath := assetsDir "\tag_color_" tagKey ".png"
    if FileExist(outPath) && (FileGetSize(outPath) > 0)
        return outPath

    ; Mapowanie kluczy na kolorowe ikony Twemoji PNG (72x72, przezroczyste tło)
    static iconUrls := Map(
        "fav",    "https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/72x72/1f497.png",      ; 💗
        "trade",  "https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/72x72/1f503.png",      ; 🔃
        "trash",  "https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/72x72/1f5d1.png",      ; 🗑️
        "locked", "https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/72x72/26d4.png",       ; ⛔
        "btn_res","https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/72x72/1f502.png",      ; 🔂
        "btn_sss","https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/72x72/1f199.png",      ; 🆙
        "btn_fig","https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/72x72/1f9ee.png",      ; 🧮
        "btn_wyp","https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/72x72/2708.png",       ; ✈️
		"btn_tag", "https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/72x72/23-20e3.png"
    )

    if !iconUrls.Has(tagKey)
        return ""

    try {
        Download(iconUrls[tagKey], outPath)
    } catch {
        return ""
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
	UpdateWyzwalaczCostPreview()
}

ParseProfileData(jsonText) {
    data := {
        username: ExtractUsernameFromProfileJson(jsonText),
        discordId: ExtractDiscordIdFromProfileJson(jsonText),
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

    if (data.HasOwnProp("discordId") && data.discordId != "")
        SaveDiscordUserId(data.discordId)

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

RefreshLauncherProfileAndStats(forceAvatarRebuild := false, showToast := false) {
    global launcherStatsRefreshing, profileUsername, profileAvatarUrl, profileColorHex
    global profileAvatarCachedPath, profileStats, defaultAvatarBorderHex, profileUrl, launcher

    if launcherStatsRefreshing
        return
    launcherStatsRefreshing := true

    if IsObject(launcher) && launcher.Has("refreshStatsBtn")
        launcher["refreshStatsBtn"].Enabled := false

    try {
        rawProfileInput := ReadExpProfileUrl()

        apiUrl := BuildProfileApiUrl(rawProfileInput)
        if (apiUrl != "") {
            try {
                profJson := FetchProfileApiJson(apiUrl, forceAvatarRebuild)
                profileData := ParseProfileData(profJson)
                ApplyProfileData(profileData)
                SaveProfileDataToIni(profileData)
                if showToast {
                    ToolTip("Odświeżono dane profilu i portfela")
                    SetTimer(() => ToolTip(), -1500)
                }
            } catch {
                if showToast {
                    ToolTip("Nie udało się połączyć z API profilu")
                    SetTimer(() => ToolTip(), -1800)
                }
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
        if IsObject(launcher) && launcher.Has("refreshStatsBtn")
            launcher["refreshStatsBtn"].Enabled := true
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
    delW := 24
    moveW := 22
    delGap := 4
    mainBtnW := Max(80, favInnerW - (moveW * 2 + delW + delGap * 3))
    upBtnX := favInnerX + mainBtnW + delGap
    downBtnX := upBtnX + moveW + delGap
    delBtnX := downBtnX + moveW + delGap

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

        launcherGui.SetFont("s8.5 Bold", "Segoe UI")
        upBtn := launcherGui.Add(
            "Button",
            "x" upBtnX " y" yPos " w" moveW " h" btnH " Hidden",
            "▲"
        )
        upBtn.OnEvent("Click", OnMoveFavoriteSlotClick.Bind(idx, -1))

        downBtn := launcherGui.Add(
            "Button",
            "x" downBtnX " y" yPos " w" moveW " h" btnH " Hidden",
            "▼"
        )
        downBtn.OnEvent("Click", OnMoveFavoriteSlotClick.Bind(idx, 1))

        launcherGui.SetFont("s10 Bold", "Segoe UI")
        delBtn := launcherGui.Add(
            "Button",
            "x" delBtnX " y" yPos " w" delW " h" btnH " Hidden",
            "-"
        )
        delBtn.OnEvent("Click", OnDeleteFavoriteSlotClick.Bind(idx))

        favBtnControls.Push({ btn: btn, upBtn: upBtn, downBtn: downBtn, delBtn: delBtn })
    }
    launcherGui.SetFont("s10 Norm", "Segoe UI")
}

RenderFavoriteButtons() {
    global launcherGui, launcher, favItems, favBtnControls, launcherExpanded, favEditMode
    global drawerX, drawerY, drawerW, drawerH, favInnerX, favInnerW, controlTooltips

    if (!IsObject(favBtnControls) || favBtnControls.Length = 0)
        InitFavoriteButtonPool()

    theme := GetTheme()
    startY := drawerY + 44
    btnH := 28
    btnGap := 6
    delW := 24
    moveW := 22
    delGap := 4

    showDrawer := launcherExpanded ? true : false
    showEditCtrls := (showDrawer && favEditMode)

    maxRowRight := drawerX + drawerW - 12
    editControlsTotalW := moveW * 2 + delW + delGap * 3
    mainBtnW := favEditMode ? (favInnerW - editControlsTotalW) : favInnerW
    if (mainBtnW < 80)
        mainBtnW := 80
    upBtnX := favInnerX + mainBtnW + delGap
    downBtnX := upBtnX + moveW + delGap
    delBtnX := downBtnX + moveW + delGap

    if (delBtnX + delW > maxRowRight) {
        delBtnX := maxRowRight - delW
        downBtnX := delBtnX - delGap - moveW
        upBtnX := downBtnX - delGap - moveW
        mainBtnW := Max(60, upBtnX - delGap - favInnerX)
    }

    for idx, row in favBtnControls {
        yPos := startY + (idx - 1) * (btnH + btnGap)

        if (idx <= favItems.Length && showDrawer) {
            item := favItems[idx]
            chClean := SanitizeChannelName(item.channel)
            if (chClean = "")
                chClean := "komendy-1"

            remSec := GetChannelRemainingCooldownSec(chClean)
            if (!favEditMode && remSec > 0) {
                row.btn.Text := item.label " (" remSec "s)"
                row.btn.Enabled := false
            } else {
                row.btn.Text := item.label
                row.btn.Enabled := !running
            }
            row.btn.Move(favInnerX, yPos, mainBtnW, btnH)
            row.btn.Visible := true
            if theme.isDark
                try DllCall("uxtheme\SetWindowTheme", "Ptr", row.btn.Hwnd, "Str", "", "Str", "")
            row.btn.Redraw()
            RegisterControlTooltip(row.btn, item.cmd "  →  #" chClean)

            row.upBtn.Move(upBtnX, yPos, moveW, btnH)
            row.upBtn.Visible := showEditCtrls
            row.upBtn.Enabled := (idx > 1)
            RegisterControlTooltip(row.upBtn, "Przesuń wyżej: " item.label)

            row.downBtn.Move(downBtnX, yPos, moveW, btnH)
            row.downBtn.Visible := showEditCtrls
            row.downBtn.Enabled := (idx < favItems.Length)
            RegisterControlTooltip(row.downBtn, "Przesuń niżej: " item.label)

            row.delBtn.Move(delBtnX, yPos, delW, btnH)
            row.delBtn.Visible := showEditCtrls
            RegisterControlTooltip(row.delBtn, "Usuń przycisk: " item.label)
        } else {
            row.btn.Move(18, yPos, 10, btnH)
            row.upBtn.Move(18, yPos, 10, btnH)
            row.downBtn.Move(18, yPos, 10, btnH)
            row.delBtn.Move(18, yPos, 10, btnH)

            row.btn.Visible := false
            row.upBtn.Visible := false
            row.downBtn.Visible := false
            row.delBtn.Visible := false
            for _, ctrlObj in [row.btn, row.upBtn, row.downBtn, row.delBtn] {
                if controlTooltips.Has(ctrlObj.Hwnd)
                    controlTooltips.Delete(ctrlObj.Hwnd)
            }
        }
    }

    contentBottomY := startY + Max(1, favItems.Length) * (btnH + btnGap) + 26
    if launcher.Has("favPanelBg") {
        launcher["favPanelBg"].Opt("Background" theme.panelBg)
        if showDrawer {
            launcher["favPanelBg"].Move(drawerX, drawerY, drawerW, Max(drawerH, contentBottomY - drawerY))
            launcher["favPanelBg"].Visible := true
        } else {
            launcher["favPanelBg"].Move(18, drawerY, 10, 10)
            launcher["favPanelBg"].Visible := false
        }
    }

    statusY := startY + Max(1, favItems.Length) * (btnH + btnGap) + 4
    if launcher.Has("favModeStatus") {
        launcher["favModeStatus"].SetFont("c" theme.mutedText)
        if showDrawer {
            launcher["favModeStatus"].Move(favInnerX, statusY, favInnerW, 20)
            launcher["favModeStatus"].Visible := true
        } else {
            launcher["favModeStatus"].Move(18, statusY, 10, 20)
            launcher["favModeStatus"].Visible := false
        }
    }

    if IsObject(launcherGui) {
        try DllCall("RedrawWindow", "Ptr", launcherGui.Hwnd, "Ptr", 0, "Ptr", 0, "UInt", 0x0085)
    }
}

OnMoveFavoriteSlotClick(slotIndex, delta, *) {
    global favItems, favEditMode, launcher
    targetIdx := slotIndex + delta
    if (slotIndex < 1 || slotIndex > favItems.Length || targetIdx < 1 || targetIdx > favItems.Length)
        return

    tmp := favItems[slotIndex]
    favItems[slotIndex] := favItems[targetIdx]
    favItems[targetIdx] := tmp

    SaveFavoriteCommands()
    RenderFavoriteButtons()

    if favEditMode && launcher.Has("favModeStatus") {
        launcher["favModeStatus"].Text := "Zmieniono kolejność: " tmp.label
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
        ShowLauncherWindow("x" curX " y" curY)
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

    remSec := GetChannelRemainingCooldownSec(chToSend)
    if (remSec > 0) {
        ToolTip("Kanał #" chToSend " jest zablokowany. Odczekaj jeszcze " remSec "s.")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    running := true
    SetFavoriteControlsState(false)
    ToolTip("Wysyłanie #" chToSend ": " cmdToSend)
    SetTimer(() => ToolTip(), -1500)

    sentOk := false
    try {
        sentOk := SendToChannel(chToSend, cmdToSend)
    } finally {
        running := false
        SetFavoriteControlsState(true)
    }

    if sentOk {
        TrackDailyStat("Fav_Clicks", 1)
        StartChannelCooldown(chToSend)
    }
}

SetFavoriteControlsState(enabled) {
    global launcher, favBtnControls, favItems, favEditMode

    if IsObject(launcher) {
        for ctrlKey in ["favInfoBtn", "favPinBtn", "favEditBtn", "favAddBtn", "expandBtn"] {
            if launcher.Has(ctrlKey)
                launcher[ctrlKey].Enabled := enabled
        }
    }

    if IsObject(favBtnControls) {
        for idx, row in favBtnControls {
            if IsObject(row) {
                if (!enabled) {
                    row.btn.Enabled := false
                } else if (idx <= favItems.Length && !favEditMode) {
                    row.btn.Enabled := (GetChannelRemainingCooldownSec(favItems[idx].channel) = 0)
                } else {
                    row.btn.Enabled := true
                }
                row.upBtn.Enabled := enabled && (idx > 1)
                row.downBtn.Enabled := enabled && (idx < favItems.Length)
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
    global launcher, favEditMode, drawerX, drawerY, drawerW, drawerH, favInnerX, favInnerW

    if !IsObject(launcher)
        return

    if !visible {
        favEditMode := false
        if launcher.Has("favEditBtn")
            launcher["favEditBtn"].Text := "✎"
        if launcher.Has("favModeStatus")
            launcher["favModeStatus"].Text := ""
    }

    miniBtnW := 26
    miniGap := 5
    infoBtnW := 22
    titleTextW := 134
    infoBtnX := favInnerX + titleTextW + 4
    addBtnX := favInnerX + favInnerW - miniBtnW
    editBtnX := addBtnX - miniGap - miniBtnW
    pinBtnX := editBtnX - miniGap - miniBtnW

    if launcher.Has("favPanelTitle") {
        launcher["favPanelTitle"].Move(visible ? favInnerX : 18, drawerY + 11, visible ? titleTextW : 10, 22)
        launcher["favPanelTitle"].Visible := visible
    }
    if launcher.Has("favInfoBtn") {
        launcher["favInfoBtn"].Move(visible ? infoBtnX : 18, drawerY + 11, infoBtnW, 22)
        launcher["favInfoBtn"].Visible := visible
    }
    if launcher.Has("favPinBtn") {
        launcher["favPinBtn"].Move(visible ? pinBtnX : 18, drawerY + 10)
        launcher["favPinBtn"].Visible := visible
    }
    if launcher.Has("favEditBtn") {
        launcher["favEditBtn"].Move(visible ? editBtnX : 18, drawerY + 10)
        launcher["favEditBtn"].Visible := visible
    }
    if launcher.Has("favAddBtn") {
        launcher["favAddBtn"].Move(visible ? addBtnX : 18, drawerY + 10)
        launcher["favAddBtn"].Visible := visible
    }

    RenderFavoriteButtons()

    if launcher.Has("expandBtn")
        launcher["expandBtn"].Text := visible ? Chr(0x25C4) : Chr(0x25BA)
}

ShowLauncherWindow(posOpt := "Center") {
    global launcherGui, launcher, launcherExpanded, drawerX, drawerW, drawerY, drawerH

    ApplyLauncherHeaderAndStatsToUi()
    SetLauncherDrawerVisible(launcherExpanded)

    clientW := launcherExpanded ? (drawerX + drawerW + 18) : (18 + 376 + 18)

    baseBottom := drawerY + drawerH + 16
    if launcher.Has("expandBtn") {
        launcher["expandBtn"].GetPos(, &ebY, , &ebH)
        if (ebY + ebH + 16 > baseBottom)
            baseBottom := ebY + ebH + 16
    }

    clientH := baseBottom
    if (launcherExpanded && launcher.Has("favPanelBg")) {
        launcher["favPanelBg"].GetPos(, &bgY, , &bgH)
        if (bgY + bgH + 16 > clientH)
            clientH := bgY + bgH + 16
    }

	launcherGui.Show("w" clientW " h" clientH " " posOpt)
	ApplyThemeToGui(launcherGui, GetTheme())
	SyncThemedMenuBar(launcherGui)
    SetTimer(() => RefreshLauncherProfileAndStats(false), -100)
}

ToggleLauncherDrawer(*) {
    global launcherGui, launcherExpanded

    ClearHoverTooltip()
    launcherExpanded := !launcherExpanded

    launcherGui.GetPos(&curX, &curY)
    ShowLauncherWindow("x" curX " y" curY)
}

ToggleFavEditMode(*) {
    global favEditMode, launcher, launcherGui, launcherExpanded

    favEditMode := !favEditMode
    if launcher.Has("favEditBtn")
        launcher["favEditBtn"].Text := favEditMode ? "✓" : "✎"
    if launcher.Has("favModeStatus")
        launcher["favModeStatus"].Text := favEditMode ? "Edycja: kliknij przycisk, ▲/▼ lub [-]" : ""

    RenderFavoriteButtons()

    if launcherExpanded && IsObject(launcherGui) {
        launcherGui.GetPos(&curX, &curY)
        ShowLauncherWindow("x" curX " y" curY)
    }
}


; =====================================================================
; TWORZENIE WSZYSTKICH OKIEN (GUI)
; =====================================================================

; --- 1. OKNO GŁÓWNE (LAUNCHER) ---
global launcherGui := ""
global drawerGap := 16
global drawerW := 304
global drawerX := 18 + 376 + drawerGap
global drawerY := 16
global drawerH := 360
global favInnerX := drawerX + 12
global favInnerW := drawerW - 24
global customMenuBars := Map()
global hoveredMenuBarItemHwnd := 0

InitLauncherGui()

InitLauncherGui() {
    global launcherGui, launcher, profileAvatarUrl, profileColorHex, profileAvatarCachedPath
    global profileUsername, profileStats, WERSJA, launcherExpanded, favDrawerPinned, iconPath
    global drawerGap, drawerW, drawerX, drawerY, drawerH, favInnerX, favInnerW

    theme := GetTheme()

    launcherGui := Gui(, "AHK Bot - Wybór trybu")
    launcherGui.SetFont("s10", "Segoe UI")
    launcherGui.MarginX := 18
    launcherGui.MarginY := 16

    panelW := 376
    avatarSize := 56
    refreshBtnSize := 26
    headerTextW := panelW - avatarSize - refreshBtnSize - 16

    borderPx := 5
    btnW := 260
    btnH := 42
    innerBtnW := btnW - borderPx * 2
    innerBtnH := btnH - borderPx * 2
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

    launcherGui.SetFont("s10 Bold", "Segoe UI")
    launcher["refreshStatsBtn"] := launcherGui.Add(
        "Button",
        "x" (18 + panelW - refreshBtnSize) " y" (avY + 4) " w" refreshBtnSize " h" refreshBtnSize,
        "↻"
    )
    RegisterControlTooltip(launcher["refreshStatsBtn"], "Odśwież statystyki i portfel z profilu API")
    launcher["refreshStatsBtn"].OnEvent("Click", (*) => RefreshLauncherProfileAndStats(true, true))

    statCols := 3
    statRows := 2
    statGapX := 5
    statGapY := 5
    statW := (btnW - statGapX * (statCols - 1)) // statCols
    actualStatsW := statCols * statW + (statCols - 1) * statGapX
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
    launcher["statInnerControls"] := []

    statColors := Map(
        "KARMA", ["666A73", "8A8F99"],
        "SC", ["D6A900", "E0B400"],
        "TC", ["9B59B6", "B07CC6"],
        "AC", ["2EAD58", "3BC468"],
        "CT", ["E74C3C", "F06454"],
        "PC", ["29A9D6", "3CC0EE"]
    )

    for idx, key in statKeys {
        colIdx := Mod(idx - 1, statCols)
        rowIdx := (idx - 1) // statCols
        boxX := statsBlockX + colIdx * (statW + statGapX)
        boxY := statStartY + rowIdx * (statH + statGapY)

        colors := statColors.Has(key) ? statColors[key] : ["CCCCCC", "555555"]
        borderColor := colors[1]
        headerColor := colors[2]

        MarkCustomThemed(launcherGui.Add(
            "Text",
            "x" boxX " y" boxY
            " w" statW " h" statH
            " Background" borderColor,
            ""
        ))

        innerBgCtrl := MarkCustomThemed(launcherGui.Add(
            "Text",
            "x" (boxX + 2) " y" (boxY + 2)
            " w" (statW - 4) " h" (statH - 4)
            " Background" theme.panelBg,
            ""
        ))
        launcher["statInnerControls"].Push(innerBgCtrl)

        launcherGui.SetFont("s7.5 Bold", "Segoe UI")
        lblCtrl := MarkCustomThemed(launcherGui.Add(
            "Text",
            "x" (boxX + 2) " y" (boxY + 3)
            " w" (statW - 4) " h13 Center BackgroundTrans c" headerColor,
            key
        ))
        RegisterControlTooltip(lblCtrl, statTooltips[key])

        launcherGui.SetFont("s8.5 Bold", "Segoe UI")
        valStr := profileStats.Has(key) ? profileStats[key] : "—"
        valCtrl := MarkCustomThemed(launcherGui.Add(
            "Text",
            "x" (boxX + 2) " y" (boxY + 16)
            " w" (statW - 4) " h18 Center BackgroundTrans c" theme.text,
            valStr
        ))

        RegisterControlTooltip(valCtrl, statTooltips[key])
        launcher["statValueControls"][key] := valCtrl
    }

    totalStatsH := statRows * statH + (statRows - 1) * statGapY

    launcherGui.SetFont("s10 Norm", "Segoe UI")
    launcherGui.SetFont("Bold")
    launcherGui.Add("Text", "xm y" (statStartY + totalStatsH + 14) " w" panelW " Center", "Wybierz program do uruchomienia:")
    launcherGui.SetFont("Norm")

    ; Pomocnicza funkcja tworząca przycisk z gradientową ramką i stabilnymi ikonkami PNG
    AddGradientButton(borderKey, labelText, targetMode, tagKey, emojiChar, offsetX := 42, yOpt := "y+10") {
        theme := GetTheme()
        borderImg := CreateGradientBorderImage(btnW, btnH, borderPx, borderKey)
        framePic := launcherGui.Add("Picture", "x" btnCenterX " " yOpt " w" btnW " h" btnH, borderImg)
        framePic.GetPos(&fx, &fy)

        innerX := fx + borderPx
        innerY := fy + borderPx

        ; Tło przycisku jako statyczny Text (nie przykrywa ikonek)
        bgCtrl := MarkCustomThemed(launcherGui.Add(
            "Text",
            "x" innerX " y" innerY " w" innerBtnW " h" innerBtnH " Background" theme.panelBg,
            ""
        ))

        ; Napis na środku
        launcherGui.SetFont("s10 Norm", "Segoe UI")
        lblCtrl := MarkCustomThemed(launcherGui.Add(
            "Text",
            "x" innerX " y" innerY " w" innerBtnW " h" innerBtnH " Center 0x200 BackgroundTrans c" theme.text,
            labelText
        ))

        clickHandler := (*) => SwitchWindow(targetMode)
        bgCtrl.OnEvent("Click", clickHandler)
        lblCtrl.OnEvent("Click", clickHandler)
        framePic.OnEvent("Click", clickHandler)

        ; Ikonki PNG po obu stronach napisu
        iconPathLocal := EnsureTagEmojiPng(tagKey, emojiChar, 18)
        if (iconPathLocal != "" && FileExist(iconPathLocal)) {
            iconSz := 18
            iconY := innerY + (innerBtnH - iconSz) // 2
            leftIcon := launcherGui.Add(
                "Picture",
                "x" (innerX + offsetX) " y" iconY " w" iconSz " h" iconSz " BackgroundTrans",
                iconPathLocal
            )
            rightIcon := launcherGui.Add(
                "Picture",
                "x" (innerX + innerBtnW - offsetX - iconSz) " y" iconY " w" iconSz " h" iconSz " BackgroundTrans",
                iconPathLocal
            )
            leftIcon.OnEvent("Click", clickHandler)
            rightIcon.OnEvent("Click", clickHandler)
        }

        return framePic
    }

    AddGradientButton("res_border", "Restarter",          "RESTARTER", "btn_res", "🔂", 42, "y+12")
    AddGradientButton("sss_border", "Ulepszenie do SSS",  "SSS",       "btn_sss", "🆙", 24)
    AddGradientButton("fig_border", "Kalkulator figurki", "FIGURKA",   "btn_fig", "🧮", 24)
    AddGradientButton("wyp_border", "Wyprawy",            "WYPRAWY",   "btn_wyp", "✈️", 42)
    AddGradientButton("tag_border", "Tagowanie kart",     "TAGOWANIE", "btn_tag", "#️⃣", 28)
    lastBtnFrame := AddGradientButton("wyz_border", "Wyzwalacz", "WYZWALACZ", "locked", "⛔", 42)
    lastBtnFrame.GetPos(&wyzX, &wyzY, , &wyzH)

    expandBtnW := 34
    expandBtnH := 24
    expandBtnX := 18 + panelW - expandBtnW
    expandBtnY := wyzY + wyzH + 10

    launcherGui.SetFont("s8 Norm", "Segoe UI")
    launcher["versionWatermark"] := MarkCustomThemed(launcherGui.Add(
        "Text",
        "xm y" (expandBtnY + 5) " w120 h18 c" theme.watermark " BackgroundTrans",
        "v" WERSJA
    ))
    launcherGui.SetFont("s10 Norm", "Segoe UI")

    launcher["expandBtn"] := launcherGui.Add(
        "Button",
        "x" expandBtnX " y" expandBtnY " w" expandBtnW " h" expandBtnH,
        launcherExpanded ? Chr(0x25C4) : Chr(0x25BA)
    )
    RegisterControlTooltip(launcher["expandBtn"], "Rozwiń lub zwiń dodatkowy panel")
    launcher["expandBtn"].OnEvent("Click", ToggleLauncherDrawer)

    drawerGap := 16
    drawerW := 304
    drawerX := 18 + panelW + drawerGap
    drawerY := 16
    drawerH := (expandBtnY + expandBtnH) - drawerY
    favInnerX := drawerX + 12
    favInnerW := drawerW - 24

    launcher["favPanelBg"] := MarkCustomThemed(launcherGui.Add(
        "Text",
        "x" drawerX " y" drawerY " w" drawerW " h" drawerH " Background" theme.panelBg " Hidden",
        ""
    ))

    miniBtnW := 26
    miniBtnH := 24
    miniGap := 5
    infoBtnW := 22
    titleTextW := 134

    launcherGui.SetFont("s10.5 Bold", "Segoe UI")
    launcher["favPanelTitle"] := launcherGui.Add(
        "Text",
        "x" favInnerX " y" (drawerY + 11) " w" titleTextW " h22 BackgroundTrans Hidden",
        "Ulubione komendy"
    )

    infoBtnX := favInnerX + titleTextW + 4
    addBtnX := favInnerX + favInnerW - miniBtnW
    editBtnX := addBtnX - miniGap - miniBtnW
    pinBtnX := editBtnX - miniGap - miniBtnW

    launcherGui.SetFont("s9 Bold Italic", "Georgia")
    launcher["favInfoBtn"] := launcherGui.Add(
        "Button",
        "x" infoBtnX " y" (drawerY + 11) " w" infoBtnW " h22 Hidden",
        "i"
    )
    RegisterControlTooltip(launcher["favInfoBtn"], "Poradnik: Ulubione komendy")
    launcher["favInfoBtn"].OnEvent("Click", (*) => ShowModuleGuide("FAVORITES", launcherGui))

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
    RegisterControlTooltip(launcher["favEditBtn"], "Edytuj przyciski (kolejność, treść, usuwanie)")
    launcher["favEditBtn"].OnEvent("Click", ToggleFavEditMode)

    launcher["favAddBtn"] := launcherGui.Add(
        "Button",
        "x" addBtnX " y" (drawerY + 10) " w" miniBtnW " h" miniBtnH " Hidden",
        "+"
    )
    RegisterControlTooltip(launcher["favAddBtn"], "Dodaj nowy przycisk")
    launcher["favAddBtn"].OnEvent("Click", OnFavAddClick)

    launcherGui.SetFont("s8.5 Norm", "Segoe UI")
    launcher["favModeStatus"] := MarkCustomThemed(launcherGui.Add(
        "Text",
        "x" favInnerX " y" (drawerY + 80) " w" favInnerW " h20 c" theme.mutedText " BackgroundTrans Hidden",
        ""
    ))
    launcherGui.SetFont("s10 Norm", "Segoe UI")

    AttachThemedMenuBar(launcherGui)
    drawerY += GetGuiMenuBarOffset(launcherGui)
    RenderFavoriteButtons()
    ApplyThemeToGui(launcherGui, theme)
    launcher["refreshStatsBtn"].Focus()
    launcherGui.OnEvent("Close", (*) => ExitApp())
	launcherGui.OnEvent("Size", OnLauncherSize)
    SetupCustomTrayMenu()
    ApplyWindowIcon(launcherGui, iconPath)
}

OnLauncherSize(guiObj, minMax, width, height) {
    global minimizeToTray
    if (minMax = -1 && minimizeToTray) {
        SetTimer(HideLauncherToTray, -10)
    }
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

global sss := Map()
AddModuleHeaderWithInfo(sssGui, "Ulepszenie do SSS", "SSS", 336, 18, 20)

sssGui.Add("Text", "xm y+0", "WID karty:")
sss["widInput"] := sssGui.Add("Edit", "x+6 yp-3 w92", "")
SetEditPlaceholder(sss["widInput"], "np. 2109691")

sssGui.Add("Text", "x+10 yp+3", "Ranga karty:")
sss["rankList"] := sssGui.Add("DropDownList", "x+6 yp-4 w48 Choose1", ["E", "D", "C", "B", "A", "S"])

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

AttachThemedMenuBar(sssGui)
ApplyThemeToGui(sssGui)
sss["startBtn"].OnEvent("Click", StartSSSMacro)
sss["stopBtn"].OnEvent("Click", StopCurrentMacro)
sss["backBtn"].OnEvent("Click", (*) => SwitchWindow("LAUNCHER"))
sssGui.OnEvent("Close", (*) => ExitApp())

; --- 3. OKNO: RESTARTER ---
global resGui := Gui(, "Restarter")
resGui.SetFont("s10", "Segoe UI")

global res := Map()
AddModuleHeaderWithInfo(resGui, "Restarter", "RESTARTER", 295, 18, 20)

lblWid := resGui.Add("Text", "xm y+0", "WID karty:")
lblWid.GetPos(&resLeftX, &resRowY)

res["widInput"] := resGui.Add("Edit", "x+6 y" (resRowY - 3) " w88", "")
SetEditPlaceholder(res["widInput"], "np. 2357574")

resGui.Add("Text", "x+12 y" resRowY, "Powtórzeń:")
res["repInput"] := resGui.Add("Edit", "x+6 y" (resRowY - 3) " w45 Number", "3")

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

AttachThemedMenuBar(resGui)
ApplyThemeToGui(resGui)
res["startBtn"].OnEvent("Click", StartRestarterMacro)
res["stopBtn"].OnEvent("Click", StopCurrentMacro)
res["backBtn"].OnEvent("Click", BackToMenu)
resGui.OnEvent("Close", (*) => ExitApp())

; --- 4. OKNO: KALKULATOR FIGURKI (KROK 1/3 - EKWIPUNEK) ---
global figGui := Gui(, "Kalkulator figurki — Krok 1/3: Ekwipunek")
figGui.SetFont("s10", "Segoe UI")

global fig := Map()
AddModuleHeaderWithInfo(figGui, "Kalkulator figurki", "FIGURKA", 560, 18, 18)

figGui.Add("Text", "xm y+0 w560", "Wklej wiadomości z ekwipunkiem z gry (1, 2 lub 3 części):")
fig["invEdit"] := figGui.Add("Edit", "xm y+8 w560 h250 +Multi +WantReturn +HScroll", "")
fig["invEdit"].OnEvent("Focus", OnFigInvFocus)
fig["invEdit"].OnEvent("LoseFocus", OnFigInvLoseFocus)

figContainerW := 560
figBtnGap := 10
figMenuBtnW := (figContainerW - figBtnGap * 2) // 2
figRemainingW := figContainerW - figMenuBtnW - figBtnGap * 2
figClearBtnW := figRemainingW // 2
figNextBtnW := figRemainingW - figClearBtnW

fig["backBtn"] := figGui.Add("Button", "xm y+14 w" figMenuBtnW " h32", "← Menu główne")
fig["clearBtn"] := figGui.Add("Button", "x+" figBtnGap " yp w" figClearBtnW " h32", "Wyczyść")
fig["nextBtn"] := figGui.Add("Button", "x+" figBtnGap " yp w" figNextBtnW " h32", "Dalej >>")

AttachThemedMenuBar(figGui)
ApplyThemeToGui(figGui)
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
    global wypGui, wyp, wypRows, bgExpWatchEnabled, bgExpWebhookEnabled

    theme := GetTheme()

    wypGui := Gui(, "Wyprawy — sprawdzanie i odbiór kart")
    wypGui.SetFont("s10", "Segoe UI")
    wypGui.MarginX := 16
    wypGui.MarginY := 14

    wyp := Map()
    wypRows := []
    wypTableW := 640

    AddModuleHeaderWithInfo(wypGui, "Wyprawy", "WYPRAWY", wypTableW, 18, 18)

    wyp["bgWatchChk"] := wypGui.Add("CheckBox", "xm y+0 w" wypTableW, "Sprawdzaj w tle czy jakaś karta zakończyła wyprawę i otrzymuj powiadomienia")
    wyp["bgWatchChk"].Value := bgExpWatchEnabled ? 1 : 0
    wyp["bgWatchChk"].OnEvent("Click", ToggleBgExpWatchAction)

    ; --- CHECKBOX Z KLIKALNYM LINKIEM "na Discord" ---
    discordInviteUrl := "https://discord.gg/fVA9f59Q3a"
    wyp["bgWebhookChk"] := wypGui.Add("CheckBox", "xm y+6", "Wysyłaj powiadomienia o gotowych kartach ")
    wyp["bgWebhookChk"].Value := bgExpWebhookEnabled ? 1 : 0
    wyp["bgWebhookChk"].OnEvent("Click", ToggleBgExpWebhookAction)
    wyp["bgWebhookChk"].GetPos(, &chkY, , &chkH)

    wypGui.SetFont("s10 underline", "Segoe UI")
    wyp["discordInviteLink"] := MarkCustomThemed(wypGui.Add("Text", "x+2 y" chkY " h" chkH " c" theme.linkText " BackgroundTrans +0x200", "na Discord"))
    wyp["discordInviteLink"].OnEvent("Click", (*) => Run(discordInviteUrl))
    wypGui.SetFont("s10 norm", "Segoe UI")

    ; Zmień kursor na łapkę po najechaniu na "na Discord"
    OnMessage(0x0200, (wParam, lParam, msg, hwnd) => (
        hwnd = wyp["discordInviteLink"].Hwnd
            ? DllCall("SetCursor", "Ptr", DllCall("LoadCursor", "Ptr", 0, "Ptr", 32649, "Ptr"))
            : ""
    ))
    ; --------------------------------------------------

    wypBtnW := (wypTableW - 10) // 2
    wyp["checkBtn"] := wypGui.Add("Button", "xm y+10 w" wypBtnW " h32 Default", "Sprawdź wyprawy")
    wyp["pullBtn"] := wypGui.Add("Button", "x+10 yp w" wypBtnW " h32 Disabled", "Ściągnij wszystkie gotowe")

    wyp["statusText"] := MarkCustomThemed(wypGui.Add("Text", "xm y+10 w" wypTableW " c" theme.text, "Status: jeszcze nie sprawdzono. Kanał: #przygody"))
    wyp["statusText"].GetPos(, &stY, , &stH)

    tblX := 16
    tblY := stY + stH + 10
    rowH := 28

    wyp["tblHeaderBg"] := MarkCustomThemed(wypGui.Add("Text", "x" tblX " y" tblY " w" wypTableW " h26 Background" theme.tblHeaderBg, ""))
    wyp["tblHeaderLine"] := MarkCustomThemed(wypGui.Add("Text", "x" tblX " y" (tblY + 25) " w" wypTableW " h1 Background" theme.tblHeaderBorder, ""))
    wyp["tblHeaderLabels"] := []

    wypGui.SetFont("s8.5 Bold", "Segoe UI")
    wyp["tblHeaderLabels"].Push(MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 8)   " y" (tblY + 5) " w68  h16 c" theme.tblHeaderText " BackgroundTrans", "WID")))
    wyp["tblHeaderLabels"].Push(MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 80)  " y" (tblY + 5) " w155 h16 c" theme.tblHeaderText " BackgroundTrans", "NAZWA")))
    wyp["tblHeaderLabels"].Push(MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 240) " y" (tblY + 5) " w105 h16 c" theme.tblHeaderText " BackgroundTrans", "TYP")))
    wyp["tblHeaderLabels"].Push(MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 350) " y" (tblY + 5) " w75  h16 c" theme.tblHeaderText " BackgroundTrans", "DOCELOWO")))
    wyp["tblHeaderLabels"].Push(MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 430) " y" (tblY + 5) " w75  h16 c" theme.tblHeaderText " BackgroundTrans", "ZOSTAŁO")))
    wyp["tblHeaderLabels"].Push(MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 510) " y" (tblY + 5) " w72  h16 c" theme.tblHeaderText " BackgroundTrans", "KONIEC")))

    Loop 10 {
        idx := A_Index
        ry := tblY + 26 + (idx - 1) * (rowH + 1)
        bgHex := Mod(idx, 2) = 1 ? theme.tblRowOdd : theme.tblRowEven

        bgCtrl := MarkCustomThemed(wypGui.Add("Text", "x" tblX " y" ry " w" wypTableW " h" rowH " Background" bgHex, ""))
        ; Zamiast cTags (Text), tworzymy 4 małe kontrolki Picture na kolorowe ikony PNG
        tagPics := []
        Loop 4 {
            picCtrl := wypGui.Add("Picture", "x" (tblX + 80) " y" (ry + 5) " w18 h18 BackgroundTrans Hidden", "")
            tagPics.Push(picCtrl)
        }
        wypGui.SetFont("s9 Norm", "Segoe UI")
        cWid  := MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 8)   " y" (ry + 6) " w68  h18 c" theme.tblEmptyText " BackgroundTrans", "—"))
        wypGui.SetFont("s9 Bold", "Segoe UI")
        cName := MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 80)  " y" (ry + 6) " w155 h18 c" theme.linkText " BackgroundTrans +0x4000", ""))
        wypGui.SetFont("s9 Norm", "Segoe UI")
        cType := MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 240) " y" (ry + 6) " w105 h18 c" theme.mutedText " BackgroundTrans +0x4000", ""))
        cDur  := MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 350) " y" (ry + 6) " w75  h18 c" theme.mutedText " BackgroundTrans", ""))
        wypGui.SetFont("s9 Bold", "Segoe UI")
        cRem  := MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 430) " y" (ry + 6) " w75  h18 c" theme.text " BackgroundTrans", ""))
        wypGui.SetFont("s9 Norm", "Segoe UI")
        cEnd  := MarkCustomThemed(wypGui.Add("Text", "x" (tblX + 510) " y" (ry + 6) " w72  h18 c" theme.mutedText " BackgroundTrans", ""))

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
            tagPics: tagPics,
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

    AttachThemedMenuBar(wypGui)
    ApplyThemeToGui(wypGui, theme)
    wyp["checkBtn"].OnEvent("Click", CheckExpeditionsAction)
    wyp["pullBtn"].OnEvent("Click", StartExpeditionsMacro)
    wyp["stopBtn"].OnEvent("Click", StopCurrentMacro)
    wyp["backBtn"].OnEvent("Click", (*) => SwitchWindow("LAUNCHER"))
    wypGui.OnEvent("Close", (*) => ExitApp())
}

; --- 6. OKNO: TAGOWANIE KART ---
global tagGui := Gui(, "Tagowanie kart")
tagGui.SetFont("s10", "Segoe UI")

global tagUi := Map()
global selectedTagsList := []         ; tagi do dodania (s.tag <tag> WIDs)
global selectedRemoveTagsList := []   ; tagi do usunięcia (s.tag remove <tag> WIDs)
global tagChipControls := []          ; pool kafelków "+"
global tagRemoveChipControls := []    ; pool kafelków "-"
global tagMaxChips := 12

AddModuleHeaderWithInfo(tagGui, "Tagowanie kart", "TAGOWANIE", 440, 18, 18)

tagGui.Add("Text", "xm y+0 w440", "Wklej listę WIDów do otagowania")
tagUi["widList"] := tagGui.Add("Edit", "xm y+6 w440 h140 +Multi +WantReturn +VScroll", "")
SetEditPlaceholder(tagUi["widList"], "np. 2109691 2357574 1948201 2137")

tagGui.Add("Text", "xm y+14", "Wybierz tag:")
tagUi["tagSelect"] := tagGui.Add("DropDownList", "x+8 yp-3 w175 Choose1", [""])
tagUi["addTagBtn"] := tagGui.Add("Button", "x+6 yp-1 w68 h26", "+ Dodaj")
tagUi["remTagBtn"] := tagGui.Add("Button", "x+6 yp w68 h26", "- Usuń")
tagUi["refreshTagsBtn"] := tagGui.Add("Button", "x+6 yp w30 h26", "↻")
RegisterControlTooltip(tagUi["refreshTagsBtn"], "Odśwież listę tagów z profilu API")

tagUi["addTagBtn"].OnEvent("Click", AddSelectedTagChip)
tagUi["remTagBtn"].OnEvent("Click", AddSelectedRemoveTagChip)
tagUi["refreshTagsBtn"].OnEvent("Click", (*) => RefreshSSSTagsFromProfile(true))

; --- Sekcja 1: Tagi do DODANIA ---
tagGui.Add("Text", "xm y+12 w440", "Tagi do dodania kartom (kliknij ✕ aby usunąć):")
tagUi["chipsArea"] := MarkCustomThemed(tagGui.Add("Text", "xm y+6 w440 h70 Background" GetTheme().panelBg, ""))
tagUi["chipsArea"].GetPos(&chipsAreaX, &chipsAreaY)
tagGui.SetFont("s9 Italic", "Segoe UI")
tagUi["chipsHint"] := MarkCustomThemed(tagGui.Add(
    "Text",
    "x" (chipsAreaX + 12) " y" chipsAreaY " w" (440 - 24) " h70 Center +0x200 BackgroundTrans c" GetTheme().mutedText,
    "Tak, wszystkie karty zostaną otagowane wybranymi przez ciebie tagami"
))
tagGui.SetFont("s10 Norm", "Segoe UI")
tagUi["chipsAreaX"] := chipsAreaX
tagUi["chipsAreaY"] := chipsAreaY
tagUi["chipsAreaW"] := 440

Loop tagMaxChips {
    idx := A_Index
    chipBg := MarkCustomThemed(tagGui.Add("Text", "x" chipsAreaX " y" chipsAreaY " w10 h26 Background" GetTheme().tblReadyBg " Hidden", ""))
    tagGui.SetFont("s9.5 Bold", "Segoe UI")
    chipTxt := MarkCustomThemed(tagGui.Add("Text", "x" chipsAreaX " y" chipsAreaY " w10 h22 +0x200 BackgroundTrans c" GetTheme().tblReadyText " Hidden", ""))
    tagGui.SetFont("s8.5 Bold", "Segoe UI")
    chipDel := MarkCustomThemed(tagGui.Add("Text", "x" chipsAreaX " y" chipsAreaY " w18 h22 Center +0x200 BackgroundTrans c" GetTheme().mutedText " Hidden", "✕"))
    chipDel.OnEvent("Click", RemoveTagChip.Bind(idx))
    RegisterControlTooltip(chipDel, "Usuń ten tag z listy do dodania")

    tagChipControls.Push({ bg: chipBg, txt: chipTxt, del: chipDel })
}

; --- Sekcja 2: Tagi do USUNIĘCIA ---
tagGui.SetFont("s10 Norm", "Segoe UI")
tagGui.Add("Text", "xm y" (chipsAreaY + 70 + 10) " w440", "Tagi do usunięcia z kart (kliknij ✕ aby usunąć):")
tagUi["removeChipsArea"] := MarkCustomThemed(tagGui.Add("Text", "xm y+6 w440 h70 Background" GetTheme().panelBg, ""))
tagUi["removeChipsArea"].GetPos(&remAreaX, &remAreaY)
tagGui.SetFont("s9 Italic", "Segoe UI")
tagUi["removeChipsHint"] := MarkCustomThemed(tagGui.Add(
    "Text",
    "x" (remAreaX + 12) " y" remAreaY " w" (440 - 24) " h70 Center +0x200 BackgroundTrans c" GetTheme().mutedText,
    "Tak, ze wszystkich kart ściągniemy wybrane tagi"
))
tagGui.SetFont("s10 Norm", "Segoe UI")
tagUi["removeChipsAreaX"] := remAreaX
tagUi["removeChipsAreaY"] := remAreaY
tagUi["removeChipsAreaW"] := 440

Loop tagMaxChips {
    idx := A_Index
    rBg := MarkCustomThemed(tagGui.Add("Text", "x" remAreaX " y" remAreaY " w10 h26 Background4A2328 Hidden", ""))
    tagGui.SetFont("s9.5 Bold", "Segoe UI")
    rTxt := MarkCustomThemed(tagGui.Add("Text", "x" remAreaX " y" remAreaY " w10 h22 +0x200 BackgroundTrans cFF6B6B Hidden", ""))
    tagGui.SetFont("s8.5 Bold", "Segoe UI")
    rDel := MarkCustomThemed(tagGui.Add("Text", "x" remAreaX " y" remAreaY " w18 h22 Center +0x200 BackgroundTrans c" GetTheme().mutedText " Hidden", "✕"))
    rDel.OnEvent("Click", RemoveRemoveTagChip.Bind(idx))
    RegisterControlTooltip(rDel, "Usuń ten tag z listy do usunięcia")

    tagRemoveChipControls.Push({ bg: rBg, txt: rTxt, del: rDel })
}

tagUi["statusText"] := MarkCustomThemed(tagGui.Add("Text", "xm y" (remAreaY + 70 + 12) " w440 c" GetTheme().mutedText, "Gotowy. Kanały: #komendy-1 ↔ #komendy-2"))

tagUi["startBtn"] := tagGui.Add("Button", "xm y+12 w215 h32 Default", "Uruchom (F8)")
tagUi["stopBtn"] := tagGui.Add("Button", "x+10 yp w215 h32 Disabled", "Zatrzymaj (F9)")
tagUi["backBtn"] := tagGui.Add("Button", "xm y+10 w290 h28", "← Powrót do menu głównego")
tagUi["clearAllBtn"] := tagGui.Add("Button", "x+10 yp w140 h28", "Wyczyść wszystko")
tagUi["clearAllBtn"].OnEvent("Click", ClearAllTaggingData)

AttachThemedMenuBar(tagGui)
ApplyThemeToGui(tagGui)
tagUi["startBtn"].OnEvent("Click", StartTaggingMacro)
tagUi["stopBtn"].OnEvent("Click", StopCurrentMacro)
tagUi["backBtn"].OnEvent("Click", (*) => SwitchWindow("LAUNCHER"))
tagGui.OnEvent("Close", (*) => ExitApp())
; ---


; --- 7. OKNO: WYZWALACZ ---
global wyzGui := Gui(, "Wyzwalacz kart")
wyzGui.SetFont("s10", "Segoe UI")

global wyzUi := Map()

AddModuleHeaderWithInfo(wyzGui, "Wyzwalacz", "WYZWALACZ", 440, 18, 14)

wyzGui.SetFont("s9.5 Bold", "Segoe UI")
wyzUi["walletText"] := MarkCustomThemed(wyzGui.Add("Text", "xm y+0 w440 Center c" GetTheme().text, "Saldo CT: —  |  Karma: — (koszt: 200 CT/karta)"))
wyzGui.SetFont("s10 Norm", "Segoe UI")

wyzGui.Add("Text", "xm y+10 w440", "Wklej listę WIDów do wyzwolenia (duplikaty są usuwane):")
wyzUi["widList"] := wyzGui.Add("Edit", "xm y+6 w440 h160 +Multi +WantReturn +VScroll", "")
SetEditPlaceholder(wyzUi["widList"], "np. 2109691 2357574 1948201")
wyzUi["widList"].OnEvent("Change", (*) => UpdateWyzwalaczCostPreview())

wyzUi["costText"] := MarkCustomThemed(wyzGui.Add("Text", "xm y+10 w440 Center c" GetTheme().mutedText, "Unikalnych kart: 0  |  Koszt operacji: 0 CT"))

wyzGui.SetFont("s9.5 Bold", "Segoe UI")
wyzUi["warnText"] := MarkCustomThemed(wyzGui.Add("Text", "xm y+6 w440 h20 Center c" GetTheme().text, ""))
wyzGui.SetFont("s10 Norm", "Segoe UI")

wyzUi["startBtn"] := wyzGui.Add("Button", "xm y+6 w285 h34 Default", "Wyzwól je wszystkie!")
wyzUi["stopBtn"] := wyzGui.Add("Button", "x+10 yp w145 h34 Disabled", "Zatrzymaj (F9)")

wyzUi["statusText"] := MarkCustomThemed(wyzGui.Add("Text", "xm y+10 w440 c" GetTheme().mutedText, "Gotowy. Kanały: #komendy-1 ↔ #komendy-2"))

wyzUi["backBtn"] := wyzGui.Add("Button", "xm y+10 w290 h28", "← Powrót do menu głównego")
wyzUi["clearBtn"] := wyzGui.Add("Button", "x+10 yp w140 h28", "Wyczyść")

AttachThemedMenuBar(wyzGui)
ApplyThemeToGui(wyzGui)
wyzUi["startBtn"].OnEvent("Click", StartWyzwalaczMacro)
wyzUi["stopBtn"].OnEvent("Click", StopCurrentMacro)
wyzUi["backBtn"].OnEvent("Click", (*) => SwitchWindow("LAUNCHER"))
wyzUi["clearBtn"].OnEvent("Click", ClearWyzwalaczData)
wyzGui.OnEvent("Close", (*) => ExitApp())


ApplyWindowIcon(sssGui, iconPath)
ApplyWindowIcon(resGui, iconPath)
ApplyWindowIcon(figGui, iconPath)
ApplyWindowIcon(wypGui, iconPath)
ApplyWindowIcon(tagGui, iconPath)
ApplyWindowIcon(wyzGui, iconPath)

SwitchWindow("LAUNCHER")
CheckAndPromptFirstRunSetup()
CheckAndShowPostUpdateNotes()
CheckAndSendDailyReport()

SetTimer(() => SprawdzAktualizacjeAsync(false), -300)
SetTimer(RunInitialBgExpCheck, -500)
SetTimer(BackgroundProfileAndExpeditionsTick, 60000)

RunInitialBgExpCheck() {
    global firstBgCheckDone
    firstBgCheckDone := true
    BackgroundProfileAndExpeditionsTick(true)
}

BackgroundProfileAndExpeditionsTick(isInitial := false) {
    global wyp, expReadyCommands, expReadyCount, bgExpWebhookEnabled, lastWebhookSig
    global bgExpWatchEnabled, bgExpChecking, lastNotifiedSig, pendingExpNotify, running
    global sssLoadedTagUserId, sssTagNames

	CheckAndSendDailyReport()

    if (bgExpChecking || running)
        return

    rawVal := ReadExpProfileUrl()
    userId := ExtractExpeditionUserId(rawVal)
    apiUrl := BuildProfileApiUrl(rawVal)
    if (userId = "" || apiUrl = "")
        return

    bgExpChecking := true
    try {
        ; 1. Zawsze pobierz świeże dane z API (forceRefresh = true omija 30s cache)
        jsonText := FetchProfileApiJson(apiUrl, true)

        ; 2. Zaktualizuj portfel, karmę, nick i tagi w launcherze
        profileData := ParseProfileData(jsonText)
        sssTagNames := profileData.tags
        sssLoadedTagUserId := userId
        ApplyProfileData(profileData)
        SaveProfileDataToIni(profileData)
        ApplyLauncherHeaderAndStatsToUi()

        ; 3. Zaktualizuj listę i czas wypraw w GUI (zawsze, nawet gdy okno nie jest zminimalizowane)
        result := ParseAllExpeditionsFromApi(jsonText)
        expReadyCommands := result.commands
        expReadyCount := result.commands.Length
        RenderExpeditionsTable(result.allRows)

        if (expReadyCount > 0) {
            sigParts := BuildSortedExpSignature(expReadyCommands)

            if IsObject(wyp) && wyp.Has("statusText") && wyp.Has("pullBtn") {
                wyp["statusText"].Text := "Aktywnych: " result.allRows.Length "/10 | Gotowe do odbioru: " expReadyCount " | Kanał: #przygody"
                wyp["pullBtn"].Enabled := true
            }

            if (bgExpWatchEnabled && sigParts != lastNotifiedSig) {
                lastNotifiedSig := sigParts
                WriteIniStr("Expeditions", "LastNotifiedSig", sigParts)
                pendingExpNotify := true

                kartPhrase := (expReadyCount = 1)
                    ? "Gotowa jest 1 karta"
                    : "Gotowych jest " expReadyCount " kart"

                TrayTip()
                Sleep(100)
                TrayTip(
                    kartPhrase "`n`nkliknij aby otworzyć okno z wyprawami.",
                    "# Wyprawy",
                    "Mute"
                )
            }
;            if (bgExpWebhookEnabled && sigParts != lastWebhookSig) {
;                lastWebhookSig := sigParts
;                WriteIniStr("Expeditions", "LastWebhookSig", sigParts)
;                SendExpeditionWebhook(expReadyCount, result.allRows)
;            }
        } else {
            lastNotifiedSig := ""
            lastWebhookSig := ""
            WriteIniStr("Expeditions", "LastNotifiedSig", "")
            WriteIniStr("Expeditions", "LastWebhookSig", "")
            pendingExpNotify := false
            if IsObject(wyp) && wyp.Has("statusText") && wyp.Has("pullBtn") {
                wyp["statusText"].Text := "Aktywnych: " result.allRows.Length "/10 | Nie ma nic do odebrania | Kanał: #przygody"
                wyp["pullBtn"].Enabled := false
            }
        }
    } catch {
    } finally {
        bgExpChecking := false
    }
}

OnMessage(0x404, OnTrayIconMessage)

; =====================================================================
; PŁYNNE PRZEŁĄCZANIE OKIEN (SEAMLESS)
; =====================================================================

CheckAndPromptFirstRunSetup() {
    global launcherGui, iconPath

    if (Trim(ReadExpProfileUrl()) != "")
        return

    theme := GetTheme()

    setupGui := Gui("+Owner" launcherGui.Hwnd, "Witaj w AHK Bot — Pierwsza konfiguracja")
    setupGui.SetFont("s10", "Segoe UI")
    setupGui.MarginX := 18
    setupGui.MarginY := 16
    ApplyWindowIcon(setupGui, iconPath)

    setupGui.SetFont("s11 Bold", "Segoe UI")
    setupGui.Add("Text", "xm ym w430", "Konfiguracja profilu użytkownika")
    setupGui.SetFont("s10 Norm", "Segoe UI")

    MarkCustomThemed(setupGui.Add(
        "Text",
        "xm y+8 w430 c" theme.mutedText,
        "Wygląda na to, że uruchamiasz program po raz pierwszy.`n"
        "Wklej poniżej link do swojego profilu na alter.sanakan.pl lub samo ID użytkownika, aby program mógł pobierać Twoje statystyki, tagi oraz sprawdzać wyprawy:"
    ))

    edtProfile := setupGui.Add("Edit", "xm y+12 w430", "")
    SetEditPlaceholder(edtProfile, "np. https://alter.sanakan.pl/user/123456/profile lub 123456")

    btnSave := setupGui.Add("Button", "xm y+16 w210 h34 +Default", "Zapisz i kontynuuj")
    btnSkip := setupGui.Add("Button", "x+10 yp w210 h34", "Pomiń na razie")

    ApplyThemeToGui(setupGui, theme)

    btnSave.OnEvent("Click", OnSaveFirstRunProfile)
    btnSkip.OnEvent("Click", (*) => setupGui.Destroy())
    setupGui.OnEvent("Close", (*) => setupGui.Destroy())

    setupGui.Show("AutoSize Center")
    edtProfile.Focus()

    OnSaveFirstRunProfile(*) {
        rawVal := Trim(GetRealEditValue(edtProfile))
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

        setupGui.Destroy()

        RefreshLauncherProfileAndStats(true)
        TrySendNewInstallTelemetry()
        SetTimer(() => BackgroundProfileAndExpeditionsTick(true), -150)
    }
}

SwitchWindow(target) {
    global running, activeMode, launcherGui, sssGui, resGui, figGui, wypGui, tagGui, RawInventoryText, sss, res, fig, wyp, bgExpWatchEnabled, wyzGui, wyzUi

    if running {
        MsgBox("Zatrzymaj najpierw aktywne makro przed zmianą okna!", "Makro w trakcie", "Icon!")
        return
    }
	
    ClearHoverTooltip()
	
	if (target = "LAUNCHER" && activeMode != "" && activeMode != "LAUNCHER")
        ResetModuleForm(activeMode)
		
		
    posOpt := "Center"
    for guiObj in [launcherGui, sssGui, resGui, figGui, wypGui, tagGui, wyzGui] {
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
	tagGui.Hide()
	wyzGui.Hide()

    activeMode := target

    switch target {
        case "LAUNCHER":
            AttachThemedMenuBar(launcherGui)
            ShowLauncherWindow(posOpt)
            SyncThemedMenuBar(launcherGui)
        case "SSS":
            AttachThemedMenuBar(sssGui)
            RefreshSSSTagsFromProfile(false)
            sssGui.Show("AutoSize " posOpt)
            SyncThemedMenuBar(sssGui)
            sss["startBtn"].Focus()
        case "RESTARTER":
            AttachThemedMenuBar(resGui)
            resGui.Show("AutoSize " posOpt)
            SyncThemedMenuBar(resGui)
            res["startBtn"].Focus()
        case "FIGURKA":
            AttachThemedMenuBar(figGui)
            SyncFigInventoryEditor(RawInventoryText)
            figGui.Show("AutoSize " posOpt)
            SyncThemedMenuBar(figGui)
            fig["clearBtn"].Focus()
        case "WYPRAWY":
            AttachThemedMenuBar(wypGui)
            wyp["bgWatchChk"].Value := bgExpWatchEnabled ? 1 : 0
			wyp["bgWebhookChk"].Value := bgExpWebhookEnabled ? 1 : 0
            wypGui.Show("AutoSize " posOpt)
            SyncThemedMenuBar(wypGui)
            wyp["checkBtn"].Focus()
		case "TAGOWANIE":
            AttachThemedMenuBar(tagGui)
            RefreshSSSTagsFromProfile(false)
            tagGui.Show("AutoSize " posOpt)
            SyncThemedMenuBar(tagGui)
            RenderTagChips()
            tagUi["startBtn"].Focus()
		case "WYZWALACZ":
            AttachThemedMenuBar(wyzGui)
            UpdateWyzwalaczCostPreview()
            wyzGui.Show("AutoSize " posOpt)
            SyncThemedMenuBar(wyzGui)
            wyzUi["widList"].Focus()
    }
}

; =====================================================================
; FUNKCJA POWROTU DO MENU
; =====================================================================

BackToMenu(*) {
    global running, launcherGui, sssGui, resGui, figGui, wypGui, activeMode, tagGui, wyzGui
	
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
		SetTagControlsState(true)
		SetWyzControlsState(true)
    }

    ClearHoverTooltip()
    resGui.Hide()
    sssGui.Hide()
    figGui.Hide()
    wypGui.Hide()
	tagGui.Hide()
	wyzGui.Hide()
	if (activeMode != "" && activeMode != "LAUNCHER")
        ResetModuleForm(activeMode)
		
    activeMode := "LAUNCHER"
    ShowLauncherWindow("Center")
}

; =====================================================================
; WSPÓLNE MENU GÓRNE DOPASOWANE DO MOTYWU I USTAWIENIA (ID / PROFIL / MOTYW)
; =====================================================================

global customMenuBars 
global hoveredMenuBarItemHwnd := 0

OnMessage(0x0200, OnCustomMenuBarMouseMove) ; WM_MOUSEMOVE

GetGuiMenuBarOffset(guiObj) {
    global customMenuBars
    if IsObject(guiObj) && IsObject(customMenuBars) && customMenuBars.Has(guiObj.Hwnd) {
        bar := customMenuBars[guiObj.Hwnd]
        if IsObject(bar) && bar.HasProp("offset")
            return bar.offset
    }
    return 0
}

OnCustomMenuBarMouseMove(wParam, lParam, msg, hwnd) {
    global customMenuBars, hoveredMenuBarItemHwnd

    if !IsObject(customMenuBars)
        customMenuBars := Map()

    MouseGetPos(, , , &ctrlHwnd, 2)
    if (ctrlHwnd = hoveredMenuBarItemHwnd)
        return

    theme := GetTheme()
    deadGuis := []

    if (hoveredMenuBarItemHwnd != 0) {
        for guiHwnd, bar in customMenuBars {
            if !DllCall("IsWindow", "Ptr", guiHwnd) {
                deadGuis.Push(guiHwnd)
                continue
            }
            if !IsObject(bar) || !bar.HasProp("items")
                continue
            for _, item in bar.items {
                try {
                    if (item.ctrl.Hwnd = hoveredMenuBarItemHwnd && DllCall("IsWindow", "Ptr", hoveredMenuBarItemHwnd)) {
                        item.ctrl.Opt("Background" theme.panelBg)
                        item.ctrl.SetFont("c" theme.text)
                        item.ctrl.Redraw()
                    }
                }
            }
        }
        hoveredMenuBarItemHwnd := 0
    }

    if ctrlHwnd {
        for guiHwnd, bar in customMenuBars {
            if !DllCall("IsWindow", "Ptr", guiHwnd) {
                deadGuis.Push(guiHwnd)
                continue
            }
            if !IsObject(bar) || !bar.HasProp("items")
                continue
            for _, item in bar.items {
                try {
                    if (item.ctrl.Hwnd = ctrlHwnd) {
                        hoveredMenuBarItemHwnd := ctrlHwnd
                        item.ctrl.Opt("Background" theme.btnHoverBg)
                        item.ctrl.SetFont("c" theme.text)
                        item.ctrl.Redraw()
                        break 2
                    }
                }
            }
        }
    }

    for _, deadHwnd in deadGuis {
        if customMenuBars.Has(deadHwnd)
            customMenuBars.Delete(deadHwnd)
    }
}

AttachThemedMenuBar(guiObj, topOffset := 28) {
    global customMenuBars
    if !IsObject(guiObj)
        return

    if !IsObject(customMenuBars)
        customMenuBars := Map()

    guiObj.MenuBar := ""

    if guiObj.HasProp("_themedMenuBar") && IsObject(guiObj._themedMenuBar) {
        customMenuBars[guiObj.Hwnd] := guiObj._themedMenuBar
        return
    }

    theme := GetTheme()
    barH := 26

    ; Przesuń wszystkie dotychczasowe kontrolki okna w dół o topOffset
    for ctrl in guiObj {
        ctrl.GetPos(&cx, &cy)
        ctrl.Move(, cy + topOffset)
    }

    guiObj.SetFont("s9 Norm", "Segoe UI")
    btnProfile   := MarkCustomThemed(guiObj.Add("Text", "x0   y0 w56  h" barH " Center +0x200 Background" theme.panelBg " c" theme.text, "Profil"))
    btnItems     := MarkCustomThemed(guiObj.Add("Text", "x56  y0 w110 h" barH " Center +0x200 Background" theme.panelBg " c" theme.text, "ID przedmiotów"))
    btnTheme     := MarkCustomThemed(guiObj.Add("Text", "x166 y0 w60  h" barH " Center +0x200 Background" theme.panelBg " c" theme.text, "Motyw"))
    btnChangelog := MarkCustomThemed(guiObj.Add("Text", "x226 y0 w78  h" barH " Center +0x200 Background" theme.panelBg " c" theme.text, "Changelog"))
    guiObj.SetFont("s10 Norm", "Segoe UI")

    ; Wypełniacz tła zaczyna się za ostatnim przyciskiem (x304) — nigdy nie zakrywa przycisków
    bgCtrl   := MarkCustomThemed(guiObj.Add("Text", "x304 y0 w10 h" barH " Background" theme.panelBg, ""))
    lineCtrl := MarkCustomThemed(guiObj.Add("Text", "x0 y" barH " w314 h1 Background" theme.btnBorder, ""))

    btnProfile.OnEvent("Click", ShowProfileSettings)
    btnItems.OnEvent("Click", ShowSettings)
    btnTheme.OnEvent("Click", ShowThemeSettings)
    btnChangelog.OnEvent("Click", ShowChangelogWindow)

    barData := {
        bg: bgCtrl,
        line: lineCtrl,
        buttonsEndX: 304,
        barH: barH,
        offset: topOffset,
        items: [
            { ctrl: btnProfile },
            { ctrl: btnItems },
            { ctrl: btnTheme },
            { ctrl: btnChangelog }
        ]
    }

    guiObj._themedMenuBar := barData
    customMenuBars[guiObj.Hwnd] := barData
}

SyncThemedMenuBar(guiObj) {
    global customMenuBars
    if !IsObject(guiObj)
        return

    bar := 0
    if guiObj.HasProp("_themedMenuBar") && IsObject(guiObj._themedMenuBar) {
        bar := guiObj._themedMenuBar
        if IsObject(customMenuBars)
            customMenuBars[guiObj.Hwnd] := bar
    } else if IsObject(customMenuBars) && customMenuBars.Has(guiObj.Hwnd) {
        bar := customMenuBars[guiObj.Hwnd]
    }

    if !IsObject(bar)
        return

    theme := GetTheme()

    clientW := 0
    try guiObj.GetClientPos(, , &clientW, )
    if (!clientW || clientW < bar.buttonsEndX) {
        rc := Buffer(16, 0)
        if DllCall("user32\GetClientRect", "Ptr", guiObj.Hwnd, "Ptr", rc.Ptr)
            clientW := NumGet(rc, 8, "Int")
    }
    if (!clientW || clientW < bar.buttonsEndX)
        clientW := bar.buttonsEndX

    fillerW := Max(0, clientW - bar.buttonsEndX)
    bar.bg.Opt("Background" theme.panelBg)
    bar.bg.Move(bar.buttonsEndX, 0, fillerW, bar.barH)
    bar.bg.Visible := (fillerW > 0)
    bar.bg.Redraw()

    bar.line.Opt("Background" theme.btnBorder)
    bar.line.Move(0, bar.barH, clientW, 1)
    bar.line.Visible := true
    bar.line.Redraw()

    for _, item in bar.items {
        item.ctrl.Opt("Background" theme.panelBg)
        item.ctrl.SetFont("c" theme.text)
        item.ctrl.Visible := true
        item.ctrl.Redraw()
    }
}

ShowThemeSettings(*) {
    global ThemeOrder, Themes, currentThemeKey, iconPath

    parentGui := GetActiveParentGui()
    ownerOpt := IsObject(parentGui) ? ("+Owner" parentGui.Hwnd) : ""

    curTheme := GetTheme()
    themeNames := []
    selectedIdx := 1

    for idx, tKey in ThemeOrder {
        tObj := Themes[tKey]
        themeNames.Push(tObj.name)
        if (tKey = currentThemeKey)
            selectedIdx := idx
    }

    thmGui := Gui(ownerOpt, "Ustawienia — Motyw kolorystyczny")
    closeModal := MakeModalDialog(thmGui, parentGui)
    thmGui.SetFont("s10", "Segoe UI")
    thmGui.MarginX := 16
    thmGui.MarginY := 14
    ApplyWindowIcon(thmGui, iconPath)

    thmGui.Add("Text", "xm ym w360", "Wybierz motyw interfejsu (zapisywany w config.ini):")
    ddlTheme := thmGui.Add("DropDownList", "xm y+8 w360 Choose" selectedIdx, themeNames)

    thmGui.Add("Text", "xm y+14 w360", "Podgląd palety kolorów:")
    prevBg := MarkCustomThemed(thmGui.Add("Text", "xm y+6 w360 h76 Background" curTheme.panelBg, ""))
    prevBg.GetPos(&px, &py)

    thmGui.SetFont("s10 Bold", "Segoe UI")
    prevTitle := MarkCustomThemed(thmGui.Add("Text", "x" (px + 12) " y" (py + 10) " w336 h20 c" curTheme.text " BackgroundTrans", curTheme.name))
    thmGui.SetFont("s9 Norm", "Segoe UI")
    prevSub := MarkCustomThemed(thmGui.Add("Text", "x" (px + 12) " y" (py + 32) " w336 h18 c" curTheme.mutedText " BackgroundTrans", "Przykładowy opis i drugorzędny tekst okna"))
    thmGui.SetFont("s9 Bold", "Segoe UI")
    prevLink := MarkCustomThemed(thmGui.Add("Text", "x" (px + 12) " y" (py + 52) " w336 h18 c" curTheme.linkText " BackgroundTrans", "Akcent / link: alter.sanakan.pl"))

    thmGui.SetFont("s10 Norm", "Segoe UI")
    saveBtn := thmGui.Add("Button", "xm y" (py + 76 + 16) " w175 h32 Default", "Zapisz")
    cancelBtn := thmGui.Add("Button", "x+10 yp w175 h32", "Anuluj")

    ApplyThemeToGui(thmGui, curTheme)

    UpdatePreview(*) {
        chosenKey := ThemeOrder[ddlTheme.Value]
        t := Themes[chosenKey]
        ApplyThemeToGui(thmGui, t)
        prevBg.Opt("Background" t.panelBg)
        prevTitle.Text := t.name
        prevTitle.SetFont("c" t.text)
        prevSub.SetFont("c" t.mutedText)
        prevLink.SetFont("c" t.linkText)
        prevBg.Redraw()
        prevTitle.Redraw()
        prevSub.Redraw()
        prevLink.Redraw()
    }

    ddlTheme.OnEvent("Change", UpdatePreview)
    saveBtn.OnEvent("Click", SaveSelectedTheme)
    cancelBtn.OnEvent("Click", closeModal)

    thmGui.Show("AutoSize Center")
    ddlTheme.Focus()

    SaveSelectedTheme(*) {
        global currentThemeKey
        chosenKey := ThemeOrder[ddlTheme.Value]
        currentThemeKey := chosenKey
        WriteIniStr("Appearance", "Theme", chosenKey)

        RefreshAllWindowsTheme()
        closeModal()

        ToolTip("Zastosowano motyw: " Themes[chosenKey].name)
        SetTimer(() => ToolTip(), -1600)
    }
}

ShowSettings(*) {
    global tortCzekoladowyID, wielkaFontannaID, pierscionekID, mlekoTruskawkoweID
    global goracaczekoladaID, bukietKwiatowID, tortIlosc, iconPath

    theme := GetTheme()

    parentGui := GetActiveParentGui()
    ownerOpt := IsObject(parentGui) ? ("+Owner" parentGui.Hwnd) : ""

    settingsGui := Gui(ownerOpt, "Ustawienia przedmiotów")
    closeModal := MakeModalDialog(settingsGui, parentGui)
    settingsGui.SetFont("s10", "Segoe UI")
    ApplyWindowIcon(settingsGui, iconPath)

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

    ApplyThemeToGui(settingsGui, theme)

    saveBtn.OnEvent("Click", (*) => SaveItemSettings(inputs, settingsGui, closeModal))
    cancelBtn.OnEvent("Click", closeModal)

    settingsGui.Show()
    saveBtn.Focus()
}

SaveItemSettings(inputs, settingsGui, closeCallback := "") {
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
    if IsObject(closeCallback)
        closeCallback()
    else
        settingsGui.Destroy()
}

ShowProfileSettings(*) {
    global iconPath
    theme := GetTheme()

    parentGui := GetActiveParentGui()
    ownerOpt := IsObject(parentGui) ? ("+Owner" parentGui.Hwnd) : ""

    currentUrl := ReadExpProfileUrl()
    currentId := ExtractExpeditionUserId(currentUrl)
    currentDiscordId := ReadDiscordUserId()

    profGui := Gui(ownerOpt, "Ustawienia — Profil")
    closeModal := MakeModalDialog(profGui, parentGui)
    profGui.SetFont("s10", "Segoe UI")
    profGui.MarginX := 16
    profGui.MarginY := 14
    ApplyWindowIcon(profGui, iconPath)

    profGui.Add("Text", "xm ym w420", "Link do profilu na alter.sanakan.pl lub samo ID użytkownika:")
    edtUrl := profGui.Add("Edit", "xm y+8 w420", currentUrl)
    SetEditPlaceholder(edtUrl, "np. https://alter.sanakan.pl/user/630219/profile lub 630219")

    idInfo := (currentId != "")
        ? ("Aktualnie zapisane ID użytkownika: " currentId)
        : "Nie zapisano jeszcze żadnego profilu."
    MarkCustomThemed(profGui.Add("Text", "xm y+8 w420 c" theme.mutedText, idInfo))

    if (currentDiscordId != "") {
        MarkCustomThemed(profGui.Add(
            "Text",
            "xm y+2 w420 c" theme.mutedText,
            "Discord ID (pobrane automatycznie): " currentDiscordId
        ))
    }

    saveBtn := profGui.Add("Button", "xm y+16 w205 h32 Default", "Zapisz")
    cancelBtn := profGui.Add("Button", "x+10 yp w205 h32", "Anuluj")

    ApplyThemeToGui(profGui, theme)

    saveBtn.OnEvent("Click", SaveProfileFromSettings)
    cancelBtn.OnEvent("Click", closeModal)

    profGui.Show("AutoSize Center")
    edtUrl.Focus()

    SaveProfileFromSettings(*) {
        rawVal := Trim(GetRealEditValue(edtUrl))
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
        closeModal()

        RefreshLauncherProfileAndStats(true)
        TrySendNewInstallTelemetry()
        RefreshSSSTagsFromProfile(true)
        SetTimer(() => BackgroundProfileAndExpeditionsTick(true), -150)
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
	else if (activeMode = "TAGOWANIE")
        StartTaggingMacro()
	else if (activeMode = "WYZWALACZ")
        StartWyzwalaczMacro()
}

F9::StopCurrentMacro()

; =====================================================================
; LOGIKA 4: WYPRAWY (API, TŁO I ŚCIĄGANIE KART)
; =====================================================================

global sssLoadedTagUserId := ""
global sssTagNames := []
global sssLastRenderedTagChoices := []

GetActiveProfileInputForTags() {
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
    global sss, sssLastRenderedTagChoices, tagUi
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
	 
    if IsObject(tagUi) && tagUi.Has("tagSelect") {
        curTagVal := Trim(tagUi["tagSelect"].Text)
        tagUi["tagSelect"].Delete()
        tagUi["tagSelect"].Add(choices)
        idx2 := (curTagVal != "") ? FindChoiceIndex(choices, curTagVal) : 1
        tagUi["tagSelect"].Value := (idx2 > 0) ? idx2 : 1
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

ToggleBgExpWebhookAction(*) {
    global wyp, bgExpWebhookEnabled, lastWebhookSig
    bgExpWebhookEnabled := (wyp["bgWebhookChk"].Value = 1)
	global bgExpWebhookEnabled := ReadBgExpWatch()
    SaveBgExpWebhook(bgExpWebhookEnabled)
    if !bgExpWebhookEnabled
        lastWebhookSig := ""

    ok := SyncExpeditionSubscription(bgExpWebhookEnabled)
    if ok {
        ToolTip(bgExpWebhookEnabled
            ? "Włączono powiadomienia na Discord (działają też przy zamkniętym launcherze)."
            : "Wyłączono powiadomienia na Discord.")
    } else {
        ToolTip("Nie udało się zsynchronizować ustawienia z serwerem.")
    }
    SetTimer(() => ToolTip(), -2500)
}

IsAppMinimizedOrHidden() {
    global launcherGui, sssGui, resGui, figGui, wypGui, tagGui, wyzGui

    for guiObj in [launcherGui, sssGui, resGui, figGui, wypGui, tagGui, wyzGui] {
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

    theme := GetTheme()
	
	static tagIconPaths := Map()
    if (tagIconPaths.Count = 0) {
        tagIconPaths["fav"]    := EnsureTagEmojiPng("fav", "💗", 18)
        tagIconPaths["trade"]  := EnsureTagEmojiPng("trade", "🔃", 18)
        tagIconPaths["trash"]  := EnsureTagEmojiPng("trash", "🗑️", 18)
        tagIconPaths["locked"] := EnsureTagEmojiPng("locked", "⛔", 18)
    }
	
    Loop wypRows.Length {
        idx := A_Index
        row := wypRows[idx]
        row.defaultBg := (Mod(idx, 2) = 1) ? theme.tblRowOdd : theme.tblRowEven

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
			
			; Dynamiczne pozycjonowanie emoji tuż obok nazwy postaci
            row.name.GetPos(&nX, &nY)
            tKeys := item.tagKeys
            if (IsObject(tKeys) && tKeys.Length > 0) {
                nameSz := MeasureControlTextSize(row.name, item.name)
                iconSize := 18
                iconGap := 2
                totalIconsW := tKeys.Length * iconSize + Max(0, tKeys.Length - 1) * iconGap
                maxNameW := Max(20, 155 - totalIconsW - 6)
                actualNameW := Min(nameSz.w + 4, maxNameW)

                row.name.Move(nX, nY, actualNameW)
                curIconX := nX + actualNameW + 4

                for picIdx, picCtrl in row.tagPics {
                    if (picIdx <= tKeys.Length) {
                        k := tKeys[picIdx]
                        imgPath := tagIconPaths.Has(k) ? tagIconPaths[k] : ""
                        if (imgPath != "" && FileExist(imgPath)) {
                            picCtrl.Value := imgPath
                            picCtrl.Move(curIconX, nY, iconSize, iconSize)
                            picCtrl.Visible := true
                            curIconX += iconSize + iconGap
                        } else {
                            picCtrl.Visible := false
                        }
                    } else {
                        picCtrl.Visible := false
                    }
                }
            } else {
                row.name.Move(nX, nY, 155)
                for _, picCtrl in row.tagPics
                    picCtrl.Visible := false
            }
			
            if item.isReady {
                row.bg.Opt("Background" theme.tblReadyBg)
                row.wid.Opt("c" theme.tblReadyText)
                row.name.Opt("c" theme.tblReadyName)
                row.type.Opt("c" theme.tblReadyText)
                row.dur.Opt("c" theme.tblReadyText)
                row.rem.Opt("c" theme.tblReadyText)
                row.end.Opt("c" theme.tblReadyText)
            } else {
                row.bg.Opt("Background" row.defaultBg)
                row.wid.Opt("c" theme.text)
                row.name.Opt("c" theme.linkText)
                row.type.Opt("c" theme.mutedText)
                row.dur.Opt("c" theme.mutedText)
                row.rem.Opt("c" theme.text)
                row.end.Opt("c" theme.mutedText)
            }
        } else {
            row.cmd := ""
            row.widUrl := ""
            row.charUrl := ""
            row.wid.SetFont("s9 Norm", "Segoe UI")
            row.name.SetFont("s9 Bold", "Segoe UI")
			
			for _, picCtrl in row.tagPics
                picCtrl.Visible := false
				
            row.wid.Text := "—"
            row.name.Text := ""
            row.type.Text := ""
            row.dur.Text := ""
            row.rem.Text := ""
            row.end.Text := ""
            row.copyBtn.Visible := false
            row.bg.Opt("Background" row.defaultBg)
            row.wid.Opt("c" theme.tblEmptyText)
        }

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
	
	CleanupPulledCardsCache()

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
		tagKeys := ExtractCardTagKeys(cardObj)
        rawExpType := ExtractJsonStringValue(itemObj, "type")
		
        if (rawExpType = "")
            rawExpType := ExtractJsonStringValue(itemObj, "expedition")

        startTimeStr := mStart[1]
        maxMinutes := Number(mMax[1])

        timing := AnalyzeExpeditionTiming(startTimeStr, maxMinutes)
        if !IsObject(timing)
            continue
		
		; Jeśli karta była ściągnięta w ciągu ostatnich 5 minut — pomijamy ją całkowicie (znika z tabeli)
        if IsCardRecentlyPulled(cardId)
            continue

        wasJustPulled := IsCardRecentlyPulled(cardId)
        effectiveReady := (timing.isReady && !wasJustPulled)

        remLabel := effectiveReady
            ? "GOTOWA"
            : (wasJustPulled ? "ODEBRANO*" : FormatDurationMinutes(timing.remSec / 60.0))

        allRows.Push({
            widUrl: widUrl,
            charUrl: charUrl,
            wid: cardId,
            name: charName,
			tagKeys: tagKeys,
            type: FormatExpeditionType(rawExpType),
            durText: FormatDurationMinutes(maxMinutes),
            remText: remLabel,
            endText: FormatEndDateLabel(timing.endLocalTs),
            isReady: effectiveReady,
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

ExtractCardTagKeys(cardObj) {
    keys := []
    seen := Map()

    addKey(k) {
        if !seen.Has(k) {
            seen[k] := true
            keys.Push(k)
        }
    }

    ; Zablokowana
    if RegExMatch(cardObj, 'i)"isTradable"\s*:\s*false') || RegExMatch(cardObj, 'i)"isLocked"\s*:\s*true') || RegExMatch(cardObj, 'i)"locked"\s*:\s*true')
        addKey("locked")

    tagsArr := ExtractJsonArrayByKey(cardObj, "tags")
    if (tagsArr != "") {
        tagsLower := StrLower(tagsArr)
        if InStr(tagsLower, "ulubione") || InStr(tagsLower, "favorite")
            addKey("fav")
        if InStr(tagsLower, "wymiana") || InStr(tagsLower, "trade")
            addKey("trade")
        if InStr(tagsLower, "kosz") || InStr(tagsLower, "trash")
            addKey("trash")
        if InStr(tagsLower, "zablokowana")
            addKey("locked")
    }

    return keys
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
	wyp["bgWebhookChk"].Enabled := enabled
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
    global running, commands, sendCount, lastNotifiedSig, pendingExpNotify
    global expReadyCommands, expReadyCount, wyp

    pulledAny := false

    for command in commands {
        if !running
            break

        if !SendToChannel("przygody", command, true)
            break

        ; Zapisz WID karty do 5-minutowego cache'u po poprawnym wysłaniu komendy
        if RegExMatch(command, "(\d+)\s*$", &mWid) {
            MarkCardAsRecentlyPulled(mWid[1])
            pulledAny := true
        }

        sendCount++

        if sendCount < commands.Length {
            if !Wait(11000)
                break
        }
    }

    wasRunning := running
    running := false
    SetWypControlsState(true)

    if (sendCount > 0)
        TrackDailyStat("Exp_Pulled", sendCount)

    if (wasRunning || pulledAny) {
        lastNotifiedSig := ""
        pendingExpNotify := false
        expReadyCommands := []
        expReadyCount := 0
        if IsObject(wyp) && wyp.Has("pullBtn")
            wyp["pullBtn"].Enabled := false

        ; Natychmiastowe przerysowanie tabeli z lokalnego cache'u API (forceRefresh = false)
        apiUrl := BuildProfileApiUrl(ReadExpProfileUrl())
        if (apiUrl != "") {
            try {
                cachedJson := FetchProfileApiJson(apiUrl, false)
                result := ParseAllExpeditionsFromApi(cachedJson)
                expReadyCommands := result.commands
                expReadyCount := result.commands.Length
                RenderExpeditionsTable(result.allRows)

                if IsObject(wyp) && wyp.Has("statusText") {
                    if (expReadyCount > 0) {
                        wyp["statusText"].Text := "Aktywnych: " result.allRows.Length "/10 | Gotowe do odbioru: " expReadyCount " | Kanał: #przygody"
                        wyp["pullBtn"].Enabled := true
                    } else {
                        wyp["statusText"].Text := "Aktywnych: " result.allRows.Length "/10 | Nie ma nic do odebrania | Kanał: #przygody"
                    }
                }
            }
        }
    }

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
	global completedDokarm, completedDokarmCzym, completedDokarmIlosc

    if running {
        ToolTip("Makro jest już uruchomione!")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    wid := Trim(GetRealEditValue(sss["widInput"]))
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
    completedDokarm := dokarm
    completedDokarmCzym := czymDokarmic
    completedDokarmIlosc := dokarm ? Integer(dokarmIlosc) : 0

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
	global completedDokarm, completedDokarmCzym, completedDokarmIlosc
	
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
        TrackDailyStat("SSS_Count", 1)

        message := Format("Karta {1} została ulepszona do rangi SSS.", completedWid)
        if completedDokarm
            message .= Format("`n + Karta została dokarmiona {1} (x{2}).", completedDokarmCzym, completedDokarmIlosc)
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

    wid := Trim(GetRealEditValue(res["widInput"]))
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

        TrackDailyStat("Restart_Count", 1)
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

AppendStyledRun(hwnd, text, colorBgr := 0x1E1E1E, bold := false, underline := false, strikeout := false, italic := false, bgColorBgr := -1) {
    if (text = "")
        return

    endDoc := SendMessage(0x000E, 0, 0, hwnd)
    SendMessage(0x00B1, endDoc, endDoc, hwnd)

    ; CFM_COLOR (0x40000000) | CFM_BACKCOLOR (0x04000000)
    mask := 0x40000000 | 0x04000000
    effects := 0

    if (bgColorBgr = -1) {
        effects |= 0x04000000 ; CFE_AUTOBACKCOLOR (przezroczyste / domyślne tło RichEdit)
    }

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
    if (bgColorBgr != -1)
        NumPut("UInt", bgColorBgr & 0x00FFFFFF, cf, 64) ; crBackColor w CHARFORMAT2

    SendMessage(0x0444, 0x0001, cf.Ptr, hwnd)
    SendMessage(0x00C2, false, StrPtr(text), hwnd)
}

RenderReportRichEdit(hwnd, rawText) {
    if !DllCall("IsWindow", "Ptr", hwnd)
        return

    theme := GetTheme()
    SendMessage(0x0443, 0, theme.reBgBgr, hwnd)
    SendMessage(0x00B1, 0, 0, hwnd)
    SendMessage(0x0115, 6, 0, hwnd)

    cDark  := theme.reTextBgr
    cGreen := theme.reGreenBgr
    cRed   := theme.reRedBgr
    cBlue  := theme.reBlueBgr
    cGray  := theme.reGrayBgr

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

    theme := GetTheme()

    if (textValue = "") {
		fig["invEdit"].SetFont("c" (theme.isDark ? "FFFFFF" : theme.mutedText))
		fig["invEdit"].Value := FigInvPlaceholderText
		FigInvIsPlaceholder := true
	} else {
        fig["invEdit"].SetFont("c" theme.text)
        fig["invEdit"].Value := textValue
        FigInvIsPlaceholder := false
    }
}

OnFigInvFocus(*) {
    global fig, FigInvIsPlaceholder
    if FigInvIsPlaceholder {
        fig["invEdit"].SetFont("c" GetTheme().text)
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

    theme := GetTheme()

    launcherGui.Hide()
    sssGui.Hide()
    resGui.Hide()
    figGui.Hide()
    wypGui.Hide()

    step2Gui := Gui(, "Kalkulator figurki — Krok 2/3: Wybór figurki")
    step2Gui.SetFont("s10", "Segoe UI")
    AttachThemedMenuBar(step2Gui)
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
    txtReqDetail := MarkCustomThemed(step2Gui.Add("Text", "xm y+10 w500 c" theme.mutedText, ""))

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

    ApplyThemeToGui(step2Gui, theme)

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
        TrackDailyStat("Fig_Calc", 1)
        step2Gui.Destroy()
        activeMode := "FIGURKA"
        ShowFigStep3(sim.report, SelectedTargetQual, sim.commands, sim.canBuildAll)
    }
}

ShowFigStep3(reportText, targetQual, genCmds, canBuildAll) {
    global QualityNames, activeMode, iconPath
    theme := GetTheme()

    activeMode := "FIGURKA"
    step3Gui := Gui("+Resize", "Kalkulator figurki — Krok 3/3: Wynik (" QualityNames[targetQual] " " targetQual ")")
    step3Gui.SetFont("s10", "Segoe UI")
    AttachThemedMenuBar(step3Gui)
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

    ApplyThemeToGui(step3Gui, theme)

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

    if wasRunning {
        TrackDailyStat("Fig_Built", 1)
        MsgBox("Wysłano wszystkie komendy budowy figurki.", "Komunikat od bota", "Iconi")
    }
}

; =====================================================================
; PARSER I WIRTUALNY STAN EKWIPUNKU (Z KOREKTĄ ID)
; =====================================================================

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
; LOGIKA 5: MASOWE TAGOWANIE I ODTAGOWYWANIE KART
; =====================================

AddSelectedTagChip(*) {
    global tagUi, selectedTagsList, tagMaxChips

    tagName := Trim(tagUi["tagSelect"].Text)
    if (tagName = "") {
        ToolTip("Wybierz najpierw tag z listy rozwijanej!")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    for _, existing in selectedTagsList {
        if (StrLower(existing) = StrLower(tagName)) {
            ToolTip("Ten tag jest już na liście do dodania.")
            SetTimer(() => ToolTip(), -1200)
            return
        }
    }

    if (selectedTagsList.Length >= tagMaxChips) {
        MsgBox("Osiągnięto limit " tagMaxChips " tagów do dodania.", "Limit tagów", "Icon!")
        return
    }

    selectedTagsList.Push(tagName)
    RenderTagChips()
}

AddSelectedRemoveTagChip(*) {
    global tagUi, selectedRemoveTagsList, tagMaxChips

    tagName := Trim(tagUi["tagSelect"].Text)
    if (tagName = "") {
        ToolTip("Wybierz najpierw tag z listy rozwijanej!")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    for _, existing in selectedRemoveTagsList {
        if (StrLower(existing) = StrLower(tagName)) {
            ToolTip("Ten tag jest już na liście do usunięcia.")
            SetTimer(() => ToolTip(), -1200)
            return
        }
    }

    if (selectedRemoveTagsList.Length >= tagMaxChips) {
        MsgBox("Osiągnięto limit " tagMaxChips " tagów do usunięcia.", "Limit tagów", "Icon!")
        return
    }

    selectedRemoveTagsList.Push(tagName)
    RenderTagChips()
}

ClearAllTaggingData(*) {
    global tagUi, selectedTagsList, selectedRemoveTagsList, running

    if running
        return

    ; 1. Wyczyść pole WID-ów i przywróć placeholder
    tagUi["widList"].Value := ""
    SyncSinglePlaceholder(tagUi["widList"].Hwnd)

    ; 2. Wyczyść obie listy tagów
    selectedTagsList := []
    selectedRemoveTagsList := []

    ; 3. Przerysuj puste pola (pokażą się z powrotem teksty pomocnicze)
    RenderTagChips()

    ; 4. Zaktualizuj status
    tagUi["statusText"].Text := "Wyczyszczono listę WIDów oraz wszystkie wybrane tagi."
    ToolTip("Wyczyszczono wszystko")
    SetTimer(() => ToolTip(), -1200)
}

RemoveTagChip(chipIdx, *) {
    global selectedTagsList, running
    if running
        return
    if (chipIdx >= 1 && chipIdx <= selectedTagsList.Length) {
        selectedTagsList.RemoveAt(chipIdx)
        RenderTagChips()
    }
}

RemoveRemoveTagChip(chipIdx, *) {
    global selectedRemoveTagsList, running
    if running
        return
    if (chipIdx >= 1 && chipIdx <= selectedRemoveTagsList.Length) {
        selectedRemoveTagsList.RemoveAt(chipIdx)
        RenderTagChips()
    }
}

RenderTagChips() {
    global tagUi, selectedTagsList, selectedRemoveTagsList
    global tagChipControls, tagRemoveChipControls, tagGui

    theme := GetTheme()
    menuOff := GetGuiMenuBarOffset(tagGui)

    ; --- Renderowanie kafelków DODAWANIA (+) ---
    RenderSingleChipPool(
        tagUi["chipsArea"],
        tagUi["chipsAreaX"],
        tagUi["chipsAreaY"] + menuOff,
        tagUi["chipsAreaW"],
        selectedTagsList,
        tagChipControls,
        "+ ",
        theme.tblReadyBg,
        theme.tblReadyText
    )

    if tagUi.Has("chipsHint") {
        tagUi["chipsHint"].SetFont("c" theme.mutedText)
        tagUi["chipsHint"].Visible := (selectedTagsList.Length = 0)
        tagUi["chipsHint"].Redraw()
    }

    ; --- Renderowanie kafelków USUWANIA (-) ---
    remBgHex  := theme.isDark ? "4A2328" : "FDE2E1"
    remTxtHex := theme.isDark ? "FF6B6B" : "C62828"

    RenderSingleChipPool(
        tagUi["removeChipsArea"],
        tagUi["removeChipsAreaX"],
        tagUi["removeChipsAreaY"] + menuOff,
        tagUi["removeChipsAreaW"],
        selectedRemoveTagsList,
        tagRemoveChipControls,
        "- ",
        remBgHex,
        remTxtHex
    )

    if tagUi.Has("removeChipsHint") {
        tagUi["removeChipsHint"].SetFont("c" theme.mutedText)
        tagUi["removeChipsHint"].Visible := (selectedRemoveTagsList.Length = 0)
        tagUi["removeChipsHint"].Redraw()
    }
}

RenderSingleChipPool(areaCtrl, areaX, areaY, areaW, listRef, poolControls, prefixStr, bgHex, txtHex) {
    theme := GetTheme()
    areaCtrl.Opt("Background" theme.panelBg)
    areaCtrl.Redraw()

    curX := areaX + 8
    curY := areaY + 8
    chipH := 26
    gapX := 6
    gapY := 6
    maxRight := areaX + areaW - 8

    for idx, chip in poolControls {
        if (idx <= listRef.Length) {
            labelText := prefixStr . listRef[idx]
            sz := MeasureControlTextSize(chip.txt, labelText)
            txtW := sz.w + 8
            delW := 18
            totalW := txtW + delW + 10

            if (curX + totalW > maxRight && curX > areaX + 8) {
                curX := areaX + 8
                curY += chipH + gapY
            }

            chip.bg.Opt("Background" bgHex)
            chip.bg.Move(curX, curY, totalW, chipH)
            chip.bg.Visible := true

            chip.txt.Text := labelText
            chip.txt.SetFont("c" txtHex)
            chip.txt.Move(curX + 6, curY + 2, txtW, chipH - 4)
            chip.txt.Visible := true

            chip.del.SetFont("c" theme.mutedText)
            chip.del.Move(curX + 6 + txtW, curY + 2, delW, chipH - 4)
            chip.del.Visible := true

            chip.bg.Redraw()
            chip.txt.Redraw()
            chip.del.Redraw()

            curX += totalW + gapX
        } else {
            chip.bg.Visible := false
            chip.txt.Visible := false
            chip.del.Visible := false
        }
    }
}

SetTagControlsState(enabled) {
    global tagUi
    tagUi["startBtn"].Enabled := enabled
    tagUi["stopBtn"].Enabled := !enabled
    tagUi["backBtn"].Enabled := enabled
    tagUi["widList"].Enabled := enabled
    tagUi["tagSelect"].Enabled := enabled
    tagUi["addTagBtn"].Enabled := enabled
    tagUi["remTagBtn"].Enabled := enabled
    tagUi["refreshTagsBtn"].Enabled := enabled
	tagUi["clearAllBtn"].Enabled := enabled
}

StartTaggingMacro(*) {
    global running, sendCount, commands, tagUi, selectedTagsList, selectedRemoveTagsList

    if running {
        ToolTip("Makro jest już uruchomione!")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    if (selectedTagsList.Length = 0 && selectedRemoveTagsList.Length = 0) {
        MsgBox("Dodaj co najmniej jeden tag do dodania (+ Dodaj) lub do usunięcia (- Usuń).")
        return
    }

    rawText := GetRealEditValue(tagUi["widList"])

    ; Wyciąganie unikalnych numerów WID
    wids := []
    seen := Map()
    pos := 1
    while RegExMatch(rawText, "\b(\d+)\b", &m, pos) {
        w := m[1]
        if !seen.Has(w) {
            seen[w] := true
            wids.Push(w)
        }
        pos := m.Pos + m.Len
    }

    if (wids.Length = 0) {
        MsgBox("Nie wykryto żadnych numerów WID w wklejonym tekście.")
        tagUi["widList"].Focus()
        return
    }

    commands := []

    ; 1. Komendy dodawania: s.tag <tag> WID1 WID2 ...
    for _, tagName in selectedTagsList {
        prefix := "s.tag " . tagName
        curCmd := prefix
        for _, w in wids {
            if (StrLen(curCmd) + StrLen(w) + 1 > 1900) {
                commands.Push(curCmd)
                curCmd := prefix . " " . w
            } else {
                curCmd .= " " . w
            }
        }
        if (curCmd != prefix)
            commands.Push(curCmd)
    }

    ; 2. Komendy usuwania: s.tag remove <tag> WID1 WID2 ...
    for _, tagName in selectedRemoveTagsList {
        prefix := "s.tag remove " . tagName
        curCmd := prefix
        for _, w in wids {
            if (StrLen(curCmd) + StrLen(w) + 1 > 1900) {
                commands.Push(curCmd)
                curCmd := prefix . " " . w
            } else {
                curCmd .= " " . w
            }
        }
        if (curCmd != prefix)
            commands.Push(curCmd)
    }

    running := true
    sendCount := 0
    SetTagControlsState(false)
    tagUi["statusText"].Text := "Rozpoczęto: 0 / " commands.Length " komend (" wids.Length " kart)"

    ToolTip("TAGOWANIE URUCHOMIONE (" commands.Length " komend)")
    SetTimer(() => ToolTip(), -1800)

    SetTimer(RunTaggingMacro, -10)
}

RunTaggingMacro() {
    global running, commands, sendCount, tagUi

    for command in commands {
        if !running
            break

        channel := Mod(sendCount, 2) = 0 ? "komendy-1" : "komendy-2"
        tagUi["statusText"].Text := "Wysyłanie (" (sendCount + 1) " / " commands.Length ") → #" channel

        if !SendToChannel(channel, command)
            break

        sendCount++

        if (sendCount < commands.Length) {
            if !Wait(10000)
                break
        }
    }

    wasRunning := running
    running := false
    SetTagControlsState(true)
    tagUi["statusText"].Text := "Zakończono: wysłano " sendCount " / " commands.Length " komend."

    if wasRunning
        MsgBox("Zakończono tagowanie kart (" sendCount " wysłanych komend).", "Tagowanie ukończone", "Iconi")
}

; =====================================
; LOGIKA 6: WYZWALACZ KART
; =====================================

ParseProfileStatInt(statKey, &outVal) {
    global profileStats
    outVal := 0
    if !profileStats.Has(statKey)
        return false
    raw := Trim(String(profileStats[statKey]))
    if (raw = "" || raw = "—")
        return false
    clean := RegExReplace(raw, "[^\d\-]", "")
    if RegExMatch(clean, "^-?\d+$") {
        outVal := Integer(clean)
        return true
    }
    return false
}

GetWyzwalaczCostPerCard(karmaVal) {
    if (karmaVal <= -2000 || karmaVal >= 2000)
        return 150
    return 200
}

ExtractUniqueWids(rawText) {
    wids := []
    seen := Map()
    pos := 1
    while RegExMatch(rawText, "\b(\d+)\b", &m, pos) {
        w := m[1]
        if !seen.Has(w) {
            seen[w] := true
            wids.Push(w)
        }
        pos := m.Pos + m.Len
    }
    return wids
}

UpdateWyzwalaczCostPreview(*) {
    global wyzUi, running

    if !IsObject(wyzUi) || !wyzUi.Has("widList")
        return

    theme := GetTheme()
    hasCt := ParseProfileStatInt("CT", &ctBalance)
    hasKarma := ParseProfileStatInt("KARMA", &karmaVal)
    costPerCard := hasKarma ? GetWyzwalaczCostPerCard(karmaVal) : 200

    ctText := hasCt ? FormatStatNumber(ctBalance) : "—"
    karmaText := hasKarma ? FormatStatNumber(karmaVal) : "—"

    wyzUi["walletText"].Text := "Saldo CT: " ctText "  |  Karma: " karmaText " (koszt: " costPerCard " CT/karta)"
    wyzUi["walletText"].SetFont("c" theme.text)

    wids := ExtractUniqueWids(GetRealEditValue(wyzUi["widList"]))
    totalCost := wids.Length * costPerCard

    wyzUi["costText"].Text := "Unikalnych kart: " wids.Length "  |  Koszt operacji: " FormatStatNumber(totalCost) " CT"
    wyzUi["costText"].SetFont("c" theme.mutedText)

    insufficientCt := (hasCt && totalCost > ctBalance)

    if insufficientCt {
        missing := totalCost - ctBalance
        errColor := theme.isDark ? "FF6B6B" : "C62828"
        wyzUi["warnText"].SetFont("c" errColor)
        wyzUi["warnText"].Text := "⚠ Przekroczono saldo CT! Brakuje " FormatStatNumber(missing) " CT"
        wyzUi["startBtn"].Enabled := false
    } else {
        wyzUi["warnText"].Text := ""
        wyzUi["startBtn"].Enabled := (!running && wids.Length > 0)
    }

    wyzUi["walletText"].Redraw()
    wyzUi["costText"].Redraw()
    wyzUi["warnText"].Redraw()
}

ClearWyzwalaczData(*) {
    global wyzUi, running
    if running
        return
    wyzUi["widList"].Value := ""
    SyncSinglePlaceholder(wyzUi["widList"].Hwnd)
    wyzUi["statusText"].Text := "Wyczyszczono listę WIDów."
    UpdateWyzwalaczCostPreview()
    ToolTip("Wyczyszczono listę")
    SetTimer(() => ToolTip(), -1200)
}

SetWyzControlsState(enabled) {
    global wyzUi
    if !IsObject(wyzUi) || !wyzUi.Has("startBtn")
        return
    wyzUi["stopBtn"].Enabled := !enabled
    wyzUi["backBtn"].Enabled := enabled
    wyzUi["widList"].Enabled := enabled
    wyzUi["clearBtn"].Enabled := enabled
    if enabled
        UpdateWyzwalaczCostPreview()
    else
        wyzUi["startBtn"].Enabled := false
}

StartWyzwalaczMacro(*) {
    global running, sendCount, commands, wyzUi

    if running {
        ToolTip("Makro jest już uruchomione!")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    wids := ExtractUniqueWids(GetRealEditValue(wyzUi["widList"]))
    if (wids.Length = 0) {
        MsgBox("Nie wykryto żadnych numerów WID w wklejonym tekście.", "Brak kart", "Icon!")
        wyzUi["widList"].Focus()
        return
    }

    hasCt := ParseProfileStatInt("CT", &ctBalance)
    hasKarma := ParseProfileStatInt("KARMA", &karmaVal)
    costPerCard := hasKarma ? GetWyzwalaczCostPerCard(karmaVal) : 200
    totalCost := wids.Length * costPerCard

    if (hasCt && totalCost > ctBalance) {
        UpdateWyzwalaczCostPreview()
        return
    }

    commands := []
    for _, w in wids {
        commands.Push("s.wyzwol " . w)
    }

    running := true
    sendCount := 0
    SetWyzControlsState(false)
    wyzUi["statusText"].Text := "Rozpoczęto: 0 / " commands.Length " kart"

    ToolTip("WYZWALACZ URUCHOMIONY (" commands.Length " kart)")
    SetTimer(() => ToolTip(), -1800)

    SetTimer(RunWyzwalaczMacro, -10)
}

RunWyzwalaczMacro() {
    global running, commands, sendCount, wyzUi

    for command in commands {
        if !running
            break

        channel := Mod(sendCount, 2) = 0 ? "komendy-1" : "komendy-2"
        wyzUi["statusText"].Text := "Wysyłanie (" (sendCount + 1) " / " commands.Length ") → #" channel

        if !SendToChannel(channel, command)
            break

        sendCount++

        if (sendCount < commands.Length) {
            if !Wait(10000)
                break
        }
    }

    wasRunning := running
    running := false
    SetWyzControlsState(true)
    wyzUi["statusText"].Text := "Zakończono: wysłano " sendCount " / " commands.Length " komend."

    if (sendCount > 0)
        TrackDailyStat("Release_Count", sendCount)

    if wasRunning
        MsgBox("Zakończono wyzwalanie kart (" sendCount " wysłanych komend).", "Wyzwalacz ukończony", "Iconi")
}

; =====================================
; WSPÓLNE FUNKCJE POMOCNICZE (DISCORD / STOPER / ZATRZYMYWANIE)
; =====================================

DownloadCardImageToPng(wid) {
    assetsDir := EnsureTempAssetsDir()
    imageUrl := "https://cdn2.shinden.eu/profile/" . wid . ".webp?t=" . A_TickCount
    webpPath := assetsDir . "\card_" . wid . "_" . A_TickCount . ".webp"
    pngPath := assetsDir . "\card_" . wid . "_" . A_TickCount . ".png"
    psScriptPath := assetsDir . "\convert_webp_" . wid . "_" . A_TickCount . ".ps1"

    try {
        http := ComObject("WinHttp.WinHttpRequest.5.1")
        http.SetTimeouts(4000, 4000, 8000, 8000)
        http.Open("GET", imageUrl, false)
        http.SetRequestHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64)")
        http.SetRequestHeader("Referer", "https://alter.sanakan.pl/")
        http.Send()

        if (http.Status != 200)
            return ""

        if FileExist(webpPath)
            FileDelete(webpPath)

        stream := ComObject("ADODB.Stream")
        stream.Type := 1
        stream.Open()
        stream.Write(http.ResponseBody)
        stream.SaveToFile(webpPath, 2)
        stream.Close()

        if !FileExist(webpPath) || (FileGetSize(webpPath) = 0)
            return ""

        psScript := "param([string]$SourcePath,[string]$DestinationPath)`n"
            . "$ErrorActionPreference = 'Stop'; Add-Type -AssemblyName PresentationCore;`n"
            . "$decoder = [System.Windows.Media.Imaging.BitmapDecoder]::Create([Uri]::new($SourcePath), [System.Windows.Media.Imaging.BitmapCreateOptions]::PreservePixelFormat, [System.Windows.Media.Imaging.BitmapCacheOption]::OnLoad);`n"
            . "$encoder = New-Object System.Windows.Media.Imaging.PngBitmapEncoder; $encoder.Frames.Add($decoder.Frames[0]);`n"
            . "$outputStream = [System.IO.File]::Open($DestinationPath, [System.IO.FileMode]::Create);`n"
            . "try { $encoder.Save($outputStream) } finally { $outputStream.Dispose() }"

        if FileExist(psScriptPath)
            FileDelete(psScriptPath)
        FileAppend(psScript, psScriptPath, "UTF-8")

        powershellPath := A_WinDir . "\System32\WindowsPowerShell\v1.0\powershell.exe"
        sysnativePath := A_WinDir . "\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
        if (A_PtrSize = 4 && FileExist(sysnativePath))
            powershellPath := sysnativePath

        if FileExist(powershellPath) && FileExist(webpPath) {
            commandLine := '"' . powershellPath . '" -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "'
                . psScriptPath . '" "' . webpPath . '" "' . pngPath . '"'
            RunWait(commandLine, , "Hide")
        }

        try FileDelete(webpPath)
        try FileDelete(psScriptPath)
    } catch {
        try FileDelete(webpPath)
        try FileDelete(psScriptPath)
        return ""
    }

    return (FileExist(pngPath) && FileGetSize(pngPath) > 0) ? pngPath : ""
}

ShowCompletionGui(wid, message) {
    global iconPath
    theme := GetTheme()

    cardImgPath := DownloadCardImageToPng(wid)
    hasCardImg := (cardImgPath != "" && FileExist(cardImgPath))

    ; Dopasowanie szerokości okna pod obrazek (proporcje karty 475x667 -> skalowane do 300x421)
    winW := hasCardImg ? 320 : 280

    doneGui := Gui("+AlwaysOnTop", "Zadanie ukończone")
    doneGui.SetFont("s10", "Segoe UI")
    doneGui.MarginX := 16
    doneGui.MarginY := 14
    ApplyWindowIcon(doneGui, iconPath)

    doneGui.Add("Text", "xm ym w" winW " Center", message)

    if hasCardImg {
        imgW := 300
        imgH := 421
        imgX := 16 + (winW - imgW) // 2
        cardPic := doneGui.Add("Picture", "x" imgX " y+12 w" imgW " h" imgH, cardImgPath)
        RegisterControlTooltip(cardPic, "Otwórz kartę na Alterze: https://alter.sanakan.pl/card/" wid)
        cardPic.OnEvent("Click", (*) => Run("https://alter.sanakan.pl/card/" wid))
    }

    btnGap := 10
    btnW := (winW - btnGap) // 2
    copyBtn := doneGui.Add("Button", "xm y+14 w" btnW " h32", "Kopiuj WID")
    okBtn := doneGui.Add("Button", "x+" btnGap " yp w" btnW " h32 Default", "OK")

    ApplyThemeToGui(doneGui, theme)

    CloseDoneGui(*) {
        ClearHoverTooltip()
        doneGui.Destroy()
        if hasCardImg
            try FileDelete(cardImgPath)
    }

    copyBtn.OnEvent("Click", (*) => (
        A_Clipboard := wid,
        ToolTip("Skopiowano WID: " wid),
        SetTimer(() => ToolTip(), -1500)
    ))
    okBtn.OnEvent("Click", CloseDoneGui)
    doneGui.OnEvent("Close", CloseDoneGui)

    doneGui.Show("AutoSize Center")
    okBtn.Focus()
}

StopCurrentMacro(*) {
    global running
    if !running {
        ToolTip("Żadne makro nie jest uruchomione.")
        SetTimer(() => ToolTip(), -1200)
        return
    }

    running := false
    SetSSSControlsState(true)
    SetRestarterControlsState(true)
    SetFigSendControlsState(true)
    SetWypControlsState(true)
    SetFavoriteControlsState(true)
	SetTagControlsState(true)
	SetWyzControlsState(true)

    ToolTip("MAKRO ZATRZYMANE")
    SetTimer(() => ToolTip(), -1500)
}

ResetModuleForm(mode) {
    global sss, res, fig, RawInventoryText, ParsedItems, SelectedTargetQual, wyzUi
    global SkippedFigureParts, FigGeneratedCommands, FigCanBuildAll
    global tagUi, selectedTagsList, selectedRemoveTagsList

    switch mode {
        case "SSS":
            if IsObject(sss) {
                sss["widInput"].Value := ""
                SyncSinglePlaceholder(sss["widInput"].Hwnd)
                sss["rankList"].Value := 1
                sss["tsundereChk"].Value := 0
                sss["dokarm"].Value := 0
                sss["czymDokarmic"].Value := 1
                sss["dokarmIlosc"].Value := ""
                sss["offerChk"].Value := 0
                sss["tagChk"].Value := 0
                sss["tagSelect"].Value := 1
                sss["noHotChoco"].Value := 0
            }

        case "RESTARTER":
            if IsObject(res) {
                res["widInput"].Value := ""
                SyncSinglePlaceholder(res["widInput"].Hwnd)
                res["repInput"].Value := ""
                res["noHotChoco"].Value := 0
            }

        case "FIGURKA":
            RawInventoryText := ""
            ParsedItems := []
            SelectedTargetQual := "β"
            SkippedFigureParts := Map()
            FigGeneratedCommands := []
            FigCanBuildAll := false
            if IsObject(fig) && fig.Has("invEdit")
                SyncFigInventoryEditor("")

        case "TAGOWANIE":
            if IsObject(tagUi) {
                tagUi["widList"].Value := ""
                SyncSinglePlaceholder(tagUi["widList"].Hwnd)
                tagUi["tagSelect"].Value := 1
                tagUi["statusText"].Text := "Gotowy. Kanały: #komendy-1 ↔ #komendy-2"
            }
            selectedTagsList := []
            selectedRemoveTagsList := []
            RenderTagChips()
		case "WYZWALACZ":
            if IsObject(wyzUi) {
                wyzUi["widList"].Value := ""
                SyncSinglePlaceholder(wyzUi["widList"].Hwnd)
                wyzUi["statusText"].Text := "Gotowy. Kanały: #komendy-1 ↔ #komendy-2"
                UpdateWyzwalaczCostPreview()
            }
    }
}

SendToChannel(channel, command, switchChannel := true) {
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
    Sleep(350)
    if !running
        return false

    if switchChannel {
        Send("^k")
        Sleep(500)
        SendText("#" channel)
        Sleep(750)
        if !running
            return false

        Send("{Enter}")
        Sleep(700)
        if !running
            return false
    }

    SendText(command)
    Sleep(400)
    Send("{Enter}")
    Sleep(500)

    return true
}

Wait(ms) {
    global running
    start := A_TickCount
    while (A_TickCount - start < ms) {
        if !running
            return false
        Sleep(50)
    }
    return true
}

SetAppThemeMode(isDark := true) {
    uxtheme := DllCall("GetModuleHandle", "Str", "uxtheme", "Ptr")
    if !uxtheme
        uxtheme := DllCall("LoadLibrary", "Str", "uxtheme", "Ptr")

    SetPreferredAppMode := DllCall("GetProcAddress", "Ptr", uxtheme, "Ptr", 135, "Ptr")
    FlushMenuThemes := DllCall("GetProcAddress", "Ptr", uxtheme, "Ptr", 136, "Ptr")

    if SetPreferredAppMode
        DllCall(SetPreferredAppMode, "Int", isDark ? 2 : 3)
    if FlushMenuThemes
        DllCall(FlushMenuThemes)
}

^+l:: {
    global WERSJA, launcher, iconPath, repoChangelogPath, configDir, tempAssetsDir
    nextVer := BumpPatchVersion(WERSJA)
    theme := GetTheme()

    clAddGui := Gui("+AlwaysOnTop", "PushChangelog — v" WERSJA)
    clAddGui.SetFont("s10", "Segoe UI")
    clAddGui.MarginX := 16
    clAddGui.MarginY := 14
    ApplyWindowIcon(clAddGui, iconPath)

    ; --- Podgląd istniejących zmian dla obecnej wersji ---
    clAddGui.SetFont("s9 Bold", "Segoe UI")
    clAddGui.Add("Text", "xm ym w440", "Zmiany już zapisane w v" WERSJA ":")
    clAddGui.SetFont("s9 Norm", "Segoe UI")

    existingText := GetCurrentVersionChangelogPreview(WERSJA)
    edtPreview := clAddGui.Add("Edit", "xm y+4 w440 r4 +ReadOnly +Multi +VScroll", existingText)

    ; --- Szybkie prefiksy ---
    clAddGui.SetFont("s9 Bold", "Segoe UI")
    clAddGui.Add("Text", "xm y+12 w440", "Treść nowej zmiany:")
    clAddGui.SetFont("s8.5 Norm", "Segoe UI")

    btnPrefAdd := clAddGui.Add("Button", "xm y+4 w82 h24", "[Dodano]")
    btnPrefFix := clAddGui.Add("Button", "x+6 yp w96 h24", "[Poprawiono]")
    btnPrefChg := clAddGui.Add("Button", "x+6 yp w90 h24", "[Zmieniono]")
    btnPrefRem := clAddGui.Add("Button", "x+6 yp w84 h24", "[Usunięto]")

    clAddGui.SetFont("s10 Norm", "Segoe UI")
    edtChange := clAddGui.Add("Edit", "xm y+6 w440 r3 +Multi +WantReturn", "")

    ; --- Checkbox podbicia wersji ---
    chkBump := clAddGui.Add(
        "CheckBox",
        "xm y+10 w440",
        "Podbij wersję (v" WERSJA " → v" nextVer ")"
    )

    ; --- Główne przyciski ---
    btnSave   := clAddGui.Add("Button", "xm y+12 w215 h32 +Default", "Zapisz")
    btnCancel := clAddGui.Add("Button", "x+10 yp w215 h32", "Anuluj")

    ; --- Skróty deweloperskie do folderów i pliku ---
    clAddGui.SetFont("s8.5 Norm", "Segoe UI")
    btnOpenJson   := clAddGui.Add("Button", "xm y+12 w105 h26", "changelog.json")
    btnOpenConfig := clAddGui.Add("Button", "x+6 yp w106 h26", "config.ini")
    btnOpenAssets := clAddGui.Add("Button", "x+6 yp w106 h26", "Assety")
    btnOpenScript := clAddGui.Add("Button", "x+6 yp w105 h26", "Folder bota")

    ApplyThemeToGui(clAddGui, theme)

    ; --- Zagnieżdżona funkcja podglądu ---
    GetCurrentVersionChangelogPreview(targetVer) {
        entries := LoadChangelogEntries(false)
        for _, entry in entries {
            if (entry.version = targetVer) {
                if (entry.changes.Length = 0)
                    return "(brak wpisów dla v" targetVer ")"
                out := ""
                for _, line in entry.changes
                    out .= "• " line "`r`n"
                return RTrim(out, "`r`n")
            }
        }
        return "(brak wpisów dla v" targetVer " w lokalnym changelog.json)"
    }

    ; --- Obsługa prefiksów ---
    InsertPrefix(prefix) {
        cur := LTrim(edtChange.Value)
        cur := RegExReplace(cur, "^\[[^\]]+\]\s*", "")
        edtChange.Value := prefix " " cur
        edtChange.Focus()
        SendMessage(0x00B1, StrLen(edtChange.Value), StrLen(edtChange.Value), edtChange.Hwnd)
    }

    btnPrefAdd.OnEvent("Click", (*) => InsertPrefix("[Dodano]"))
    btnPrefFix.OnEvent("Click", (*) => InsertPrefix("[Poprawiono]"))
    btnPrefChg.OnEvent("Click", (*) => InsertPrefix("[Zmieniono]"))
    btnPrefRem.OnEvent("Click", (*) => InsertPrefix("[Usunięto]"))

    ; --- Obsługa skrótów do plików/folderów ---
    btnOpenJson.OnEvent("Click", (*) => (
        FileExist(repoChangelogPath)
            ? Run(repoChangelogPath)
            : MsgBox("Nie znaleziono pliku:`n" repoChangelogPath, "Brak pliku", "Icon! Owner" clAddGui.Hwnd)
    ))
    btnOpenConfig.OnEvent("Click", (*) => (
        EnsureConfigDir(),
        Run(configDir)
    ))
    btnOpenAssets.OnEvent("Click", (*) => (
        EnsureTempAssetsDir(),
        Run(tempAssetsDir)
    ))
	btnOpenScript.OnEvent("Click", (*) => Run(A_ScriptDir))
	
    ; --- Zapis ---
    OnSaveClick(*) {
        global WERSJA, launcher
        changeText := Trim(edtChange.Value)
        if (changeText = "") {
            MsgBox("Wpisz treść zmiany.", "Brak treści", "Icon! Owner" clAddGui.Hwnd)
            edtChange.Focus()
            return
        }

        doBump := (chkBump.Value = 1)
        targetVer := doBump ? nextVer : WERSJA

        if PushChangelog(changeText, targetVer) {
            if doBump {
                if UpdateScriptVersionLine(nextVer) {
                    WERSJA := nextVer
                    if IsObject(launcher) && launcher.Has("versionWatermark")
                        launcher["versionWatermark"].Text := "v" WERSJA
                }
            }
            ToolTip("Dopisano zmianę do changelog.json (v" targetVer ")")
            SetTimer(() => ToolTip(), -2000)
            clAddGui.Destroy()
        }
    }

    btnSave.OnEvent("Click", OnSaveClick)
    btnCancel.OnEvent("Click", (*) => clAddGui.Destroy())
    clAddGui.OnEvent("Escape", (*) => clAddGui.Destroy())
    clAddGui.OnEvent("Close", (*) => clAddGui.Destroy())

    clAddGui.Show("AutoSize Center")
    edtChange.Focus()
}
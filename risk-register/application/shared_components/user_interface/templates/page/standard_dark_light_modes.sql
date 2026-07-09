prompt --application/shared_components/user_interface/templates/page/standard_dark_light_modes
begin
--   Manifest
--     TEMPLATE: standard-dark-light-modes
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_template(
 p_id=>wwv_flow_imp.id(119609025999713557955)
,p_theme_id=>42
,p_name=>'Standard Dark Light Modes'
,p_static_id=>'standard-dark-light-modes'
,p_internal_name=>'STANDARD_DARK_LIGHT_MODES'
,p_is_popup=>false
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'document.addEventListener("DOMContentLoaded", function() {',
'    var greetingElement = document.getElementById("greetingMessage");',
'    var currentHour = new Date().getHours();',
'    var greetingText;',
'',
'    if (currentHour >= 5 && currentHour < 12) {',
'        greetingText = "Good Morning";',
'    } else if (currentHour >= 12 && currentHour < 16) {',
'        greetingText = "Good Afternoon";',
'    } else if (currentHour >= 16 && currentHour < 21) {',
'        greetingText = "Good Evening";',
'    } else {',
'        greetingText = "Good Night";',
'    }',
'',
'    var userName = ''&APP_USER.'';',
'    greetingElement.innerHTML = `<span class="greeting-text">${greetingText}, ${userName}!</span> `;',
'',
'    function updateTime() {',
'        var now = new Date();',
'        var jakartaTime = new Date(now.toLocaleString("en-US", { timeZone: "Asia/Jakarta" }));',
'        var hours = String(jakartaTime.getHours()).padStart(2, ''0'');',
'        var minutes = String(jakartaTime.getMinutes()).padStart(2, ''0'');',
'        var seconds = String(jakartaTime.getSeconds()).padStart(2, ''0'');',
'',
'        var timeString = `${hours}:${minutes}:${seconds} WIB`;',
'',
'        greetingElement.innerHTML = `<span class="greeting-text">${greetingText}, ${userName}!</span> <span class="time">${timeString}</span>`;',
'',
'        setTimeout(updateTime, 1000);',
'    }',
'',
'    updateTime();',
'});',
'',
'// document.addEventListener(''DOMContentLoaded'', function () {',
'//     const themeToggle = document.getElementById(''themeToggle'');',
'//     const savedTheme = localStorage.getItem(''theme'');',
'',
'//     if (savedTheme === ''light'') {',
'//         themeToggle.checked = true;',
'//         document.body.classList.add(''light'');',
'//     } else {',
'//         themeToggle.checked = false;',
'//         document.body.classList.add(''dark'');',
'//     }',
'',
'//     themeToggle.addEventListener(''change'', function () {',
'//         if (this.checked) {',
'//             document.body.classList.add(''light'');',
'//             document.body.classList.remove(''dark'');',
'//             localStorage.setItem(''theme'', ''light'');',
'//         } else {',
'//             document.body.classList.add(''dark'');',
'//             document.body.classList.remove(''light'');',
'//             localStorage.setItem(''theme'', ''dark'');',
'//         }',
'//     });',
'// });',
'',
'(function () {',
'    function initCardGlare() {',
'        var cards = document.querySelectorAll(''.t-Cards--featured .t-Card'');',
'        if (!cards.length) return;',
'',
'        cards.forEach(function (card) {',
'            if (card.dataset.glareBound === ''1'') return;',
'            card.dataset.glareBound = ''1'';',
'',
'            card.addEventListener(''pointermove'', function (e) {',
'                var rect = card.getBoundingClientRect();',
'                var x = ((e.clientX - rect.left) / rect.width) * 100;',
'                var y = ((e.clientY - rect.top) / rect.height) * 100;',
'                card.style.setProperty(''--mx'', x + ''%'');',
'                card.style.setProperty(''--my'', y + ''%'');',
'            });',
'',
'            card.addEventListener(''pointerleave'', function () {',
'                card.style.setProperty(''--mx'', ''50%'');',
'                card.style.setProperty(''--my'', ''50%'');',
'            });',
'        });',
'    }',
'',
'    if (document.readyState === ''loading'') {',
'        document.addEventListener(''DOMContentLoaded'', initCardGlare);',
'    } else {',
'        initCardGlare();',
'    }',
'})();'))
,p_javascript_code_onload=>'apex.theme42.initializePage.noSideCol();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'',
'body.apex-theme-dark,',
'body.apex-theme-dark-copy-2 {',
'',
'    /* 1. Background halaman */',
'    background-image:',
'        radial-gradient(1000px 620px at 12% 8%, rgba(139,92,246,.22) 0%, transparent 55%),',
'        radial-gradient(900px 600px at 88% 92%, rgba(34,211,238,.18) 0%, transparent 55%),',
'        linear-gradient(160deg, rgba(11,15,26,.97) 0%, rgba(8,11,19,.98) 55%, rgba(10,13,23,.97) 100%);',
'    background-attachment: fixed;',
'    background-repeat: no-repeat;',
'    background-size: cover;',
'',
'    /* 2. Header jadi panel kaca + logo teks bergradasi */',
'    .t-Header {',
'        background: linear-gradient(180deg, rgba(20,26,43,.88), rgba(12,16,28,.82));',
'        backdrop-filter: blur(28px) saturate(200%) brightness(1.05);',
'        -webkit-backdrop-filter: blur(28px) saturate(200%) brightness(1.05);',
'        border-bottom: 1px solid rgba(255,255,255,.10);',
'        box-shadow: 0 8px 32px rgba(0,0,0,.45);',
'    }',
'',
'    .t-Header-logo .apex-logo-text {',
'        background: linear-gradient(90deg, #22d3ee, #8b5cf6, #ec4899);',
'        -webkit-background-clip: text;',
'        background-clip: text;',
'        color: transparent;',
'        font-weight: 800;',
'    }',
'',
'    /* 3. Greeting message & jam */',
'    #greetingMessage {',
'        color: #eef2ff;',
'        font-size: 18px;',
'        font-weight: bold;',
'        margin: 10px;',
'        display: flex;',
'        align-items: center;',
'        text-shadow: 0 0 10px rgba(34,211,238,.35);',
'    }',
'',
'    .time {',
'        color: #7dd3e8;',
'        font-weight: bold;',
'        margin-left: 10px;',
'        text-shadow: 0 0 8px rgba(34,211,238,.25);',
'    }',
'',
'    /* 4. Toggle Dark/Light mode di header */',
'    #dark .t-Icon,',
'    #light .t-Icon {',
'        transition: color .25s ease, text-shadow .25s ease;',
'    }',
'',
'    #dark:hover .t-Icon,',
'    #light:hover .t-Icon {',
'        color: #22d3ee;',
'        text-shadow: 0 0 10px rgba(34,211,238,.6);',
'    }',
'',
'    /* 5. Side navigation (tree) jadi panel kaca */',
'    #t_Body_nav,',
'    .t-TreeNav {',
'        background: linear-gradient(180deg, rgba(16,20,34,.88), rgba(10,13,23,.88));',
'        backdrop-filter: blur(24px) saturate(180%);',
'        -webkit-backdrop-filter: blur(24px) saturate(180%);',
'        border-right: 1px solid rgba(255,255,255,.08);',
'    }',
'',
'    .a-TreeView-label {',
'        color: #cdd5f0;',
'    }',
'',
'    .a-TreeView-content.is-selected,',
'    .a-TreeView-content.is-current--top {',
'        background: linear-gradient(90deg, rgba(34,211,238,.18), rgba(139,92,246,.10));',
'        border-radius: 10px;',
'    }',
'',
'    .a-TreeView-label.is-current {',
'        color: #ffffff;',
'    }',
'',
'    /* 6. Region/card umum jadi panel kaca */',
'    .t-Region {',
'        background: linear-gradient(180deg, rgba(255,255,255,.035), rgba(255,255,255,.015));',
'        backdrop-filter: blur(18px) saturate(160%);',
'        -webkit-backdrop-filter: blur(18px) saturate(160%);',
'        border: 1px solid rgba(255,255,255,.08);',
'        border-radius: 16px;',
'    }',
'',
'    .t-Region-header {',
'        background: linear-gradient(90deg, rgba(34,211,238,.08), rgba(139,92,246,.05));',
'        border-bottom: 1px solid rgba(255,255,255,.10);',
'        border-top-left-radius: 16px;',
'        border-top-right-radius: 16px;',
'        padding: 12px 18px;',
'    }',
'',
'    .t-Region-title {',
'        color: #eef2ff;',
'        font-weight: 700;',
'        letter-spacing: .3px;',
'    }',
'',
'    .t-Region-title::before {',
'        content: "";',
'        display: inline-block;',
'        width: 4px;',
'        height: 14px;',
'        margin-right: 8px;',
'        border-radius: 2px;',
'        vertical-align: middle;',
'        background: linear-gradient(180deg, #22d3ee, #8b5cf6);',
'        box-shadow: 0 0 8px rgba(34,211,238,.6);',
'    }',
'',
'    .t-Region-headerItems .t-Button,',
'    .t-Region-buttons .t-Button {',
'        color: #9aa4c2;',
'        transition: color .2s ease, text-shadow .2s ease;',
'    }',
'',
'    .t-Region-headerItems .t-Button:hover,',
'    .t-Region-buttons .t-Button:hover {',
'        color: #22d3ee;',
'        text-shadow: 0 0 8px rgba(34,211,238,.5);',
'    }',
'',
'    /* 7. Hero region (Home) */',
'    .t-HeroRegion {',
'        background: linear-gradient(135deg, rgba(20,26,43,.55) 0%, rgba(12,16,28,.40) 60%, rgba(34,211,238,.06) 100%);',
'        backdrop-filter: blur(24px) saturate(180%);',
'        -webkit-backdrop-filter: blur(24px) saturate(180%);',
'        border: 1px solid rgba(255,255,255,.10);',
'        border-radius: 24px;',
'        box-shadow: 0 16px 40px rgba(0,0,0,.35), inset 0 1px 0 rgba(255,255,255,.12);',
'        padding: 6px 4px;',
'        margin-bottom: 20px;',
'    }',
'',
'    .t-HeroRegion-icon {',
'        filter: drop-shadow(0 0 14px rgba(34,211,238,.45));',
'    }',
'',
'    .t-HeroRegion-title {',
'        background: linear-gradient(90deg, #f4f7ff 0%, #b9e8f2 45%, #22d3ee 100%);',
'        -webkit-background-clip: text;',
'        background-clip: text;',
'        color: transparent;',
'        text-shadow: 0 0 28px rgba(34,211,238,.30);',
'        font-weight: 800;',
'        letter-spacing: .5px;',
'    }',
'',
'    /* 7b. #t_Body_title */',
'    #t_Body_title {',
'        margin-bottom: 20px;',
'    }',
'',
'    #t_Body_title h1,',
'    #t_Body_title h2,',
'    #t_Body_title h3 {',
'        color: #eef2ff;',
'        font-weight: 700;',
'    }',
'',
'    #t_Body_title .t-Breadcrumb {',
'        background: transparent;',
'    }',
'',
'    #t_Body_title .t-Breadcrumb-item {',
'        color: #9aa4c2;',
'    }',
'',
'    #t_Body_title .t-Breadcrumb-item a {',
'        color: #9aa4c2;',
'        transition: color .2s ease, text-shadow .2s ease;',
'    }',
'',
'    #t_Body_title .t-Breadcrumb-item a:hover {',
'        color: #22d3ee;',
'        text-shadow: 0 0 8px rgba(34,211,238,.4);',
'    }',
'',
'    #t_Body_title .t-Breadcrumb-item:last-child a,',
'    #t_Body_title .t-Breadcrumb-item.is-active a {',
'        color: #22d3ee;',
'    }',
'',
'    #t_Body_title:not(:empty):not(:has(.t-HeroRegion)) {',
'        background: linear-gradient(135deg, rgba(20,26,43,.40) 0%, rgba(12,16,28,.28) 100%);',
'        backdrop-filter: blur(16px) saturate(150%);',
'        -webkit-backdrop-filter: blur(16px) saturate(150%);',
'        border: 1px solid rgba(255,255,255,.07);',
'        border-radius: 14px;',
'        padding: 10px 16px;',
'    }',
'',
'    /* 8. Kartu shortcut dashboard */',
'    .t-Cards--featured .t-Card {',
'        position: relative;',
'        overflow: hidden;',
'        background: linear-gradient(180deg, rgba(255,255,255,.05), rgba(255,255,255,.02));',
'        backdrop-filter: blur(20px) saturate(180%);',
'        -webkit-backdrop-filter: blur(20px) saturate(180%);',
'        border: 1px solid rgba(255,255,255,.10);',
'        border-radius: 20px;',
'        box-shadow: 0 10px 28px rgba(0,0,0,.35);',
'        transition: transform .3s ease, box-shadow .3s ease, border-color .3s ease;',
'        --mx: 50%;',
'        --my: 50%;',
'    }',
'',
'    .t-Cards--featured .t-Card:hover {',
'        transform: translateY(-6px);',
'        border-color: rgba(34,211,238,.45);',
'        box-shadow: 0 20px 48px rgba(34,211,238,.22);',
'    }',
'',
'    .t-Cards--featured .t-Card-wrap > * {',
'        position: relative;',
'        z-index: 2;',
'    }',
'',
'    .t-Cards--featured .t-Card::before {',
'        content: "";',
'        position: absolute;',
'        inset: 0;',
'        z-index: 1;',
'        pointer-events: none;',
'        background: radial-gradient(220px circle at var(--mx) var(--my),',
'            rgba(255,255,255,.30) 0%,',
'            rgba(255,255,255,.10) 32%,',
'            transparent 65%);',
'        mix-blend-mode: screen;',
'        opacity: 0;',
'        transition: opacity .3s ease;',
'    }',
'',
'    .t-Cards--featured .t-Card:hover::before {',
'        opacity: 1;',
'    }',
'',
'    .t-Card-icon.u-color .t-Icon {',
'        color: #22d3ee;',
'        text-shadow: 0 0 14px rgba(34,211,238,.6);',
'    }',
'',
'    .t-Card-title {',
'        color: #eef2ff;',
'        font-weight: 700;',
'    }',
'',
'    .t-Card-subtitle,',
'    .t-Card-desc {',
'        color: #9aa4c2;',
'    }',
'',
'    .t-Card-colorFill.u-color {',
'        background: linear-gradient(90deg, #22d3ee, #8b5cf6);',
'    }',
'',
'    .t-Card:hover .t-Card-title,',
'    .t-Card:hover .t-Card-subtitle {',
'        color: #ffffff;',
'    }',
'',
'    /* 9. Tombol utama/hot */',
'    .t-Button--hot,',
'    .t-Button.t-Button--primary {',
'        background: linear-gradient(90deg, #22d3ee, #8b5cf6, #ec4899);',
'        background-size: 160% 160%;',
'        color: #05070d;',
'        font-weight: 700;',
'        border: none;',
'        border-radius: 999px;',
'        box-shadow: 0 8px 24px rgba(139,92,246,.35);',
'        transition: background-position .4s ease, box-shadow .3s ease;',
'    }',
'',
'    .t-Button--hot:hover,',
'    .t-Button.t-Button--primary:hover {',
'        background-position: 100% 0%;',
'        box-shadow: 0 10px 30px rgba(236,72,153,.45);',
'    }',
'',
'    /* 10. Footer */',
'    .t-Footer {',
'        background: transparent;',
'        color: #7a879e;',
'    }',
'',
'    .t-Footer-topButton {',
'        background: rgba(255,255,255,.06);',
'        backdrop-filter: blur(12px);',
'        -webkit-backdrop-filter: blur(12px);',
'        border: 1px solid rgba(255,255,255,.12);',
'    }',
'',
'    .t-Header .t-Button--navBar,',
'    .t-Header .t-Button--navBar .t-Icon,',
'    .t-Header .t-Button--navBar .t-Button-label,',
'    .t-Header .t-Button--headerTree,',
'    .t-Header .t-Button--headerTree .t-Header-controlsIcon {',
'        color: #9aa4c2 !important;',
'        transition: color .2s ease, background-color .2s ease, text-shadow .2s ease;',
'    }',
'',
'    .t-Header .t-Button--navBar:hover,',
'    .t-Header .t-Button--navBar:hover .t-Icon,',
'    .t-Header .t-Button--navBar:hover .t-Button-label,',
'    .t-Header .t-Button--headerTree:hover,',
'    .t-Header .t-Button--headerTree:hover .t-Header-controlsIcon {',
'        color: #22d3ee !important;',
'        text-shadow: 0 0 8px rgba(34,211,238,.4);',
'    }',
'',
'    .t-Header .t-Button--navBar:hover {',
'        background: rgba(34,211,238,.08);',
'    }',
'',
'    .t-Header .has-username .t-Button-label {',
'        color: #eef2ff;',
'    }',
'',
'    .a-Menu {',
'        background: linear-gradient(180deg, rgba(20,26,43,.96), rgba(12,16,28,.96));',
'        backdrop-filter: blur(20px) saturate(180%);',
'        -webkit-backdrop-filter: blur(20px) saturate(180%);',
'        border: 1px solid rgba(255,255,255,.10);',
'        border-radius: 12px;',
'        box-shadow: 0 16px 40px rgba(0,0,0,.5);',
'    }',
'',
'    .a-Menu li > a:hover,',
'    .a-Menu li > a:focus,',
'    .a-Menu-item:hover {',
'        background: rgba(34,211,238,.10) !important;',
'        color: #22d3ee !important;',
'    }',
'',
'    .t-Button:not(.t-Button--icon):not(.t-Button--hot):not(.t-Button--primary) {',
'        border-radius: 999px !important;',
'        border: 1px solid rgba(255,255,255,.14);',
'        background: rgba(255,255,255,.04);',
'        backdrop-filter: blur(8px);',
'        color: #cdd5f0;',
'        transition: all .2s ease;',
'    }',
'',
'    .t-Button:not(.t-Button--icon):not(.t-Button--hot):not(.t-Button--primary):hover {',
'        transform: translateY(-1px);',
'        border-color: rgba(34,211,238,.35);',
'        box-shadow: 0 6px 18px rgba(34,211,238,.18);',
'        color: #eef2ff;',
'    }',
'',
'    .apex-item-text,',
'    .apex-item-textarea,',
'    .apex-item-select,',
'    input.apex-item-text,',
'    textarea.apex-item-textarea,',
'    select.apex-item-select,',
'    .a-Form-fieldContainer input[type="text"],',
'    .a-Form-fieldContainer select {',
'        background: rgba(255,255,255,.05) !important;',
'        border: 1px solid rgba(255,255,255,.14) !important;',
'        border-radius: 10px !important;',
'        color: #eef2ff;',
'        box-shadow: inset 0 1px 2px rgba(0,0,0,.30);',
'        transition: border-color .18s ease, box-shadow .18s ease;',
'    }',
'',
'    .apex-item-text:focus,',
'    .apex-item-textarea:focus,',
'    .apex-item-select:focus {',
'        border-color: #22d3ee !important;',
'        box-shadow: 0 0 0 4px rgba(34,211,238,.18) !important;',
'        outline: none;',
'    }',
'',
'    .t-Form-labelContainer label {',
'        font-weight: 600;',
'        color: #9aa4c2;',
'    }',
'',
'    .a-IRR-table,',
'    .a-GV-table,',
'    table.a-IRR-table {',
'        border-collapse: separate !important;',
'        border-spacing: 0;',
'    }',
'',
'    .a-IRR-container,',
'    .a-GV-container,',
'    .t-Report {',
'        border-radius: 14px !important;',
'        overflow: hidden;',
'    }',
'',
'    .a-IRR-table thead th,',
'    .a-GV-header {',
'        background: linear-gradient(180deg, rgba(34,211,238,.10), rgba(34,211,238,.04)) !important;',
'        backdrop-filter: blur(10px);',
'        color: #eef2ff !important;',
'        font-weight: 700 !important;',
'        border-bottom: 1px solid rgba(34,211,238,.18) !important;',
'    }',
'',
'    .a-IRR-table tbody tr {',
'        transition: background .15s ease;',
'    }',
'',
'    .a-IRR-table tbody tr:hover {',
'        background: rgba(34,211,238,.06) !important;',
'    }',
'',
'    .a-IRR-table tbody td {',
'        border-bottom: 1px solid rgba(255,255,255,.06) !important;',
'    }',
'',
'    .a-IRR-toolbar,',
'    .a-GV-toolbar {',
'        background: rgba(255,255,255,.03) !important;',
'        backdrop-filter: blur(18px);',
'        border-radius: 14px;',
'    }',
'',
'    .t-Header-navBar,',
'    .t-Header-nav--end,',
'    .t-Header-controls,',
'    #t_Header_navbar {',
'        background: linear-gradient(180deg, rgba(20,26,43,.65), rgba(12,16,28,.55)) !important;',
'        backdrop-filter: blur(20px) saturate(180%);',
'        -webkit-backdrop-filter: blur(20px) saturate(180%);',
'        border: 1px solid rgba(255,255,255,.10);',
'        border-radius: 999px;',
'        padding: 2px 8px;',
'        box-shadow: inset 0 1px 0 rgba(255,255,255,.06);',
'    }',
'}',
'',
'#light {',
'    display: none !important;',
'}',
'',
'li#dark + span {',
'    display: none !important;',
'}',
''))
,p_header_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html class="no-js #RTL_CLASS# page-&APP_PAGE_ID. app-&APP_ALIAS." lang="&BROWSER_LANGUAGE." #TEXT_DIRECTION#>',
'',
'<head>',
'    <meta http-equiv="x-ua-compatible" content="IE=edge" />',
'    <meta charset="utf-8">',
'    <title>#TITLE#</title>',
'    #APEX_CSS#',
'    #THEME_CSS#',
'    #TEMPLATE_CSS#',
'    #THEME_STYLE_CSS#',
'    #APPLICATION_CSS#',
'    #PAGE_CSS#',
'    #FAVICONS#',
'    #HEAD#',
'    <meta name="viewport" content="width=device-width, initial-scale=1.0" />',
'</head>',
'',
'<body',
'    class="t-PageBody t-PageBody--hideLeft t-PageBody--hideActions no-anim t-PageTemplate--standard #PAGE_CSS_CLASSES#"',
'    #TEXT_DIRECTION# #ONLOAD# id="t_PageBody">',
'    <a href="#main" id="t_Body_skipToContent">&APP_TEXT$UI_PAGE_SKIP_TO_CONTENT.</a>',
'    #FORM_OPEN#',
'    <header class="t-Header" id="t_Header" role="banner">',
'        #REGION_POSITION_07#',
'        <div class="t-Header-branding">',
'            <div class="t-Header-controls">',
'                <button class="t-Button t-Button--icon t-Button--header t-Button--headerTree" aria-label="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." title="&"APP_TEXT$APEX.TEMPLATE.MAIN_NAV_LABEL"." id="t_Button_navControl" type="button"><span class='
||'"t-Header-controlsIcon" aria-hidden="true"></span></button>',
'            </div>',
'            <div class="t-Header-logo">',
'                <a href="#HOME_LINK#" class="t-Header-logo-link">#LOGO#</a>',
'                #AFTER_LOGO#',
'',
'                <!-- Set icons for Dark and Light modes -->',
'',
'                <span style="margin-left: 12px; margin-top: -6px; font-size: 20px; font-weight: normal;"> | </span>',
'                <div id="greetingMessage"></div>',
'                ',
'            </div>',
'            <div class="t-Header-navBar">',
'                <div class="t-Header-navBar--start">#BEFORE_NAVIGATION_BAR#</div>',
'                <div class="t-Header-navBar--center">#NAVIGATION_BAR#</div>',
'                <div class="t-Header-navBar--end">#AFTER_NAVIGATION_BAR#</div>',
'            </div>',
'        </div>',
'        <div class="t-Header-nav">#TOP_GLOBAL_NAVIGATION_LIST##REGION_POSITION_06#</div>',
'    </header>'))
,p_box=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body">',
'  #SIDE_GLOBAL_NAVIGATION_LIST#',
'  <div class="t-Body-main">',
'    <div class="t-Body-title" id="t_Body_title">#REGION_POSITION_01#</div>',
'    <div class="t-Body-content" id="t_Body_content">',
'      <main id="main" class="t-Body-mainContent">',
'        #SUCCESS_MESSAGE##NOTIFICATION_MESSAGE##GLOBAL_NOTIFICATION#',
'        <div class="t-Body-fullContent">#REGION_POSITION_08#</div>',
'        <div class="t-Body-contentInner">#BODY#</div>',
'      </main>',
'      <footer class="t-Footer" id="t_Footer" role="contentinfo">',
'        <div class="t-Footer-body">',
'          <div class="t-Footer-content">#REGION_POSITION_05#</div>',
'          <div class="t-Footer-apex">',
'            <div class="t-Footer-version">#APP_VERSION#</div>',
'            <div class="t-Footer-customize">#CUSTOMIZE#</div>',
'            #BUILT_WITH_LOVE_USING_APEX#',
'          </div>',
'        </div>',
'        <div class="t-Footer-top">',
'          <a href="#top" class="t-Footer-topButton" id="t_Footer_topButton" title="&"APP_TEXT$APEX.UI.BACK_TO_TOP"." aria-label="&"APP_TEXT$APEX.UI.BACK_TO_TOP"."><span class="a-Icon icon-up-chevron" aria-hidden="true"></span></a>',
'        </div>',
'      </footer>',
'    </div>',
'  </div>',
'</div>',
'<div class="t-Body-inlineDialogs" id="t_Body_inlineDialogs">#REGION_POSITION_04#</div>'))
,p_footer_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#FORM_CLOSE#',
'#DEVELOPER_TOOLBAR#',
'#APEX_JAVASCRIPT#',
'#GENERATED_CSS#',
'#THEME_JAVASCRIPT#',
'#TEMPLATE_JAVASCRIPT#',
'#APPLICATION_JAVASCRIPT#',
'#PAGE_JAVASCRIPT#  ',
'#GENERATED_JAVASCRIPT#',
'</body>',
'</html>',
''))
,p_success_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--success t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Success">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon"></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-header">',
'          <h2 class="t-Alert-title" role="alert">#SUCCESS_MESSAGE#</h2>',
'        </div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_notification_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Body-alert">',
'  <div class="t-Alert t-Alert--defaultIcons t-Alert--warning t-Alert--horizontal t-Alert--page t-Alert--colorBG" id="t_Alert_Notification" role="alert">',
'    <div class="t-Alert-wrap">',
'      <div class="t-Alert-icon">',
'        <span class="t-Icon"></span>',
'      </div>',
'      <div class="t-Alert-content">',
'        <div class="t-Alert-body">#MESSAGE#</div>',
'      </div>',
'      <div class="t-Alert-buttons">',
'        <button class="t-Button t-Button--noUI t-Button--icon t-Button--closeAlert" type="button" title="#CLOSE_NOTIFICATION#"><span class="t-Icon icon-close"></span></button>',
'      </div>',
'    </div>',
'  </div>',
'</div>'))
,p_navigation_bar=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<ul class="t-NavigationBar t-NavigationBar--classic" data-mode="classic">',
'  <li class="t-NavigationBar-item">',
'    <span class="t-Button t-Button--icon t-Button--noUI t-Button--header t-Button--navBar t-Button--headerUser">',
'      <span class="t-Icon a-Icon icon-user"></span>',
'      <span class="t-Button-label">&APP_USER.</span>',
'    </span>',
'  </li>#BAR_BODY#',
'</ul>'))
,p_navbar_entry=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<li class="t-NavigationBar-item">',
'  <a class="t-Button t-Button--icon t-Button--header" href="#LINK#">',
'    <span class="t-Icon #IMAGE#"></span>',
'    <span class="t-Button-label">#TEXT#</span>',
'  </a>',
'</li>'))
,p_breadcrumb_def_reg_pos=>'REGION_POSITION_01'
,p_theme_class_id=>1
,p_error_page_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="t-Alert t-Alert--danger t-Alert--wizard t-Alert--defaultIcons">',
'  <div class="t-Alert-wrap">',
'    <div class="t-Alert-icon">',
'      <span class="t-Icon"></span>',
'    </div>',
'    <div class="t-Alert-content">',
'      <div class="t-Alert-body">',
'        <h1 class="t-Alert-errorTitle">#MESSAGE#</h1>',
'        <p>#ADDITIONAL_INFO#</p>',
'        <div class="t-Alert-inset">#TECHNICAL_INFO#</div>',
'      </div>',
'    </div>',
'    <div class="t-Alert-buttons">',
'      <button onclick="#BACK_LINK#" class="t-Button t-Button--hot w50p t-Button--large" type="button">#OK#</button>',
'    </div>',
'  </div>',
'</div>'))
,p_grid_type=>'FIXED'
,p_grid_max_columns=>12
,p_grid_always_use_max_columns=>true
,p_grid_has_column_span=>true
,p_grid_always_emit=>true
,p_grid_emit_empty_leading_cols=>true
,p_grid_emit_empty_trail_cols=>false
,p_grid_default_label_col_span=>2
,p_grid_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="container">',
'#ROWS#',
'</div>'))
,p_grid_row_template=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="row #CSS_CLASSES#">',
'#COLUMNS#',
'</div>'))
,p_grid_column_template=>'<div class="col col-#COLUMN_SPAN_NUMBER# #CSS_CLASSES# #FIRST_LAST_COLUMN_ATTRIBUTES#" #ATTRIBUTES#>#CONTENT#</div>'
,p_grid_first_column_attributes=>'col-start'
,p_grid_last_column_attributes=>'col-end'
);
wwv_flow_imp_shared.create_template_option(
 p_id=>wwv_flow_imp.id(119609031474970557959)
,p_theme_id=>42
,p_name=>'STICKY_HEADER_ON_MOBILE'
,p_static_id=>'sticky-header-on-mobile'
,p_display_name=>'Sticky Header on Mobile'
,p_display_sequence=>100
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_css_classes=>'js-pageStickyMobileHeader'
,p_template_types=>'PAGE'
,p_help_text=>'This will position the contents of the Breadcrumb Bar region position so it sticks to the top of the screen for small screens.'
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609026515534557956)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'After Logo'
,p_placeholder=>'AFTER_LOGO'
,p_apexlang_name=>'afterLogo'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609026965896557957)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'After Navigation Bar'
,p_placeholder=>'AFTER_NAVIGATION_BAR'
,p_apexlang_name=>'afterNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609030487576557958)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'Banner'
,p_placeholder=>'REGION_POSITION_07'
,p_apexlang_name=>'banner'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609027482783557957)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'Before Navigation Bar'
,p_placeholder=>'BEFORE_NAVIGATION_BAR'
,p_apexlang_name=>'beforeNavigationBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>false
,p_max_fixed_grid_columns=>4
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609027997335557957)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'Body'
,p_placeholder=>'BODY'
,p_apexlang_name=>'body'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>true
,p_has_button_support=>true
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609028426996557957)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'Breadcrumb Bar'
,p_placeholder=>'REGION_POSITION_01'
,p_apexlang_name=>'breadcrumbBar'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609028989792557958)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'Dialogs, Drawers and Popups'
,p_placeholder=>'REGION_POSITION_04'
,p_apexlang_name=>'dialogsDrawersAndPopups'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609029516519557958)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'Footer'
,p_placeholder=>'REGION_POSITION_05'
,p_apexlang_name=>'footer'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609030934253557958)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'Full Width Content'
,p_placeholder=>'REGION_POSITION_08'
,p_apexlang_name=>'fullWidthContent'
,p_has_grid_support=>true
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
,p_max_fixed_grid_columns=>12
);
wwv_flow_imp_shared.create_page_tmpl_display_point(
 p_id=>wwv_flow_imp.id(119609029973214557958)
,p_page_template_id=>wwv_flow_imp.id(119609025999713557955)
,p_name=>'Top Navigation'
,p_placeholder=>'REGION_POSITION_06'
,p_apexlang_name=>'topNavigation'
,p_has_grid_support=>false
,p_has_region_support=>true
,p_has_item_support=>false
,p_has_button_support=>false
,p_glv_new_row=>true
);
wwv_flow_imp.component_end;
end;
/

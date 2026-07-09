prompt --application/pages/page_00001
begin
--   Manifest
--     PAGE: 00001
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'PRITHADEVI'
,p_autocomplete_on_off=>'OFF'
,p_html_page_header=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div id="overlay" class="overlay"></div>',
''))
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function showOverlay() {',
'    document.getElementById(''overlay'').style.display = ''block'';',
'}',
'',
'document.addEventListener(''keydown'', function(event) {',
'    if (event.key === ''PrintScreen'') {',
'        showOverlay();',
'        alert(''Screenshots are disabled on this page.'');',
'    }',
'});',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Overlay CSS */',
'#overlay {',
'    position: fixed;',
'    top: 0;',
'    left: 0;',
'    width: 100%;',
'    height: 100%;',
'    background-color: white;',
'    opacity: 0.9;',
'    display: none;',
'    z-index: 1000;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109358181397968421378)
,p_plug_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:u-colors:t-Cards--featured t-Cards--block force-fa-lg:t-Cards--displayIcons:t-Cards--3cols:t-Cards--hideBody:t-Cards--animColorFill'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(109358180294969421377)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>wwv_flow_imp.id(109357898534850419813)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13734983087982070397)
,p_plug_name=>'Prevent from Screenshot'
,p_static_id=>'prevent-from-screenshot'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html lang="en">',
'<head>',
'    <meta charset="UTF-8">',
'    <meta name="viewport" content="width=device-width, initial-scale=1.0">',
'    <style>',
'        /* Overlay CSS */',
'        .overlay {',
'            position: fixed;',
'            top: 0;',
'            left: 0;',
'            width: 100%;',
'            height: 100%;',
'            background-color: white;',
'            opacity: 0.9;',
'            display: none;',
'            z-index: 1000;',
'        }',
'    </style>',
'    <script>',
'        // Function to show the overlay',
'        function showOverlay() {',
'            document.getElementById(''overlay'').style.display = ''block'';',
'        }',
'',
'        // Detecting PrintScreen button press',
'        document.addEventListener(''keydown'', function(event) {',
'            if (event.key === ''PrintScreen'') {',
'                showOverlay();',
'                alert(''Screenshots are disabled on this page.'');',
'            }',
'        });',
'    </script>',
'</head>',
'<body>',
'    <div class="content">',
'        <!-- Your content goes here -->',
'        <h1>Content</h1>',
'        <p>This is the content you want to protect from screenshots.</p>',
'    </div>',
'    <div id="overlay" class="overlay"></div>',
'</body>',
'</html>',
''))
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109358054825834420008)
,p_plug_name=>'PRITHADEVI'
,p_static_id=>'prithadevi'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357816229449419764)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13738786380033864569)
,p_name=>'Disable Inspect'
,p_static_id=>'disable-inspect'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13738787359966864573)
,p_event_id=>wwv_flow_imp.id(13738786380033864569)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    '$(document).ready(function () {',
    '    // Fungsi untuk menampilkan layar putih',
    '    function showWhiteScreen() {',
    '        $(''body'').append(''<div id="whiteScreenOverlay" style="position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: white; z-index: 9999;"></div>'');',
    '        setTimeout(function() {',
    '            $(''#whiteScreenOverlay'').remove();',
    '        }, 3000); // Layar putih akan muncul selama 3 detik',
    '    }',
    '',
    '    // Deteksi penekanan tombol',
    '    $(document).keydown(function (event) {',
    '        // Mencegah F12',
    '        if (event.keyCode === 123) {',
    '            return false;',
    '        }',
    '        // Mencegah Ctrl+Shift+I',
    '        if (event.ctrlKey && event.shiftKey && event.keyCode === 73) {',
    '            return false;',
    '        }',
    '        // Mencegah PrintScreen',
    '        if (event.keyCode === 44 || event.keyCode === 154) {',
    '            showWhiteScreen();',
    '            return false;',
    '        }',
    '        // Mencegah Ctrl+U',
    '        if (event.ctrlKey && event.keyCode === 85) {',
    '            return false;',
    '        }',
    '    });',
    '',
    '    // Mencegah klik kanan',
    '    $(document).on("contextmenu", function (e) {',
    '        e.preventDefault();',
    '    });',
    '',
    '    // Menampilkan layar putih jika user mencoba mengambil screenshot menggunakan PrintScreen',
    '    $(window).keyup(function (e) {',
    '        if (e.keyCode === 44) {',
    '            showWhiteScreen();',
    '        }',
    '    });',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13738786813030864573)
,p_event_id=>wwv_flow_imp.id(13738786380033864569)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_static_id=>'native-javascript-code-2'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    '$(document).keydown(function (event) {',
    '    // Prevent F12',
    '    if (event.keyCode === 123) {',
    '        return false;',
    '    }',
    '    // Prevent Ctrl+Shift+I',
    '    if (event.ctrlKey && event.shiftKey && event.keyCode === 73) {',
    '        return false;',
    '    }',
    '    // Prevent PrintScreen',
    '    if (event.keyCode === 44 || event.keyCode === 154) {',
    '        return false;',
    '    }',
    '    // Prevent Ctrl+U',
    '    if (event.ctrlKey && event.keyCode === 85) {',
    '        return false;',
    '    }',
    '});',
    '',
    '$(document).on("contextmenu", function (e) {',
    '    e.preventDefault();',
    '});',
    '',
    '// Additional protection for PrintScreen',
    '$(window).keyup(function (e) {',
    '    if (e.keyCode === 44) {',
    '        navigator.clipboard.writeText('''');',
    '        alert(''PrintScreen is disabled.'');',
    '    }',
    '});',
    '')))).to_clob
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp.component_end;
end;
/

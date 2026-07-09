prompt --application/pages/page_09999
begin
--   Manifest
--     PAGE: 09999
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
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Risk Register - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function viewPassword()',
'{',
'  var passwordInput = document.getElementById(''P9999_PASSWORD'');',
'  var passStatus = document.getElementById(''pass-status'');',
'',
'  if (passwordInput.type == ''password''){',
'    passwordInput.type=''text'';',
'    passStatus.className=''fa fa-eye-slash field-icon'';',
'    ',
'  }',
'  else{',
'    passwordInput.type=''password'';',
'    passStatus.className=''fa fa-eye field-icon'';',
'  }',
'}',
'',
'(function () {',
'    function initLoginGlare() {',
'        var card = document.querySelector(''.t-Login-region'');',
'        if (!card) return;',
'',
'        card.addEventListener(''pointermove'', function (e) {',
'            var rect = card.getBoundingClientRect();',
'            var x = ((e.clientX - rect.left) / rect.width) * 100;',
'            var y = ((e.clientY - rect.top) / rect.height) * 100;',
'            card.style.setProperty(''--mx'', x + ''%'');',
'            card.style.setProperty(''--my'', y + ''%'');',
'        });',
'',
'        // reset ke tengah saat kursor keluar dari kartu, biar glare tidak "nyangkut"',
'        card.addEventListener(''pointerleave'', function () {',
'            card.style.setProperty(''--mx'', ''50%'');',
'            card.style.setProperty(''--my'', ''50%'');',
'        });',
'    }',
'',
'    if (document.readyState === ''loading'') {',
'        document.addEventListener(''DOMContentLoaded'', initLoginGlare);',
'    } else {',
'        initLoginGlare();',
'    }',
'})();',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#welcome_region{',
'    background-color: transparent;',
'}',
'',
'body, html {',
'    display: flex;',
'    text-align: center;',
'    justify-content: center;',
'    align-items: center;',
'    height: 100vh;',
'    margin: 0;',
'    font-family: "Inter", Arial, sans-serif;',
'}',
'',
'.typewriter-container {',
'    display: flex;',
'    justify-content: center;',
'    align-items: center;',
'}',
'',
'.typewriter-text {',
'    font-size: 2em;',
'    font-weight: bold;',
'    color: #22d3ee;',
'    text-shadow: 0 0 18px rgba(34, 211, 238, .55);',
'    white-space: nowrap;',
'    overflow: hidden;',
'    animation: typing 4s steps(30, end) forwards, blink-caret 0.5s step-end infinite;',
'    clip-path: inset(0 100% 0 0);',
'}',
'',
'@keyframes typing {',
'    from {',
'        clip-path: inset(0 100% 0 0);',
'    }',
'    to {',
'        clip-path: inset(0 0% 0 0);',
'    }',
'}',
'',
'@keyframes blink-caret {',
'    from, to {',
'        border-color: transparent;',
'    }',
'    50% {',
'        border-color: #22d3ee;',
'    }',
'}',
'',
'/* -------------------------------------------------------------------------------------------- */',
'/* Liquid Glass dark futuristic background (replaces the flat photo background).',
'   The original photo is kept as a very dim base layer underneath the gradient/glow',
'   so it still contributes texture without fighting the new color palette.',
'   If you''d rather drop the photo entirely, delete the background-image line below. */',
'body{',
'  background-image:',
'    radial-gradient(1000px 620px at 12% 8%, rgba(139,92,246,.30) 0%, transparent 55%),',
'    radial-gradient(900px 600px at 88% 92%, rgba(34,211,238,.24) 0%, transparent 55%),',
'    linear-gradient(160deg, rgba(11,15,26,.94) 0%, rgba(8,11,19,.96) 55%, rgba(10,13,23,.94) 100%),',
'    url(''#APP_FILES#PRITHADEVI-login-background.png'');',
'  background-position: center, center, center, center;',
'  background-repeat: no-repeat, no-repeat, no-repeat, no-repeat;',
'  background-size: cover, cover, cover, cover;',
'  background-blend-mode: normal, normal, normal, luminosity;',
'  overflow: hidden;',
'}',
'',
'/* Logo box: swap the old hotel-template placeholder for a clean glass square.',
'   Remove the two lines marked (OLD) if you don''t want the old logo image anymore. */',
'.t-Login-logo {',
'    /* background-image: url(''#APP_FILES#Gold Exclusive Royal Luxury Hotel Logo.png''); */ /* OLD */',
'    /* background-size: cover; */ /* OLD */',
'    background-repeat: no-repeat;',
'    background-position: center;',
'    background-color: rgba(255,255,255,.06);',
'    border: 1px solid rgba(255,255,255,.16);',
'    border-radius: 18px;',
'    box-shadow: 0 10px 30px rgba(34,211,238,.30), inset 0 1px 0 rgba(255,255,255,.25);',
'    width: 96px;',
'    height: 96px;',
'    margin: 0 auto 14px;',
'}',
'',
'.t-Form-itemText {',
'    margin-right: -6px;',
'}',
'',
'.field-icon {',
'    right: 30px;',
'    margin-left: -5px;',
'    margin-right: -5px;',
'    margin-top: 4px;',
'    position: relative;',
'    z-index: 2;',
'    color: #22d3ee;',
'}',
'',
'/* Users button */',
'#B14212148722787071003 {',
'    background: linear-gradient(90deg, #22d3ee, #8b5cf6, #ec4899);',
'    background-size: 160% 160%;',
'    color: #05070d;',
'    font-weight: 800;',
'    border: none;',
'    border-radius: 999px;',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'    box-shadow: 0 10px 32px rgba(139,92,246,.45);',
'    transition: background-position 0.4s ease, box-shadow 0.3s ease;',
'}',
'',
'#B14212148722787071003 .t-Button-label {',
'    transform: scale(1);',
'    transition: transform 0.3s ease, color 0.3s ease;',
'}',
'',
'#B14212148722787071003:hover {',
'    background-position: 100% 0%;',
'    box-shadow: 0 12px 40px rgba(236,72,153,.55);',
'}',
'',
'#B14212148722787071003:hover .t-Button-label {',
'    transform: scale(0.92);',
'}',
'',
unistr('/* Sign In button \2014 Liquid Glass gradient pill with glow */'),
'#login-button {',
'    background: linear-gradient(90deg, #22d3ee, #8b5cf6, #ec4899);',
'    background-size: 160% 160%;',
'    color: #05070d;',
'    font-weight: 800;',
'    border: none;',
'    border-radius: 999px;',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'    box-shadow: 0 10px 32px rgba(139,92,246,.45);',
'    transition: background-position 0.4s ease, box-shadow 0.3s ease;',
'}',
'',
'#login-button .t-Button-label {',
'    transform: scale(1);',
'    transition: transform 0.3s ease, color 0.3s ease;',
'}',
'',
'#login-button:hover {',
'    background-position: 100% 0%;',
'    box-shadow: 0 12px 40px rgba(236,72,153,.55);',
'}',
'',
'#login-button:hover .t-Button-label {',
'    transform: scale(0.92);',
'}',
'',
'/* Login card itself: clear liquid glass panel */',
'.t-Login-region {',
'    position: relative;',
'    overflow: hidden;',
'    background: linear-gradient(180deg, rgba(20,26,43,.85), rgba(12,16,28,.85));',
'    backdrop-filter: blur(32px) saturate(200%) brightness(1.08);',
'    -webkit-backdrop-filter: blur(32px) saturate(200%) brightness(1.08);',
'    border: 1px solid rgba(255,255,255,.14);',
'    border-radius: 28px;',
'    box-shadow: 0 24px 64px rgba(0,0,0,.65), inset 0 1px 0 rgba(255,255,255,.38);',
'    padding: 40px 36px;',
'    --mx: 50%;',
'    --my: 50%;',
'}',
'',
'/* Keep real form content (header, inputs, button, links) above the glare layer */',
'.t-Login-region > * {',
'    position: relative;',
'    z-index: 2;',
'}',
'',
unistr('/* Cursor-tracked glass glare \2014 the actual highlight sweep.'),
'   Position is driven by --mx/--my, which the JS snippet below updates on pointermove. */',
'.t-Login-region::before {',
'    content: "";',
'    position: absolute;',
'    inset: 0;',
'    z-index: 1;',
'    pointer-events: none;',
'    background: radial-gradient(260px circle at var(--mx) var(--my),',
'        /* rgba(255,255,255,.38) 0%, */',
'        rgba(211, 211, 211, 0.249) 0%,',
'        rgba(255,255,255,.12) 32%,',
'        transparent 65%);',
'    mix-blend-mode: screen;',
'    opacity: 0;',
'    transition: opacity .3s ease;',
'}',
'',
'.t-Login-region:hover::before {',
'    opacity: 1;',
'}',
'',
'.t-Login-region input[type="text"],',
'.t-Login-region input[type="password"] {',
'    background: rgba(255,255,255,.05);',
'    border: 1px solid rgba(255,255,255,.16);',
'    border-radius: 999px;',
'    color: #eef2ff;',
'}',
'',
'.t-Login-region input[type="text"]:focus,',
'.t-Login-region input[type="password"]:focus {',
'    border-color: #22d3ee;',
'    box-shadow: 0 0 0 4px rgba(34,211,238,.18);',
'    outline: none;',
'}',
'',
'.t-Login-region label {',
'    color: #9aa4c2;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(13741687735860095957)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(14212148648974071002)
,p_plug_name=>'Buttons Container'
,p_static_id=>'buttons-container'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109358047389570419997)
,p_plug_name=>'Risk Register'
,p_static_id=>'prithadevi'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357844347312419780)
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13764454815468427983)
,p_plug_name=>'Welcome'
,p_static_id=>'welcome'
,p_region_name=>'welcome_region'
,p_parent_plug_id=>wwv_flow_imp.id(109358047389570419997)
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--noBorder:t-Region--hiddenOverflow'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!DOCTYPE html>',
'<html lang="en">',
'<head>',
'    <meta charset="UTF-8">',
'    <meta name="viewport" content="width=device-width, initial-scale=1.0">',
'    <title>Text Animation</title>',
'    <link rel="stylesheet" href="styles.css">',
'</head>',
'<body>',
'    <div class="typewriter-text">',
'        Welcome!',
'    </div>',
'</body>',
'</html>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13762539969039023550)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(109358047389570419997)
,p_button_name=>'FORGOT_PASSWORD'
,p_static_id=>'forgot-password'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--link'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Forgot Password?'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:8889:&SESSION.::&DEBUG.:::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109358049489685420001)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109358047389570419997)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_button_static_id=>'login-button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(14212148722787071003)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(14212148648974071002)
,p_button_name=>'USERS'
,p_static_id=>'users_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--padBottom'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Users'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:104:&SESSION.::&DEBUG.:::'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-users'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109358048362568419999)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109358047389570419997)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_post_element_text=>'<i id="pass-status" class="fa fa-eye field-icon" aria-hidden="true" onClick="viewPassword()"></i>'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109358049109267420000)
,p_name=>'P9999_PERSISTENT_AUTH'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109358047389570419997)
,p_prompt=>'Remember me'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_display_when=>'apex_authentication.persistent_auth_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109358048784891420000)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109358047389570419997)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_display_when=>'apex_authentication.persistent_cookies_enabled and not apex_authentication.persistent_auth_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#'
,p_inline_help_text=>'<!-- <a href="f?p=&APP_ID.:64:&APP_SESSION.::::" style="color: white">Forgot Password?</a> -->'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109358047963530419999)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109358047389570419997)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109358053589943420005)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19061803368082645
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109358053245653420004)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>19061459078082644
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109358049818926420001)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19058032351082641
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(109358050860013420002)
,p_page_process_id=>wwv_flow_imp.id(109358049818926420001)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(109358051350040420003)
,p_page_process_id=>wwv_flow_imp.id(109358049818926420001)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'ITEM'
,p_value=>'P9999_PERSISTENT_AUTH'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(109358050295754420002)
,p_page_process_id=>wwv_flow_imp.id(109358049818926420001)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109358051749228420003)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>19059962653082643
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(109358052723557420004)
,p_page_process_id=>wwv_flow_imp.id(109358051749228420003)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(109358052226358420003)
,p_page_process_id=>wwv_flow_imp.id(109358051749228420003)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
);
wwv_flow_imp.component_end;
end;
/

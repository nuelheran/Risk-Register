prompt --application/pages/page_08889
begin
--   Manifest
--     PAGE: 08889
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
 p_id=>8889
,p_name=>'Forget Password'
,p_alias=>'FORGET-PASSWORD'
,p_step_title=>'Forget Password'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.apex-icons-fontapex .fa {',
'    align-content: center;',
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
unistr('/* Sign In button \2014 Liquid Glass gradient pill with glow (replaces the flat teal fill) */'),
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
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13785572475677437334)
,p_plug_name=>'Forgot Password'
,p_static_id=>'forgot-password'
,p_icon_css_classes=>'fa-lock-password'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357844347312419780)
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761525688582710023)
,p_button_sequence=>60
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--link:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Go back to Login Page'
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:8889,8888::'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761512517204560210)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(13785572475677437334)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_button_static_id=>'submit_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13761517575278560214)
,p_branch_name=>'Go Back to Login Page 9999'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:9999,8889::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13785574077927437341)
,p_name=>'P8889_DATE_SUBMIT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13785572475677437334)
,p_format_mask=>'DD-MON-YYYY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13785573715060437338)
,p_name=>'P8889_EMAIL'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(13785572475677437334)
,p_prompt=>'Email'
,p_placeholder=>'Enter registered email address'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_icon_css_classes=>'fa-envelope-o'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13785573587689437336)
,p_name=>'P8889_LINK'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13785572475677437334)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761507288297552178)
,p_name=>'P8889_RESET_LINK_SENT'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13785572475677437334)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761627308556224302)
,p_name=>'P8889_URL_APP'
,p_item_sequence=>60
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    APEX_UTIL.HOST_URL(NULL)',
'FROM DUAL'))
,p_item_default_type=>'SQL_QUERY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13785573673772437337)
,p_name=>'P8889_USER_NAME'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(13785572475677437334)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13761628461674237788)
,p_validation_name=>'Check Email Active'
,p_static_id=>'check-email-active'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_email NUMBER := 0;',
'    l_active NUMBER := 0;',
'    l_employee varchar2(255);',
'BEGIN',
'',
'    BEGIN',
'        SELECT COUNT(*)',
'        INTO l_email',
'        FROM XTD_USER_EMP',
'        WHERE LOWER(EMAIL) = LOWER(:P8889_EMAIL);',
'    EXCEPTION',
'        WHEN OTHERS THEN',
'            l_email := 0;',
'    END;',
'',
'    BEGIN',
'        SELECT COUNT(*)',
'        INTO l_active',
'        FROM XTD_USER_EMP',
'        WHERE LOWER(EMAIL) = LOWER(:P8889_EMAIL);',
'        --   AND (ACTIVE_STATUS = ''ACTIVE'' or ACTIVE_STATUS is null);',
'    EXCEPTION',
'        WHEN OTHERS THEN',
'            l_active := 0;',
'    END;',
'',
'    IF l_email > 0 AND l_active > 0 THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Email Account is deactivated. Info and contact us through email: cpurchasing.02@niaganusaabadi.co.id'
,p_validation_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_is_vendor boolean := false;',
'BEGIN',
'    l_is_vendor := APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => UPPER(:P8889_EMAIL),',
'                    p_role_static_id  => ''VENDOR'' );',
'',
'    IF l_is_vendor = TRUE THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_validation_condition2=>'PLSQL'
,p_validation_condition_type=>'FUNCTION_BODY'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13761628940576291953)
,p_validation_name=>'Check Email Registered'
,p_static_id=>'check-email-registered'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_count number := 0;',
'    l_has_user_any_roles boolean := false;',
'    l_result boolean := false;',
'BEGIN',
'    l_has_user_any_roles := APEX_ACL.HAS_USER_ANY_ROLES (',
'                              p_application_id => :APP_ID,',
'                              p_user_name      => UPPER(:P8889_EMAIL));',
'',
'    SELECT COUNT(*) INTO l_count FROM XTD_USER_EMP WHERE LOWER(EMAIL) = LOWER(:P8889_EMAIL);',
'',
'    IF l_count >= 1 THEN',
'        l_result := TRUE;',
'    ELSIF l_has_user_any_roles = TRUE THEN',
'        l_result := TRUE;',
'    ELSE',
'        l_result := FALSE;',
'    END IF;',
'',
'    RETURN l_result;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Email invalid. Email is not registered.'
,p_error_display_location=>'INLINE_WITH_FIELD'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13761629219979311000)
,p_validation_name=>'Waiting 5 Minutes after last Submit'
,p_static_id=>'waiting-5-minutes-after-last-submit'
,p_validation_sequence=>30
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_last_date_created TIMESTAMP;',
'BEGIN',
'    SELECT MAX(date_created)',
'    INTO v_last_date_created',
'    FROM XTD_PASSWORD_RESET_TOKEN where EMAIL = :P8889_EMAIL AND STATUS = ''REQUESTED'';',
'',
'    IF v_last_date_created IS NOT NULL AND ',
'       (SYSTIMESTAMP - v_last_date_created) < INTERVAL ''5'' MINUTE THEN',
'        RETURN FALSE;',
'    END IF;',
'',
'    RETURN TRUE;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Silahkan menunggu 5 menit dari submit terakhir. '
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761517141966560213)
,p_process_sequence=>100
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Forgot Password'
,p_static_id=>'forgot-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_token VARCHAR2(2000);',
'  l_reset_link varchar2(2000);',
'  v_email_exists NUMBER;',
'  v_placeholders VARCHAR2(4000);',
'  l_has_user_any_roles boolean := false;',
'  ',
'  ',
'BEGIN',
'  SELECT COUNT(*)',
'  INTO v_email_exists',
'  FROM XTD_USER_EMP',
'  WHERE LOWER(EMAIL) = LOWER(:P8889_EMAIL);',
'',
'  IF v_email_exists > 0 THEN',
'    v_token := DBMS_RANDOM.STRING(''U'', 20);',
'    l_has_user_any_roles := APEX_ACL.HAS_USER_ANY_ROLES (',
'                          p_application_id  => :APP_ID,',
'                          p_user_name       => UPPER(:P8889_EMAIL) );                  ',
'',
'    -- INSERT INTO RESET_PASSWORD_TOKENS (USERNAME, RESET_TOKEN, TOKEN_EXPIRY)',
'    -- VALUES (:P8889_USER_NAME, v_token, SYSDATE + INTERVAL ''1'' HOUR);',
'',
'    INSERT INTO XTD_PASSWORD_RESET_TOKEN (EMAIL, USERNAME, RESET_TOKEN, DATE_CREATED, STATUS, TOKEN_EXPIRY) VALUES',
'    (:P8889_EMAIL, :P8889_USER_NAME, v_token, SYSDATE, ''REQUESTED'', SYSDATE + INTERVAL ''1'' HOUR);',
'',
'    UPDATE XTD_USER_EMP',
'    SET RESET_TOKEN = v_token,',
'        RESET_EXPIRY = SYSDATE + (1/24)',
'    WHERE UPPER(EMAIL) = UPPER(:P8889_EMAIL);',
'',
'    l_reset_link := :P8889_URL_APP||apex_util.prepare_url(p_url => ''f?p=''',
'			     	|| :APP_ID',
'				|| '':8890:''',
'				|| :APP_SESSION',
'				|| ''::NO::P8890_TOKEN:''',
'				|| v_token',
'				|| '''');',
'',
'    v_placeholders := ''{"EMAIL": "&P8889_EMAIL.", "DATE_SUBMIT": "&P8889_DATE_SUBMIT.", "RESET_LINK": "'' || l_reset_link;',
'',
'    if l_has_user_any_roles = TRUE THEN',
'        apex_mail.send (',
'            p_template_static_id => ''RESET_PASSWORD'',',
'            p_placeholders       => v_placeholders,',
'            p_to                 => :P8889_EMAIL,',
'            p_cc                 => ''manuel.nicholas@limamail.net'',',
'            p_from               => ''notifications.meta@nusamail.net'');',
'        apex_mail.push_queue;',
'    END IF;',
'',
'    COMMIT;',
'    APEX_MAIL.PUSH_QUEUE;',
'    -- APEX_UTIL.SET_SESSION_STATE(:P8888_RESET_LINK_SENT, ''Y'');',
'  ELSE',
'    APEX_ERROR.ADD_ERROR(',
'      p_message => ''Email tidak ditemukan.'',',
'      p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'    );',
'  END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P8889_EMAIL'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'The password reset was successful and the email was sent.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35973279238926744
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761629816844320594)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Forgot Password_V1'
,p_static_id=>'forgot-password-v'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_token varchar2(2000) /*:= SYS_GUID()*/;',
'    l_reset_link varchar2(2000);',
'    v_placeholders VARCHAR2(4000);',
'    l_has_user_any_roles boolean := false;',
'BEGIN',
'',
'    v_token := DBMS_RANDOM.STRING(''U'', 20);',
'',
'    l_has_user_any_roles := APEX_ACL.HAS_USER_ANY_ROLES (',
'                          p_application_id  => :APP_ID,',
'                          p_user_name       => UPPER(:P8889_EMAIL) );                  ',
'',
'    INSERT INTO XTD_PASSWORD_RESET_TOKEN (EMAIL, RESET_TOKEN, DATE_CREATED, STATUS) VALUES',
'    (:P8889_EMAIL, v_token, SYSDATE, ''REQUESTED'');',
'',
'    l_reset_link := :P8889_URL_APP||apex_util.prepare_url(p_url => ''f?p=''',
'			     	|| :APP_ID',
'				|| '':8890:''',
'				|| :APP_SESSION',
'				|| ''::NO::P8890_TOKEN:''',
'				|| v_token',
'				|| '''');',
'',
'    v_placeholders := ''{"EMAIL": "&P8889_EMAIL.", "DATE_SUBMIT": "&P8889_DATE_SUBMIT.", "RESET_LINK": "'' || l_reset_link;',
'',
'    if l_has_user_any_roles = TRUE THEN',
'        apex_mail.send (',
'            p_template_static_id => ''RESET_PASSWORD'',',
'            p_placeholders       => v_placeholders,',
'            p_to                 => :P8889_EMAIL,',
'            p_cc                 => ''manuel.nicholas@limamail.net'',',
'            p_from               => ''notifications.meta@nusamail.net'');',
'        apex_mail.push_queue;',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Link to password reset has been sent to your registered email'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>36085954116687125
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761508346894552188)
,p_process_sequence=>110
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Forgot Password_v2'
,p_static_id=>'forgot-password-v-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_token          VARCHAR2(2000) := SYS_GUID();',
'  l_reset_link     VARCHAR2(2000);',
'  v_email_exists   NUMBER;',
'  v_placeholders   VARCHAR2(4000);',
'  l_has_user_any_roles BOOLEAN := FALSE;',
'',
'BEGIN',
'  SELECT COUNT(*)',
'  INTO v_email_exists',
'  FROM XTD_USER_EMP',
'  WHERE LOWER(EMAIL) = LOWER(:P8889_EMAIL);',
'',
'  IF v_email_exists > 0 THEN',
'',
'    l_has_user_any_roles := APEX_ACL.HAS_USER_ANY_ROLES(',
'                              p_application_id => :APP_ID,',
'                              p_user_name      => UPPER(:P8889_EMAIL));',
'',
'    INSERT INTO XTD_PASSWORD_RESET_TOKEN (EMAIL, USERNAME, RESET_TOKEN, DATE_CREATED, STATUS, TOKEN_EXPIRY)',
'    VALUES (',
'      :P8889_EMAIL,',
'      :P8889_USER_NAME,',
'      v_token,',
'      SYSDATE,',
'      ''REQUESTED'',',
'      SYSDATE + INTERVAL ''1'' HOUR',
'    );',
'',
'    UPDATE XTD_USER_EMP',
'    SET RESET_TOKEN = v_token,',
'        RESET_EXPIRY = SYSDATE + (1/24)',
'    WHERE UPPER(EMAIL) = UPPER(:P8889_EMAIL);',
'',
'    -- l_reset_link := :P8889_URL_APP||apex_util.prepare_url(p_url => ''f?p=''',
'	-- 		     	|| :APP_ID',
'	-- 			|| '':8890:''',
'	-- 			|| :APP_SESSION',
'	-- 			|| ''::NO::P8890_TOKEN:''',
'	-- 			|| v_token',
'	-- 			|| '''');',
'',
'    l_reset_link := :P8889_URL_APP || apex_util.prepare_url(p_url => ''f?p=''',
'				|| :APP_ID',
'				|| '':8890:''',
'				|| ''0::NO::P8890_TOKEN,P8890_USER_NAME:''',
'				|| v_token',
'				|| '','' || :P8889_USER_NAME',
'				|| '''');',
'',
'    v_placeholders := ''{"USER_NAME": "'' || UPPER(:P8889_EMAIL) || ''", ''',
'                    || ''"DATE_SUBMIT": "'' || TO_CHAR(SYSDATE, ''DD/MM/YYYY'') || ''", ''',
'                    || ''"RESET_LINK": "'' || l_reset_link || ''"}'';',
'',
'    IF l_has_user_any_roles = TRUE THEN',
'      apex_mail.send(',
'        p_template_static_id => ''USER_RESET_PASSWORD_2'',',
'        p_placeholders       => v_placeholders,',
'        p_to                 => :P8889_EMAIL,',
'        p_bcc                 => ''manuel.nicholas@limamail.net'',',
'        -- p_from               => ''risk.management@limamail.net''',
'        p_from               => :P0_EMAIL_FROM',
'      );',
'    END IF;',
'',
'    APEX_MAIL.PUSH_QUEUE;',
'',
'    COMMIT;',
'  ELSE',
'    APEX_ERROR.ADD_ERROR(',
'      p_message          => ''Email tidak ditemukan.'',',
'      p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'    );',
'  END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P8889_EMAIL'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'The password reset was successful requested and the email was sent.'
,p_internal_uid=>35964484166918719
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761515888613560213)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Generate Link'
,p_static_id=>'generate-link'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    LV_LINK VARCHAR2(4000);',
'  BEGIN',
'    LV_LINK := APEX_PAGE.GET_URL(',
'                                P_APPLICATION => :APP_ID,',
'                                P_PAGE        => 89,',
'                                P_SESSION     => NULL,',
'                                P_ITEMS       => ''P89_USER_NAME'',',
'                                P_VALUES      => :P8889_EMAIL',
'                                );',
'       :P8889_LINK := REPLACE(apex_mail.get_instance_url,''/ords/'','''') || LV_LINK;                            ',
'',
'  EXCEPTION',
'    WHEN OTHERS THEN NULL;',
'  END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P8889_EMAIL'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'The password reset was successful and the email was sent.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35972025885926744
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761514307583560212)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Reset Password'
,p_static_id=>'reset-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'l_reset_token   VARCHAR(2000) := SYS_GUID();',
'l_reset_link    VARCHAR(2000);',
'',
'begin',
'insert into PASSWORD_RESET_TOKEN(user_name, reset_token)',
'values(UPPER(:P8889_EMAIL_1), l_reset_token);',
'',
'l_reset_link := ''https://apex.oracle.com'' || apex_util.prepare_url(p_url => ''f?p=''',
'                                           || :APP_ID',
'                                           || '':89''',
'                                           || :APP_SESSION',
'                                           || ''::NO::P89_TOKEN''',
'                                           || l_reset_token',
'                                           || '''');',
'',
'apex_mail.send (',
'        p_to                 => :P8889_EMAIL_1,',
'        -- p_to                 => ''manuelnicholasn@gmail.com'',',
'        p_from               => ''notifications.meta@nusamail.net'',',
'        p_template_static_id => ''RESET_PASSWORD_EMPLOYEE'',',
'        p_placeholders       => ''{'' ||',
'        ''    "DATE_SUBMIT":''    || apex_json.stringify( :P8889_DATE_SUBMIT ) ||',
'        ''   ,"EMAIL":''       || apex_json.stringify( :P8889_EMAIL_1 ) ||',
'        ''   ,"RESET_LINK":''            || apex_json.stringify( l_reset_link ) ||',
'        ''}'' );',
'    COMMIT;',
'    APEX_MAIL.PUSH_QUEUE;',
'',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13761512517204560210)
,p_process_success_message=>'Reset Password request has been sent to your email.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35970444855926743
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761516703884560213)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Reset Password_1'
,p_static_id=>'reset-password-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'l_reset_token   VARCHAR(2000) := SYS_GUID();',
'',
'begin',
'insert into PASSWORD_RESET_TOKEN(user_name, reset_token)',
'values(UPPER(:P8889_EMAIL), l_reset_token);',
'',
'apex_mail.send (',
'        p_to                 => :P8889_EMAIL,',
'        -- p_to                 => ''manuelnicholasn@gmail.com'',',
'        p_from               => ''notifications.meta@nusamail.net'',',
'        p_template_static_id => ''RESET_PASSWORD_EMPLOYEE'',',
'        p_placeholders       => ''{'' ||',
'        ''    "DATE_SUBMIT":''    || apex_json.stringify( :P8889_DATE_SUBMIT ) ||',
'        ''   ,"EMAIL":''       || apex_json.stringify( :P8889_EMAIL ) ||',
'        ''}'' );',
'    COMMIT;',
'    APEX_MAIL.PUSH_QUEUE;',
'',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13761512517204560210)
,p_process_success_message=>'Reset Password request has been sent to your email.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35972841156926744
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761516351463560213)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Send Email'
,p_static_id=>'send-email'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin ',
'    apex_mail.send (',
'        -- p_to                 => :P8889_EMAIL_1,',
'        p_to                 => ''manuelnicholasn@gmail.com'',',
'        p_from               => ''notifications.meta@nusamail.net'',',
'        p_template_static_id => ''RESET_PASSWORD_EMPLOYEE'',',
'        p_placeholders       => ''{'' ||',
'        ''    "USERNAME":''    || apex_json.stringify( :P8889_USER_NAME_1 ) ||',
'        ''   ,"EMAIL":''       || apex_json.stringify( :P8889_EMAIL_1 ) ||',
'        -- ''   ,"PASSWORD":''            || apex_json.stringify( :P8889_PASSWORD ) ||',
'        ''}'' );',
'    COMMIT;',
'    APEX_MAIL.PUSH_QUEUE;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13761512517204560210)
,p_process_success_message=>'& email is sent.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35972488735926744
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761514739121560212)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SEND_EMAIL'
,p_process_name=>'Send Email Reset Password'
,p_static_id=>'send-email-reset-password'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'email_template_id', wwv_flow_imp.id(13735425224222055434),
  'from', 'notifications.meta@nusamail.net',
  'placeholder_values', '{"EMAIL":"&P8889_EMAIL_1.","DATE_SUBMIT":"&P8889_DATE_SUBMIT.","RESET_LINK":"&P8889_LINK_1."}',
  'send_immediately', 'Y',
  'to', 'manuelnicholasn@gmail.com')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13761512517204560210)
,p_process_success_message=>'Reset Password request has been sent to your email.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35970876393926743
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761515553391560213)
,p_process_sequence=>40
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set date submit for email'
,p_static_id=>'set-date-submit-for-email'
,p_process_sql_clob=>'SELECT TO_CHAR(SYSDATE, ''DD/MM/YYYY'') INTO :P8889_DATE_SUBMIT FROM DUAL;'
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>35971690663926744
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761515116515560213)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Username'
,p_static_id=>'set-username'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P8889_USER_NAME := :P8889_EMAIL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>35971253787926744
);
wwv_flow_imp.component_end;
end;
/

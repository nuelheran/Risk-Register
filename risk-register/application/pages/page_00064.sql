prompt --application/pages/page_00064
begin
--   Manifest
--     PAGE: 00064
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
 p_id=>64
,p_name=>'Forgot Password'
,p_alias=>'FORGOT-PASSWORD'
,p_step_title=>'Forgot Password'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357757685348419731)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13735263878339428258)
,p_plug_name=>'Forgot Password'
,p_static_id=>'forgot-password'
,p_icon_css_classes=>'fa-lock-password'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357844347312419780)
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13735264214079428261)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(13735263878339428258)
,p_button_name=>'Login'
,p_static_id=>'login'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--link:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Go back to Login'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13735262256844428242)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(13735263878339428258)
,p_button_name=>'Submit'
,p_static_id=>'submit'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit'
,p_button_position=>'EDIT'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13735411824043654439)
,p_branch_name=>'Go to login page 9999'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735264274586428262)
,p_name=>'P64_DATE_SUBMIT'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735263974387428259)
,p_name=>'P64_EMAIL'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13735263878339428258)
,p_prompt=>'Email'
,p_placeholder=>'Please enter registered email'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'EMAIL',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735413620756654457)
,p_name=>'P64_LINK'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735264406354428263)
,p_name=>'P64_URL_APP'
,p_item_sequence=>40
,p_item_default=>'http://leto.sonia.net:8080'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735413227697654453)
,p_name=>'P64_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13735263878339428258)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(13735413287195654454)
,p_computation_sequence=>10
,p_computation_item=>'P64_USERNAME'
,p_static_id=>'p64-username'
,p_computation_type=>'QUERY'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  SELECT USER_NAME',
'  FROM   APEX_WORKSPACE_APEX_USERS',
'  WHERE  UPPER(EMAIL) = UPPER(:P64_EMAIL);'))
,p_compute_when=>'P64_EMAIL'
,p_compute_when_type=>'ITEM_IS_NOT_NULL'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13735264078825428260)
,p_validation_name=>'Check Email is Registered'
,p_static_id=>'check-email-is-registered'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_count number := 0;',
'    l_has_user_any_roles boolean := false;',
'    l_result boolean := false; ',
'BEGIN',
'    l_has_user_any_roles := APEX_ACL.HAS_USER_ANY_ROLES (',
'                              p_application_id => :APP_ID,',
'                              p_user_name      => UPPER(:P64_EMAIL));',
'',
'    SELECT COUNT(*) INTO l_count ',
'    FROM XTD_USER_EMP WHERE LOWER(EMAIL) = LOWER(:P64_EMAIL);',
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
'    -- Debug or use the result',
'    -- DBMS_OUTPUT.PUT_LINE(''Result: '' || CASE WHEN l_result THEN ''TRUE'' ELSE ''FALSE'' END);',
'    ',
'    -- Store or use l_result as needed',
'    -- (e.g., assign to a variable or pass to another procedure)',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Email invalid. Email is not registered.'
,p_associated_item=>wwv_flow_imp.id(13735263974387428259)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13735411722883654438)
,p_validation_name=>'Waiting 5 Minutes after last Submit'
,p_static_id=>'waiting-5-minutes-after-last-submit'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_last_date_created TIMESTAMP;',
'BEGIN',
'    -- Get the date_created of the latest record',
'    SELECT MAX(date_created)',
'    INTO v_last_date_created',
'    FROM XTD_PASSWORD_RESET_TOKEN where EMAIL = :P64_EMAIL AND STATUS = ''REQUESTED'';',
'',
'    -- Check if the latest record was created less than 5 minutes ago',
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
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13735411525681654436)
,p_name=>'Disable Inspect'
,p_static_id=>'disable-inspect'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13735411621095654437)
,p_event_id=>wwv_flow_imp.id(13735411525681654436)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    '// Disable F12, Ctrl+Shift+I, Ctrl+U',
    '$(document).keydown(function (event) {',
    '    if (event.keyCode === 123) { // Prevent F12',
    '        return false;',
    '    } else if (event.ctrlKey && event.shiftKey && event.keyCode === 73) { // Prevent Ctrl+Shift+I',
    '        return false;',
    '    } else if (event.ctrlKey && event.keyCode === 85) { // Prevent Ctrl+U',
    '        return false;',
    '    }',
    '});',
    '',
    '// Disable right-click',
    '$(document).on("contextmenu", function (e) {',
    '    e.preventDefault();',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13735262392897428243)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Forgot Password'
,p_static_id=>'forgot-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_reset_token varchar2(50) := SYS_GUID();',
'    l_reset_link varchar2(2000);',
'    v_placeholders VARCHAR2(4000);',
'    l_is_admin boolean := false;',
'    l_has_user_any_roles boolean := false;',
'',
'BEGIN',
'    l_has_user_any_roles := APEX_ACL.HAS_USER_ANY_ROLES (',
'                          p_application_id  => :APP_ID,',
'                          p_user_name       => UPPER(:P64_EMAIL) );',
'',
'    l_is_admin := APEX_ACL.HAS_USER_ROLE (',
'                p_application_id  => :APP_ID,',
'                p_user_name       => UPPER(:P64_EMAIL),',
'                p_role_static_id  => ''RISK_MANAGEMENT'' );                          ',
'',
'    -- l_reset_link := :P64_URL_APP||apex_util.prepare_url(p_url => ''f?p=''',
'	-- 		     	|| :APP_ID',
'	-- 			|| '':70:''',
'	-- 			|| :APP_SESSION',
'	-- 			|| ''::NO::P70_TOKEN:''',
'	-- 			|| l_reset_token',
'	-- 			|| '''');',
'',
'    -- INSERT INTO XTD_PASSWORD_RESET_TOKEN (EMAIL, RESET_TOKEN, DATE_CREATED, STATUS, RESET_LINK) VALUES',
'    -- (:P64_EMAIL, l_reset_token, SYSDATE, ''REQUESTED'', l_reset_link);',
'',
'    v_placeholders := ''{"EMAIL": "&P64_EMAIL.", "DATE_SUBMIT": "&P64_DATE_SUBMIT.", "RESET_LINK": "'' || l_reset_link || ''"}'';',
'',
'    if l_is_admin = TRUE THEN',
'        apex_mail.send (',
'            p_template_static_id => ''RESET_PASSWORD'',',
'            p_placeholders       => v_placeholders,',
'            p_to                 => :P64_EMAIL,',
'            p_cc                 => ''manuel.nicholas@limamail.net, asmi.afdilla@limamail.net'',',
'            p_from               => ''notifications.meta@nusamail.net'');',
'        apex_mail.push_queue;',
'    END IF;',
'',
'    if l_is_admin = FALSE AND l_has_user_any_roles = TRUE THEN',
'        apex_mail.send (',
'            p_template_static_id => ''RESET_PASSWORD_EMPLOYEE'',',
'            p_placeholders       => v_placeholders,',
'            p_to                 => :P64_EMAIL,',
'            p_cc                 => ''manuel.nicholas@limamail.net, asmi.afdilla@limamail.net'',',
'            p_from               => ''notifications.meta@nusamail.net'');',
'        apex_mail.push_queue;',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'The password reset was successful and the email was sent.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>5283350604119424
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13735413695193654458)
,p_process_sequence=>10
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
'                                P_PAGE        => 70,',
'                                P_SESSION     => NULL,',
'                                P_ITEMS       => ''P70_USERNAME'',',
'                                P_VALUES      => :P64_USERNAME',
'                                );',
'       :P64_LINK := REPLACE(apex_mail.get_instance_url,''/ords/'','''') || LV_LINK;                            ',
'',
'  EXCEPTION',
'    WHEN OTHERS THEN NULL;',
'  END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P64_USERNAME'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'The password reset was successful and the email was sent.'
,p_internal_uid=>5434652900345639
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13735413798037654459)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SEND_EMAIL'
,p_process_name=>'Send Email'
,p_static_id=>'send-email'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'body_plain_text', wwv_flow_string.join(wwv_flow_t_varchar2(
    'Please follow the below link to reset your Password:',
    '',
    '&P64_LINK.')),
  'cc', 'manuel.nicholas@limamail.net, asmi.afdilla@limamail.net',
  'from', 'notifications.meta@nusamail.net',
  'send_immediately', 'Y',
  'subject', 'Reset Password',
  'to', '&P64_EMAIL.')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P64_USERNAME'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_internal_uid=>5434755744345640
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13735264465054428264)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set date submit for email'
,p_static_id=>'set-date-submit-for-email'
,p_process_sql_clob=>'SELECT SYSDATE INTO :P64_DATE_SUBMIT FROM DUAL;'
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>5285422761119445
);
wwv_flow_imp.component_end;
end;
/

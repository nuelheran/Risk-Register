prompt --application/pages/page_00093
begin
--   Manifest
--     PAGE: 00093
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
 p_id=>93
,p_name=>'Forgot Password'
,p_alias=>'FORGOT-PASSWORD1'
,p_step_title=>'Forgot Password'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357757685348419731)
,p_page_template_options=>'#DEFAULT#:t-LoginPage--bg1'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13817010948862889162)
,p_plug_name=>'Captcha'
,p_static_id=>'captcha'
,p_parent_plug_id=>wwv_flow_imp.id(13841750874727289037)
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13841750874727289037)
,p_plug_name=>'Forgot Password'
,p_static_id=>'forgot-password'
,p_icon_css_classes=>'fa-lock-password'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357844347312419780)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761619134459217166)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(13841750874727289037)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--link:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Go to Login'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761618737925217166)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13841750874727289037)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch:t-Button--gapTop'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit'
,p_button_position=>'EDIT'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13761624972092217203)
,p_branch_name=>'Go to login page 9999'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13841355567308899902)
,p_name=>'P93_DATE_SUBMIT'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13841752290162289052)
,p_name=>'P93_EMAIL'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13841750874727289037)
,p_prompt=>'Email'
,p_placeholder=>'Please enter registered email'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'EMAIL',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13817012925691889181)
,p_name=>'P93_NEW'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13817010948862889162)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'PLUGIN_ANGOOTI.CAPTCHA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13843989615489826491)
,p_name=>'P93_URL_APP'
,p_item_sequence=>40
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
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13761621824173217182)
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
'        FROM XTD_USER_VENDOR',
'        WHERE LOWER(EMAIL) = LOWER(:P93_EMAIL);',
'    EXCEPTION',
'        WHEN OTHERS THEN',
'            -- Log or handle the exception',
'            l_email := 0;  -- Default to 0 on error',
'            -- Optionally log the error or raise a user-defined exception',
'    END;',
'',
'    -- Check if the email exists in the XTD_VENDOR table and has ACTIVE_STATUS ''ACTIVE''',
'    BEGIN',
'        SELECT COUNT(*)',
'        INTO l_active',
'        FROM XTD_VENDOR',
'        WHERE LOWER(EMAIL) = LOWER(:P93_EMAIL)',
'          AND (ACTIVE_STATUS = ''ACTIVE'' or ACTIVE_STATUS is null);',
'    EXCEPTION',
'        WHEN OTHERS THEN',
'            -- Log or handle the exception',
'            l_active := 0;  -- Default to 0 on error',
'            -- Optionally log the error or raise a user-defined exception',
'    END;',
'',
'    -- Return TRUE if both conditions are met',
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
'                    p_user_name       => UPPER(:P93_EMAIL),',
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
,p_associated_item=>wwv_flow_imp.id(13841752290162289052)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13761621409879217181)
,p_validation_name=>'Check Email Registered'
,p_static_id=>'check-email-registered'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_count number := 0;',
'    l_has_user_any_roles boolean := false;',
'    l_result boolean := false; -- To store the final result',
'BEGIN',
'    -- Check if the user has any roles',
'    l_has_user_any_roles := APEX_ACL.HAS_USER_ANY_ROLES (',
'                              p_application_id => :APP_ID,',
'                              p_user_name      => UPPER(:P93_EMAIL));',
'',
'    -- Check if the user exists in the XTD_USER_VENDOR table',
'    SELECT COUNT(*) INTO l_count FROM XTD_USER_VENDOR WHERE LOWER(EMAIL) = LOWER(:P93_EMAIL);',
'',
'    -- Determine the result based on conditions',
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
,p_associated_item=>wwv_flow_imp.id(13841752290162289052)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13761622224943217182)
,p_validation_name=>'Waiting 5 Minutes after last Submit'
,p_static_id=>'waiting-5-minutes-after-last-submit'
,p_validation_sequence=>30
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_last_date_created TIMESTAMP;',
'BEGIN',
'    -- Get the date_created of the latest record',
'    SELECT MAX(date_created)',
'    INTO v_last_date_created',
'    FROM XTD_PASSWORD_RESET_TOKEN where EMAIL = :P93_EMAIL AND STATUS = ''REQUESTED'';',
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
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13761623984529217201)
,p_name=>'Disable Inspect'
,p_static_id=>'disable-inspect'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13761624480867217202)
,p_event_id=>wwv_flow_imp.id(13761623984529217201)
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
 p_id=>wwv_flow_imp.id(13761622863925217183)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Forgot Password'
,p_static_id=>'forgot-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_reset_token varchar2(50) := SYS_GUID();',
'    l_reset_link varchar2(2000);',
'    v_placeholders VARCHAR2(4000);',
'    l_is_vendor boolean := false;',
'    l_has_user_any_roles boolean := false;',
'BEGIN',
'',
'    l_has_user_any_roles := APEX_ACL.HAS_USER_ANY_ROLES (',
'                          p_application_id  => :APP_ID,',
'                          p_user_name       => UPPER(:P93_EMAIL) );',
'',
'    l_is_vendor := APEX_ACL.HAS_USER_ROLE (',
'                p_application_id  => :APP_ID,',
'                p_user_name       => UPPER(:P93_EMAIL),',
'                p_role_static_id  => ''VENDOR'' );                          ',
'',
'    INSERT INTO XTD_PASSWORD_RESET_TOKEN (EMAIL, RESET_TOKEN, DATE_CREATED, STATUS) VALUES',
'    (:P93_EMAIL, l_reset_token, SYSDATE, ''REQUESTED'');',
'',
'    l_reset_link := :P93_URL_APP||apex_util.prepare_url(p_url => ''f?p=''',
'			     	|| :APP_ID',
'				|| '':103:''',
'				|| :APP_SESSION',
'				|| ''::NO::P103_TOKEN:''',
'				|| l_reset_token',
'				|| '''');',
'',
'    v_placeholders := ''{"EMAIL": "&P93_EMAIL.", "DATE_SUBMIT": "&P93_DATE_SUBMIT.", "RESET_LINK": "'' || l_reset_link || ''", "COMPANY_SENDER": "&P0_APP_COMPANY."}'';',
'',
'    if l_is_vendor = TRUE THEN',
'        apex_mail.send (',
'            p_template_static_id => ''RESET_PASSWORD'',',
'            p_placeholders       => v_placeholders,',
'            p_to                 => ''yeremia.ndaumanu@nojorono.com'',',
'            p_cc                 => ''asmi.afdilla@limamail.net, yeremia.ndaumanu@limamail.net'',',
'            p_from               => :P0_EMAIL_FROM);',
'        apex_mail.push_queue;',
'    END IF;',
'',
'    if l_is_vendor = FALSE AND l_has_user_any_roles = TRUE THEN',
'        apex_mail.send (',
'            p_template_static_id => ''RESET_PASSWORD_EMPLOYEE'',',
'            p_placeholders       => v_placeholders,',
'            p_to                 => ''yeremia.ndaumanu@nojorono.com'',',
'            p_cc                 => ''asmi.afdilla@limamail.net, yeremia.ndaumanu@limamail.net'',',
'            p_from               => :P0_EMAIL_FROM);',
'        apex_mail.push_queue;',
'    END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Link to password reset has been sent to your registered email'
,p_internal_uid=>36079001197583714
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761623329043217183)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SEND_EMAIL'
,p_process_name=>'Send Reset Email'
,p_static_id=>'send-reset-email'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'cc', 'asmi.afdilla@limamail.net, yeremia.ndaumanu@limamail.net',
  'email_template_id', wwv_flow_imp.id(13761623381136217197),
  'from', '&P0_EMAIL_FROM.',
  'placeholder_values', '{"COMPANY_SENDER":"&P0_APP_COMPANY.","EMAIL":"&P93_EMAIL.","DATE_SUBMIT":"&P93_DATE_SUBMIT."}',
  'send_immediately', 'Y',
  'to', 'asmi.afdilla@limamail.net')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13761618737925217166)
,p_internal_uid=>36079466315583714
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761622475349217183)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set date submit for email'
,p_static_id=>'set-date-submit-for-email'
,p_process_sql_clob=>'SELECT SYSDATE INTO :P93_DATE_SUBMIT FROM DUAL;'
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>36078612621583714
);
wwv_flow_imp.component_end;
end;
/

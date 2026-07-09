prompt --application/pages/page_00094
begin
--   Manifest
--     PAGE: 00094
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
 p_id=>94
,p_name=>'Reset Password'
,p_alias=>'RESET-PASSWORD3'
,p_step_title=>'Reset Password'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357757685348419731)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13844033362208427981)
,p_plug_name=>'Go to Login'
,p_static_id=>'go-to-login'
,p_icon_css_classes=>'fa-warning'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--warning'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P94_TOKEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13882381346071726237)
,p_plug_name=>'Reset Password'
,p_static_id=>'reset-password'
,p_icon_css_classes=>'fa-lock-password'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357844347312419780)
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P94_TOKEN AND STATUS = ''REQUESTED'''
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13844033186104427979)
,p_plug_name=>'Reset Password Success'
,p_static_id=>'reset-password-success'
,p_icon_css_classes=>'fa-check-circle'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--success'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P94_TOKEN AND STATUS = ''SUCCESS'''
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13844033620382427983)
,p_plug_name=>'Token Invalid'
,p_static_id=>'token-invalid'
,p_icon_css_classes=>'fa-info-circle'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--warning'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>60
,p_plug_grid_column_css_classes=>'u-textCenter'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'Your reset token has been invalid'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P94_TOKEN AND STATUS = ''INVALID'''
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761664493266818675)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13844033186104427979)
,p_button_name=>'GO_TO_LOGIN'
,p_static_id=>'go-to-login'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_image_alt=>'Go to Login'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761665294162818678)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13844033362208427981)
,p_button_name=>'GO_TO_LOGIN_1'
,p_static_id=>'go-to-login-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_image_alt=>'Go to Login!'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761666128077818678)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(13844033620382427983)
,p_button_name=>'GO_TO_LOGIN_1_1'
,p_static_id=>'go-to-login-3'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_image_alt=>'Go to Login'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761667349368818679)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(13882381346071726237)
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
 p_id=>wwv_flow_imp.id(13761666879000818679)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13882381346071726237)
,p_button_name=>'RESET_PASSWORD'
,p_static_id=>'reset-password'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Reset Password'
,p_button_position=>'EDIT'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13761670855995818688)
,p_branch_name=>'Go to login page 9999'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13844036374500427988)
,p_name=>'P94_CONFIRM_PASSWORD'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13882381346071726237)
,p_prompt=>'Confirm Password'
,p_placeholder=>'Please enter confirm password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13881989883699337168)
,p_name=>'P94_DATE_SUBMIT'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13882386568378726283)
,p_name=>'P94_NEW_PASSWORD'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13882381346071726237)
,p_prompt=>'New Password'
,p_placeholder=>'Please enter new password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13844037588764427999)
,p_name=>'P94_TOKEN'
,p_item_sequence=>20
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13761669188462818687)
,p_validation_name=>'Check Password confirm'
,p_static_id=>'check-password-confirm'
,p_validation_sequence=>10
,p_validation=>':P94_NEW_PASSWORD = :P94_CONFIRM_PASSWORD'
,p_validation2=>'PLSQL'
,p_validation_type=>'EXPRESSION'
,p_error_message=>'Password tidak sama.'
,p_associated_item=>wwv_flow_imp.id(13844036374500427988)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761669911540818687)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Forgot Password'
,p_static_id=>'forgot-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_email             varchar2(100);',
'    l_workspace_id      number;',
'BEGIN',
'',
'    SELECT EMAIL INTO l_email FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P94_TOKEN AND STATUS = ''REQUESTED'';',
'',
'    -- APEX_UTIL.RESET_PASSWORD (',
'    -- p_user_name  => upper(l_email),',
'    -- p_new_password => :P94_NEW_PASSWORD,',
'    -- p_change_password_on_first_use => FALSE);',
'',
'    APX_PRISM_VENDOR_MGMT_PKG.forgot_password_vendor_job(l_email, :P94_NEW_PASSWORD);',
'',
'    UPDATE XTD_PASSWORD_RESET_TOKEN',
'    SET STATUS = ''SUCCESS''',
'    WHERE RESET_TOKEN = :P94_TOKEN;',
'',
'    UPDATE XTD_PASSWORD_RESET_TOKEN',
'    SET STATUS = ''INVALID''',
'    WHERE EMAIL = l_email AND STATUS = ''REQUESTED'';',
'    ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'SUCCESS RESET PASSWORD'
,p_internal_uid=>36126048813185218
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761670300009818687)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SEND_EMAIL'
,p_process_name=>'Send Reset Email'
,p_static_id=>'send-reset-email'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'cc', 'asmi.afdilla@limamail.net, yeremia.ndaumanu@limamail.net',
  'email_template_id', wwv_flow_imp.id(13761623381136217197),
  'from', '&P0_EMAIL_FROM.',
  'placeholder_values', '{"COMPANY_SENDER":"&P0_APP_COMPANY.","EMAIL":"&P94_EMAIL.","DATE_SUBMIT":"&P94_DATE_SUBMIT."}',
  'send_immediately', 'Y',
  'to', 'asmi.afdilla@limamail.net')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13761666879000818679)
,p_process_success_message=>' & NOTIFIED PRISMA ADMIN'
,p_internal_uid=>36126437282185218
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761669520268818687)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set date submit for email'
,p_static_id=>'set-date-submit-for-email'
,p_process_sql_clob=>'SELECT SYSDATE INTO :P94_DATE_SUBMIT FROM DUAL;'
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>36125657541185218
);
wwv_flow_imp.component_end;
end;
/

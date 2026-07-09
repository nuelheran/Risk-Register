prompt --application/pages/page_08001
begin
--   Manifest
--     PAGE: 08001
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
 p_id=>8001
,p_name=>'Reset Password'
,p_alias=>'RESET-PASSWORD2'
,p_step_title=>'Reset Password'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357757685348419731)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13749605566000510606)
,p_plug_name=>'Reset Password'
,p_static_id=>'reset-password'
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
 p_id=>wwv_flow_imp.id(13749605774455510608)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(13749605566000510606)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13760748318399202672)
,p_branch_name=>'Redirected to Page 87'
,p_branch_action=>'f?p=&APP_ID.:87:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(13749605774455510608)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13749605692072510607)
,p_name=>'P8001_EMAIL'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13749605566000510606)
,p_prompt=>'Email'
,p_placeholder=>'Enter your registered email'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13749606656205510616)
,p_name=>'P8001_LINK'
,p_item_sequence=>40
,p_prompt=>'Link'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13749606024139510610)
,p_name=>'P8001_USER_NAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13749605566000510606)
,p_prompt=>'User Name'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_computation(
 p_id=>wwv_flow_imp.id(13749606105935510611)
,p_computation_sequence=>10
,p_computation_item=>'P8001_USER_NAME'
,p_static_id=>'p8001-user-name'
,p_computation_type=>'QUERY'
,p_computation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT USER_NAME',
'FROM   APEX_WORKSPACE_APEX_USERS',
'WHERE  UPPER(EMAIL) = UPPER(:P8001_EMAIL);'))
,p_compute_when=>'P8001_EMAIL'
,p_compute_when_type=>'ITEM_IS_NOT_NULL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13749606706997510617)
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
'                                P_PAGE        => 8002,',
'                                P_SESSION     => NULL,',
'                                P_ITEMS       => ''P8002_USER_NAME'',',
'                                P_VALUES      => :P8001_USER_NAME',
'                                );',
'       :P8001_LINK := REPLACE(apex_mail.get_instance_url,''/ords/'','''') || LV_LINK;                            ',
'',
'  EXCEPTION',
'    WHEN OTHERS THEN NULL;',
'  END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P8001_USER_NAME'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_internal_uid=>24062844269877148
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13749606788180510618)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SEND_EMAIL'
,p_process_name=>'Send Email'
,p_static_id=>'send-email'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'body_plain_text', wwv_flow_string.join(wwv_flow_t_varchar2(
    'Please follow the below link to reset your Password: ',
    '&P8001_LINK.')),
  'cc', 'manuel.nicholas@limamail.net',
  'from', 'notifications.meta@nusamail.net',
  'send_immediately', 'Y',
  'subject', 'Reset Password',
  'to', '&P8001_EMAIL.')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13749605774455510608)
,p_process_when=>'P8001_USER_NAME'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'Reset Password request has been sent to your email.'
,p_internal_uid=>24062925452877149
);
wwv_flow_imp.component_end;
end;
/

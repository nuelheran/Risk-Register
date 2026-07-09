prompt --application/pages/page_08002
begin
--   Manifest
--     PAGE: 08002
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
 p_id=>8002
,p_name=>'New Password'
,p_alias=>'NEW-PASSWORD1'
,p_step_title=>'New Password'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357757685348419731)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13749606179416510612)
,p_plug_name=>'Enter New Password'
,p_static_id=>'enter-new-password'
,p_icon_css_classes=>'fa-lock-password'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357844347312419780)
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13749606408152510614)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(13749606179416510612)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13760748217945202671)
,p_branch_name=>'Redirected  to Page 87'
,p_branch_action=>'f?p=&APP_ID.:87:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(13749606408152510614)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13749606894328510619)
,p_name=>'P8002_DISP_USER'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13749606179416510612)
,p_prompt=>'User'
,p_source=>'P8002_USER_NAME'
,p_source_type=>'ITEM'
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
 p_id=>wwv_flow_imp.id(13749606362506510613)
,p_name=>'P8002_PASSWORD'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13749606179416510612)
,p_prompt=>'Password'
,p_placeholder=>'Enter new password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13749606512884510615)
,p_name=>'P8002_USER_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13749606179416510612)
,p_prompt=>'User Name'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_protection_level=>'B'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760748125824202670)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Reset Password'
,p_static_id=>'reset-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'    APEX_UTIL.RESET_PASSWORD(P_USER_NAME => UPPER(:P8002_USER_NAME),',
'                             P_OLD_PASSWORD => NULL,',
'                             P_NEW_PASSWORD => :P8002_PASSWORD,',
'                             P_CHANGE_PASSWORD_ON_FIRST_USE => FALSE',
'                            );',
'',
'  EXCEPTION',
'    WHEN OTHERS THEN NULL;',
'  END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13749606408152510614)
,p_process_when=>'P8002_USER_NAME'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'Your password has been reset successfully.'
,p_internal_uid=>35204263096569201
);
wwv_flow_imp.component_end;
end;
/

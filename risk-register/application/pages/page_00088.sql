prompt --application/pages/page_00088
begin
--   Manifest
--     PAGE: 00088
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
 p_id=>88
,p_name=>'Reset Password'
,p_alias=>'RESET-PASSWORD1'
,p_step_title=>'Reset Password'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357757685348419731)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13749604411649510594)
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
 p_id=>wwv_flow_imp.id(13749604856115510598)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(13749604411649510594)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13749604293366510593)
,p_branch_name=>'Go Back to Login Page'
,p_branch_action=>'f?p=&APP_ID.:8888:&SESSION.::&DEBUG.:8888,88::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13749605047899510600)
,p_name=>'P88_DATE_SUBMIT'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13749604411649510594)
,p_format_mask=>'DD-MON-YYYY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13749604685032510597)
,p_name=>'P88_EMAIL'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(13749604411649510594)
,p_prompt=>'Email'
,p_placeholder=>'Enter registered email address'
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
 p_id=>wwv_flow_imp.id(13749604557661510595)
,p_name=>'P88_LINK'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13749604411649510594)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13749604643744510596)
,p_name=>'P88_USER_NAME'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13749604411649510594)
,p_prompt=>'P88_USER_NAME_1'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_template_options=>'#DEFAULT#'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13759999486930923431)
,p_process_sequence=>20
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
'                                P_VALUES      => :P88_EMAIL',
'                                );',
'       :P88_LINK := REPLACE(apex_mail.get_instance_url,''/ords/'','''') || LV_LINK;                            ',
'',
'  EXCEPTION',
'    WHEN OTHERS THEN NULL;',
'  END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P88_EMAIL'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'The password reset was successful and the email was sent.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>34455624203289962
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760751679441202706)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Generate Link_1'
,p_static_id=>'generate-link-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    LV_LINK VARCHAR2(4000);',
'  BEGIN',
'    LV_LINK := APEX_PAGE.GET_URL(',
'                                P_APPLICATION => :APP_ID,',
'                                P_PAGE        => 89,',
'                                P_SESSION     => NULL,',
'                                P_ITEMS       => ''P89_USER_NAME'',',
'                                P_VALUES      => :P88_EMAIL',
'                                );',
'       :P88_LINK := REPLACE(apex_mail.get_instance_url,''/ords/'','''') || LV_LINK;                            ',
'',
'  EXCEPTION',
'    WHEN OTHERS THEN NULL;',
'  END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P88_EMAIL'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'The password reset was successful and the email was sent.'
,p_internal_uid=>35207816713569237
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13749604932890510599)
,p_process_sequence=>40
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
'values(UPPER(:P88_EMAIL_1), l_reset_token);',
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
'        p_to                 => :P88_EMAIL_1,',
'        -- p_to                 => ''manuelnicholasn@gmail.com'',',
'        p_from               => ''notifications.meta@nusamail.net'',',
'        p_template_static_id => ''RESET_PASSWORD_EMPLOYEE'',',
'        p_placeholders       => ''{'' ||',
'        ''    "DATE_SUBMIT":''    || apex_json.stringify( :P88_DATE_SUBMIT ) ||',
'        ''   ,"EMAIL":''       || apex_json.stringify( :P88_EMAIL_1 ) ||',
'        ''   ,"RESET_LINK":''            || apex_json.stringify( l_reset_link ) ||',
'        ''}'' );',
'    COMMIT;',
'    APEX_MAIL.PUSH_QUEUE;',
'',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13749604856115510598)
,p_process_success_message=>'Reset Password request has been sent to your email.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>24061070162877130
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760748443100202673)
,p_process_sequence=>50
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
'values(UPPER(:P88_EMAIL), l_reset_token);',
'',
'apex_mail.send (',
'        p_to                 => :P88_EMAIL,',
'        -- p_to                 => ''manuelnicholasn@gmail.com'',',
'        p_from               => ''notifications.meta@nusamail.net'',',
'        p_template_static_id => ''RESET_PASSWORD_EMPLOYEE'',',
'        p_placeholders       => ''{'' ||',
'        ''    "DATE_SUBMIT":''    || apex_json.stringify( :P88_DATE_SUBMIT ) ||',
'        ''   ,"EMAIL":''       || apex_json.stringify( :P88_EMAIL ) ||',
'        ''}'' );',
'    COMMIT;',
'    APEX_MAIL.PUSH_QUEUE;',
'',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13749604856115510598)
,p_process_success_message=>'Reset Password request has been sent to your email.'
,p_internal_uid=>35204580372569204
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760051796398145386)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Send Email'
,p_static_id=>'send-email'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin ',
'    apex_mail.send (',
'        -- p_to                 => :P88_EMAIL_1,',
'        p_to                 => ''manuelnicholasn@gmail.com'',',
'        p_from               => ''notifications.meta@nusamail.net'',',
'        p_template_static_id => ''RESET_PASSWORD_EMPLOYEE'',',
'        p_placeholders       => ''{'' ||',
'        ''    "USERNAME":''    || apex_json.stringify( :P88_USER_NAME_1 ) ||',
'        ''   ,"EMAIL":''       || apex_json.stringify( :P88_EMAIL_1 ) ||',
'        -- ''   ,"PASSWORD":''            || apex_json.stringify( :P88_PASSWORD ) ||',
'        ''}'' );',
'    COMMIT;',
'    APEX_MAIL.PUSH_QUEUE;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13749604856115510598)
,p_process_success_message=>'& email is sent.'
,p_internal_uid=>34507933670511917
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13749605262087510602)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SEND_EMAIL'
,p_process_name=>'Send Email Reset Password'
,p_static_id=>'send-email-reset-password'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'email_template_id', wwv_flow_imp.id(13735425224222055434),
  'from', 'notifications.meta@nusamail.net',
  'placeholder_values', '{"EMAIL":"&P88_EMAIL_1.","DATE_SUBMIT":"&P88_DATE_SUBMIT.","RESET_LINK":"&P88_LINK_1."}',
  'send_immediately', 'Y',
  'to', 'manuelnicholasn@gmail.com')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13749604856115510598)
,p_process_success_message=>'Reset Password request has been sent to your email.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>24061399359877133
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13759995546021701760)
,p_process_sequence=>40
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set date submit for email'
,p_static_id=>'set-date-submit-for-email'
,p_process_sql_clob=>'SELECT TO_CHAR(SYSDATE, ''DD/MM/YYYY'') INTO :P88_DATE_SUBMIT FROM DUAL;'
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>34451683294068291
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13749605287898510603)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Username'
,p_static_id=>'set-username'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P88_USER_NAME_1 := :P88_EMAIL_1;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>24061425170877134
);
wwv_flow_imp.component_end;
end;
/

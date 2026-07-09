prompt --application/pages/page_00070
begin
--   Manifest
--     PAGE: 00070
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
 p_id=>70
,p_name=>'Reset Password'
,p_alias=>'RESET-PASSWORD'
,p_step_title=>'Reset Password'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function viewPassword1()',
'{',
'  var passwordInput = document.getElementById(''P70_NEW_PASSWORD'');',
'  var passStatus = document.getElementById(''pass-status1'');',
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
'function viewPassword2()',
'{',
'  var passwordInput = document.getElementById(''P70_CONFIRM_PASSWORD'');',
'  var passStatus = document.getElementById(''pass-status2'');',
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
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.t-Form-itemText {',
'    margin-right: -6px;',
'}',
'',
'.field-icon {',
'    right : 30px;',
'    margin-left: -5px;',
'    margin-right: -5px;',
'    margin-top: 4px;',
'    position: relative;',
'    z-index: 2; ',
'}',
'',
'#P70_DISP_USER_DISPLAY{',
'    border: none;',
'}'))
,p_step_template=>wwv_flow_imp.id(109357757685348419731)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13735410759475654429)
,p_plug_name=>'Go to Login'
,p_static_id=>'go-to-login'
,p_icon_css_classes=>'fa-warning'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--warning'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>90
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P70_TOKEN'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13735265021903428269)
,p_plug_name=>'Reset Password'
,p_static_id=>'reset-password'
,p_icon_css_classes=>'fa-lock-password'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357844347312419780)
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13735410497699654426)
,p_plug_name=>'Reset Password Success'
,p_static_id=>'reset-password-success'
,p_icon_css_classes=>'fa-check-circle'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--success'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P70_TOKEN AND STATUS = ''SUCCESS'''
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13735410893014654430)
,p_plug_name=>'Token Invalid'
,p_static_id=>'token-invalid'
,p_icon_css_classes=>'fa-info-circle'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--warning'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>100
,p_plug_grid_column_css_classes=>'u-textCenter'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'Your reset token is no longer valid.'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P70_TOKEN AND STATUS = ''INVALID'''
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13735410706084654428)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13735410497699654426)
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
 p_id=>wwv_flow_imp.id(13735411080387654432)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13735410759475654429)
,p_button_name=>'GO_TO_LOGIN_2'
,p_static_id=>'go-to-login-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_image_alt=>'Go to Login'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13735410981071654431)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13735410893014654430)
,p_button_name=>'GO_TO_LOGIN_3'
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
 p_id=>wwv_flow_imp.id(13735410320201654424)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(13735265021903428269)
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
 p_id=>wwv_flow_imp.id(13735410164532654423)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(13735265021903428269)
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
 p_id=>wwv_flow_imp.id(13735411433346654435)
,p_branch_name=>'Go to login page 9999'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735410140755654422)
,p_name=>'P70_CONFIRM_PASSWORD'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13735265021903428269)
,p_prompt=>'Confirm Password'
,p_placeholder=>'Confirm your new password'
,p_post_element_text=>'<i id="pass-status2" class="fa fa-eye field-icon" aria-hidden="true" onClick="viewPassword2()"></i>'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_icon_css_classes=>'fa-lock-password'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735264933085428268)
,p_name=>'P70_DATE_SUBMIT'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735414773409654469)
,p_name=>'P70_DISP_USER'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13735265021903428269)
,p_prompt=>'<b> Username </b>'
,p_source=>'P70_USERNAME'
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
 p_id=>wwv_flow_imp.id(13735409970023654421)
,p_name=>'P70_NEW_PASSWORD'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13735265021903428269)
,p_prompt=>'New Password'
,p_placeholder=>'Enter your new password'
,p_post_element_text=>'<i id="pass-status1" class="fa fa-eye field-icon" aria-hidden="true" onClick="viewPassword1()"></i>'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_icon_css_classes=>'fa-lock-password'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735264748534428267)
,p_name=>'P70_TOKEN'
,p_item_sequence=>40
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735413384487654455)
,p_name=>'P70_USERNAME'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(13735265021903428269)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'B'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13735411214570654433)
,p_validation_name=>'Check Password Confirm'
,p_static_id=>'check-password-confirm'
,p_validation_sequence=>10
,p_validation=>':P70_NEW_PASSWORD = :P70_CONFIRM_PASSWORD'
,p_validation2=>'PLSQL'
,p_validation_type=>'EXPRESSION'
,p_error_message=>'Password does not match.'
,p_associated_item=>wwv_flow_imp.id(13735410140755654422)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13735411243454654434)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Forgot Password'
,p_static_id=>'forgot-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- DECLARE',
'--     l_email varchar2(100);',
'-- BEGIN',
'--     -- Ambil email berdasarkan token',
'--     BEGIN',
'--         SELECT EMAIL INTO l_email ',
'--         FROM XTD_PASSWORD_RESET_TOKEN ',
'--         WHERE RESET_TOKEN = :P70_TOKEN ',
'--           AND STATUS = ''REQUESTED'';',
'--     EXCEPTION',
'--         WHEN NO_DATA_FOUND THEN',
'--             APEX_ERROR.ADD_ERROR (',
'--                 p_message => ''Invalid or expired reset token.'',',
'--                 p_display_location => apex_error.c_inline_in_notification);',
'--             RETURN;',
'--         WHEN OTHERS THEN',
'--             APEX_ERROR.ADD_ERROR (',
'--                 p_message => SQLERRM,',
'--                 p_display_location => apex_error.c_inline_in_notification);',
'--             RETURN;',
'--     END;',
'',
'--     -- Reset password menggunakan APEX_UTIL',
'--     BEGIN',
'--         APEX_UTIL.RESET_PASSWORD (',
'--             p_user_name  => upper(l_email),',
'--             p_new_password => :P70_NEW_PASSWORD,',
'--             p_change_password_on_first_use => FALSE);',
'--     EXCEPTION',
'--         WHEN OTHERS THEN',
'--             APEX_ERROR.ADD_ERROR (',
'--                 p_message => ''Failed to reset password. Please contact support.'',',
'--                 p_display_location => apex_error.c_inline_in_notification);',
'--             RETURN;',
'--     END;',
'',
'--     -- Update status token menjadi SUCCESS',
'--     UPDATE XTD_PASSWORD_RESET_TOKEN',
'--     SET STATUS = ''SUCCESS''',
'--     WHERE RESET_TOKEN = :P70_TOKEN;',
'',
'--     -- Update semua token yang masih REQUESTED untuk email ini menjadi INVALID',
'--     UPDATE XTD_PASSWORD_RESET_TOKEN',
'--     SET STATUS = ''INVALID''',
'--     WHERE EMAIL = l_email ',
'--       AND STATUS = ''REQUESTED'';',
'',
'-- END;',
'',
'',
'DECLARE',
'    l_email varchar2(100);',
'BEGIN',
'',
'    SELECT EMAIL INTO l_email FROM XTD_PASSWORD_RESET_TOKEN ',
'    WHERE RESET_TOKEN = :P70_TOKEN ',
'    AND STATUS = ''REQUESTED''',
'    AND ID = (SELECT MAX(ID) FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P70_TOKEN AND STATUS = ''REQUESTED'')',
'    ORDER BY ID ;',
'',
'    APEX_UTIL.RESET_PASSWORD (',
'    p_user_name  => upper(l_email),',
'    p_new_password => :P70_NEW_PASSWORD,',
'    p_change_password_on_first_use => FALSE);',
'',
'    UPDATE XTD_PASSWORD_RESET_TOKEN',
'    SET STATUS = ''SUCCESS''',
'    WHERE RESET_TOKEN = :P70_TOKEN',
'    AND ID = (SELECT MAX(ID) FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P70_TOKEN AND STATUS = ''REQUESTED'');',
'',
'    UPDATE XTD_PASSWORD_RESET_TOKEN',
'    SET STATUS = ''INVALID''',
'    WHERE EMAIL = l_email ',
'    AND STATUS = ''REQUESTED'';',
'COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Reset password success.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>5432201161345615
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13735414611333654467)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Reset Password'
,p_static_id=>'reset-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'    -- APEX_UTIL.RESET_PASSWORD(P_USER_NAME => UPPER(:P70_USERNAME),',
'    --                          P_NEW_PASSWORD => :P70_NEW_PASSWORD,',
'    --                          P_CHANGE_PASSWORD_ON_FIRST_USE => FALSE',
'    --                         );',
'',
'    APEX_UTIL.RESET_PASSWORD (',
'    p_user_name  => UPPER(:P70_USERNAME),',
'    p_new_password => :P70_NEW_PASSWORD,',
'    p_change_password_on_first_use => FALSE);',
'',
'-- --   EXCEPTION',
'--     WHEN OTHERS THEN NULL;',
'  END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P70_USERNAME'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'Your password has been reset successfully.'
,p_internal_uid=>5435569040345648
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13735411863558654440)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set date submit for email'
,p_static_id=>'set-date-submit-for-email'
,p_process_sql_clob=>'SELECT SYSDATE INTO :P70_DATE_SUBMIT FROM DUAL;'
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>5432821265345621
);
wwv_flow_imp.component_end;
end;
/

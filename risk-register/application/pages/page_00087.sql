prompt --application/pages/page_00087
begin
--   Manifest
--     PAGE: 00087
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
 p_id=>87
,p_name=>'Login Page'
,p_alias=>'LOGIN-PAGE'
,p_step_title=>'Login Page'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function viewPassword()',
'{',
'  var passwordInput = document.getElementById(''P87_PASSWORD'');',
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
'}'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'body{',
'  background-image: url(''#APP_FILES#PRITHADEVI-login-background.png?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'');',
'  background-position: center;',
'  background-repeat: no-repeat; ',
'  background-size: cover;',
'}',
'',
'.t-Login-logo {',
'    background-image: url(''#APP_FILES#Gold Exclusive Royal Luxury Hotel Logo.png''); ',
'    background-repeat: no-repeat; ',
'    background-size: cover;',
'    width: 200px;',
'    height: 120px;',
'}',
'',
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
'#login-button {',
'    background-color: #346464;',
'}'))
,p_step_template=>wwv_flow_imp.id(109357757685348419731)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109392208652149024997)
,p_plug_name=>'PRITHADEVI'
,p_static_id=>'prithadevi'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357844347312419780)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13749602532197510575)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(109392208652149024997)
,p_button_name=>'FORGOT_PASSWORD'
,p_static_id=>'forgot-password'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--link'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Forgot Password?'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:88:&SESSION.::&DEBUG.:::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13749605950729510609)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(109392208652149024997)
,p_button_name=>'FORGOT_PASSWORD_1'
,p_static_id=>'forgot-password-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--link'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Forgot Password?'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:8001:&SESSION.::&DEBUG.:::'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13759705671946238483)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109392208652149024997)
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
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109392210577182025013)
,p_name=>'P87_PASSWORD'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109392208652149024997)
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
 p_id=>wwv_flow_imp.id(109392211323881025014)
,p_name=>'P87_PERSISTENT_AUTH'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109392208652149024997)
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
 p_id=>wwv_flow_imp.id(109392210999505025014)
,p_name=>'P87_REMEMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109392208652149024997)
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
 p_id=>wwv_flow_imp.id(109392210178144025013)
,p_name=>'P87_USERNAME'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109392208652149024997)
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
 p_id=>wwv_flow_imp.id(13759711175707238500)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>34167312979605031
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760748526711202674)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Custom Login Procedure'
,p_static_id=>'custom-login-procedure'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    custom_login(UPPER(:P87_USERNAME), :P87_PASSWORD);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35204663983569205
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13759710778011238500)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P87_USERNAME := apex_authentication.get_login_username_cookie;',
':P87_REMEMBER := case when :P87_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>34166915283605031
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13759707508906238497)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>34163646178605028
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(13759708525917238499)
,p_page_process_id=>wwv_flow_imp.id(13759707508906238497)
,p_page_id=>87
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P87_PASSWORD'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(13759709021414238500)
,p_page_process_id=>wwv_flow_imp.id(13759707508906238497)
,p_page_id=>87
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'ITEM'
,p_value=>'P87_PERSISTENT_AUTH'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(13759708039029238499)
,p_page_process_id=>wwv_flow_imp.id(13759707508906238497)
,p_page_id=>87
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P87_USERNAME'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760748915498202678)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login_1'
,p_static_id=>'login-2'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'standalone_method', 'CUSTOM_LOGIN',
  'type', 'PLSQL_PROCEDURE_FUNCTION')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35205052770569209
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(13760749834341202687)
,p_page_process_id=>wwv_flow_imp.id(13760748915498202678)
,p_page_id=>87
,p_name=>'p_password_1'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>20
,p_value_type=>'ITEM'
,p_value=>'P87_PASSWORD'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(13760749741140202686)
,p_page_process_id=>wwv_flow_imp.id(13760748915498202678)
,p_page_id=>87
,p_name=>'p_username_1'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>10
,p_value_type=>'ITEM'
,p_value=>'P87_USERNAME'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760750112214202690)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Login Process'
,p_static_id=>'login-process'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_is_authenticated BOOLEAN;',
'BEGIN',
'    v_is_authenticated := auth_pkg.authenticate_user(:P87_USERNAME, :P87_PASSWORD);',
'',
'    IF v_is_authenticated THEN',
'        auth_pkg.set_auth_cookie(:P87_USERNAME);',
'',
'        APEX_UTIL.REDIRECT_URL(''f?p=&APP_ID.:1:&SESSION.'');',
'    ELSE',
'        RAISE_APPLICATION_ERROR(-20001, ''Username atau password salah.'');',
'    END IF;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE_APPLICATION_ERROR(-20001, ''Terjadi kesalahan, silakan coba lagi.'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>35206249486569221
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760750919108202698)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Persistent Auth '
,p_static_id=>'set-persistent-auth'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    IF :P87_PERSISTENT_AUTH = ''Y'' THEN',
'        owa_cookie.send(',
'            name    => ''REMEMBER_ME_COOKIE'',',
'            value   => :P87_USERNAME || '':'' || :P87_PASSWORD,',
'            expires => sysdate + 30',
'        );',
'    ELSE',
'        owa_cookie.send(',
'            name    => ''REMEMBER_ME_COOKIE'',',
'            value   => NULL,',
'            expires => sysdate - 1',
'        );',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>35207056380569229
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760750809932202697)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Username Cookie 2'
,p_static_id=>'set-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    owa_cookie.send(',
'        name    => ''USERNAME_COOKIE'',',
'        value   => :P87_USERNAME,',
'        expires => sysdate + 30',
'    );',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>35206947204569228
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13759709376509238500)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie-2'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>34165513781605031
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(13759710384422238500)
,p_page_process_id=>wwv_flow_imp.id(13759709376509238500)
,p_page_id=>87
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P87_REMEMBER'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(13759709956203238500)
,p_page_process_id=>wwv_flow_imp.id(13759709376509238500)
,p_page_id=>87
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P87_USERNAME )'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13760748627315202675)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie_1'
,p_static_id=>'set-username-cookie-3'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'standalone_method', 'CUSTOM_LOGIN',
  'type', 'PLSQL_PROCEDURE_FUNCTION')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35204764587569206
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(13760749997189202689)
,p_page_process_id=>wwv_flow_imp.id(13760748627315202675)
,p_page_id=>87
,p_name=>'p_password_1'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>20
,p_value_type=>'ITEM'
,p_value=>'P87_PASSWORD'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(13760749885631202688)
,p_page_process_id=>wwv_flow_imp.id(13760748627315202675)
,p_page_id=>87
,p_name=>'p_username_1'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>10
,p_value_type=>'ITEM'
,p_value=>'P87_USERNAME'
);
wwv_flow_imp.component_end;
end;
/

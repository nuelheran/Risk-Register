prompt --application/pages/page_08890
begin
--   Manifest
--     PAGE: 08890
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
 p_id=>8890
,p_name=>'Reset New Password'
,p_alias=>'RESET-NEW-PASSWORD'
,p_step_title=>'Reset New Password'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function viewPassword()',
'{',
'  var passwordInput = document.getElementById(''P8890_NEW_PASSWORD'');',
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
'function viewPassword2()',
'{',
'  var passwordInput = document.getElementById(''P8890_CONFIRM_PASSWORD'');',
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
'#submit_button {',
'    background-color: #346464; ',
'    color: #033131; ',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'    transition: background-color 0.3s ease, color 0.3s ease;',
'}',
'',
'#submit_button .t-Button-label {',
'    transform: scale(1);',
'    transition: transform 0.3s ease, color 0.3s ease;',
'}',
'',
'#submit_button:hover {',
'    background-color: #2d4d4d;',
'}',
'',
'#submit_button:hover .t-Button-label {',
'    transform: scale(0.85);',
'    color: #f0f0f0;',
'}'))
,p_step_template=>wwv_flow_imp.id(109357757685348419731)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13880694396193057122)
,p_plug_name=>'Go to Login'
,p_static_id=>'go-to-login'
,p_icon_css_classes=>'fa-warning'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--warning'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>70
,p_plug_grid_column_css_classes=>'u-textCenter'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'Reset Password Token not found.'
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'P8890_TOKEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13761508407868552189)
,p_plug_name=>'&P8890_USER_NAME.'
,p_static_id=>'p8890-user-name'
,p_parent_plug_id=>wwv_flow_imp.id(13785577576935441896)
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--styleB'
,p_plug_template=>wwv_flow_imp.id(109357790027224419750)
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XTD_USER_EMP'
,p_query_where=>'username = :P8890_USER_NAME'
,p_include_rowid_column=>false
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>':P8890_USER_NAME IS NOT NULL'
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(13761508540106552190)
,p_region_id=>wwv_flow_imp.id(13761508407868552189)
,p_layout_type=>'ROW'
,p_card_css_classes=>'a-CardView--noUI'
,p_title_adv_formatting=>false
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'EMAIL'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'INITIALS'
,p_icon_class_column_name=>'EMAIL'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109394522696591216542)
,p_plug_name=>'&P8890_USER_NAME.'
,p_static_id=>'p8890-user-name-2'
,p_parent_plug_id=>wwv_flow_imp.id(13785577576935441896)
,p_region_template_options=>'#DEFAULT#:t-HeroRegion--hideIcon'
,p_plug_template=>wwv_flow_imp.id(109357816229449419764)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13785577576935441896)
,p_plug_name=>'Reset Password'
,p_static_id=>'reset-password'
,p_icon_css_classes=>'fa-lock-password'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357844347312419780)
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P8890_TOKEN AND STATUS = ''REQUESTED'''
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13880693518816052825)
,p_plug_name=>'Reset Password Success'
,p_static_id=>'reset-password-success'
,p_icon_css_classes=>'fa-check-circle'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--success'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>60
,p_plug_grid_column_css_classes=>'u-textCenter'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'The password has been successfully reset.'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P8890_TOKEN AND STATUS = ''SUCCESS'''
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13880695416227059087)
,p_plug_name=>'Token Invalid'
,p_static_id=>'token-invalid'
,p_icon_css_classes=>'fa-info-circle'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--warning'
,p_plug_template=>wwv_flow_imp.id(109357777768585419743)
,p_plug_display_sequence=>80
,p_plug_grid_column_css_classes=>'u-textCenter'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'Your reset token has been invalid.'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>'SELECT 1 FROM XTD_PASSWORD_RESET_TOKEN WHERE RESET_TOKEN = :P8890_TOKEN AND STATUS = ''INVALID'''
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761508718773552192)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(13785577576935441896)
,p_button_name=>'BACK_TO_LOGIN_PAGE'
,p_static_id=>'back-to-login-page'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--link:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Back to Login Page'
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13762204498808258324)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13880693518816052825)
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
 p_id=>wwv_flow_imp.id(13762205243881262610)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13880694396193057122)
,p_button_name=>'GO_TO_LOGIN_1'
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
 p_id=>wwv_flow_imp.id(13762205929374264573)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(13880695416227059087)
,p_button_name=>'GO_TO_LOGIN_1_1'
,p_static_id=>'go-to-login-3'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--primary:t-Button--iconRight'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_image_alt=>'Go to Login!'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::'
,p_icon_css_classes=>'fa-arrow-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13761518904305564784)
,p_button_sequence=>90
,p_button_plug_id=>wwv_flow_imp.id(13785577576935441896)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_button_static_id=>'submit_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--large:t-Button--stretch'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Reset Password'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13761520910515564785)
,p_branch_name=>'Go to Login Page 9999'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761507614212552181)
,p_name=>'P8890_CONFIRM_PASSWORD'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(13785577576935441896)
,p_prompt=>'Confirm Password'
,p_placeholder=>'Confirm your new password '
,p_post_element_text=>'<i id="pass-status2" class="fa fa-eye field-icon" aria-hidden="true" onClick="viewPassword2()"></i>'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761508152738552186)
,p_name=>'P8890_DATE_SUBMIT'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13785579405200441904)
,p_name=>'P8890_DISP_USERNAME'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13785577576935441896)
,p_source=>'P8890_USER_NAME'
,p_source_type=>'ITEM'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13785578781606441898)
,p_name=>'P8890_NEW_PASSWORD'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(13785577576935441896)
,p_prompt=>'New Password'
,p_placeholder=>'Enter your new password '
,p_post_element_text=>'<i id="pass-status" class="fa fa-eye field-icon" aria-hidden="true" onClick="viewPassword()"></i>'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_tag_attributes=>'autocomplete="current-password"'
,p_field_template=>wwv_flow_imp.id(109357919985797419827)
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--xlarge'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761507526708552180)
,p_name=>'P8890_TOKEN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13785577576935441896)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761508657776552191)
,p_name=>'P8890_URL_APP'
,p_item_sequence=>40
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    APEX_UTIL.HOST_URL(NULL)',
'FROM DUAL'))
,p_item_default_type=>'SQL_QUERY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13785578978167441900)
,p_name=>'P8890_USER_NAME'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(13785577576935441896)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'B'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13761507845172552183)
,p_name=>'Fetch Token'
,p_static_id=>'fetch-token'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13761507925124552184)
,p_event_id=>wwv_flow_imp.id(13761507845172552183)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P8890_TOKEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_expression', 'new URLSearchParams(window.location.search).get(''TOKEN'')',
  'suppress_change_event', 'N',
  'type', 'JAVASCRIPT_EXPRESSION')).to_clob
,p_wait_for_result=>'Y'
,p_server_condition_type=>'EXPRESSION'
,p_server_condition_expr1=>':RESET_SUCCESS = ''Y'''
,p_server_condition_expr2=>'PLSQL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761676649382010383)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Forgot Password'
,p_static_id=>'forgot-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_email             VARCHAR2(100);',
'    l_workspace_id      NUMBER;',
'    l_login_link     VARCHAR2(2000);',
'    v_placeholders   VARCHAR2(4000);',
'    ',
'BEGIN',
'    SELECT EMAIL ',
'    INTO l_email ',
'    FROM XTD_PASSWORD_RESET_TOKEN ',
'    WHERE RESET_TOKEN = :P8890_TOKEN ',
'      AND STATUS = ''REQUESTED'';',
'',
'    APX_PRITHADEVI_MGMT_PKG.forgot_password_job(l_email, :P8890_NEW_PASSWORD);',
'',
'    IF :P8890_NEW_PASSWORD != :P8890_CONFIRM_PASSWORD THEN',
'        APEX_ERROR.ADD_ERROR(',
'            p_message => ''Password dan konfirmasi password tidak cocok.'',',
'            p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'        RETURN;',
'    END IF;',
'',
'    UPDATE XTD_PASSWORD_RESET_TOKEN',
'    SET STATUS = ''SUCCESS''',
'    WHERE RESET_TOKEN = :P8890_TOKEN;',
'',
'    UPDATE XTD_PASSWORD_RESET_TOKEN',
'    SET STATUS = ''INVALID''',
'    WHERE EMAIL = l_email ',
'      AND STATUS = ''REQUESTED'';',
'',
'    l_login_link := :P8890_URL_APP || apex_util.prepare_url(p_url => ''f?p=''',
'				|| :APP_ID',
'				|| '':9999:''',
'				|| :APP_SESSION',
'				|| ''::NO::P9999_USERNAME:''',
'                || :l_email',
'				|| '''');',
'    ',
'    v_placeholders := ''{"USER_NAME": "'' || UPPER(:P8890_USER_NAME) || ''", ''',
'                    || ''"DATE_SUBMIT": "'' || TO_CHAR(SYSDATE, ''DD/MM/YYYY'') || ''", ''',
'                    || ''"LOGIN_LINK": "'' || l_login_link || ''"}'';',
'    ',
'    apex_mail.send(',
'        p_template_static_id => ''USER_RESET_PASSWORD_SUCCESS'',',
'        p_placeholders       => v_placeholders,',
'        p_to                 => l_email,',
'        p_cc                 => ''manuel.nicholas@limamail.net'',',
'        -- p_from               => ''risk.management@limamail.net''',
'        p_from               => :P0_EMAIL_FROM',
'    );',
'',
'    COMMIT;',
'',
'    APEX_MAIL.PUSH_QUEUE;',
'    ',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        APEX_ERROR.ADD_ERROR(',
'            p_message => ''Terjadi kesalahan saat memproses permintaan Anda. Silakan coba lagi.'',',
'            p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Reset Password berhasil!'
,p_internal_uid=>36132786654376914
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761507694682552182)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Reset New Password'
,p_static_id=>'reset-new-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_user_id NUMBER;',
'  v_hashed_password VARCHAR2(200);',
'  v_raw_password RAW(2000);',
'  v_hashed_raw RAW(16);',
'BEGIN',
'  SELECT ID',
'  INTO v_user_id',
'  FROM XTD_USER_EMP',
'  WHERE RESET_TOKEN = :P8890_TOKEN',
'    AND RESET_EXPIRY > SYSDATE;',
'',
'  IF :P8890_NEW_PASSWORD != :P8890_CONFIRM_PASSWORD THEN',
'    APEX_ERROR.ADD_ERROR(',
'      p_message => ''Password dan konfirmasi password tidak cocok.'',',
'      p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'    );',
'    RETURN;',
'  END IF;',
'',
'--   v_hashed_password := STANDARD_HASH(:P8890_NEW_PASSWORD, ''SHA256'');',
'  v_raw_password := UTL_I18N.STRING_TO_RAW(:P8890_NEW_PASSWORD, ''AL32UTF8'');',
'',
'  DBMS_OBFUSCATION_TOOLKIT.MD5(',
'    input => v_raw_password,',
'    checksum => v_hashed_raw',
'  );',
'',
'  v_hashed_password := RAWTOHEX(v_hashed_raw);',
'',
'  UPDATE XTD_USER_EMP',
'  SET PASSWORD = v_hashed_password,',
'      RESET_TOKEN = NULL,',
'      RESET_EXPIRY = NULL',
'  WHERE ID = v_user_id;',
'',
'  COMMIT;',
'',
'  APEX_UTIL.SET_SESSION_STATE(''RESET_SUCCESS'', ''Y'');',
'  APEX_UTIL.REDIRECT_URL(''f?p=APP_ID:LOGIN_PAGE:APP_SESSION'');',
'EXCEPTION',
'  WHEN NO_DATA_FOUND THEN',
'    APEX_ERROR.ADD_ERROR(',
'      p_message => ''Token tidak valid atau sudah kadaluwarsa.'',',
'      p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'    );',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35963831954918713
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761520366566564785)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Reset Password'
,p_static_id=>'reset-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'',
'    APEX_UTIL.RESET_PASSWORD(P_USER_NAME => UPPER(:P8890_USER_NAME),',
'                             P_OLD_PASSWORD => NULL,',
'                             P_NEW_PASSWORD => :P8890_NEW_PASSWORD,',
'                             P_CHANGE_PASSWORD_ON_FIRST_USE => FALSE',
'                            );',
'',
'  EXCEPTION',
'    WHEN OTHERS THEN NULL;',
'  END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'P8890_USER_NAME'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_process_success_message=>'Your password has been reset successfully.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>35976503838931316
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13761675086743856317)
,p_process_sequence=>30
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set date submit for email'
,p_static_id=>'set-date-submit-for-email'
,p_process_sql_clob=>'SELECT TO_CHAR(SYSDATE, ''DD/MM/YYYY'') INTO :P8890_DATE_SUBMIT FROM DUAL;'
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>36131224016222848
);
wwv_flow_imp.component_end;
end;
/

prompt --application/pages/page_00000
begin
--   Manifest
--     PAGE: 00000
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
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(114690053538672851014)
,p_plug_name=>'Modes'
,p_static_id=>'modes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(114690053716405851015)
,p_name=>'P0_DARKMODE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(114690053538672851014)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.theme_style_id',
'  FROM apex_application_theme_styles s, apex_application_themes t',
' WHERE s.application_id = t.application_id and',
'       s.theme_number = t.theme_number and',
'       s.application_id = :app_id and',
'       s.name = ''Dark'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_display_when=>'P0_DARKMODE'
,p_display_when_type=>'ITEM_IS_NULL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761508198834552187)
,p_name=>'P0_EMAIL_FROM'
,p_item_sequence=>40
,p_item_default=>'notifications.meta@nusamail.net'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(114690053776668851016)
,p_name=>'P0_LIGHTMODE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(114690053538672851014)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.theme_style_id',
'  FROM apex_application_theme_styles s, apex_application_themes t',
' WHERE s.application_id = t.application_id and',
'       s.theme_number = t.theme_number and',
'       s.application_id = :app_id and',
'       s.name = ''Light'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_display_when=>'P0_LIGHTMODE'
,p_display_when_type=>'ITEM_IS_NULL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735264673986428266)
,p_name=>'P0_LOGIN_LINK'
,p_item_sequence=>30
,p_item_default=>'http://leto.sonia.net:8080/ords/r/prithadevi/prithadevi101/login'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(114690053878598851017)
,p_name=>'Dark Mode'
,p_static_id=>'dark-mode'
,p_event_sequence=>10
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'#dark'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(114690054008439851018)
,p_event_id=>wwv_flow_imp.id(114690053878598851017)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_submit', 'P0_DARKMODE',
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'DECLARE',
    '   VthemeNumber number;',
    'BEGIN',
    '   select distinct t.theme_number into VthemeNumber',
    '   from apex_application_theme_styles s, apex_application_themes t',
    '   where s.application_id = t.application_id and s.application_id = :app_id;',
    '   apex_theme.set_user_style(p_application_id => :app_id, ',
    '                             p_user =>  :app_user, ',
    '                             p_theme_number => VthemeNumber, ',
    '                             p_id => :P0_DARKMODE);',
    'END;')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(114690054040929851019)
,p_event_id=>wwv_flow_imp.id(114690053878598851017)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(120476296221856102670)
,p_name=>'Light Mode'
,p_static_id=>'light-mode'
,p_event_sequence=>20
,p_triggering_element_type=>'JQUERY_SELECTOR'
,p_triggering_element=>'#light'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(120476296288147102671)
,p_event_id=>wwv_flow_imp.id(120476296221856102670)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_submit', 'P0_LIGHTMODE',
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'DECLARE',
    '   VthemeNumber number;',
    'BEGIN',
    '   select distinct t.theme_number into VthemeNumber',
    '   from apex_application_theme_styles s, apex_application_themes t',
    '   where s.application_id = t.application_id and s.application_id = :app_id;',
    '   apex_theme.set_user_style(p_application_id => :app_id, ',
    '                             p_user =>  :app_user, ',
    '                             p_theme_number => VthemeNumber, ',
    '                             p_id => :P0_LIGHTMODE);',
    'END;')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(120476296338841102672)
,p_event_id=>wwv_flow_imp.id(120476296221856102670)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_processing', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/

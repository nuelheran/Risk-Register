prompt --application/pages/page_00025
begin
--   Manifest
--     PAGE: 00025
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
 p_id=>25
,p_name=>'Risk Register Admin'
,p_alias=>'RISK-REGISTER1'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Register'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(109358040736619419983)
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109434793792153874981)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109391324898715514099)
,p_plug_name=>'KPI'
,p_static_id=>'kpi'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- select d.ID,',
'--        d.RISK_ID,',
'--        c.COMPANY_NAME as COMPANY,',
'--        d.PERIOD,',
'--        p.DIRECTORATE as DIRECTORATE,',
'--        a.DIVISION as DIVISION,',
'--        b.DEPARTMENT as RISK_OWNER,',
'--        d.RISK_CATEGORY,',
'--        d.RISK_DESCRIPTION,',
'--        d.KPI_ID,',
'--        d.KPI,',
'--        d.KPI_ACTIVITY,',
'--        d.CREATED_DATE,',
'--        d.CREATED_BY,',
'--        d.UPDATED_DATE,',
'--        d.UPDATED_BY',
'-- from XTD_PRTDV_DEPT_KPI d',
'-- LEFT JOIN xtd_prtdv_company c ON d.company = c.id',
'-- LEFT JOIN xtd_prtdv_directorate p ON d.company = p.id',
'-- LEFT JOIN xtd_prtdv_division a ON d.division = a.id',
'-- LEFT JOIN xtd_prtdv_department b ON d.risk_owner = b.id',
'',
'select ID,',
'       RISK_ID,',
'       COMPANY_ID,',
'       DIRECTORATE_ID,',
'       DIVISION_ID,',
'       DEPARTMENT_ID,',
'       COMPANY,',
'       PERIOD,',
'       DIRECTORATE,',
'       DIVISION,',
'       RISK_OWNER,',
'       RISK_CATEGORY,',
'       INHERENT_LOSS_EVENT,',
'       RISK_DESCRIPTION,',
'       KPI_ID,',
'       KPI,',
'       KPI_ACTIVITY,',
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY,',
'       STATUS',
'from XTD_PRTDV_DEPT_KPI '))
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'' )',
'OR APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'' )'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109366462414252611408)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109434793792153874981)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109366460862732611406)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109434793792153874981)
,p_button_name=>'Create'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_confirm_message=>'Apakah informasi yang Anda berikan sudah benar?'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109366461591540611407)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109434793792153874981)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P25_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109366461993862611408)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109434793792153874981)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P25_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109364937789077457989)
,p_name=>'P25_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'Company'
,p_placeholder=>'--Please select company--'
,p_source=>'COMPANY'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select company_name',
'-- , id',
'from xtd_prtdv_company'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select company--'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391341318172514137)
,p_name=>'P25_COMPANY_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'COMPANY_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391342826970514152)
,p_name=>'P25_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391342659958514151)
,p_name=>'P25_CREATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391341558600514140)
,p_name=>'P25_DEPARTMENT_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'DEPARTMENT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109364938014420457991)
,p_name=>'P25_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'Directorate'
,p_placeholder=>'--Please select directorate--'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select directorate ',
'-- , id',
'from xtd_prtdv_directorate',
'where company = :P25_COMPANY'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select directorate--'
,p_lov_cascade_parent_items=>'P25_COMPANY'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391341392027514138)
,p_name=>'P25_DIRECTORATE_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'DIRECTORATE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109364938169681457992)
,p_name=>'P25_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'Division'
,p_placeholder=>'--Please select division--'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select division',
'-- , id',
'from xtd_prtdv_division',
'where directorate = :P25_DIRECTORATE',
'and company = :P25_COMPANY'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select division--'
,p_lov_cascade_parent_items=>'P25_COMPANY,P25_DIRECTORATE'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391341480273514139)
,p_name=>'P25_DIVISION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'DIVISION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391341114299514135)
,p_name=>'P25_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109369827919387492590)
,p_name=>'P25_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'Risk/Loss Event/Issue'
,p_placeholder=>'--Please select risk/loss event/issue--'
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select INHERENT_LOSS_EVENT',
'from XTD_PRTDV_CATEGORIES',
'-- where PERIOD = ''2025''',
'where PERIOD = NVL(',
'    (SELECT MAX(PERIOD) ',
'     FROM XTD_PRTDV_CATEGORIES ',
'     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'    EXTRACT(YEAR FROM SYSDATE) - 1',
')',
'order by ID;'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_cMaxlength=>32767
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391342492344514149)
,p_name=>'P25_KPI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'KPI'
,p_source=>'KPI'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391342606735514150)
,p_name=>'P25_KPI_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'Activity'
,p_source=>'KPI_ACTIVITY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391342417825514148)
,p_name=>'P25_KPI_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'KPI_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109364937908726457990)
,p_name=>'P25_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'Period'
,p_placeholder=>'--Please select period--'
,p_source=>'PERIOD'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    ''Q'' || level || ''-'' || EXTRACT(YEAR FROM SYSDATE) as d,',
'    ''Q'' || level || ''-'' || EXTRACT(YEAR FROM SYSDATE) as r',
'FROM DUAL ',
'CONNECT BY level <= 4;'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select period--'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391342238157514146)
,p_name=>'P25_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'RISK_CATEGORY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109364938294955457994)
,p_name=>'P25_RISK_DESCRIPTION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'Risk/Loss Event/Issue'
,p_source=>'RISK_DESCRIPTION'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select RISK_DESCRIPTION',
'from XTD_PRTDV_CATEGORIES;'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_cMaxlength=>32767
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391341203120514136)
,p_name=>'P25_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'<b> Risk ID </b>'
,p_source=>'RISK_ID'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109364938217317457993)
,p_name=>'P25_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_prompt=>'Department'
,p_placeholder=>'--Please select department--'
,p_source=>'RISK_OWNER'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select department',
'-- , id',
'from xtd_prtdv_deptlist',
'where ',
'company = :P25_COMPANY and ',
'directorate = :P25_DIRECTORATE',
'and division = :P25_DIVISION;'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select department--'
,p_lov_cascade_parent_items=>'P25_DIRECTORATE,P25_DIVISION,P25_COMPANY'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378955257121615864)
,p_name=>'P25_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'STATUS'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391342949844514154)
,p_name=>'P25_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109391342913822514153)
,p_name=>'P25_UPDATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_item_source_plug_id=>wwv_flow_imp.id(109391324898715514099)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109366485621718611435)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109366462414252611408)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109366486142021611436)
,p_event_id=>wwv_flow_imp.id(109366485621718611435)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109369829053357492601)
,p_name=>'Set Value Risk ID & Category'
,p_static_id=>'set-value-risk-id-category'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P25_INHERENT_LOSS_EVENT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109369829094973492602)
,p_event_id=>wwv_flow_imp.id(109369829053357492601)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P25_RISK_ID,P25_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P25_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P25_INHERENT_LOSS_EVENT',
    '-- and PERIOD = ''2025''',
    'and PERIOD = NVL(',
    '    (SELECT MAX(PERIOD) ',
    '     FROM XTD_PRTDV_CATEGORIES ',
    '     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
    '    EXTRACT(YEAR FROM SYSDATE) - 1',
    ');')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366477604870611428)
,p_process_sequence=>100
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109366460862732611406)
,p_process_when=>'Create,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>27485818295274068
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366478480206611429)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET COMP ID'
,p_static_id=>'get-comp-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P25_COMPANY_ID',
'FROM XTD_PRTDV_COMPANY',
'WHERE 1=1 ',
'AND COMPANY_NAME = :P25_COMPANY;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109366460862732611406)
,p_internal_uid=>27486693631274069
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366479599291611430)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DEPT ID'
,p_static_id=>'get-dept-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P25_DEPARTMENT_ID',
'FROM XTD_PRTDV_DEPTLIST',
'WHERE 1=1',
'AND DIRECTORATE = :P25_DIRECTORATE',
'AND DIVISION = :P25_DIVISION',
'AND DEPARTMENT = :P25_RISK_OWNER',
'AND COMPANY = :P25_COMPANY; --added 17/01/2025'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109366460862732611406)
,p_internal_uid=>27487812716274070
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366478830349611429)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DIR ID'
,p_static_id=>'get-dir-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P25_DIRECTORATE_ID',
'FROM XTD_PRTDV_DIRECTORATE',
'WHERE 1=1',
'AND COMPANY = :P25_COMPANY',
'AND DIRECTORATE = :P25_DIRECTORATE;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109366460862732611406)
,p_internal_uid=>27487043774274069
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366479188986611430)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DIV ID'
,p_static_id=>'get-div-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P25_DIVISION_ID',
'FROM XTD_PRTDV_DIVISION',
'WHERE 1=1',
'and DIRECTORATE = :P25_DIRECTORATE',
'AND DIVISION = :P25_DIVISION',
'AND COMPANY = :P25_COMPANY; --added 17/01/2025'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109366460862732611406)
,p_internal_uid=>27487402411274070
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109378955101326615863)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET STATUS'
,p_static_id=>'get-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT STATUS ',
'INTO :P25_STATUS',
'FROM XTD_PRTDV_STATUS',
'WHERE 1=1 ',
'AND ID = 1;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109366460862732611406)
,p_internal_uid=>39963314751278503
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364938490785457996)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109391324898715514099)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form KPI'
,p_static_id=>'initialize-form-kpi'
,p_internal_uid=>25946704210120636
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366460268962611404)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109391324898715514099)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form KPI'
,p_static_id=>'process-form-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109366460862732611406)
,p_internal_uid=>27468482387274044
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366481673219611431)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Company Non-Admin'
,p_static_id=>'set-company-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select COMPANY_NAME ',
'  into :P25_COMPANY',
'  from XTD_PRTDV_COMPANY',
'  where COMPANY_NAME = (SELECT company FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P25_COMPANY := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>27489886644274071
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366482855699611432)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Department Non-Admin'
,p_static_id=>'set-department-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DEPARTMENT ',
'  into :P25_RISK_OWNER',
'  from XTD_PRTDV_DEPARTMENT',
'  where DEPARTMENT = (SELECT department FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P25_RISK_OWNER := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>27491069124274072
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366482028220611432)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Directorate Non-Admin'
,p_static_id=>'set-directorate-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DIRECTORATE',
'  into :P25_DIRECTORATE',
'  from XTD_PRTDV_DIRECTORATE',
'  where DIRECTORATE = (SELECT directorate FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P25_DIRECTORATE := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>27490241645274072
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366482457712611432)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Division Non-Admin'
,p_static_id=>'set-division-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DIVISION',
'  into :P25_DIVISION',
'  from XTD_PRTDV_DIVISION',
'  where DIVISION = (SELECT division FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'--   and ID = (SELECT DIVISION_ID FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P25_DIVISION := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>27490671137274072
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109366478020057611429)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk Description'
,p_static_id=>'set-value-based-on-risk-description'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P25_RISK_ID, :P25_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where risk_description = :P25_RISK_DESCRIPTION;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109366460862732611406)
,p_process_success_message=>'Berhasil &'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>27486233482274069
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109369828001467492591)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk/Loss Event/Issue'
,p_static_id=>'set-value-based-on-risk-loss-event-issue'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P25_RISK_ID, :P25_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where inherent_loss_event = :P25_INHERENT_LOSS_EVENT',
'    -- and period = ''2025''',
'    and PERIOD = NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    )',
'    ;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109366460862732611406)
,p_process_success_message=>'Berhasil &'
,p_internal_uid=>30836214892155231
);
wwv_flow_imp.component_end;
end;
/

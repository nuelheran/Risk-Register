prompt --application/pages/page_00043
begin
--   Manifest
--     PAGE: 00043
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
 p_id=>43
,p_name=>'Risk Register Admin (Edit)'
,p_alias=>'RISK-REGISTER-ADMIN-EDIT'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Register Admin (Edit)'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109377762361916699380)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357861984244419791)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(109357746248383419721)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>wwv_flow_imp.id(109357924295601419830)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109473548353745236967)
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
 p_id=>wwv_flow_imp.id(109430079460306876085)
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
'       STATUS,',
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
'       UPDATED_BY',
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
'',
'OR APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'' )'))
,p_plug_display_when_cond2=>'PLSQL'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109377748175938699357)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109473548353745236967)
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
 p_id=>wwv_flow_imp.id(109377747326123699356)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109473548353745236967)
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
,p_button_condition=>'P43_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109377747692886699356)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109473548353745236967)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P43_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109403694907134819993)
,p_name=>'P43_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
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
 p_id=>wwv_flow_imp.id(109430098436229876141)
,p_name=>'P43_COMPANY_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'COMPANY_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109430099945027876156)
,p_name=>'P43_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109430099778015876155)
,p_name=>'P43_CREATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109430098676657876144)
,p_name=>'P43_DEPARTMENT_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'DEPARTMENT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109403695132477819995)
,p_name=>'P43_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_prompt=>'Directorate'
,p_placeholder=>'--Please select directorate--'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select directorate ',
'-- , id',
'from xtd_prtdv_directorate',
'where company = :P43_COMPANY'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select directorate--'
,p_lov_cascade_parent_items=>'P43_COMPANY'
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
 p_id=>wwv_flow_imp.id(109430098510084876142)
,p_name=>'P43_DIRECTORATE_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'DIRECTORATE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109403695287738819996)
,p_name=>'P43_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_prompt=>'Division'
,p_placeholder=>'--Please select division--'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select division',
'-- , id',
'from xtd_prtdv_division',
'where directorate = :P43_DIRECTORATE',
'and company = :P43_COMPANY'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select division--'
,p_lov_cascade_parent_items=>'P43_COMPANY,P43_DIRECTORATE'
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
 p_id=>wwv_flow_imp.id(109430098598330876143)
,p_name=>'P43_DIVISION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'DIVISION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109430098232356876139)
,p_name=>'P43_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109408585037444854594)
,p_name=>'P43_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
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
 p_id=>wwv_flow_imp.id(109430099610401876153)
,p_name=>'P43_KPI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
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
 p_id=>wwv_flow_imp.id(109430099724792876154)
,p_name=>'P43_KPI_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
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
 p_id=>wwv_flow_imp.id(109430099535882876152)
,p_name=>'P43_KPI_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'KPI_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109403695026783819994)
,p_name=>'P43_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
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
 p_id=>wwv_flow_imp.id(109430099356214876150)
,p_name=>'P43_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_prompt=>'<b> Category </b>'
,p_source=>'RISK_CATEGORY'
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
 p_id=>wwv_flow_imp.id(109403695413012819998)
,p_name=>'P43_RISK_DESCRIPTION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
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
 p_id=>wwv_flow_imp.id(109430098321177876140)
,p_name=>'P43_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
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
 p_id=>wwv_flow_imp.id(109403695335374819997)
,p_name=>'P43_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_prompt=>'Department'
,p_placeholder=>'--Please select department--'
,p_source=>'RISK_OWNER'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select department',
'-- , id',
'from xtd_prtdv_deptlist',
'where company = :P43_COMPANY',
'and directorate = :P43_DIRECTORATE',
'and division = :P43_DIVISION'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select department--'
,p_lov_cascade_parent_items=>'P43_DIRECTORATE,P43_DIVISION,P43_COMPANY'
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
 p_id=>wwv_flow_imp.id(112720408536538815792)
,p_name=>'P43_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select status',
'from xtd_prtdv_status',
'order by ID'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_cMaxlength=>200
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
 p_id=>wwv_flow_imp.id(109430100067901876158)
,p_name=>'P43_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109430100031879876157)
,p_name=>'P43_UPDATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_item_source_plug_id=>wwv_flow_imp.id(109430079460306876085)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109377768390428699391)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109377748175938699357)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377768983960699392)
,p_event_id=>wwv_flow_imp.id(109377768390428699391)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109377767563148699390)
,p_name=>'Set Value Risk ID & Category'
,p_static_id=>'set-value-risk-id-category'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P43_INHERENT_LOSS_EVENT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377768052006699391)
,p_event_id=>wwv_flow_imp.id(109377767563148699390)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P43_RISK_ID,P43_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P43_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P43_INHERENT_LOSS_EVENT',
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
 p_id=>wwv_flow_imp.id(109377763113845699385)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'Create,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>38771327270362025
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733495951430378591)
,p_process_sequence=>90
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Risk '
,p_static_id=>'delete-risk'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPT_KPI XPDK',
'    WHERE XPDK.ID = :P43_ID;',
'',
'    DELETE FROM XTD_PRTDV_DEPT_KPI_REVIEW XPDR',
'    WHERE XPDR.ID = :P43_ID;',
'',
'    DELETE FROM XTD_PRTDV_DEPT_KPI_REVISION XPDN',
'    WHERE XPDN.ID = :P43_ID;',
'',
'    DELETE FROM XTD_PRTDV_DEPT_KPI_BEFORE XPDB',
'    WHERE XPDB.ID = :P43_ID;',
'',
'    DELETE FROM XTD_PRTDV_DEPT_KPI_AFTER XPDA',
'    WHERE XPDA.ID = :P43_ID;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109377747326123699356)
,p_internal_uid=>7952088702745122
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377763907091699386)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET COMP ID'
,p_static_id=>'get-comp-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P43_COMPANY_ID',
'FROM XTD_PRTDV_COMPANY',
'WHERE 1=1 ',
'AND COMPANY_NAME = :P43_COMPANY;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109377747692886699356)
,p_internal_uid=>38772120516362026
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377765154315699387)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DEPT ID'
,p_static_id=>'get-dept-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P43_DEPARTMENT_ID',
'FROM XTD_PRTDV_DEPTLIST',
'WHERE 1=1',
'AND COMPANY = :P43_COMPANY',
'AND DIRECTORATE = :P43_DIRECTORATE',
'AND DIVISION = :P43_DIVISION',
'AND DEPARTMENT = :P43_RISK_OWNER;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109377747692886699356)
,p_internal_uid=>38773367740362027
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377764303440699386)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DIR ID'
,p_static_id=>'get-dir-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P43_DIRECTORATE_ID',
'FROM XTD_PRTDV_DIRECTORATE',
'WHERE 1=1',
'AND COMPANY = :P43_COMPANY',
'AND DIRECTORATE = :P43_DIRECTORATE;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109377747692886699356)
,p_internal_uid=>38772516865362026
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377764767204699386)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DIV ID'
,p_static_id=>'get-div-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P43_DIVISION_ID',
'FROM XTD_PRTDV_DIVISION',
'WHERE 1=1',
'and COMPANY = :P43_COMPANY',
'and DIRECTORATE = :P43_DIRECTORATE',
'and DIVISION = :P43_DIVISION;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109377747692886699356)
,p_internal_uid=>38772980629362026
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377761565760699379)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109430079460306876085)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form KPI'
,p_static_id=>'initialize-form-kpi'
,p_internal_uid=>38769779185362019
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377761887600699380)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109430079460306876085)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form KPI'
,p_static_id=>'process-form-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>38770101025362020
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377765497094699387)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Company Non-Admin'
,p_static_id=>'set-company-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select COMPANY_NAME ',
'  into :P43_COMPANY',
'  from XTD_PRTDV_COMPANY',
'  where COMPANY_NAME = (SELECT company FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P43_COMPANY := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38773710519362027
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377766742654699388)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Department Non-Admin'
,p_static_id=>'set-department-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DEPARTMENT ',
'  into :P43_RISK_OWNER',
'  from XTD_PRTDV_DEPARTMENT',
'  where DEPARTMENT = (SELECT department FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P43_RISK_OWNER := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38774956079362028
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377765960997699387)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Directorate Non-Admin'
,p_static_id=>'set-directorate-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DIRECTORATE',
'  into :P43_DIRECTORATE',
'  from XTD_PRTDV_DIRECTORATE',
'  where DIRECTORATE = (SELECT directorate FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P43_DIRECTORATE := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38774174422362027
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377766374961699388)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Division Non-Admin'
,p_static_id=>'set-division-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DIVISION',
'  into :P43_DIVISION',
'  from XTD_PRTDV_DIVISION',
'  where DIVISION = (SELECT division FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'--   and ID = (SELECT DIVISION_ID FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P43_DIVISION := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38774588386362028
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377763504395699386)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk Description'
,p_static_id=>'set-value-based-on-risk-description'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P43_RISK_ID, :P43_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where risk_description = :P43_RISK_DESCRIPTION;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil &'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38771717820362026
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377767142974699389)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk/Loss Event/Issue'
,p_static_id=>'set-value-based-on-risk-loss-event-issue'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P43_RISK_ID, :P43_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where p.inherent_loss_event = :P43_INHERENT_LOSS_EVENT',
'    -- and PERIOD = ''2025''',
'    and PERIOD = NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    );',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Failed.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109377747692886699356)
,p_process_success_message=>'Succeed.'
,p_internal_uid=>38775356399362029
);
wwv_flow_imp.component_end;
end;
/

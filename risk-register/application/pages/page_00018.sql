prompt --application/pages/page_00018
begin
--   Manifest
--     PAGE: 00018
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
 p_id=>18
,p_name=>'Risk Register Non-Admin'
,p_alias=>'RISK-REGISTER3'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Register'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#P18_FRAUD_FLAG{',
'    pointer-events: none;',
'    background-color: #fcfcfc;',
'    color: #888888;',
'    /* display: none; */',
'}'))
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(109358412777524470985)
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109407338418223600967)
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
 p_id=>wwv_flow_imp.id(109407331118315600959)
,p_plug_name=>'KPI '
,p_static_id=>'kpi'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT rr.ID,',
'       rr.STATUS,',
'       rr.RISK_ID,',
'       rr.COMPANY_ID,',
'       rr.DIRECTORATE_ID,',
'       rr.DIVISION_ID,',
'       rr.DEPARTMENT_ID,',
'       rr.COMPANY,',
'       rr.PERIOD,',
'       rr.DIRECTORATE,',
'       rr.DIVISION,',
'       rr.RISK_OWNER,',
'       rr.RISK_CATEGORY,',
'    --    cat.FRAUD_FLAG,',
'       rr.INHERENT_LOSS_EVENT,',
'       rr.RISK_DESCRIPTION,',
'       rr.KPI_ID,',
'       rr.KPI,',
'       rr.KPI_ACTIVITY,',
'       rr.CREATED_DATE,',
'       rr.CREATED_BY,',
'       rr.UPDATED_DATE,',
'       rr.UPDATED_BY',
'FROM XTD_PRTDV_DEPT_KPI rr',
'-- LEFT JOIN XTD_PRTDV_CATEGORIES cat ',
'--     ON  cat.RISK_ID = rr.RISK_ID',
'--     AND cat.INHERENT_LOSS_EVENT = rr.INHERENT_LOSS_EVENT',
'--     AND cat.PERIOD = rr.PERIOD'))
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260704) --',
'',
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
'SELECT rr.ID,',
'       rr.STATUS,',
'       rr.RISK_ID,',
'       rr.COMPANY_ID,',
'       rr.DIRECTORATE_ID,',
'       rr.DIVISION_ID,',
'       rr.DEPARTMENT_ID,',
'       rr.COMPANY,',
'       rr.PERIOD,',
'       rr.DIRECTORATE,',
'       rr.DIVISION,',
'       rr.RISK_OWNER,',
'       rr.RISK_CATEGORY,',
'    --    cat.FRAUD_FLAG,',
'       rr.INHERENT_LOSS_EVENT,',
'       rr.RISK_DESCRIPTION,',
'       rr.KPI_ID,',
'       rr.KPI,',
'       rr.KPI_ACTIVITY,',
'       rr.CREATED_DATE,',
'       rr.CREATED_BY,',
'       rr.UPDATED_DATE,',
'       rr.UPDATED_BY',
'FROM XTD_PRTDV_DEPT_KPI rr',
'-- LEFT JOIN XTD_PRTDV_CATEGORIES cat ',
'--     ON  cat.RISK_ID = rr.RISK_ID',
'--     AND cat.INHERENT_LOSS_EVENT = rr.INHERENT_LOSS_EVENT',
'--     AND cat.PERIOD = rr.PERIOD'))
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109358658567487511272)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109407338418223600967)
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
 p_id=>wwv_flow_imp.id(109364937511945457986)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109407338418223600967)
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
 p_id=>wwv_flow_imp.id(109358657752838511271)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109407338418223600967)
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
,p_button_condition=>'P18_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109358658141123511272)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109407338418223600967)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P18_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407334317064600969)
,p_name=>'P18_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_prompt=>'<b> Company </b> '
,p_source=>'COMPANY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361807167039586483)
,p_name=>'P18_COMPANY_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'COMPANY_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407336350392600971)
,p_name=>'P18_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407335990279600970)
,p_name=>'P18_CREATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361808750108586499)
,p_name=>'P18_DEPARTMENT_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'DEPARTMENT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361804913226586461)
,p_name=>'P18_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_prompt=>'<b> Directorate </b>'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DIRECTORATE',
'-- , ID',
'from XTD_PRTDV_DIRECTORATE ',
'where DIRECTORATE = (SELECT DIRECTORATE FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'-- AND ',
'-- COMPANY_ID = :P18_COMPANY'))
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361808492088586497)
,p_name=>'P18_DIRECTORATE_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'DIRECTORATE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407335155393600970)
,p_name=>'P18_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_prompt=>'<b> Division </b>'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DIVISION',
'FROM XTD_PRTDV_DIVISION ',
'where DIVISION = (SELECT DIVISION FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)'))
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361808593672586498)
,p_name=>'P18_DIVISION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'DIVISION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407333506879600968)
,p_name=>'P18_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109369827380489492584)
,p_name=>'P18_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_prompt=>'Risk/Loss Event/Issue'
,p_placeholder=>'--Please select risk/loss event/issue--'
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_data AS (',
'    SELECT INHERENT_LOSS_EVENT,',
'           ID,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY RISK_ID, CATEGORY, INHERENT_LOSS_EVENT ',
'               ORDER BY PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES',
'    WHERE PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'SELECT INHERENT_LOSS_EVENT',
'FROM ranked_data',
'WHERE rn = 1',
'ORDER BY ID;'))
,p_lov_display_null=>'YES'
,p_cSize=>30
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
,p_item_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260402)',
'',
'select INHERENT_LOSS_EVENT',
'from XTD_PRTDV_CATEGORIES',
'-- where PERIOD = ''2025''',
'where PERIOD =  NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
')',
'order by ID;'))
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361805119023586463)
,p_name=>'P18_KPI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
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
 p_id=>wwv_flow_imp.id(109361805241901586464)
,p_name=>'P18_KPI_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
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
 p_id=>wwv_flow_imp.id(109361805071456586462)
,p_name=>'P18_KPI_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'KPI_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407334791298600969)
,p_name=>'P18_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_prompt=>'Periode'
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
,p_cSize=>25
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'height', '200',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361268647388040462)
,p_name=>'P18_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'RISK_CATEGORY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812902173191147608)
,p_name=>'P18_RISK_DESCRIPTION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'RISK_DESCRIPTION'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407333968247600969)
,p_name=>'P18_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_prompt=>'<b> Risk ID </b>'
,p_source=>'RISK_ID'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407335522512600970)
,p_name=>'P18_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_prompt=>'<b> Risk Owner </b>'
,p_source=>'RISK_OWNER'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DEPARTMENT',
'-- , ID',
'from XTD_PRTDV_DEPARTMENT ',
'-- where DIVISION_ID = :P18_DIVISION',
'where DEPARTMENT = (SELECT DEPARTMENT FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);'))
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112720406605219815772)
,p_name=>'P18_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'STATUS'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407337202431600971)
,p_name=>'P18_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109407336752513600971)
,p_name=>'P18_UPDATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_item_source_plug_id=>wwv_flow_imp.id(109407331118315600959)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109358660522056511275)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109358658567487511272)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109358661062285511276)
,p_event_id=>wwv_flow_imp.id(109358660522056511275)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109369828090906492592)
,p_name=>'Set Value Risk ID, Category & Fraud Risk'
,p_static_id=>'set-value-risk-id-category-fraud-risk'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P18_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109369828261220492593)
,p_event_id=>wwv_flow_imp.id(109369828090906492592)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P18_RISK_ID,P18_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P18_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category',
    'from xtd_prtdv_categories',
    'where inherent_loss_event = :P18_INHERENT_LOSS_EVENT',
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
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
,p_da_action_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260402)',
'',
'select risk_id, category',
'from xtd_prtdv_categories',
'where inherent_loss_event = :P18_INHERENT_LOSS_EVENT',
'-- and PERIOD = ''2025''',
'and PERIOD = NVL(',
'    (SELECT MAX(PERIOD) ',
'     FROM XTD_PRTDV_CATEGORIES ',
'     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'    EXTRACT(YEAR FROM SYSDATE) - 1',
');'))
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13812902328956147609)
,p_event_id=>wwv_flow_imp.id(109369828090906492592)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value-2'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P18_RISK_ID,P18_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P18_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'WITH ranked_data AS (',
    '    SELECT risk_id, ',
    '           category,',
    '           --fraud_flag,',
    '           ROW_NUMBER() OVER (',
    '               PARTITION BY risk_id, category ',
    '               ORDER BY PERIOD DESC',
    '           ) AS rn',
    '    FROM xtd_prtdv_categories',
    '    WHERE inherent_loss_event = :P18_INHERENT_LOSS_EVENT',
    '      AND PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
    ')',
    'SELECT risk_id, category --, fraud_flag',
    'FROM ranked_data',
    'WHERE rn = 1;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
,p_da_action_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260402)',
'',
'select risk_id, category',
'from xtd_prtdv_categories',
'where inherent_loss_event = :P18_INHERENT_LOSS_EVENT',
'-- and PERIOD = ''2025''',
'and PERIOD = NVL(',
'    (SELECT MAX(PERIOD) ',
'     FROM XTD_PRTDV_CATEGORIES ',
'     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'    EXTRACT(YEAR FROM SYSDATE) - 1',
');'))
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109358659761465511274)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364937511945457986)
,p_process_when=>'Create,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>19667974890173914
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361808112200586493)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET COMP ID'
,p_static_id=>'get-comp-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P18_COMPANY_ID',
'FROM XTD_PRTDV_COMPANY',
'WHERE 1=1',
'AND COMPANY_NAME = :P18_COMPANY;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364937511945457986)
,p_internal_uid=>22816325625249133
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361808421610586496)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DEPT ID'
,p_static_id=>'get-dept-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P18_DEPARTMENT_ID',
'FROM XTD_PRTDV_DEPTLIST',
'WHERE 1=1',
'AND DEPARTMENT = :P18_RISK_OWNER',
'AND DIVISION = :P18_DIVISION',
'AND DIRECTORATE = :P18_DIRECTORATE',
'AND COMPANY = :P18_COMPANY;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364937511945457986)
,p_internal_uid=>22816635035249136
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361808240038586494)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DIR ID'
,p_static_id=>'get-dir-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P18_DIRECTORATE_ID',
'FROM XTD_PRTDV_DIRECTORATE',
'WHERE 1=1',
'AND DIRECTORATE = :P18_DIRECTORATE',
'AND COMPANY = :P18_COMPANY;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364937511945457986)
,p_internal_uid=>22816453463249134
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361808332760586495)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DIV ID'
,p_static_id=>'get-div-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID ',
'INTO :P18_DIVISION_ID',
'FROM XTD_PRTDV_DIVISION',
'WHERE 1=1',
'AND DIVISION = :P18_DIVISION',
'AND DIRECTORATE = :P18_DIRECTORATE',
'AND COMPANY = :P18_COMPANY;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364937511945457986)
,p_internal_uid=>22816546185249135
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112736300309182130379)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET STATUS'
,p_static_id=>'get-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT STATUS ',
'INTO :P18_STATUS',
'FROM XTD_PRTDV_STATUS',
'WHERE 1=1 ',
'AND ID = 1;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364937511945457986)
,p_internal_uid=>99001886087323146210
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109358656285123511270)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109407331118315600959)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form KPI'
,p_static_id=>'initialize-form-kpi'
,p_internal_uid=>19664498548173910
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109358656607357511270)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109407331118315600959)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form KPI'
,p_static_id=>'process-form-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'dml_plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'DECLARE',
    '    v_company_id NUMBER := NVL(:COMPANY_ID, NULL);',
    '    v_directorate_id NUMBER := NVL(:DIRECTORATE_ID, NULL);',
    '    v_division_id NUMBER := NVL(:DIVISION_ID, NULL);',
    '    v_department_id NUMBER := NVL(:DEPARTMENT_ID, NULL);',
    '    v_kpi_id NUMBER := NVL(:KPI_ID, NULL);',
    'BEGIN',
    '    CASE :APEX$ROW_STATUS',
    '    WHEN ''C'' THEN -- Create (Insert)',
    '        INSERT INTO XTD_PRTDV_DEPT_KPI (',
    '            ID,',
    '            STATUS,',
    '            RISK_ID,',
    '            COMPANY_ID,',
    '            DIRECTORATE_ID,',
    '            DIVISION_ID,',
    '            DEPARTMENT_ID,',
    '            COMPANY,',
    '            PERIOD,',
    '            DIRECTORATE,',
    '            DIVISION,',
    '            RISK_OWNER,',
    '            RISK_CATEGORY,',
    '            INHERENT_LOSS_EVENT,',
    '            RISK_DESCRIPTION,',
    '            KPI_ID,',
    '            KPI,',
    '            KPI_ACTIVITY,',
    '            CREATED_DATE,',
    '            CREATED_BY,',
    '            UPDATED_DATE,',
    '            UPDATED_BY',
    '        ) VALUES (',
    '            :ID,',
    '            :STATUS,',
    '            :RISK_ID,',
    '            v_company_id,',
    '            v_directorate_id,',
    '            v_division_id,',
    '            v_department_id,',
    '            :COMPANY,',
    '            :PERIOD,',
    '            :DIRECTORATE,',
    '            :DIVISION,',
    '            :RISK_OWNER,',
    '            :RISK_CATEGORY,',
    '            :INHERENT_LOSS_EVENT,',
    '            :RISK_DESCRIPTION,',
    '            v_kpi_id,',
    '            :KPI,',
    '            :KPI_ACTIVITY,',
    '            SYSDATE,',
    '            :APP_USER,',
    '            NULL,',
    '            NULL',
    '        );',
    '        ',
    '    WHEN ''U'' THEN -- Update',
    '        UPDATE XTD_PRTDV_DEPT_KPI SET',
    '            STATUS = :STATUS,',
    '            RISK_ID = :RISK_ID,',
    '            COMPANY_ID = v_company_id,',
    '            DIRECTORATE_ID = v_directorate_id,',
    '            DIVISION_ID = v_division_id,',
    '            DEPARTMENT_ID = v_department_id,',
    '            COMPANY = :COMPANY,',
    '            PERIOD = :PERIOD,',
    '            DIRECTORATE = :DIRECTORATE,',
    '            DIVISION = :DIVISION,',
    '            RISK_OWNER = :RISK_OWNER,',
    '            RISK_CATEGORY = :RISK_CATEGORY,',
    '            INHERENT_LOSS_EVENT = :INHERENT_LOSS_EVENT,',
    '            RISK_DESCRIPTION = :RISK_DESCRIPTION,',
    '            KPI_ID = v_kpi_id,',
    '            KPI = :KPI,',
    '            KPI_ACTIVITY = :KPI_ACTIVITY,',
    '            UPDATED_DATE = SYSDATE,',
    '            UPDATED_BY = :APP_USER',
    '        WHERE ID = :ID;',
    '        ',
    '    WHEN ''D'' THEN -- Delete',
    '        DELETE FROM XTD_PRTDV_DEPT_KPI',
    '        WHERE ID = :ID;',
    '    END CASE;',
    '    ',
    'END;')),
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'target_type', 'PLSQL_CODE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364937511945457986)
,p_internal_uid=>19664820782173910
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361808941338586501)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Company Admin'
,p_static_id=>'set-company-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select COMPANY_NAME ',
'  into :P18_COMPANY_1',
'  from XTD_PRTDV_COMPANY',
'  where COMPANY_NAME = (SELECT company FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P18_COMPANY_1 := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>22817154763249141
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364935873916457969)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Company Non-Admin'
,p_static_id=>'set-company-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select COMPANY_NAME ',
'  into :P18_COMPANY',
'  from XTD_PRTDV_COMPANY',
'  where COMPANY_NAME = (SELECT company FROM xtd_user_emp WHERE username = apex_custom_auth.get_username);',
'',
'--   SELECT company_name',
'--   INTO :P18_COMPANY',
'--   FROM XTD_PRTDV_COMPANY ',
'--   WHERE company_name = (SELECT COMPANY FROM XTD_USER_EMP WHERE USERNAME = :APP_USER)',
'exception',
'  when no_data_found then',
'    :P18_COMPANY := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>25944087341120609
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361809261797586504)
,p_process_sequence=>80
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Department Admin'
,p_static_id=>'set-department-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DEPARTMENT ',
'  into :P18_RISK_OWNER_1',
'  from XTD_PRTDV_DEPARTMENT',
'  where DEPARTMENT = (SELECT department FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P18_RISK_OWNER_1 := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>22817475222249144
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364936091288457972)
,p_process_sequence=>90
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Department Non-Admin'
,p_static_id=>'set-department-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DEPARTMENT ',
'  into :P18_RISK_OWNER',
'  from XTD_PRTDV_DEPARTMENT',
'  where DEPARTMENT = (SELECT department FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P18_RISK_OWNER := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>25944304713120612
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764949733066576692)
,p_process_sequence=>100
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Department Non-Admin_1'
,p_static_id=>'set-department-non-admin-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DEPARTMENT ',
'  into :P18_RISK_OWNER',
'  from XTD_PRTDV_DEPTLIST',
'  where DEPARTMENT = (SELECT department FROM xtd_user_emp WHERE username = apex_custom_auth.get_username)',
'  and DIVISION = (SELECT division FROM xtd_user_emp WHERE username = apex_custom_auth.get_username)',
'  and DIRECTORATE = (SELECT directorate FROM xtd_user_emp WHERE username = apex_custom_auth.get_username)',
'  and COMPANY = (SELECT company FROM xtd_user_emp WHERE username = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P18_RISK_OWNER := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>39405870338943223
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361809054696586502)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Directorate Admin'
,p_static_id=>'set-directorate-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DIRECTORATE',
'  into :P18_DIRECTORATE_1',
'  from XTD_PRTDV_DIRECTORATE',
'  where DIRECTORATE = (SELECT directorate FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P18_DIRECTORATE_1 := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>22817268121249142
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364935899550457970)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Directorate Non-Admin'
,p_static_id=>'set-directorate-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DIRECTORATE',
'  into :P18_DIRECTORATE',
'  from XTD_PRTDV_DIRECTORATE',
'  where DIRECTORATE = (SELECT directorate FROM xtd_user_emp WHERE username = apex_custom_auth.get_username)',
'  and COMPANY = (SELECT company FROM xtd_user_emp WHERE username = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P18_DIRECTORATE := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>25944112975120610
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361809116545586503)
,p_process_sequence=>60
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Division Admin'
,p_static_id=>'set-division-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DIVISION',
'  into :P18_DIVISION_1',
'  from XTD_PRTDV_DIVISION',
'  where DIVISION = (SELECT division FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'--   and ID = (SELECT DIVISION_ID FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P18_DIVISION_1 := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>22817329970249143
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109364936029173457971)
,p_process_sequence=>70
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Division Non-Admin'
,p_static_id=>'set-division-non-admin'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'  select DIVISION',
'  into :P18_DIVISION',
'  from XTD_PRTDV_DIVISION',
'  where DIVISION = (SELECT division FROM xtd_user_emp WHERE username = apex_custom_auth.get_username)',
'  and DIRECTORATE = (SELECT directorate FROM xtd_user_emp WHERE username = apex_custom_auth.get_username)',
'  and COMPANY = (SELECT company FROM xtd_user_emp WHERE username = apex_custom_auth.get_username);',
'--   and ID = (SELECT DIVISION_ID FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
'exception',
'  when no_data_found then',
'    :P18_DIVISION := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>25944242598120611
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109358660088353511275)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk Description'
,p_static_id=>'set-value-based-on-risk-description'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P18_RISK_ID, :P18_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where risk_description = :P18_RISK_DESCRIPTION;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364937511945457986)
,p_process_success_message=>'Berhasil &'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>19668301778173915
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109369827415281492585)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk/Loss Event/Issue'
,p_static_id=>'set-value-based-on-risk-loss-event-issue'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P18_RISK_ID, :P18_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where inherent_loss_event = :P18_INHERENT_LOSS_EVENT',
'    -- and PERIOD = ''2025''',
'    and PERIOD = NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    );',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109364937511945457986)
,p_process_success_message=>'Berhasil &'
,p_internal_uid=>30835628706155225
);
wwv_flow_imp.component_end;
end;
/

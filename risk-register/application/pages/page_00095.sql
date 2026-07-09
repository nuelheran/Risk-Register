prompt --application/pages/page_00095
begin
--   Manifest
--     PAGE: 00095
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
 p_id=>95
,p_name=>'Edit User Employee'
,p_alias=>'EDIT-USER-EMPLOYEE'
,p_page_mode=>'MODAL'
,p_step_title=>'Edit User Employee'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#delete_button {',
'    color: #ff0000;',
'    border-color: #ff0000e0;',
'}',
'',
'#delete_button:hover {',
'    background-color: #c43d3d;',
'    border-color: #c43d3d;',
'    color: #ffffff;',
'}',
'',
'/* ----------------------------------------------------------------------- */',
'',
'#P95_EMP_NAME_DISPLAY{',
'    font-weight: 500;',
'}',
'',
'#P95_EMAIL_DISPLAY{',
'    font-weight: 500;',
'}',
'',
'#P95_JABATAN_DISPLAY{',
'    font-weight: 500;',
'}'))
,p_step_template=>wwv_flow_imp.id(109357767591938419737)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(153329625797944116923)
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
 p_id=>wwv_flow_imp.id(153329622045353116920)
,p_plug_name=>'Edit User Emp'
,p_static_id=>'edit-user-emp'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       USERNAME,',
'       EMAIL,',
'       JABATAN,',
'       NO_TELP,',
'       COMPANY,',
'       DIRECTORATE,',
'       DIVISION,',
'       DEPARTMENT,',
'       PASSWORD,',
'       EMP_NAME,',
'       COMPANY_ID,',
'       DIRECTORATE_ID,',
'       DIVISION_ID,',
'       DEPARTMENT_ID',
'  from XTD_USER_EMP',
'where ID = :P95_ID'))
,p_is_editable=>true
,p_edit_operations=>'u'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13772291598831927536)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(153329625797944116923)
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
 p_id=>wwv_flow_imp.id(13772292853619927537)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(153329625797944116923)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_confirm_message=>'Apakah informasi yang Anda berikan sudah benar?'
,p_button_condition=>'P95_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13772291996357927537)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(153329625797944116923)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_static_id=>'delete_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Delete'
,p_button_position=>'NEXT'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P95_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13772292399434927537)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(153329625797944116923)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P95_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151646981213056269990)
,p_name=>'P95_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Nama Perusahaan'
,p_source=>'COMPANY'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select COMPANY_NAME',
'-- , id',
'from XTD_PRTDV_COMPANY'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select company--'
,p_cSize=>30
,p_cMaxlength=>255
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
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
 p_id=>wwv_flow_imp.id(57692432015362963668)
,p_name=>'P95_COMPANY_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Nama Perusahaan'
,p_source=>'COMPANY'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>255
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109410342690857708316)
,p_name=>'P95_COMPANY_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_source=>'COMPANY_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109408004420886334529)
,p_name=>'P95_DEPARTMENT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Department'
,p_source=>'DEPARTMENT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DEPARTMENT',
'-- , id',
'from XTD_PRTDV_DEPTLIST ',
'where DIVISION = :P95_DIVISION',
'and DIRECTORATE = :P95_DIRECTORATE',
'and company = :P95_COMPANY'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select department--'
,p_lov_cascade_parent_items=>'P95_DIRECTORATE,P95_DIVISION,P95_COMPANY'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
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
 p_id=>wwv_flow_imp.id(57692430942507963658)
,p_name=>'P95_DEPARTMENT_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Department'
,p_source=>'DEPARTMENT'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109410342984608708319)
,p_name=>'P95_DEPARTMENT_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_source=>'DEPARTMENT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109408004193439334527)
,p_name=>'P95_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Directorate'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DIRECTORATE',
'-- , id',
'from XTD_PRTDV_DIRECTORATE ',
'where COMPANY = :P95_COMPANY'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select directorate--'
,p_lov_cascade_parent_items=>'P95_COMPANY'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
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
 p_id=>wwv_flow_imp.id(57692432108505963669)
,p_name=>'P95_DIRECTORATE_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Directorate'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109410342695523708317)
,p_name=>'P95_DIRECTORATE_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_source=>'DIRECTORATE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109408004292268334528)
,p_name=>'P95_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Division'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DIVISION',
'-- , id',
'from XTD_PRTDV_DIVISION ',
'where COMPANY = :P95_COMPANY',
'and DIRECTORATE = :P95_DIRECTORATE'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select division--'
,p_lov_cascade_parent_items=>'P95_DIRECTORATE,P95_COMPANY'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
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
 p_id=>wwv_flow_imp.id(57692432210614963670)
,p_name=>'P95_DIVISION_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Division'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109410342865834708318)
,p_name=>'P95_DIVISION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_source=>'DIVISION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(153329624368995116928)
,p_name=>'P95_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Email'
,p_source=>'EMAIL'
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
 p_id=>wwv_flow_imp.id(109408005012436334535)
,p_name=>'P95_EMP_NAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Nama Lengkap'
,p_source=>'EMP_NAME'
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
 p_id=>wwv_flow_imp.id(153329623509552116927)
,p_name=>'P95_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109409496485664452265)
,p_name=>'P95_JABATAN'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_prompt=>'Role'
,p_source=>'JABATAN'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>'STATIC2:Risk Champion;CONTRIBUTOR,Supervisor;SUPERVISOR,Unit Head;UNIT_HEAD,Admin Risk Management;RISK_MANAGEMENT'
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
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
 p_id=>wwv_flow_imp.id(153329625104005116928)
,p_name=>'P95_NO_TELP'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_source=>'NO_TELP'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151646981332547269991)
,p_name=>'P95_PASSWORD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_source=>'PASSWORD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(153329623934069116928)
,p_name=>'P95_USERNAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_source_plug_id=>wwv_flow_imp.id(153329622045353116920)
,p_item_default=>':P95_EMAIL'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_source=>'USERNAME'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(13772293481545927540)
,p_validation_name=>'Email validation'
,p_static_id=>'email-validation'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'from dual',
'-- where not regexp_like (nvl(:P95_EMAIL,''n/a''), ''^[A-Za-z]+[A-Za-z0-9.]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'')',
'where not regexp_like (nvl(:P95_EMAIL,''n/a''), ''^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'')'))
,p_validation_type=>'NOT_EXISTS'
,p_error_message=>'Please enter a valid email.'
,p_validation_condition=>'P95_ID'
,p_validation_condition_type=>'ITEM_IS_NULL'
,p_when_button_pressed=>wwv_flow_imp.id(13772292853619927537)
,p_associated_item=>wwv_flow_imp.id(153329624368995116928)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772299377646927544)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(13772291598831927536)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772299900352927545)
,p_event_id=>wwv_flow_imp.id(13772299377646927544)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772304043378927547)
,p_name=>'Hide/Show Department'
,p_static_id=>'hide-show-department'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P95_JABATAN'
,p_condition_element=>'P95_JABATAN'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'UNIT_HEAD'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772304536082927547)
,p_event_id=>wwv_flow_imp.id(13772304043378927547)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_DEPARTMENT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772305008060927547)
,p_event_id=>wwv_flow_imp.id(13772304043378927547)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_DEPARTMENT'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772305437873927548)
,p_name=>'Hide/Show Department_1'
,p_static_id=>'hide-show-department-2'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P95_JABATAN'
,p_condition_element=>'P95_JABATAN'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'ADMINISTRATOR'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772305960194927548)
,p_event_id=>wwv_flow_imp.id(13772305437873927548)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_COMPANY,P95_DIRECTORATE,P95_DIVISION,P95_DEPARTMENT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772306942301927548)
,p_event_id=>wwv_flow_imp.id(13772305437873927548)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_COMPANY_1,P95_DIRECTORATE_1,P95_DIVISION_1,P95_DEPARTMENT_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772306410624927548)
,p_event_id=>wwv_flow_imp.id(13772305437873927548)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_COMPANY_1,P95_DIRECTORATE_1,P95_DIVISION_1,P95_DEPARTMENT_1'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772302660381927546)
,p_name=>'If jabatan supervisor, risk champion'
,p_static_id=>'if-jabatan-supervisor-risk-champion'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P95_JABATAN'
,p_triggering_condition_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_expression=>'true'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772303076956927547)
,p_event_id=>wwv_flow_imp.id(13772302660381927546)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P95_JABATAN'') === ''SUPERVISOR'' || $v(''P95_JABATAN'') === ''CONTRIBUTOR'') {',
    '    var itemsToMakeRequired = ["#P95_DEPARTMENT"];',
    '    for (var i = 0; i < itemsToMakeRequired.length; i++) {',
    '        $(itemsToMakeRequired[i]).prop("required", true);',
    '        $(itemsToMakeRequired[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var itemsToMakeOptional = ["#P95_DEPARTMENT"];',
    '    for (var j = 0; j < itemsToMakeOptional.length; j++) {',
    '        $(itemsToMakeOptional[j]).prop("required", false);',
    '        $(itemsToMakeOptional[j]).removeClass("is-required");',
    '    }',
    '}',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772303590378927547)
,p_event_id=>wwv_flow_imp.id(13772302660381927546)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var itemsToMakeOptional = ["#P95_DEPARTMENT"];',
    'for (var j = 0; j < itemsToMakeOptional.length; j++) {',
    '    $(itemsToMakeOptional[j]).prop("required", false);',
    '    $(itemsToMakeOptional[j]).removeClass("is-required");',
    '}',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772300362273927546)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(153329622045353116920)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772300852760927546)
,p_event_id=>wwv_flow_imp.id(13772300362273927546)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(153329622045353116920)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772307287194927548)
,p_name=>'Set Value Company'
,p_static_id=>'set-value-company'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P95_JABATAN'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772307841340927549)
,p_event_id=>wwv_flow_imp.id(13772307287194927548)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_COMPANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P95_JABATAN',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select company_name',
    'from xtd_prtdv_company',
    'where company_name = (case when :P95_JABATAN = ''ADMINISTRATOR'' then ''Holding'' else null end);')),
  'suppress_change_event', 'Y',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772309989974927549)
,p_name=>'Set Value Department'
,p_static_id=>'set-value-department'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P95_JABATAN'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772310543773927550)
,p_event_id=>wwv_flow_imp.id(13772309989974927549)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_DEPARTMENT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P95_JABATAN',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select department',
    'from xtd_prtdv_department',
    'where department = (case when :P95_JABATAN = ''ADMINISTRATOR'' then ''Risk Management'' else null end)',
    '')),
  'suppress_change_event', 'Y',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772308204259927549)
,p_name=>'Set Value Directorate'
,p_static_id=>'set-value-directorate'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P95_JABATAN'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772308701708927549)
,p_event_id=>wwv_flow_imp.id(13772308204259927549)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_DIRECTORATE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P95_JABATAN',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select directorate',
    'from xtd_prtdv_directorate',
    'where directorate = (case when :P95_JABATAN = ''ADMINISTRATOR'' then ''Finance & Accounting'' else null end);')),
  'suppress_change_event', 'Y',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772309081924927549)
,p_name=>'Set Value Division'
,p_static_id=>'set-value-division'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P95_JABATAN'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772309628503927549)
,p_event_id=>wwv_flow_imp.id(13772309081924927549)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_DIVISION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P95_JABATAN',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select division',
    'from xtd_prtdv_division',
    'where division = (case when :P95_JABATAN = ''ADMINISTRATOR'' then ''Non-Division (Finance & Accounting)'' else null end);')),
  'suppress_change_event', 'Y',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13772301217277927546)
,p_name=>'Show Department'
,p_static_id=>'show-department'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P95_JABATAN'
,p_condition_element=>'P95_JABATAN'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'CONTRIBUTOR'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772302217431927546)
,p_event_id=>wwv_flow_imp.id(13772301217277927546)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_DEPARTMENT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13772301740814927546)
,p_event_id=>wwv_flow_imp.id(13772301217277927546)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P95_DEPARTMENT'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772294638044927541)
,p_process_sequence=>30
,p_parent_process_id=>wwv_flow_imp.id(13772293809501927540)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Add Role User Employee'
,p_static_id=>'add-role-user-employee'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    APEX_ACL.ADD_USER_ROLE (',
'        p_application_id => :APP_ID,',
'        p_user_name      => :P95_EMAIL,',
'        p_role_static_id => :P95_JABATAN );',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_when_button_id=>wwv_flow_imp.id(13772292853619927537)
,p_process_when=>'P95_ID'
,p_process_when_type=>'ITEM_IS_NULL'
,p_internal_uid=>46750775317294072
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772295440692927542)
,p_process_sequence=>100
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>46751577965294073
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13788444936940102671)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'DELETE'
,p_static_id=>'delete'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DECLARE',
'        v_user_exists NUMBER := 0;',
'        v_delete_count NUMBER := 0;',
'    BEGIN',
'        SELECT COUNT(1) INTO v_user_exists ',
'        FROM apex_workspace_apex_users ',
'        WHERE user_name = :P95_EMAIL AND workspace_id = :WORKSPACE_ID;',
'        ',
'        IF v_user_exists > 0 THEN',
'            APEX_UTIL.REMOVE_USER(',
'                p_user_name => :P95_EMAIL',
'            );',
'            HTP.p(''User '' || :P95_EMAIL || '' berhasil dihapus dari APEX workspace.<br>'');',
'        ELSE',
'            HTP.p(''User '' || :P95_EMAIL || '' tidak ditemukan di APEX workspace.<br>'');',
'        END IF;',
'        ',
'        DELETE FROM XTD_USER_EMP',
'        WHERE ID = :P95_ID',
'        RETURNING COUNT(*) INTO v_delete_count;',
'        ',
'        COMMIT;',
'        ',
'        IF v_delete_count > 0 THEN',
'            HTP.p(''User dengan ID '' || :P95_ID || '' berhasil dihapus dari tabel XTD_USER_EMP.<br>'');',
'        ELSE',
'            HTP.p(''User dengan ID '' || :P95_ID || '' tidak ditemukan di tabel XTD_USER_EMP.<br>'');',
'        END IF;',
'        ',
'    EXCEPTION',
'        WHEN OTHERS THEN',
'            ROLLBACK;',
'            HTP.p(''Error: '' || SQLERRM || ''<br>'');',
'    END;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13772291996357927537)
,p_process_when=>'P95_ID'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_internal_uid=>62901074212469202
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772293809501927540)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_EXECUTION_CHAIN'
,p_process_name=>'Execution Chain'
,p_static_id=>'execution-chain'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'run_in_background', 'N')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>46749946774294071
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772296649332927542)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET COMP ID'
,p_static_id=>'get-comp-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_USER_EMP p',
'SET p.COMPANY_ID = (SELECT ID ',
'                    FROM XTD_PRTDV_COMPANY q',
'                    WHERE 1=1',
'                    AND q.COMPANY_NAME = p.COMPANY  ',
'                    )',
'WHERE ID = :P95_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13772292399434927537)
,p_internal_uid=>46752786605294073
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772297847543927543)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DEPT ID'
,p_static_id=>'get-dept-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_USER_EMP p',
'SET p.DEPARTMENT_ID = (SELECT ID ',
'                    FROM XTD_PRTDV_DEPTLIST q',
'                    WHERE 1=1',
'                    AND q.DEPARTMENT = p.DEPARTMENT',
'                    AND q.DIRECTORATE = :P95_DIRECTORATE',
'                    AND q.COMPANY = :P95_COMPANY',
'                    )',
'WHERE ID = :P95_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13772292399434927537)
,p_internal_uid=>46753984816294074
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772297034012927542)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DIR ID'
,p_static_id=>'get-dir-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_USER_EMP p',
'SET p.DIRECTORATE_ID = (SELECT ID ',
'                    FROM XTD_PRTDV_DIRECTORATE q',
'                    WHERE 1=1',
'                    AND q.DIRECTORATE = p.DIRECTORATE',
'                    AND q.COMPANY = :P95_COMPANY',
'                    )',
'WHERE ID = :P95_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13772292399434927537)
,p_internal_uid=>46753171285294073
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772297401159927543)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET DIV ID'
,p_static_id=>'get-div-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_USER_EMP p',
'SET p.DIVISION_ID = (SELECT ID ',
'                    FROM XTD_PRTDV_DIVISION q',
'                    WHERE 1=1',
'                    AND q.DIVISION = p.DIVISION',
'                    AND q.COMPANY = :P95_COMPANY',
'                    AND q.DIRECTORATE = :P95_DIRECTORATE',
'                    )',
'WHERE ID = :P95_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13772292399434927537)
,p_internal_uid=>46753538432294074
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772290885380927536)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(153329622045353116920)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Edit User Employee'
,p_static_id=>'initialize-form-edit-user-employee'
,p_internal_uid=>46747022653294067
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772295043518927541)
,p_process_sequence=>20
,p_parent_process_id=>wwv_flow_imp.id(13772293809501927540)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Process form Create User Employee for Apex Table'
,p_static_id=>'process-form-create-user-employee-for-apex-table'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    APEX_UTIL.CREATE_USER(',
'        p_user_name                     => :P95_EMAIL,',
'        p_email_address                 => :P95_EMAIL,',
'        p_web_password                  => :P95_PASSWORD,',
'        p_change_password_on_first_use  => ''Y''',
'        );   ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Email sudah terdaftar, silakan buat menggunakan email yang lain.'
,p_process_when_button_id=>wwv_flow_imp.id(13772292853619927537)
,p_internal_uid=>46751180791294072
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772290496098927536)
,p_process_sequence=>70
,p_region_id=>wwv_flow_imp.id(153329622045353116920)
,p_parent_process_id=>wwv_flow_imp.id(13772293809501927540)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Update User Employee for xtd_user_emp'
,p_static_id=>'process-form-update-user-employee-for-xtd-user-emp'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_process_when_button_id=>wwv_flow_imp.id(13772292399434927537)
,p_process_success_message=>'User updated.'
,p_internal_uid=>46746633371294067
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772294182711927540)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Send Email'
,p_static_id=>'send-email'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin ',
'    apex_mail.send (',
'        p_to                 => :P95_EMAIL,',
'        -- p_to                 => ''manuelnicholasn@gmail.com'',',
'        p_from               => ''notifications.meta@nusamail.net'',',
'        p_template_static_id => ''NEW_USER_EMPLOYEE'',',
'        p_placeholders       => ''{'' ||',
'        ''    "USERNAME":''    || apex_json.stringify( :P95_USERNAME ) ||',
'        ''   ,"EMP_NAME":''        || apex_json.stringify( :P95_EMP_NAME ) ||',
'        ''   ,"EMAIL":''       || apex_json.stringify( :P95_EMAIL ) ||',
'        ''   ,"PASSWORD":''            || apex_json.stringify( :P95_PASSWORD ) ||',
'        ''}'' );',
'    COMMIT;',
'    APEX_MAIL.PUSH_QUEUE;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13772292853619927537)
,p_process_success_message=>'& email is sent.'
,p_internal_uid=>46750319984294071
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772296179790927542)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Random Password'
,p_static_id=>'set-random-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
':P95_PASSWORD := DBMS_RANDOM.STRING(''A'',8);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>'95'
,p_process_when_type=>'ITEM_IS_NULL'
,p_internal_uid=>46752317063294073
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13772295763448927542)
,p_process_sequence=>50
,p_parent_process_id=>wwv_flow_imp.id(13772293809501927540)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Username'
,p_static_id=>'set-username'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P95_USERNAME := :P95_EMAIL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Email sudah terdaftar, silakan buat menggunakan email yang lain.'
,p_process_when=>'CREATE,SAVE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>46751900721294073
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13788556313242049670)
,p_process_sequence=>60
,p_parent_process_id=>wwv_flow_imp.id(13772293809501927540)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update User Role'
,p_static_id=>'update-user-role'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    APEX_ACL.REMOVE_USER_ROLE (',
'        p_application_id => :APP_ID,',
'        p_user_name      => :P95_EMAIL,',
'        p_role_static_id => :P95_JABATAN );',
'    ',
'    APEX_ACL.ADD_USER_ROLE (',
'        p_application_id => :APP_ID,',
'        p_user_name      => :P95_EMAIL,',
'        p_role_static_id => :P95_JABATAN );',
'exception',
'    when others then',
'        raise_application_error(-20001, ''Error updating user role: '' || SQLERRM);',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_when_button_id=>wwv_flow_imp.id(13772292399434927537)
,p_process_when=>'P95_ID'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_internal_uid=>63012450514416201
);
wwv_flow_imp.component_end;
end;
/

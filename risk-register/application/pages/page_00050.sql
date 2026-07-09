prompt --application/pages/page_00050
begin
--   Manifest
--     PAGE: 00050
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
 p_id=>50
,p_name=>'Create User Employee'
,p_alias=>'CREATE-USER-EMPLOYEE'
,p_page_mode=>'MODAL'
,p_step_title=>'Create User Employee'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357767591938419737)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(153282891769768822872)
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
 p_id=>wwv_flow_imp.id(153282888017177822869)
,p_plug_name=>'New User Emp'
,p_static_id=>'new-user-emp'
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
'  from XTD_USER_EMP'))
,p_is_editable=>true
,p_edit_operations=>'i'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109361431204218813360)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(153282891769768822872)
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
 p_id=>wwv_flow_imp.id(109361432467470813361)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(153282891769768822872)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_confirm_message=>'Apakah informasi yang Anda berikan sudah benar?'
,p_button_condition=>'P50_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109361431634500813360)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(153282891769768822872)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P50_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109361432021631813361)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(153282891769768822872)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P50_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151600246608579975935)
,p_name=>'P50_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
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
 p_id=>wwv_flow_imp.id(57645697410886669613)
,p_name=>'P50_COMPANY_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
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
 p_id=>wwv_flow_imp.id(109363608086381414261)
,p_name=>'P50_COMPANY_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_source=>'COMPANY_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361269816410040474)
,p_name=>'P50_DEPARTMENT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_prompt=>'Department'
,p_source=>'DEPARTMENT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DEPARTMENT',
'-- , id',
'from XTD_PRTDV_DEPTLIST ',
'where DIVISION = :P50_DIVISION',
'and DIRECTORATE = :P50_DIRECTORATE',
'and company = :P50_COMPANY'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select department--'
,p_lov_cascade_parent_items=>'P50_DIRECTORATE,P50_DIVISION,P50_COMPANY'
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
 p_id=>wwv_flow_imp.id(57645696338031669603)
,p_name=>'P50_DEPARTMENT_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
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
 p_id=>wwv_flow_imp.id(109363608380132414264)
,p_name=>'P50_DEPARTMENT_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_source=>'DEPARTMENT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361269588963040472)
,p_name=>'P50_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_prompt=>'Directorate'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DIRECTORATE',
'-- , id',
'from XTD_PRTDV_DIRECTORATE ',
'where COMPANY = :P50_COMPANY'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select directorate--'
,p_lov_cascade_parent_items=>'P50_COMPANY'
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
 p_id=>wwv_flow_imp.id(57645697504029669614)
,p_name=>'P50_DIRECTORATE_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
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
 p_id=>wwv_flow_imp.id(109363608091047414262)
,p_name=>'P50_DIRECTORATE_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_source=>'DIRECTORATE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361269687792040473)
,p_name=>'P50_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_prompt=>'Division'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DIVISION',
'-- , id',
'from XTD_PRTDV_DIVISION ',
'where COMPANY = :P50_COMPANY',
'and DIRECTORATE = :P50_DIRECTORATE'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'--Please select division--'
,p_lov_cascade_parent_items=>'P50_DIRECTORATE,P50_COMPANY'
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
 p_id=>wwv_flow_imp.id(57645697606138669615)
,p_name=>'P50_DIVISION_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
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
 p_id=>wwv_flow_imp.id(109363608261358414263)
,p_name=>'P50_DIVISION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_source=>'DIVISION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(153282889764518822873)
,p_name=>'P50_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_prompt=>'Email'
,p_source=>'EMAIL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_help_text=>'Email value''s will be set to username'
,p_inline_help_text=>'<p style="margin-left: 3px; margin-top: -1px"><i>Your email will be your username.</i></p>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'EMAIL',
  'trim_spaces', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361270407960040480)
,p_name=>'P50_EMP_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_prompt=>'Nama Lengkap'
,p_source=>'EMP_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>255
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(153282888905075822872)
,p_name=>'P50_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109362761881188158210)
,p_name=>'P50_JABATAN'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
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
 p_id=>wwv_flow_imp.id(153282890499528822873)
,p_name=>'P50_NO_TELP'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_source=>'NO_TELP'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(151600246728070975936)
,p_name=>'P50_PASSWORD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_prompt=>'Default Password'
,p_source=>'PASSWORD'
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
 p_id=>wwv_flow_imp.id(153282889329592822873)
,p_name=>'P50_USERNAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_source_plug_id=>wwv_flow_imp.id(153282888017177822869)
,p_item_default=>':P50_EMAIL'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_source=>'USERNAME'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(109361433176775813363)
,p_validation_name=>'Email validation'
,p_static_id=>'email-validation'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'from dual',
'-- where not regexp_like (nvl(:P50_EMAIL,''n/a''), ''^[A-Za-z]+[A-Za-z0-9.]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'')',
'where not regexp_like (nvl(:P50_EMAIL,''n/a''), ''^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'')'))
,p_validation_type=>'NOT_EXISTS'
,p_error_message=>'Please enter a valid email.'
,p_when_button_pressed=>wwv_flow_imp.id(109361432467470813361)
,p_associated_item=>wwv_flow_imp.id(153282889764518822873)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109361439076896813377)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109361431204218813360)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109361439567438813377)
,p_event_id=>wwv_flow_imp.id(109361439076896813377)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(57645695244595669592)
,p_name=>'Hide/Show Department'
,p_static_id=>'hide-show-department'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_JABATAN'
,p_condition_element=>'P50_JABATAN'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'UNIT_HEAD'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(57645695410419669593)
,p_event_id=>wwv_flow_imp.id(57645695244595669592)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_DEPARTMENT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(57645695442925669594)
,p_event_id=>wwv_flow_imp.id(57645695244595669592)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_DEPARTMENT'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(57645697029209669610)
,p_name=>'Hide/Show Department_1'
,p_static_id=>'hide-show-department-2'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_JABATAN'
,p_condition_element=>'P50_JABATAN'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'ADMINISTRATOR'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(57645697136888669611)
,p_event_id=>wwv_flow_imp.id(57645697029209669610)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_COMPANY,P50_DIRECTORATE,P50_DIVISION,P50_DEPARTMENT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(110835996540552498272)
,p_event_id=>wwv_flow_imp.id(57645697029209669610)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_COMPANY_1,P50_DIRECTORATE_1,P50_DIVISION_1,P50_DEPARTMENT_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(57645697240438669612)
,p_event_id=>wwv_flow_imp.id(57645697029209669610)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_COMPANY_1,P50_DIRECTORATE_1,P50_DIVISION_1,P50_DEPARTMENT_1'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13736502590127027325)
,p_name=>'If jabatan supervisor, risk champion'
,p_static_id=>'if-jabatan-supervisor-risk-champion'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_JABATAN'
,p_triggering_condition_type=>'JAVASCRIPT_EXPRESSION'
,p_triggering_expression=>'true'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13736502715667027326)
,p_event_id=>wwv_flow_imp.id(13736502590127027325)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P50_JABATAN'') === ''SUPERVISOR'' || $v(''P50_JABATAN'') === ''CONTRIBUTOR'') {',
    '    var itemsToMakeRequired = ["#P50_DEPARTMENT"];',
    '    for (var i = 0; i < itemsToMakeRequired.length; i++) {',
    '        $(itemsToMakeRequired[i]).prop("required", true);',
    '        $(itemsToMakeRequired[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var itemsToMakeOptional = ["#P50_DEPARTMENT"];',
    '    for (var j = 0; j < itemsToMakeOptional.length; j++) {',
    '        $(itemsToMakeOptional[j]).prop("required", false);',
    '        $(itemsToMakeOptional[j]).removeClass("is-required");',
    '    }',
    '}',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13736502869371027328)
,p_event_id=>wwv_flow_imp.id(13736502590127027325)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var itemsToMakeOptional = ["#P50_DEPARTMENT"];',
    'for (var j = 0; j < itemsToMakeOptional.length; j++) {',
    '    $(itemsToMakeOptional[j]).prop("required", false);',
    '    $(itemsToMakeOptional[j]).removeClass("is-required");',
    '}',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109363603203145349281)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(153282888017177822869)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109363603611203349285)
,p_event_id=>wwv_flow_imp.id(109363603203145349281)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(153282888017177822869)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(57645696212923669601)
,p_name=>'Set Value Company'
,p_static_id=>'set-value-company'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_JABATAN'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(57645696253602669602)
,p_event_id=>wwv_flow_imp.id(57645696212923669601)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_COMPANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P50_JABATAN',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select company_name',
    'from xtd_prtdv_company',
    'where company_name = (case when :P50_JABATAN = ''ADMINISTRATOR'' then ''Holding'' else null end);')),
  'suppress_change_event', 'Y',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(57645696004474669599)
,p_name=>'Set Value Department'
,p_static_id=>'set-value-department'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_JABATAN'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(57645696113500669600)
,p_event_id=>wwv_flow_imp.id(57645696004474669599)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_DEPARTMENT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P50_JABATAN',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select department',
    'from xtd_prtdv_department',
    'where department = (case when :P50_JABATAN = ''ADMINISTRATOR'' then ''Risk Management'' else null end)',
    '')),
  'suppress_change_event', 'Y',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(57645696654555669606)
,p_name=>'Set Value Directorate'
,p_static_id=>'set-value-directorate'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_JABATAN'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(57645696760597669607)
,p_event_id=>wwv_flow_imp.id(57645696654555669606)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_DIRECTORATE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P50_JABATAN',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select directorate',
    'from xtd_prtdv_directorate',
    'where directorate = (case when :P50_JABATAN = ''ADMINISTRATOR'' then ''Finance & Accounting'' else null end);')),
  'suppress_change_event', 'Y',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(57645696839800669608)
,p_name=>'Set Value Division'
,p_static_id=>'set-value-division'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_JABATAN'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(57645696928422669609)
,p_event_id=>wwv_flow_imp.id(57645696839800669608)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_DIVISION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P50_JABATAN',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select division',
    'from xtd_prtdv_division',
    'where division = (case when :P50_JABATAN = ''ADMINISTRATOR'' then ''Non-Division (Finance & Accounting)'' else null end);')),
  'suppress_change_event', 'Y',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109374093379187082192)
,p_name=>'Show Department'
,p_static_id=>'show-department'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P50_JABATAN'
,p_condition_element=>'P50_JABATAN'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'CONTRIBUTOR'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109374093555163082194)
,p_event_id=>wwv_flow_imp.id(109374093379187082192)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_DEPARTMENT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109374093455902082193)
,p_event_id=>wwv_flow_imp.id(109374093379187082192)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P50_DEPARTMENT'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361435331257813373)
,p_process_sequence=>30
,p_parent_process_id=>wwv_flow_imp.id(109361434259490813366)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Add Role User Employee'
,p_static_id=>'add-role-user-employee'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    APEX_ACL.ADD_USER_ROLE (',
'        p_application_id => :APP_ID,',
'        p_user_name      => :P50_EMAIL,',
'        p_role_static_id => :P50_JABATAN );',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_when_button_id=>wwv_flow_imp.id(109361432467470813361)
,p_internal_uid=>22443544682476013
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361436050709813374)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>22444264134476014
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361434259490813366)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_EXECUTION_CHAIN'
,p_process_name=>'Execution Chain'
,p_static_id=>'execution-chain'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'run_in_background', 'N')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>22442472915476006
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109363605713046397418)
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
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109361432467470813361)
,p_internal_uid=>24613926471060058
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109363607742347405439)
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
'                    AND q.DIRECTORATE = :P50_DIRECTORATE',
'                    AND q.COMPANY = :P50_COMPANY',
'                    )',
'WHERE ID = :P50_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109361432467470813361)
,p_internal_uid=>24615955772068079
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109363607177788402000)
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
'                    AND q.COMPANY = :P50_COMPANY',
'                    )',
'WHERE ID =  :P50_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109361432467470813361)
,p_internal_uid=>24615391213064640
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109363607423409403365)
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
'                    AND q.COMPANY = :P50_COMPANY',
'                    AND q.DIRECTORATE = :P50_DIRECTORATE',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109361432467470813361)
,p_internal_uid=>24615636834066005
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361430544298813359)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(153282888017177822869)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Create User Employee'
,p_static_id=>'initialize-form-create-user-employee'
,p_internal_uid=>22438757723475999
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361435767267813374)
,p_process_sequence=>20
,p_parent_process_id=>wwv_flow_imp.id(109361434259490813366)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Process form Create User Employee for Apex Table'
,p_static_id=>'process-form-create-user-employee-for-apex-table'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    APEX_UTIL.CREATE_USER(',
'        p_user_name                     => :P50_EMAIL,',
'        p_email_address                 => :P50_EMAIL,',
'        p_web_password                  => :P50_PASSWORD,',
'        p_change_password_on_first_use  => ''Y''',
'        );   ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Email sudah terdaftar, silakan buat menggunakan email yang lain.'
,p_process_when_button_id=>wwv_flow_imp.id(109361432467470813361)
,p_internal_uid=>22443980692476014
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361430166149813359)
,p_process_sequence=>60
,p_region_id=>wwv_flow_imp.id(153282888017177822869)
,p_parent_process_id=>wwv_flow_imp.id(109361434259490813366)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Create User Employee for xtd_user_emp'
,p_static_id=>'process-form-create-user-employee-for-xtd-user-emp'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_process_when_button_id=>wwv_flow_imp.id(109361432467470813361)
,p_process_success_message=>'User created'
,p_internal_uid=>22438379574475999
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361434588590813366)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Send Email'
,p_static_id=>'send-email'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin ',
'    apex_mail.send (',
'        p_to                 => :P50_EMAIL,',
'        -- p_to                 => ''manuelnicholasn@gmail.com'',',
'        p_from               => ''notifications.meta@nusamail.net'',',
'        p_template_static_id => ''NEW_USER_EMPLOYEE'',',
'        p_placeholders       => ''{'' ||',
'        ''    "USERNAME":''    || apex_json.stringify( :P50_USERNAME ) ||',
'        ''   ,"EMP_NAME":''        || apex_json.stringify( :P50_EMP_NAME ) ||',
'        ''   ,"EMAIL":''       || apex_json.stringify( :P50_EMAIL ) ||',
'        ''   ,"PASSWORD":''            || apex_json.stringify( :P50_PASSWORD ) ||',
'        ''}'' );',
'    COMMIT;',
'    APEX_MAIL.PUSH_QUEUE;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109361432467470813361)
,p_process_success_message=>'& email is sent.'
,p_internal_uid=>22442802015476006
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361436842975813374)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Random Password'
,p_static_id=>'set-random-password'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
':P50_PASSWORD := DBMS_RANDOM.STRING(''A'',8);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>22445056400476014
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109361436450845813374)
,p_process_sequence=>40
,p_parent_process_id=>wwv_flow_imp.id(109361434259490813366)
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Username'
,p_static_id=>'set-username'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P50_USERNAME := :P50_EMAIL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Email sudah terdaftar, silakan buat menggunakan email yang lain.'
,p_internal_uid=>22444664270476014
);
wwv_flow_imp.component_end;
end;
/

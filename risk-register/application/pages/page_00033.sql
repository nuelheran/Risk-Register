prompt --application/pages/page_00033
begin
--   Manifest
--     PAGE: 00033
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
 p_id=>33
,p_name=>'Incident Report Form'
,p_alias=>'INCIDENT-REPORT-FORM'
,p_page_mode=>'MODAL'
,p_step_title=>'Incident Report Form'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109400551281939916885)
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
 p_id=>wwv_flow_imp.id(109373574734185769195)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109404026891404584469)
,p_plug_name=>'Incident Report Form'
,p_static_id=>'incident-report-form'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       INC_REPORT_NUM,',
'       EMP_ID,',
'       EMP_NAME,',
'       EMP_ADDRESS,',
'       EMP_BIRTH_DATE,',
'       EMP_DEPT,',
'       EMP_JOB,',
'       EMP_KPJ_NUM,',
'       EMP_CITIZEN_ID,',
'       TO_CHAR(INC_DATE, ''DD-MON-YYYY HH24:MI'') || '' WIB'' AS INC_DATE,',
'       INC_LOCATION,',
'       EMP_HOSPITAL_LOCATION,',
'       INC_TYPE,',
'       INC_CHRONOLOGY,',
'       INC_CAUSE,',
'       INC_IMPACT,',
'       INC_TREATMENT_PLAN,',
'       EMP_SUPERIOR,',
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY',
'  from XTD_PRTDV_INCIDENT_REPORT'))
,p_is_editable=>false
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109404026832244584468)
,p_plug_name=>'Laporan Kejadian'
,p_static_id=>'laporan-kejadian'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<h2 style="margin-top: 10px; margin-left: 10px; margin-right: 10px; text-align: center; font-size: 23px;">',
'    Laporan Kejadian',
'</h2>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13803744156776700314)
,p_plug_name=>'Time Picker'
,p_static_id=>'time-picker'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109373832465950400016)
,p_button_sequence=>180
,p_button_plug_id=>wwv_flow_imp.id(109373574734185769195)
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
 p_id=>wwv_flow_imp.id(109373783842226272631)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109373574734185769195)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_static_id=>'create_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_warn_on_unsaved_changes=>null
,p_confirm_message=>wwv_flow_string.join(wwv_flow_t_varchar2(
'Thank you for your participation in submitting incident reports as a form of support in building a better company.',
'<br>',
'<br>',
'<b>Are you sure the information provided is correct?</b>'))
,p_button_condition=>'P33_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13764455055504427985)
,p_button_sequence=>190
,p_button_plug_id=>wwv_flow_imp.id(109373574734185769195)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_static_id=>'delete_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple:t-Button--gapLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P33_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13764455137175427986)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109373574734185769195)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_static_id=>'save_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P33_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13764454628129427981)
,p_branch_name=>'Go to Page 90'
,p_branch_action=>'f?p=&APP_ID.:90:&SESSION.::&DEBUG.::P90_HEADER_ID:&P33_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(109373783842226272631)
,p_branch_sequence=>10
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109404618235131427840)
,p_name=>'P33_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109404618117350427839)
,p_name=>'P33_CREATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761510639945552211)
,p_name=>'P33_EMP_ADDRESS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'Alamat'
,p_placeholder=>'Tolong isikan alamat karyawan'
,p_source=>'EMP_ADDRESS'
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
 p_id=>wwv_flow_imp.id(13761510759922552212)
,p_name=>'P33_EMP_BIRTH_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'Tanggal Lahir'
,p_placeholder=>'Tolong isikan tanggal lahir karyawan'
,p_format_mask=>'DD-MON-YYYY'
,p_source=>'EMP_BIRTH_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_and_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_on', 'FOCUS',
  'show_time', 'N',
  'use_defaults', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761510962365552214)
,p_name=>'P33_EMP_CITIZEN_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'NIK KTP'
,p_placeholder=>'Tolong isikan NIK KTP Karyawan'
,p_source=>'EMP_CITIZEN_ID'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109404028377245584482)
,p_name=>'P33_EMP_DEPT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'Departemen/Unit'
,p_placeholder=>'Tolong isikan departemen/unit karyawan'
,p_source=>'EMP_DEPT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DEPARTMENT FROM XTD_PRTDV_DEPARTMENT',
'ORDER BY DEPARTMENT ASC;'))
,p_lov_display_null=>'YES'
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
 p_id=>wwv_flow_imp.id(13761511176700552217)
,p_name=>'P33_EMP_HOSPITAL_LOCATION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'Rawat Jalan/Inap di'
,p_placeholder=>'Tolong isikan dirawat jalan/inap di mana'
,p_source=>'EMP_HOSPITAL_LOCATION'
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
 p_id=>wwv_flow_imp.id(13761510483671552210)
,p_name=>'P33_EMP_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'NIK Karyawan'
,p_placeholder=>'Tolong isikan Nomor Induk Karyawan'
,p_source=>'EMP_ID'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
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
 p_id=>wwv_flow_imp.id(13761510794383552213)
,p_name=>'P33_EMP_JOB'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'Jabatan & Masa Kerja'
,p_placeholder=>'Tolong isikan jabatan dan masa kerja karyawan'
,p_source=>'EMP_JOB'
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
 p_id=>wwv_flow_imp.id(13764144919009922780)
,p_name=>'P33_EMP_KPJ_NUM'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'No. KPJ'
,p_placeholder=>'Tolong isikan No. KPJ Karyawan'
,p_source=>'EMP_KPJ_NUM'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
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
 p_id=>wwv_flow_imp.id(109404028345083584481)
,p_name=>'P33_EMP_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'Nama Karyawan'
,p_placeholder=>'Tolong isikan nama karyawan'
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
 p_id=>wwv_flow_imp.id(13763707216893407773)
,p_name=>'P33_EMP_SUPERIOR'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'EMP_SUPERIOR'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109404028157961584479)
,p_name=>'P33_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763706927420407770)
,p_name=>'P33_INC_CAUSE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'INC_CAUSE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761511448211552219)
,p_name=>'P33_INC_CHRONOLOGY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'INC_CHRONOLOGY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761511002936552215)
,p_name=>'P33_INC_DATE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'Tanggal & Waktu Kejadian'
,p_placeholder=>'Tolong isikan tanggal kejadian'
,p_format_mask=>'DD-MON-YYYY HH24:MI'
,p_source=>'INC_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357921489794419828)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_and_behavior', 'MONTH-PICKER:YEAR-PICKER:NUMBER-OF-MONTH:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_on', 'FOCUS',
  'show_time', 'Y',
  'time_increment', '1',
  'use_defaults', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763706996106407771)
,p_name=>'P33_INC_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'INC_IMPACT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761511063190552216)
,p_name=>'P33_INC_LOCATION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_prompt=>'Lokasi Kejadian'
,p_placeholder=>'Tolong isikan lokasi kejadian'
,p_source=>'INC_LOCATION'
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
 p_id=>wwv_flow_imp.id(13761510366180552209)
,p_name=>'P33_INC_REPORT_NUM'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'INC_REPORT_NUM'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13763707138754407772)
,p_name=>'P33_INC_TREATMENT_PLAN'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'INC_TREATMENT_PLAN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761511293535552218)
,p_name=>'P33_INC_TYPE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'INC_TYPE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13803744587760700320)
,p_name=>'P33_TIMEPICKER'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13803744156776700314)
,p_format_mask=>'HH24:MI'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_tag_attributes=>'class="apex-item-timepicker"'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109404618427331427842)
,p_name=>'P33_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109404618290760427841)
,p_name=>'P33_UPDATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_item_source_plug_id=>wwv_flow_imp.id(109404026891404584469)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109373832809307403603)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109373832465950400016)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109373833238458403604)
,p_event_id=>wwv_flow_imp.id(109373832809307403603)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109373842242187530750)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>20
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109404026891404584469)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109373842675725530751)
,p_event_id=>wwv_flow_imp.id(109373842242187530750)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109404026891404584469)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13764457561331428010)
,p_name=>'Timepicker'
,p_static_id=>'timepicker'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13764457652985428011)
,p_event_id=>wwv_flow_imp.id(13764457561331428010)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P33_INC_TIMEPICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    '$(".apex-item-timepicker").timepicker({',
    '    timeFormat: "HH:mm", // format waktu ',
    '    interval: 1,        // interval menit',
    '    minTime: "00:00",    // waktu minimum',
    '    maxTime: "23:59",    // waktu maksimum',
    '    startTime: "00:00",  // waktu awal',
    '    dynamic: false,',
    '    dropdown: true,',
    '    scrollbar: true',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109373830448236385535)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>34838661661048175
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764720605375580875)
,p_process_sequence=>30
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Risk '
,p_static_id=>'delete-risk'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_INCIDENT_REPORT XPIR',
'    WHERE XPIR.ID = :P33_ID;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'An error has been occured. Please contact the administrator.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13764455055504427985)
,p_process_success_message=>'A row was successfully deleted.'
,p_internal_uid=>39176742647947406
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13763710286643407804)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Form Insert into XTD_PRTDV_INCIDENT_REPORT'
,p_static_id=>'form-insert-into-xtd-prtdv-incident-report'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_new_inc_report_num VARCHAR2(20);',
'    l_seq_number         NUMBER;',
'begin',
'    l_seq_number := SEQ_INC_REPORT_NUM.nextval;',
'',
'    l_new_inc_report_num := ''IC-'' || to_char(sysdate, ''YYYY-MM'') || ''-'' || lpad(l_seq_number, 2, ''0'');',
'',
'    :P33_INC_REPORT_NUM := l_new_inc_report_num;',
'',
'    insert into XTD_PRTDV_INCIDENT_REPORT (',
'           ID,',
'           INC_REPORT_NUM,',
'           EMP_ID,',
'           EMP_NAME,',
'           EMP_ADDRESS,',
'           EMP_BIRTH_DATE,',
'           EMP_DEPT,',
'           EMP_JOB,',
'           EMP_CITIZEN_ID,',
'           INC_DATE,',
'           INC_LOCATION,',
'           EMP_HOSPITAL_LOCATION,',
'           INC_TYPE,',
'           INC_CHRONOLOGY,',
'           INC_CAUSE,',
'           INC_IMPACT,',
'           INC_TREATMENT_PLAN,',
'           EMP_SUPERIOR,',
'           CREATED_DATE,',
'           CREATED_BY,',
'           STATUS,',
'           EMP_KPJ_NUM',
'       )',
'       values (',
'           :P33_ID,',
'           l_new_inc_report_num,',
'           :P33_EMP_ID,',
'           :P33_EMP_NAME,',
'           :P33_EMP_ADDRESS,',
'           TO_DATE(:P33_EMP_BIRTH_DATE, ''DD-MON-YYYY''),',
'           :P33_EMP_DEPT,',
'           :P33_EMP_JOB,',
'           :P33_EMP_CITIZEN_ID,',
'           TO_DATE(:P33_INC_DATE, ''DD-MON-YYYY HH24:MI''),',
'           :P33_INC_LOCATION,',
'           :P33_EMP_HOSPITAL_LOCATION,',
'           :P33_INC_TYPE,',
'           :P33_INC_CHRONOLOGY,',
'           :P33_INC_CAUSE,',
'           :P33_INC_IMPACT,',
'           :P33_INC_TREATMENT_PLAN,',
'           :P33_EMP_SUPERIOR,',
'           sysdate,',
'           :APP_USER,',
'           ''NEW'',',
'           :P33_EMP_KPJ_NUM',
'       );',
'',
'    commit;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109373783842226272631)
,p_process_when=>'P33_ID'
,p_process_when_type=>'ITEM_IS_NULL'
,p_process_success_message=>'The New Incident Report was inserted successfully.'
,p_internal_uid=>38166423915774335
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764457708620428012)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Form Update XTD_PRTDV_INCIDENT_REPORT'
,p_static_id=>'form-update-xtd-prtdv-incident-report'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_existing_id NUMBER;',
'begin',
'    select count(*)',
'    into l_existing_id',
'    from XTD_PRTDV_INCIDENT_REPORT',
'    where ID = :P33_ID;',
'',
'    if l_existing_id = 0 then',
'        raise_application_error(-20001, ''Data tidak ditemukan untuk ID tersebut.'');',
'    end if;',
'',
'    update XTD_PRTDV_INCIDENT_REPORT',
'    set ',
'        EMP_ID                = :P33_EMP_ID,',
'        EMP_NAME              = :P33_EMP_NAME,',
'        EMP_ADDRESS           = :P33_EMP_ADDRESS,',
'        EMP_BIRTH_DATE        = TO_DATE(:P33_EMP_BIRTH_DATE, ''DD-MON-YYYY''),',
'        EMP_DEPT              = :P33_EMP_DEPT,',
'        EMP_JOB               = :P33_EMP_JOB,',
'        EMP_CITIZEN_ID        = :P33_EMP_CITIZEN_ID,',
'        INC_DATE              = TO_DATE(:P33_INC_DATE, ''DD-MON-YYYY HH24:MI''),',
'        INC_LOCATION          = :P33_INC_LOCATION,',
'        EMP_HOSPITAL_LOCATION = :P33_EMP_HOSPITAL_LOCATION,',
'        INC_TYPE              = :P33_INC_TYPE,',
'        INC_CHRONOLOGY        = :P33_INC_CHRONOLOGY,',
'        INC_CAUSE             = :P33_INC_CAUSE,',
'        INC_IMPACT            = :P33_INC_IMPACT,',
'        INC_TREATMENT_PLAN    = :P33_INC_TREATMENT_PLAN,',
'        EMP_SUPERIOR          = :P33_EMP_SUPERIOR,',
'        UPDATED_DATE          = sysdate,',
'        UPDATED_BY            = :APP_USER,',
'        -- STATUS                = ''ON PROGRESS'',',
'        EMP_KPJ_NUM           = :P33_EMP_KPJ_NUM',
'    where ID = :P33_ID;',
'',
'    commit;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13764455137175427986)
,p_process_when=>'P33_ID'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_internal_uid=>38913845892794543
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109373793372930272642)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109404026891404584469)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Incident Report'
,p_static_id=>'initialize-form-incident-report'
,p_internal_uid=>34801586354935282
);
wwv_flow_imp.component_end;
end;
/

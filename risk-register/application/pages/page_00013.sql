prompt --application/pages/page_00013
begin
--   Manifest
--     PAGE: 00013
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
 p_id=>13
,p_name=>'Residual Risk Edit'
,p_alias=>'RESIDUAL-RISK-EDIT'
,p_page_mode=>'MODAL'
,p_step_title=>'Residual Risk Edit'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109433182279787743495)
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
 p_id=>wwv_flow_imp.id(109433159360277743477)
,p_plug_name=>'Residual Risk Edit'
,p_static_id=>'residual-risk-edit'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.ID,',
'       p.RISK_ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIRECTORATE,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.RISK_CATEGORY,',
'       p.RISK_DESCRIPTION,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC',
'  from XTD_PRTDV_DEPT_KPI p'))
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109360854145955215476)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109433182279787743495)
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
 p_id=>wwv_flow_imp.id(109360855378922215478)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109433182279787743495)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_warn_on_unsaved_changes=>null
,p_confirm_message=>'Apakah informasi yang Anda berikan sudah benar?'
,p_button_condition=>'P13_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109360854497029215477)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109433182279787743495)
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
,p_button_condition=>'P13_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109360854946711215478)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109433182279787743495)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P13_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109403960090729779381)
,p_name=>'P13_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Company'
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
 p_id=>wwv_flow_imp.id(109362756960105158161)
,p_name=>'P13_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Directorate'
,p_source=>'DIRECTORATE'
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
 p_id=>wwv_flow_imp.id(109403960337817779383)
,p_name=>'P13_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Division'
,p_source=>'DIVISION'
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
 p_id=>wwv_flow_imp.id(109433162002686743489)
,p_name=>'P13_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109403960233500779382)
,p_name=>'P13_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Period'
,p_source=>'PERIOD'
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
 p_id=>wwv_flow_imp.id(109360719049476410386)
,p_name=>'P13_RESIDUAL_DUE_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Due Date'
,p_source=>'RESIDUAL_DUE_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109360718366142410379)
,p_name=>'P13_RESIDUAL_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Impact'
,p_source=>'RESIDUAL_IMPACT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Insignificant'' AS display_value, ''Insignificant'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Minor'' AS display_value, ''Minor'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Moderate'' AS display_value, ''Moderate'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Major'' AS display_value, ''Major'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Catastrophic'' AS display_value, ''Catastrophic'' AS return_value FROM dual'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_cMaxlength=>16000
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
 p_id=>wwv_flow_imp.id(109360718744938410383)
,p_name=>'P13_RESIDUAL_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Impact Reason'
,p_source=>'RESIDUAL_IMPACT_REASON'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>16000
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
 p_id=>wwv_flow_imp.id(109360718418848410380)
,p_name=>'P13_RESIDUAL_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Likelihood'
,p_source=>'RESIDUAL_LIKELIHOOD'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Rare'' AS display_value, ''Rare'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Unlikely'' AS display_value, ''Unlikely'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Possible'' AS display_value, ''Possible'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Likely'' AS display_value, ''Likely'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Almost Certain'' AS display_value, ''Almost Certain'' AS return_value FROM dual'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_cMaxlength=>16000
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
 p_id=>wwv_flow_imp.id(109360718818715410384)
,p_name=>'P13_RESIDUAL_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Likelihood Reason'
,p_source=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>16000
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
 p_id=>wwv_flow_imp.id(109360718559039410381)
,p_name=>'P13_RESIDUAL_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_source=>'RESIDUAL_OVERALL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109360719119912410387)
,p_name=>'P13_RESIDUAL_TREATMENT_PIC'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'PIC'
,p_source=>'RESIDUAL_TREATMENT_PIC'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>16000
,p_cHeight=>1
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
 p_id=>wwv_flow_imp.id(109360718973753410385)
,p_name=>'P13_RESIDUAL_TREATMENT_PLAN'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Treatment Plan'
,p_source=>'RESIDUAL_TREATMENT_PLAN'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>16000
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
 p_id=>wwv_flow_imp.id(109360718617289410382)
,p_name=>'P13_RISK_ACCEPTED'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Risk Accepted?'
,p_source=>'RISK_ACCEPTED'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Yes'' AS display_value, ''yes'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''No'' AS display_value, ''no'' AS return_value FROM dual'))
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109382571176068288485)
,p_name=>'P13_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Risk Category'
,p_source=>'RISK_CATEGORY'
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
 p_id=>wwv_flow_imp.id(109382571042363288484)
,p_name=>'P13_RISK_DESCRIPTION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Risk Description'
,p_source=>'RISK_DESCRIPTION'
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
 p_id=>wwv_flow_imp.id(109433946986839186892)
,p_name=>'P13_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Risk ID'
,p_source=>'RISK_ID'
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
 p_id=>wwv_flow_imp.id(109403960393706779384)
,p_name=>'P13_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_item_source_plug_id=>wwv_flow_imp.id(109433159360277743477)
,p_prompt=>'Risk Owner'
,p_source=>'RISK_OWNER'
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
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109360856328392215479)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109360854145955215476)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109360856836261215480)
,p_event_id=>wwv_flow_imp.id(109360856328392215479)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109360855958993215479)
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
,p_internal_uid=>21864172417878119
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109360853058679215475)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109433159360277743477)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Dept Kpi'
,p_static_id=>'initialize-form-dept-kpi'
,p_internal_uid=>21861272103878115
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109360853478654215476)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109433159360277743477)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Dept Kpi'
,p_static_id=>'process-form-dept-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>21861692078878116
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109363315114698633687)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Residual Overall Value'
,p_static_id=>'set-residual-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.overall',
'    into :P13_RESIDUAL_OVERALL',
'    from xtd_prtdv_overall p',
'    where impact = :P13_RESIDUAL_IMPACT',
'    and likelihood = :P13_RESIDUAL_LIKELIHOOD;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil.'
,p_internal_uid=>24323328123296327
);
wwv_flow_imp.component_end;
end;
/

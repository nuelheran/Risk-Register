prompt --application/pages/page_00003
begin
--   Manifest
--     PAGE: 00003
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
 p_id=>3
,p_name=>'Risk Register Edit'
,p_alias=>'RISK-REGISTER-EDIT'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Register Edit'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>'MUST_NOT_BE_PUBLIC_USER'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(218559526437032373056)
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
 p_id=>wwv_flow_imp.id(218559519137124373048)
,p_plug_name=>'Risk Profile Edit'
,p_static_id=>'risk-profile-edit'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       KPI,',
'       KPI_ACTIVITY,',
'       INHERENT_RISK,',
'       INHERENT_LOSS_EVENT,',
'       INHERENT_CAUSE,',
'       INHERENT_CONSEQUENCES,',
'       INHERENT_OPPORTUNITY,',
'       RISK_CATEGORY,',
'       INHERENT_IMPACT,',
'       INHERENT_LIKELIHOOD,',
'       INHERENT_OVERALL,',
'       INHERENT_IMPACT_REASON,',
'       INHERENT_LIKELIHOOD_REASON,',
'       INHERENT_EXISTING_CONTROL,',
'       RESIDUAL_IMPACT,',
'       RESIDUAL_LIKELIHOOD,',
'       RESIDUAL_OVERALL,',
'       RISK_ACCEPTED,',
'       RESIDUAL_IMPACT_REASON,',
'       RESIDUAL_LIKELIHOOD_REASON,',
'       RESIDUAL_TREATMENT_PLAN,',
'       RESIDUAL_DUE_DATE,',
'       RESIDUAL_TREATMENT_PIC,',
'       EXPECTED_RISK_IMPACT,',
'       EXPECTED_RISK_LIKELIHOOD,',
'       EXPECTED_RISK_OVERALL,',
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY,',
'       RISK_ID,',
'       COMPANY,',
'       DIRECTORATE,',
'       PERIOD,',
'       DIVISION,',
'       RISK_OWNER,',
'       STATUS',
'  from XTD_PRTDV_DEPT_KPI'))
,p_is_editable=>true
,p_edit_operations=>'i:u'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(122824550552171280453)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(218559526437032373056)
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
 p_id=>wwv_flow_imp.id(122824551754985280454)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(218559526437032373056)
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
,p_button_condition=>'P3_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(122824551000544280453)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(218559526437032373056)
,p_button_name=>'Help'
,p_static_id=>'help'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922054159419828)
,p_button_image_alt=>'Help'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::P11_ID:&P11_ID.'
,p_icon_css_classes=>'fa-question-circle-o'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(122824551381843280453)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(218559526437032373056)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218559524063992373064)
,p_name=>'P3_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>360
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Company </b>'
,p_source=>'COMPANY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select COMPANY_NAME ',
'from XTD_PRTDV_COMPANY',
'where COMPANY_NAME = (SELECT company FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);'))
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
 p_id=>wwv_flow_imp.id(218559526097320373066)
,p_name=>'P3_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>410
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218559525737207373065)
,p_name=>'P3_CREATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>400
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218492101744469410216)
,p_name=>'P3_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>370
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Directorate </b>'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DIRECTORATE',
'from XTD_PRTDV_DIRECTORATE ',
'where DIRECTORATE = (SELECT DIRECTORATE FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'and ID = (SELECT DIRECTORATE_ID FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);'))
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
 p_id=>wwv_flow_imp.id(218559524902321373065)
,p_name=>'P3_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>380
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Division </b>'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DIVISION',
'from XTD_PRTDV_DIVISION ',
'where DIVISION = (SELECT DIVISION FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'and ID = (SELECT DIVISION_ID FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);'))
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
 p_id=>wwv_flow_imp.id(218545850923211244246)
,p_name=>'P3_EXPECTED_RISK_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>330
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Expected Risk Impact </b>'
,p_placeholder=>'--Please select expected risk impact--'
,p_source=>'EXPECTED_RISK_IMPACT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545851038455244247)
,p_name=>'P3_EXPECTED_RISK_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>340
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Expected Risk Likelihood </b>'
,p_placeholder=>'--Please select expected risk likelihood--'
,p_source=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select likelihood',
'from xtd_prtdv_likelihood',
'order by ID',
'',
''))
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545851095297244248)
,p_name=>'P3_EXPECTED_RISK_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>350
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Expected Risk Overall </b>'
,p_source=>'EXPECTED_RISK_OVERALL'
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
 p_id=>wwv_flow_imp.id(218559523253807373063)
,p_name=>'P3_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545524433191658079)
,p_name=>'P3_INHERENT_CAUSE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'Cause'
,p_source=>'INHERENT_CAUSE'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545524544911658080)
,p_name=>'P3_INHERENT_CONSEQUENCES'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'Consequences'
,p_source=>'INHERENT_CONSEQUENCES'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545525080033658086)
,p_name=>'P3_INHERENT_EXISTING_CONTROL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'Existing Control'
,p_source=>'INHERENT_EXISTING_CONTROL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545524638571658081)
,p_name=>'P3_INHERENT_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Inherent Impact </b>'
,p_placeholder=>'--Please select inherent risk impact--'
,p_source=>'INHERENT_IMPACT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545524941722658084)
,p_name=>'P3_INHERENT_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'Inherent Impact Reason'
,p_source=>'INHERENT_IMPACT_REASON'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545524760962658082)
,p_name=>'P3_INHERENT_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Inherent Likelihood </b>'
,p_placeholder=>'--Please select inherent risk likelihood--'
,p_source=>'INHERENT_LIKELIHOOD'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.likelihood ',
'from xtd_prtdv_likelihood p',
'order by ID'))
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545525000463658085)
,p_name=>'P3_INHERENT_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'Inherent Likelihood Reason'
,p_source=>'INHERENT_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545524180948658077)
,p_name=>'P3_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'Risk/Loss Event/Issue'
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
 p_id=>wwv_flow_imp.id(218545524283025658078)
,p_name=>'P3_INHERENT_OPPORTUNITY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'Opportunity'
,p_source=>'INHERENT_OPPORTUNITY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545524801577658083)
,p_name=>'P3_INHERENT_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Inherent Overall </b>'
,p_source=>'INHERENT_OVERALL'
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
 p_id=>wwv_flow_imp.id(218512510174984924061)
,p_name=>'P3_INHERENT_RISK'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'What Could Go Wrong?'
,p_source=>'INHERENT_RISK'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>1
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218512510124913924060)
,p_name=>'P3_KPI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'KPI'
,p_placeholder=>'-- Please select KPI --'
,p_source=>'KPI'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545523932455658074)
,p_name=>'P3_KPI_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'Activity'
,p_source=>'KPI_ACTIVITY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218559524538226373064)
,p_name=>'P3_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'Period'
,p_placeholder=>'-- Please select period --'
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
 p_id=>wwv_flow_imp.id(218545850709117244244)
,p_name=>'P3_RESIDUAL_DUE_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>310
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Due Date </b>'
,p_format_mask=>'DD-MON-YYYY'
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
  'show_time', 'Y',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545525234759658087)
,p_name=>'P3_RESIDUAL_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Residual Impact </b>'
,p_placeholder=>'--Please select residual risk impact--'
,p_source=>'RESIDUAL_IMPACT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545850414438244241)
,p_name=>'P3_RESIDUAL_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>280
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Residual Impact Reason </b>'
,p_source=>'RESIDUAL_IMPACT_REASON'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545525363637658088)
,p_name=>'P3_RESIDUAL_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Residual Likelihood </b>'
,p_placeholder=>'--Please select residual risk likelihood--'
,p_source=>'RESIDUAL_LIKELIHOOD'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.likelihood ',
'from xtd_prtdv_likelihood p',
'order by ID'))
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545850517877244242)
,p_name=>'P3_RESIDUAL_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>290
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Residual Likelihood Reason </b>'
,p_source=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545525431461658089)
,p_name=>'P3_RESIDUAL_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Residual Overall </b>'
,p_source=>'RESIDUAL_OVERALL'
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
 p_id=>wwv_flow_imp.id(218545850786032244245)
,p_name=>'P3_RESIDUAL_TREATMENT_PIC'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>320
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> PIC </b>'
,p_source=>'RESIDUAL_TREATMENT_PIC'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545850584270244243)
,p_name=>'P3_RESIDUAL_TREATMENT_PLAN'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>300
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Treatment Plan </b>'
,p_source=>'RESIDUAL_TREATMENT_PLAN'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>2
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'Y',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218545850297171244240)
,p_name=>'P3_RISK_ACCEPTED'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>270
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Risk Accepted? </b>'
,p_source=>'RISK_ACCEPTED'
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
 p_id=>wwv_flow_imp.id(218547427915560817855)
,p_name=>'P3_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Risk Category </b>'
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
 p_id=>wwv_flow_imp.id(218559523715175373064)
,p_name=>'P3_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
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
 p_id=>wwv_flow_imp.id(218559525269440373065)
,p_name=>'P3_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>390
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_prompt=>'<b> Risk Owner </b>'
,p_source=>'RISK_OWNER'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DEPARTMENT',
'from "XTD_PRTDV_DEPARTMENT"',
'where DEPARTMENT = (SELECT DEPARTMENT FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'and ID = (SELECT DEPARTMENT_ID FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);',
''))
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
 p_id=>wwv_flow_imp.id(218509248053705439579)
,p_name=>'P3_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_source=>'STATUS'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218559526949359373066)
,p_name=>'P3_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>430
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(218559526499441373066)
,p_name=>'P3_UPDATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>420
,p_item_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_item_source_plug_id=>wwv_flow_imp.id(218559519137124373048)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(122824560219696280460)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(122824550552171280453)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(122824560650432280460)
,p_event_id=>wwv_flow_imp.id(122824560219696280460)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(122824564656367280462)
,p_name=>'Set Value Expected Risk Overall'
,p_static_id=>'set-value-expected-risk-overall'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P3_EXPECTED_RISK_IMPACT,P3_EXPECTED_RISK_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(122824565185085280462)
,p_event_id=>wwv_flow_imp.id(122824564656367280462)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P3_EXPECTED_RISK_OVERALL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P3_EXPECTED_RISK_IMPACT,P3_EXPECTED_RISK_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select overall ',
    'from XTD_PRTDV_OVERALL',
    'where IMPACT = :P3_EXPECTED_RISK_IMPACT',
    'and LIKELIHOOD = :P3_EXPECTED_RISK_LIKELIHOOD;',
    '')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(122824558360453280459)
,p_name=>'Set Value Inherent Overall'
,p_static_id=>'set-value-inherent-overall'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P3_INHERENT_IMPACT,P3_INHERENT_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(122824558917610280459)
,p_event_id=>wwv_flow_imp.id(122824558360453280459)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P3_INHERENT_OVERALL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P3_INHERENT_IMPACT,P3_INHERENT_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select overall ',
    'from XTD_PRTDV_OVERALL',
    'where IMPACT = :P3_INHERENT_IMPACT',
    'and LIKELIHOOD = :P3_INHERENT_LIKELIHOOD;',
    '')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(122824562829230280461)
,p_name=>'Set Value Residual Overall'
,p_static_id=>'set-value-residual-overall'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P3_RESIDUAL_IMPACT,P3_RESIDUAL_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(122824563384930280462)
,p_event_id=>wwv_flow_imp.id(122824562829230280461)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P3_RESIDUAL_OVERALL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P3_RESIDUAL_IMPACT,P3_RESIDUAL_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select overall ',
    'from XTD_PRTDV_OVERALL',
    'where IMPACT = :P3_RESIDUAL_IMPACT',
    'and LIKELIHOOD = :P3_RESIDUAL_LIKELIHOOD;',
    '')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(122824559287310280460)
,p_name=>'Set Value Risk Accepted'
,p_static_id=>'set-value-risk-accepted'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P3_RESIDUAL_IMPACT,P3_RESIDUAL_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(122824559810855280460)
,p_event_id=>wwv_flow_imp.id(122824559287310280460)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P3_RISK_ACCEPTED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P3_RESIDUAL_IMPACT,P3_RESIDUAL_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.RISK_ACCEPTED from XTD_PRTDV_OVERALL p',
    'where p.IMPACT = :P3_RESIDUAL_IMPACT',
    'and p.LIKELIHOOD = :P3_RESIDUAL_LIKELIHOOD')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(122824561931349280461)
,p_name=>'Set Value Risk Category'
,p_static_id=>'set-value-risk-category'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P3_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(122824562478502280461)
,p_event_id=>wwv_flow_imp.id(122824561931349280461)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P3_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P3_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.category from xtd_prtdv_categories p',
    'where p.inherent_loss_event = :P3_INHERENT_LOSS_EVENT')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(122824561029707280461)
,p_name=>'Set Value Risk ID & Category'
,p_static_id=>'set-value-risk-id-category'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P3_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(122824561586493280461)
,p_event_id=>wwv_flow_imp.id(122824561029707280461)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P3_RISK_ID,P3_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P3_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P3_INHERENT_LOSS_EVENT',
    '-- and PERIOD = ''2025''',
    'and PERIOD = NVL(',
    '    (SELECT MAX(PERIOD) ',
    '     FROM XTD_PRTDV_CATEGORIES ',
    '     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
    '    EXTRACT(YEAR FROM SYSDATE) - 1',
    ')',
    ';')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(122824563760862280462)
,p_name=>'Set Value Risk ID & Category'
,p_static_id=>'set-value-risk-id-category-2'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P3_INHERENT_LOSS_EVENT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(122824564313071280462)
,p_event_id=>wwv_flow_imp.id(122824563760862280462)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P3_RISK_ID,P3_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P3_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P3_INHERENT_LOSS_EVENT;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824552364609280454)
,p_process_sequence=>260
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'Create,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>109090138142750296285
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824557171021280458)
,p_process_sequence=>150
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Expected Ovr ID'
,p_static_id=>'get-expected-ovr-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.EXPECTED_RISK_OVERALL_ID = (SELECT ID ',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.EXPECTED_RISK_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.EXPECTED_RISK_LIKELIHOOD',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090142949162296289
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824555193619280457)
,p_process_sequence=>200
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get ID XTD_PRTDV_DEPT_KPI'
,p_static_id=>'get-id-xtd-prtdv-dept-kpi'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI_REVIEW p',
'SET p.ID = (SELECT MAX(ID)',
'                    FROM XTD_PRTDV_DEPT_KPI q',
'                    WHERE 1=1',
'                    AND q.RISK_OWNER = p.RISK_OWNER',
'                    AND q.RISK_ID = p.RISK_ID',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090140971760296288
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824557558192280458)
,p_process_sequence=>130
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Inherent Ovr ID'
,p_static_id=>'get-inherent-ovr-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.INHERENT_OVERALL_ID = (SELECT ID ',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.INHERENT_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.INHERENT_LIKELIHOOD',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090143336333296289
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824556747542280458)
,p_process_sequence=>140
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Residual Ovr ID'
,p_static_id=>'get-residual-ovr-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.RESIDUAL_OVERALL_ID = (SELECT ID ',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.RESIDUAL_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.RESIDUAL_LIKELIHOOD',
'                    )',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090142525683296289
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824555608697280457)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET STATUS'
,p_static_id=>'get-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
':P3_STATUS := ''ON PROGRESS'';',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(122824551381843280453)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090141386838296288
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824549439222280452)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(218559519137124373048)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Kpi'
,p_static_id=>'initialize-form-kpi'
,p_internal_uid=>109090135217363296283
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824554780452280457)
,p_process_sequence=>160
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVIEW'
,p_static_id=>'insert-into-prtdv-dept-kpi-review'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'INSERT INTO XTD_PRTDV_DEPT_KPI_REVIEW q (',
'    q.ID,',
'    q.risk_id, ',
'    q.company, ',
'    q.directorate, ',
'    q.division, ',
'    q.risk_owner, ',
'    q.period, ',
'    q.kpi, ',
'    q.kpi_activity, ',
'    q.inherent_risk, ',
'    q.inherent_loss_event, ',
'    q.inherent_cause, ',
'    q.inherent_consequences, ',
'    q.inherent_opportunity, ',
'    q.risk_category, ',
'    q.inherent_impact, ',
'    q.inherent_likelihood, ',
'    q.inherent_overall, ',
'    q.inherent_impact_reason, ',
'    q.inherent_likelihood_reason, ',
'    q.inherent_existing_control, ',
'    q.residual_impact, ',
'    q.residual_likelihood, ',
'    q.residual_overall,',
'    q.risk_accepted,',
'    q.residual_impact_reason,',
'    q.residual_likelihood_reason,',
'    q.residual_treatment_plan,',
'    q.residual_due_date,',
'    q.residual_treatment_pic,',
'    q.expected_risk_impact,',
'    q.expected_risk_likelihood,',
'    q.expected_risk_overall,',
'    q.company_id, ',
'    q.directorate_id, ',
'    q.division_id, ',
'    q.department_id)',
'SELECT ',
'    p.ID,',
'    p.risk_id,',
'    p.company,',
'    p.directorate,',
'    p.division,',
'    p.risk_owner,',
'    p.period,',
'    p.kpi,',
'    p.kpi_activity,',
'    p.inherent_risk,',
'    p.inherent_loss_event,',
'    p.inherent_cause,',
'    p.inherent_consequences,',
'    p.inherent_opportunity,',
'    p.risk_category,',
'    p.inherent_impact,',
'    p.inherent_likelihood,',
'    p.inherent_overall,',
'    p.inherent_impact_reason,',
'    p.inherent_likelihood_reason,',
'    p.inherent_existing_control,',
'    p.residual_impact,',
'    p.residual_likelihood,',
'    p.residual_overall,',
'    p.risk_accepted,',
'    p.residual_impact_reason,',
'    p.residual_likelihood_reason,',
'    p.residual_treatment_plan,',
'    p.residual_due_date,',
'    p.residual_treatment_pic,',
'    p.expected_risk_impact,',
'    p.expected_risk_likelihood,',
'    p.expected_risk_overall,',
'    p.company_id,',
'    p.directorate_id,',
'    p.division_id,',
'    p.department_id',
'FROM xtd_prtdv_dept_kpi p',
'WHERE 1=1',
'AND p.ID = :P3_ID',
'  AND NOT EXISTS (',
'    SELECT 1',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW q',
'    WHERE q.ID = p.ID',
')',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090140558593296288
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824553214219280454)
,p_process_sequence=>170
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVIEW_1'
,p_static_id=>'insert-into-prtdv-dept-kpi-review-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI_REVIEW dest',
'SET ',
'    (',
'    dest.risk_id,',
'    dest.company,',
'    dest.directorate,',
'    dest.division,',
'    dest.risk_owner,',
'    dest.period,',
'    dest.kpi,',
'    dest.kpi_activity,',
'    dest.inherent_risk,',
'    dest.inherent_loss_event,',
'    dest.inherent_cause,',
'    dest.inherent_consequences,',
'    dest.inherent_opportunity,',
'    dest.risk_category,',
'    dest.inherent_impact,',
'    dest.inherent_likelihood,',
'    dest.inherent_overall,',
'    dest.inherent_impact_reason,',
'    dest.inherent_likelihood_reason,',
'    dest.inherent_existing_control,',
'    dest.residual_impact,',
'    dest.residual_likelihood,',
'    dest.residual_overall,',
'    dest.risk_accepted,',
'    dest.residual_impact_reason,',
'    dest.residual_likelihood_reason,',
'    dest.residual_treatment_plan,',
'    dest.residual_due_date,',
'    dest.residual_treatment_pic,',
'    dest.expected_risk_impact,',
'    dest.expected_risk_likelihood,',
'    dest.expected_risk_overall,',
'    dest.company_id, ',
'    dest.directorate_id, ',
'    dest.division_id, ',
'    dest.department_id',
'    ) = ',
'    (',
'    SELECT ',
'        src.risk_id,',
'        src.company,',
'        src.directorate,',
'        src.division,',
'        src.risk_owner,',
'        src.period,',
'        src.kpi,',
'        src.kpi_activity,',
'        src.inherent_risk,',
'        src.inherent_loss_event,',
'        src.inherent_cause,',
'        src.inherent_consequences,',
'        src.inherent_opportunity,',
'        src.risk_category,',
'        src.inherent_impact,',
'        src.inherent_likelihood,',
'        src.inherent_overall,',
'        src.inherent_impact_reason,',
'        src.inherent_likelihood_reason,',
'        src.inherent_existing_control,',
'        src.residual_impact,',
'        src.residual_likelihood,',
'        src.residual_overall,',
'        src.risk_accepted,',
'        src.residual_impact_reason,',
'        src.residual_likelihood_reason,',
'        src.residual_treatment_plan,',
'        src.residual_due_date,',
'        src.residual_treatment_pic,',
'        src.expected_risk_impact,',
'        src.expected_risk_likelihood,',
'        src.expected_risk_overall,',
'        src.company_id,',
'        src.directorate_id,',
'        src.division_id,',
'        src.department_id',
'    FROM xtd_prtdv_dept_kpi src',
'    WHERE dest.ID = src.ID',
'    );',
'',
'INSERT INTO XTD_PRTDV_DEPT_KPI_REVIEW (',
'    ID,',
'    risk_id, ',
'    company, ',
'    directorate, ',
'    division, ',
'    risk_owner, ',
'    period, ',
'    kpi, ',
'    kpi_activity, ',
'    inherent_risk, ',
'    inherent_loss_event, ',
'    inherent_cause, ',
'    inherent_consequences, ',
'    inherent_opportunity, ',
'    risk_category, ',
'    inherent_impact, ',
'    inherent_likelihood, ',
'    inherent_overall, ',
'    inherent_impact_reason, ',
'    inherent_likelihood_reason, ',
'    inherent_existing_control, ',
'    residual_impact, ',
'    residual_likelihood, ',
'    residual_overall,',
'    risk_accepted,',
'    residual_impact_reason,',
'    residual_likelihood_reason,',
'    residual_treatment_plan,',
'    residual_due_date,',
'    residual_treatment_pic,',
'    expected_risk_impact,',
'    expected_risk_likelihood,',
'    expected_risk_overall,',
'    company_id, ',
'    directorate_id, ',
'    division_id, ',
'    department_id',
')',
'SELECT ',
'    p.ID,',
'    p.risk_id,',
'    p.company,',
'    p.directorate,',
'    p.division,',
'    p.risk_owner,',
'    p.period,',
'    p.kpi,',
'    p.kpi_activity,',
'    p.inherent_risk,',
'    p.inherent_loss_event,',
'    p.inherent_cause,',
'    p.inherent_consequences,',
'    p.inherent_opportunity,',
'    p.risk_category,',
'    p.inherent_impact,',
'    p.inherent_likelihood,',
'    p.inherent_overall,',
'    p.inherent_impact_reason,',
'    p.inherent_likelihood_reason,',
'    p.inherent_existing_control,',
'    p.residual_impact,',
'    p.residual_likelihood,',
'    p.residual_overall,',
'    p.risk_accepted,',
'    p.residual_impact_reason,',
'    p.residual_likelihood_reason,',
'    p.residual_treatment_plan,',
'    p.residual_due_date,',
'    p.residual_treatment_pic,',
'    p.expected_risk_impact,',
'    p.expected_risk_likelihood,',
'    p.expected_risk_overall,',
'    p.company_id,',
'    p.directorate_id,',
'    p.division_id,',
'    p.department_id',
'FROM xtd_prtdv_dept_kpi p',
'WHERE NOT EXISTS (',
'    SELECT 1',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW q',
'    WHERE q.ID = p.ID',
');',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090138992360296285
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824553602535280455)
,p_process_sequence=>180
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVIEW_1_1'
,p_static_id=>'insert-into-prtdv-dept-kpi-review-3'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'MERGE INTO XTD_PRTDV_DEPT_KPI_REVIEW q',
'USING (',
'    SELECT ',
'        p.ID,',
'        p.risk_id,',
'        p.company,',
'        p.directorate,',
'        p.division,',
'        p.risk_owner,',
'        p.period,',
'        p.kpi,',
'        p.kpi_activity,',
'        p.inherent_risk,',
'        p.inherent_loss_event,',
'        p.inherent_cause,',
'        p.inherent_consequences,',
'        p.inherent_opportunity,',
'        p.risk_category,',
'        p.inherent_impact,',
'        p.inherent_likelihood,',
'        p.inherent_overall,',
'        p.inherent_impact_reason,',
'        p.inherent_likelihood_reason,',
'        p.inherent_existing_control,',
'        p.residual_impact,',
'        p.residual_likelihood,',
'        p.residual_overall,',
'        p.risk_accepted,',
'        p.residual_impact_reason,',
'        p.residual_likelihood_reason,',
'        p.residual_treatment_plan,',
'        p.residual_due_date,',
'        p.residual_treatment_pic,',
'        p.expected_risk_impact,',
'        p.expected_risk_likelihood,',
'        p.expected_risk_overall,',
'        p.company_id,',
'        p.directorate_id,',
'        p.division_id,',
'        p.department_id',
'    FROM xtd_prtdv_dept_kpi p',
'    WHERE p.ID = :P3_ID',
') p',
'ON (q.ID = p.ID)',
'WHEN MATCHED THEN',
'    UPDATE SET',
'        q.risk_id = p.risk_id,',
'        q.company = p.company,',
'        q.directorate = p.directorate,',
'        q.division = p.division,',
'        q.risk_owner = p.risk_owner,',
'        q.period = p.period,',
'        q.kpi = p.kpi,',
'        q.kpi_activity = p.kpi_activity,',
'        q.inherent_risk = p.inherent_risk,',
'        q.inherent_loss_event = p.inherent_loss_event,',
'        q.inherent_cause = p.inherent_cause,',
'        q.inherent_consequences = p.inherent_consequences,',
'        q.inherent_opportunity = p.inherent_opportunity,',
'        q.risk_category = p.risk_category,',
'        q.inherent_impact = p.inherent_impact,',
'        q.inherent_likelihood = p.inherent_likelihood,',
'        q.inherent_overall = p.inherent_overall,',
'        q.inherent_impact_reason = p.inherent_impact_reason,',
'        q.inherent_likelihood_reason = p.inherent_likelihood_reason,',
'        q.inherent_existing_control = p.inherent_existing_control,',
'        q.residual_impact = p.residual_impact,',
'        q.residual_likelihood = p.residual_likelihood,',
'        q.residual_overall = p.residual_overall,',
'        q.risk_accepted = p.risk_accepted,',
'        q.residual_impact_reason = p.residual_impact_reason,',
'        q.residual_likelihood_reason = p.residual_likelihood_reason,',
'        q.residual_treatment_plan = p.residual_treatment_plan,',
'        q.residual_due_date = p.residual_due_date,',
'        q.residual_treatment_pic = p.residual_treatment_pic,',
'        q.expected_risk_impact = p.expected_risk_impact,',
'        q.expected_risk_likelihood = p.expected_risk_likelihood,',
'        q.expected_risk_overall = p.expected_risk_overall,',
'        q.company_id = p.company_id,',
'        q.directorate_id = p.directorate_id,',
'        q.division_id = p.division_id,',
'        q.department_id = p.department_id',
'WHEN NOT MATCHED THEN',
'    INSERT (q.ID,',
'            q.risk_id, ',
'            q.company, ',
'            q.directorate, ',
'            q.division, ',
'            q.risk_owner, ',
'            q.period, ',
'            q.kpi, ',
'            q.kpi_activity, ',
'            q.inherent_risk, ',
'            q.inherent_loss_event, ',
'            q.inherent_cause, ',
'            q.inherent_consequences, ',
'            q.inherent_opportunity, ',
'            q.risk_category, ',
'            q.inherent_impact, ',
'            q.inherent_likelihood, ',
'            q.inherent_overall, ',
'            q.inherent_impact_reason, ',
'            q.inherent_likelihood_reason, ',
'            q.inherent_existing_control, ',
'            q.residual_impact, ',
'            q.residual_likelihood, ',
'            q.residual_overall,',
'            q.risk_accepted,',
'            q.residual_impact_reason,',
'            q.residual_likelihood_reason,',
'            q.residual_treatment_plan,',
'            q.residual_due_date,',
'            q.residual_treatment_pic,',
'            q.expected_risk_impact,',
'            q.expected_risk_likelihood,',
'            q.expected_risk_overall,',
'            q.company_id, ',
'            q.directorate_id, ',
'            q.division_id, ',
'            q.department_id)',
'    VALUES (p.ID,',
'            p.risk_id, ',
'            p.company, ',
'            p.directorate, ',
'            p.division, ',
'            p.risk_owner, ',
'            p.period, ',
'            p.kpi, ',
'            p.kpi_activity, ',
'            p.inherent_risk, ',
'            p.inherent_loss_event, ',
'            p.inherent_cause, ',
'            p.inherent_consequences, ',
'            p.inherent_opportunity, ',
'            p.risk_category, ',
'            p.inherent_impact, ',
'            p.inherent_likelihood, ',
'            p.inherent_overall, ',
'            p.inherent_impact_reason, ',
'            p.inherent_likelihood_reason, ',
'            p.inherent_existing_control, ',
'            p.residual_impact, ',
'            p.residual_likelihood, ',
'            p.residual_overall,',
'            p.risk_accepted,',
'            p.residual_impact_reason,',
'            p.residual_likelihood_reason,',
'            p.residual_treatment_plan,',
'            p.residual_due_date,',
'            p.residual_treatment_pic,',
'            p.expected_risk_impact,',
'            p.expected_risk_likelihood,',
'            p.expected_risk_overall,',
'            p.company_id, ',
'            p.directorate_id, ',
'            p.division_id, ',
'            p.department_id);',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090139380676296286
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824553940314280455)
,p_process_sequence=>190
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVIEW_1_1_1'
,p_static_id=>'insert-into-prtdv-dept-kpi-review-4'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_count NUMBER;',
'BEGIN',
'    SELECT COUNT(*)',
'    INTO v_count',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW',
'    WHERE ID = :P3_ID;',
'',
'    IF v_count > 0 THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVIEW q',
'        SET (q.risk_id,',
'            q.company, ',
'            q.directorate, ',
'            q.division, ',
'            q.risk_owner, ',
'            q.period, ',
'            q.kpi, ',
'            q.kpi_activity, ',
'            q.inherent_risk, ',
'            q.inherent_loss_event, ',
'            q.inherent_cause, ',
'            q.inherent_consequences, ',
'            q.inherent_opportunity, ',
'            q.risk_category, ',
'            q.inherent_impact, ',
'            q.inherent_likelihood, ',
'            q.inherent_overall, ',
'            q.inherent_impact_reason, ',
'            q.inherent_likelihood_reason, ',
'            q.inherent_existing_control, ',
'            q.residual_impact, ',
'            q.residual_likelihood, ',
'            q.residual_overall,',
'            q.risk_accepted,',
'            q.residual_impact_reason,',
'            q.residual_likelihood_reason,',
'            q.residual_treatment_plan,',
'            q.residual_due_date,',
'            q.residual_treatment_pic,',
'            q.expected_risk_impact,',
'            q.expected_risk_likelihood,',
'            q.expected_risk_overall,',
'            q.company_id, ',
'            q.directorate_id, ',
'            q.division_id, ',
'            q.department_id)',
'        = (SELECT ',
'                p.risk_id,',
'                p.company,',
'                p.directorate,',
'                p.division,',
'                p.risk_owner,',
'                p.period,',
'                p.kpi,',
'                p.kpi_activity,',
'                p.inherent_risk,',
'                p.inherent_loss_event,',
'                p.inherent_cause,',
'                p.inherent_consequences,',
'                p.inherent_opportunity,',
'                p.risk_category,',
'                p.inherent_impact,',
'                p.inherent_likelihood,',
'                p.inherent_overall,',
'                p.inherent_impact_reason,',
'                p.inherent_likelihood_reason,',
'                p.inherent_existing_control,',
'                p.residual_impact,',
'                p.residual_likelihood,',
'                p.residual_overall,',
'                p.risk_accepted,',
'                p.residual_impact_reason,',
'                p.residual_likelihood_reason,',
'                p.residual_treatment_plan,',
'                p.residual_due_date,',
'                p.residual_treatment_pic,',
'                p.expected_risk_impact,',
'                p.expected_risk_likelihood,',
'                p.expected_risk_overall,',
'                p.company_id,',
'                p.directorate_id,',
'                p.division_id,',
'                p.department_id',
'            FROM xtd_prtdv_dept_kpi p',
'            WHERE p.ID = :P3_ID)',
'        WHERE q.ID = :P3_ID;',
'    ELSE',
'        INSERT INTO XTD_PRTDV_DEPT_KPI_REVIEW (',
'            ID,',
'            risk_id, ',
'            company, ',
'            directorate, ',
'            division, ',
'            risk_owner, ',
'            period, ',
'            kpi, ',
'            kpi_activity, ',
'            inherent_risk, ',
'            inherent_loss_event, ',
'            inherent_cause, ',
'            inherent_consequences, ',
'            inherent_opportunity, ',
'            risk_category, ',
'            inherent_impact, ',
'            inherent_likelihood, ',
'            inherent_overall, ',
'            inherent_impact_reason, ',
'            inherent_likelihood_reason, ',
'            inherent_existing_control, ',
'            residual_impact, ',
'            residual_likelihood, ',
'            residual_overall,',
'            risk_accepted,',
'            residual_impact_reason,',
'            residual_likelihood_reason,',
'            residual_treatment_plan,',
'            residual_due_date,',
'            residual_treatment_pic,',
'            expected_risk_impact,',
'            expected_risk_likelihood,',
'            expected_risk_overall,',
'            company_id, ',
'            directorate_id, ',
'            division_id, ',
'            department_id',
'        )',
'        SELECT ',
'            p.ID,',
'            p.risk_id,',
'            p.company,',
'            p.directorate,',
'            p.division,',
'            p.risk_owner,',
'            p.period,',
'            p.kpi,',
'            p.kpi_activity,',
'            p.inherent_risk,',
'            p.inherent_loss_event,',
'            p.inherent_cause,',
'            p.inherent_consequences,',
'            p.inherent_opportunity,',
'            p.risk_category,',
'            p.inherent_impact,',
'            p.inherent_likelihood,',
'            p.inherent_overall,',
'            p.inherent_impact_reason,',
'            p.inherent_likelihood_reason,',
'            p.inherent_existing_control,',
'            p.residual_impact,',
'            p.residual_likelihood,',
'            p.residual_overall,',
'            p.risk_accepted,',
'            p.residual_impact_reason,',
'            p.residual_likelihood_reason,',
'            p.residual_treatment_plan,',
'            p.residual_due_date,',
'            p.residual_treatment_pic,',
'            p.expected_risk_impact,',
'            p.expected_risk_likelihood,',
'            p.expected_risk_overall,',
'            p.company_id,',
'            p.directorate_id,',
'            p.division_id,',
'            p.department_id',
'        FROM xtd_prtdv_dept_kpi p',
'        WHERE p.ID = :P3_ID;',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090139718455296286
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824554399553280456)
,p_process_sequence=>210
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVIEW_1_1_1_1'
,p_static_id=>'insert-into-prtdv-dept-kpi-review-5'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    ',
'    BEGIN',
'        MERGE INTO XTD_PRTDV_DEPT_KPI_REVIEW q',
'        USING (',
'            SELECT ',
'                p.ID,',
'                p.risk_id,',
'                p.company,',
'                p.directorate,',
'                p.division,',
'                p.risk_owner,',
'                p.period,',
'                p.kpi,',
'                p.kpi_activity,',
'                p.inherent_risk,',
'                p.inherent_loss_event,',
'                p.inherent_cause,',
'                p.inherent_consequences,',
'                p.inherent_opportunity,',
'                p.risk_category,',
'                p.inherent_impact,',
'                p.inherent_likelihood,',
'                p.inherent_overall,',
'                p.inherent_impact_reason,',
'                p.inherent_likelihood_reason,',
'                p.inherent_existing_control,',
'                p.residual_impact,',
'                p.residual_likelihood,',
'                p.residual_overall,',
'                p.risk_accepted,',
'                p.residual_impact_reason,',
'                p.residual_likelihood_reason,',
'                p.residual_treatment_plan,',
'                p.residual_due_date,',
'                p.residual_treatment_pic,',
'                p.expected_risk_impact,',
'                p.expected_risk_likelihood,',
'                p.expected_risk_overall,',
'                p.company_id,',
'                p.directorate_id,',
'                p.division_id,',
'                p.department_id',
'            FROM xtd_prtdv_dept_kpi p',
'        ) p',
'        ON (q.ID = p.ID)',
'        WHEN MATCHED THEN',
'            UPDATE SET',
'                q.risk_id = p.risk_id,',
'                q.company = p.company,',
'                q.directorate = p.directorate,',
'                q.division = p.division,',
'                q.risk_owner = p.risk_owner,',
'                q.period = p.period,',
'                q.kpi = p.kpi,',
'                q.kpi_activity = p.kpi_activity,',
'                q.inherent_risk = p.inherent_risk,',
'                q.inherent_loss_event = p.inherent_loss_event,',
'                q.inherent_cause = p.inherent_cause,',
'                q.inherent_consequences = p.inherent_consequences,',
'                q.inherent_opportunity = p.inherent_opportunity,',
'                q.risk_category = p.risk_category,',
'                q.inherent_impact = p.inherent_impact,',
'                q.inherent_likelihood = p.inherent_likelihood,',
'                q.inherent_overall = p.inherent_overall,',
'                q.inherent_impact_reason = p.inherent_impact_reason,',
'                q.inherent_likelihood_reason = p.inherent_likelihood_reason,',
'                q.inherent_existing_control = p.inherent_existing_control,',
'                q.residual_impact = p.residual_impact,',
'                q.residual_likelihood = p.residual_likelihood,',
'                q.residual_overall = p.residual_overall,',
'                q.risk_accepted = p.risk_accepted,',
'                q.residual_impact_reason = p.residual_impact_reason,',
'                q.residual_likelihood_reason = p.residual_likelihood_reason,',
'                q.residual_treatment_plan = p.residual_treatment_plan,',
'                q.residual_due_date = p.residual_due_date,',
'                q.residual_treatment_pic = p.residual_treatment_pic,',
'                q.expected_risk_impact = p.expected_risk_impact,',
'                q.expected_risk_likelihood = p.expected_risk_likelihood,',
'                q.expected_risk_overall = p.expected_risk_overall,',
'                q.company_id = p.company_id,',
'                q.directorate_id = p.directorate_id,',
'                q.division_id = p.division_id,',
'                q.department_id = p.department_id',
'        WHEN NOT MATCHED THEN',
'            INSERT (',
'                q.ID,',
'                q.risk_id, ',
'                q.company, ',
'                q.directorate, ',
'                q.division, ',
'                q.risk_owner, ',
'                q.period, ',
'                q.kpi, ',
'                q.kpi_activity, ',
'                q.inherent_risk, ',
'                q.inherent_loss_event, ',
'                q.inherent_cause, ',
'                q.inherent_consequences, ',
'                q.inherent_opportunity, ',
'                q.risk_category, ',
'                q.inherent_impact, ',
'                q.inherent_likelihood, ',
'                q.inherent_overall, ',
'                q.inherent_impact_reason, ',
'                q.inherent_likelihood_reason, ',
'                q.inherent_existing_control, ',
'                q.residual_impact, ',
'                q.residual_likelihood, ',
'                q.residual_overall,',
'                q.risk_accepted,',
'                q.residual_impact_reason,',
'                q.residual_likelihood_reason,',
'                q.residual_treatment_plan,',
'                q.residual_due_date,',
'                q.residual_treatment_pic,',
'                q.expected_risk_impact,',
'                q.expected_risk_likelihood,',
'                q.expected_risk_overall,',
'                q.company_id, ',
'                q.directorate_id, ',
'                q.division_id, ',
'                q.department_id',
'            ) VALUES (',
'                p.ID,',
'                p.risk_id,',
'                p.company,',
'                p.directorate,',
'                p.division,',
'                p.risk_owner,',
'                p.period,',
'                p.kpi,',
'                p.kpi_activity,',
'                p.inherent_risk,',
'                p.inherent_loss_event,',
'                p.inherent_cause,',
'                p.inherent_consequences,',
'                p.inherent_opportunity,',
'                p.risk_category,',
'                p.inherent_impact,',
'                p.inherent_likelihood,',
'                p.inherent_overall,',
'                p.inherent_impact_reason,',
'                p.inherent_likelihood_reason,',
'                p.inherent_existing_control,',
'                p.residual_impact,',
'                p.residual_likelihood,',
'                p.residual_overall,',
'                p.risk_accepted,',
'                p.residual_impact_reason,',
'                p.residual_likelihood_reason,',
'                p.residual_treatment_plan,',
'                p.residual_due_date,',
'                p.residual_treatment_pic,',
'                p.expected_risk_impact,',
'                p.expected_risk_likelihood,',
'                p.expected_risk_overall,',
'                p.company_id,',
'                p.directorate_id,',
'                p.division_id,',
'                p.department_id',
'            );',
'            ',
'        COMMIT;',
'    END;',
'    ',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090140177694296287
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774694869857072498)
,p_process_sequence=>230
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert/Update into XTD_PRTDV_DEPT_KPI'
,p_static_id=>'insert-update-into-xtd-prtdv-dept-kpi'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_inherent_overall_id NUMBER;',
'    v_risk_id VARCHAR2(255);',
'    v_residual_overall_id NUMBER;',
'    v_expected_risk_overall_id NUMBER;',
'BEGIN',
'    SELECT ID INTO v_inherent_overall_id',
'    FROM XTD_PRTDV_OVERALL OVR',
'    WHERE OVR.IMPACT = :P3_INHERENT_IMPACT',
'    AND OVR.LIKELIHOOD = :P3_INHERENT_LIKELIHOOD;',
'',
'    SELECT RISK_ID INTO v_risk_id',
'    FROM XTD_PRTDV_CATEGORIES',
'    WHERE INHERENT_LOSS_EVENT = :P3_INHERENT_LOSS_EVENT',
'    -- AND PERIOD = ''2025''',
'    AND PERIOD = NVL(',
'    (SELECT MAX(PERIOD) ',
'     FROM XTD_PRTDV_CATEGORIES ',
'     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'    EXTRACT(YEAR FROM SYSDATE) - 1',
');',
'',
'    SELECT ID INTO v_residual_overall_id',
'    FROM XTD_PRTDV_OVERALL OVR',
'    WHERE OVR.IMPACT = :P3_RESIDUAL_IMPACT',
'    AND OVR.LIKELIHOOD = :P3_RESIDUAL_LIKELIHOOD;',
'',
'    SELECT ID INTO v_expected_risk_overall_id',
'    FROM XTD_PRTDV_OVERALL OVR',
'    WHERE OVR.IMPACT = :P3_EXPECTED_RISK_IMPACT',
'    AND OVR.LIKELIHOOD = :P3_EXPECTED_RISK_LIKELIHOOD;',
'',
'    MERGE INTO XTD_PRTDV_DEPT_KPI dt',
'    USING (SELECT :P3_ID AS ID FROM DUAL) src',
'    ON (dt.ID = src.ID)',
'    WHEN MATCHED THEN',
'        UPDATE SET',
'            KPI = :P3_KPI,',
'            KPI_ACTIVITY = :P3_KPI_ACTIVITY,',
'            INHERENT_RISK = :P3_INHERENT_RISK,',
'            INHERENT_LOSS_EVENT = :P3_INHERENT_LOSS_EVENT,',
'            INHERENT_CAUSE = :P3_INHERENT_CAUSE,',
'            INHERENT_CONSEQUENCES = :P3_INHERENT_CONSEQUENCES,',
'            INHERENT_OPPORTUNITY = :P3_INHERENT_OPPORTUNITY,',
'            RISK_CATEGORY = :P3_RISK_CATEGORY,',
'            INHERENT_IMPACT = :P3_INHERENT_IMPACT,',
'            INHERENT_LIKELIHOOD = :P3_INHERENT_LIKELIHOOD,',
'            INHERENT_OVERALL = :P3_INHERENT_OVERALL,',
'            INHERENT_IMPACT_REASON = :P3_INHERENT_IMPACT_REASON,',
'            INHERENT_LIKELIHOOD_REASON = :P3_INHERENT_LIKELIHOOD_REASON,',
'            INHERENT_EXISTING_CONTROL = :P3_INHERENT_EXISTING_CONTROL,',
'            RESIDUAL_IMPACT = :P3_RESIDUAL_IMPACT,',
'            RESIDUAL_LIKELIHOOD = :P3_RESIDUAL_LIKELIHOOD,',
'            RESIDUAL_OVERALL = :P3_RESIDUAL_OVERALL,',
'            RISK_ACCEPTED = :P3_RISK_ACCEPTED,',
'            RESIDUAL_IMPACT_REASON = :P3_RESIDUAL_IMPACT_REASON,',
'            RESIDUAL_LIKELIHOOD_REASON = :P3_RESIDUAL_LIKELIHOOD_REASON,',
'            RESIDUAL_TREATMENT_PLAN = :P3_RESIDUAL_TREATMENT_PLAN,',
'            RESIDUAL_DUE_DATE = TO_DATE(:P3_RESIDUAL_DUE_DATE, ''DD-MON-YYYY''),',
'            RESIDUAL_TREATMENT_PIC = :P3_RESIDUAL_TREATMENT_PIC,',
'            EXPECTED_RISK_IMPACT = :P3_EXPECTED_RISK_IMPACT,',
'            EXPECTED_RISK_LIKELIHOOD = :P3_EXPECTED_RISK_LIKELIHOOD,',
'            EXPECTED_RISK_OVERALL = :P3_EXPECTED_RISK_OVERALL,',
'            UPDATED_DATE = SYSDATE,',
'            UPDATED_BY = :APP_USER,',
'            INHERENT_OVERALL_ID = v_inherent_overall_id,',
'            RISK_ID = v_risk_id,',
'            RESIDUAL_OVERALL_ID = v_residual_overall_id,',
'            EXPECTED_RISK_OVERALL_ID = v_expected_risk_overall_id,',
'            STATUS = ''ON PROGRESS''',
'    WHEN NOT MATCHED THEN',
'        INSERT (',
'            ID, KPI, KPI_ACTIVITY, INHERENT_RISK, INHERENT_LOSS_EVENT, INHERENT_CAUSE,',
'            INHERENT_CONSEQUENCES, INHERENT_OPPORTUNITY, RISK_CATEGORY, INHERENT_IMPACT,',
'            INHERENT_LIKELIHOOD, INHERENT_OVERALL, INHERENT_IMPACT_REASON, INHERENT_LIKELIHOOD_REASON,',
'            INHERENT_EXISTING_CONTROL, RESIDUAL_IMPACT, RESIDUAL_LIKELIHOOD, RESIDUAL_OVERALL,',
'            RISK_ACCEPTED, RESIDUAL_IMPACT_REASON, RESIDUAL_LIKELIHOOD_REASON, RESIDUAL_TREATMENT_PLAN,',
'            RESIDUAL_DUE_DATE, RESIDUAL_TREATMENT_PIC, EXPECTED_RISK_IMPACT, EXPECTED_RISK_LIKELIHOOD,',
'            EXPECTED_RISK_OVERALL, CREATED_DATE, CREATED_BY, UPDATED_DATE, UPDATED_BY,',
'            INHERENT_OVERALL_ID, RISK_ID, RESIDUAL_OVERALL_ID, EXPECTED_RISK_OVERALL_ID, STATUS',
'        )',
'        VALUES (',
'            :P3_ID, :P3_KPI, :P3_KPI_ACTIVITY, :P3_INHERENT_RISK, :P3_INHERENT_LOSS_EVENT, :P3_INHERENT_CAUSE,',
'            :P3_INHERENT_CONSEQUENCES, :P3_INHERENT_OPPORTUNITY, :P3_RISK_CATEGORY, :P3_INHERENT_IMPACT,',
'            :P3_INHERENT_LIKELIHOOD, :P3_INHERENT_OVERALL, :P3_INHERENT_IMPACT_REASON, :P3_INHERENT_LIKELIHOOD_REASON,',
'            :P3_INHERENT_EXISTING_CONTROL, :P3_RESIDUAL_IMPACT, :P3_RESIDUAL_LIKELIHOOD, :P3_RESIDUAL_OVERALL,',
'            :P3_RISK_ACCEPTED, :P3_RESIDUAL_IMPACT_REASON, :P3_RESIDUAL_LIKELIHOOD_REASON, :P3_RESIDUAL_TREATMENT_PLAN,',
'            TO_DATE(:P3_RESIDUAL_DUE_DATE, ''DD-MON-YYYY''), :P3_RESIDUAL_TREATMENT_PIC, :P3_EXPECTED_RISK_IMPACT, :P3_EXPECTED_RISK_LIKELIHOOD,',
'            :P3_EXPECTED_RISK_OVERALL, SYSDATE, :APP_USER, SYSDATE, :APP_USER,',
'            v_inherent_overall_id, v_risk_id, v_residual_overall_id, v_expected_risk_overall_id, ''ON PROGRESS''',
'        );',
'',
'    :P3_STATUS := ''ON PROGRESS'';',
'',
'-- EXCEPTION',
'--     WHEN NO_DATA_FOUND THEN',
'--         NULL;',
'--     WHEN TOO_MANY_ROWS THEN',
'--         NULL;',
'--     WHEN OTHERS THEN',
'--         NULL;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(122824551381843280453)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>49151007129439029
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13813700257249197987)
,p_process_sequence=>250
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert/Update into XTD_PRTDV_DEPT_KPI (260529)'
,p_static_id=>'insert-update-into-xtd-prtdv-dept-kpi-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_inherent_overall_id NUMBER;',
'    v_risk_id VARCHAR2(255);',
'    v_residual_overall_id NUMBER;',
'    v_expected_risk_overall_id NUMBER;',
'BEGIN',
'    -- 1. Cari INHERENT_OVERALL_ID',
'    BEGIN',
'        SELECT ID INTO v_inherent_overall_id',
'        FROM XTD_PRTDV_OVERALL OVR',
'        WHERE OVR.IMPACT = :P3_INHERENT_IMPACT',
'        AND OVR.LIKELIHOOD = :P3_INHERENT_LIKELIHOOD;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RAISE_APPLICATION_ERROR(-20001, ''ERROR: Tidak ditemukan data di XTD_PRTDV_OVERALL untuk INHERENT dengan IMPACT='' || :P3_INHERENT_IMPACT || ',
'                                               '' dan LIKELIHOOD='' || :P3_INHERENT_LIKELIHOOD || ''. Periksa kembali nilai P3_INHERENT_IMPACT dan P3_INHERENT_LIKELIHOOD.'');',
'        WHEN TOO_MANY_ROWS THEN',
'            RAISE_APPLICATION_ERROR(-20002, ''ERROR: Terdapat duplikasi data di XTD_PRTDV_OVERALL untuk INHERENT dengan IMPACT='' || :P3_INHERENT_IMPACT || ',
'                                               '' dan LIKELIHOOD='' || :P3_INHERENT_LIKELIHOOD || ''. Hubungi administrator.'');',
'    END;',
'',
'    -- 2. Cari RISK_ID',
'    BEGIN',
'        SELECT RISK_ID INTO v_risk_id',
'        FROM XTD_PRTDV_CATEGORIES',
'        WHERE INHERENT_LOSS_EVENT = :P3_INHERENT_LOSS_EVENT',
'        AND PERIOD = NVL(',
'            (SELECT MAX(PERIOD) ',
'             FROM XTD_PRTDV_CATEGORIES ',
'             WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'            EXTRACT(YEAR FROM SYSDATE) - 1',
'        );',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RAISE_APPLICATION_ERROR(-20003, ''ERROR: Tidak ditemukan data di XTD_PRTDV_CATEGORIES untuk INHERENT_LOSS_EVENT='' || :P3_INHERENT_LOSS_EVENT || ',
'                                               '' dengan PERIOD yang berlaku. Periksa kembali P3_INHERENT_LOSS_EVENT.'');',
'        WHEN TOO_MANY_ROWS THEN',
'            RAISE_APPLICATION_ERROR(-20004, ''ERROR: Terdapat duplikasi data di XTD_PRTDV_CATEGORIES untuk INHERENT_LOSS_EVENT='' || :P3_INHERENT_LOSS_EVENT || ',
'                                               ''. Hubungi administrator.'');',
'    END;',
'',
'    -- 3. Cari RESIDUAL_OVERALL_ID',
'    BEGIN',
'        SELECT ID INTO v_residual_overall_id',
'        FROM XTD_PRTDV_OVERALL OVR',
'        WHERE OVR.IMPACT = :P3_RESIDUAL_IMPACT',
'        AND OVR.LIKELIHOOD = :P3_RESIDUAL_LIKELIHOOD;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            RAISE_APPLICATION_ERROR(-20005, ''ERROR: Tidak ditemukan data di XTD_PRTDV_OVERALL untuk RESIDUAL dengan IMPACT='' || :P3_RESIDUAL_IMPACT || ',
'                                               '' dan LIKELIHOOD='' || :P3_RESIDUAL_LIKELIHOOD || ''. Periksa kembali P3_RESIDUAL_IMPACT dan P3_RESIDUAL_LIKELIHOOD.'');',
'        WHEN TOO_MANY_ROWS THEN',
'            RAISE_APPLICATION_ERROR(-20006, ''ERROR: Terdapat duplikasi data di XTD_PRTDV_OVERALL untuk RESIDUAL. Hubungi administrator.'');',
'    END;',
'',
'    -- 4. Cari EXPECTED_RISK_OVERALL_ID',
'    IF :P3_EXPECTED_RISK_IMPACT IS NOT NULL AND :P3_EXPECTED_RISK_IMPACT != '''' ',
'       AND :P3_EXPECTED_RISK_LIKELIHOOD IS NOT NULL AND :P3_EXPECTED_RISK_LIKELIHOOD != '''' THEN',
'        BEGIN',
'            SELECT ID INTO v_expected_risk_overall_id',
'            FROM XTD_PRTDV_OVERALL OVR',
'            WHERE OVR.IMPACT = :P3_EXPECTED_RISK_IMPACT',
'            AND OVR.LIKELIHOOD = :P3_EXPECTED_RISK_LIKELIHOOD;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                RAISE_APPLICATION_ERROR(-20007, ''ERROR: Tidak ditemukan data di XTD_PRTDV_OVERALL untuk EXPECTED RISK dengan IMPACT='' || :P3_EXPECTED_RISK_IMPACT || ',
'                                                   '' dan LIKELIHOOD='' || :P3_EXPECTED_RISK_LIKELIHOOD || ''. Periksa kembali P3_EXPECTED_RISK_IMPACT dan P3_EXPECTED_RISK_LIKELIHOOD.'');',
'            WHEN TOO_MANY_ROWS THEN',
'                RAISE_APPLICATION_ERROR(-20008, ''ERROR: Terdapat duplikasi data di XTD_PRTDV_OVERALL untuk EXPECTED RISK. Hubungi administrator.'');',
'        END;',
'    ELSE',
'        v_expected_risk_overall_id := NULL;',
'    END IF;',
'',
'    -- 5. MERGE atau INSERT data ke XTD_PRTDV_DEPT_KPI',
'    MERGE INTO XTD_PRTDV_DEPT_KPI dt',
'    USING (SELECT :P3_ID AS ID FROM DUAL) src',
'    ON (dt.ID = src.ID)',
'    WHEN MATCHED THEN',
'        UPDATE SET',
'            KPI = :P3_KPI,',
'            KPI_ACTIVITY = :P3_KPI_ACTIVITY,',
'            INHERENT_RISK = :P3_INHERENT_RISK,',
'            INHERENT_LOSS_EVENT = :P3_INHERENT_LOSS_EVENT,',
'            INHERENT_CAUSE = :P3_INHERENT_CAUSE,',
'            INHERENT_CONSEQUENCES = :P3_INHERENT_CONSEQUENCES,',
'            INHERENT_OPPORTUNITY = :P3_INHERENT_OPPORTUNITY,',
'            RISK_CATEGORY = :P3_RISK_CATEGORY,',
'            INHERENT_IMPACT = :P3_INHERENT_IMPACT,',
'            INHERENT_LIKELIHOOD = :P3_INHERENT_LIKELIHOOD,',
'            INHERENT_OVERALL = :P3_INHERENT_OVERALL,',
'            INHERENT_IMPACT_REASON = :P3_INHERENT_IMPACT_REASON,',
'            INHERENT_LIKELIHOOD_REASON = :P3_INHERENT_LIKELIHOOD_REASON,',
'            INHERENT_EXISTING_CONTROL = :P3_INHERENT_EXISTING_CONTROL,',
'            RESIDUAL_IMPACT = :P3_RESIDUAL_IMPACT,',
'            RESIDUAL_LIKELIHOOD = :P3_RESIDUAL_LIKELIHOOD,',
'            RESIDUAL_OVERALL = :P3_RESIDUAL_OVERALL,',
'            RISK_ACCEPTED = :P3_RISK_ACCEPTED,',
'            RESIDUAL_IMPACT_REASON = :P3_RESIDUAL_IMPACT_REASON,',
'            RESIDUAL_LIKELIHOOD_REASON = :P3_RESIDUAL_LIKELIHOOD_REASON,',
'            RESIDUAL_TREATMENT_PLAN = :P3_RESIDUAL_TREATMENT_PLAN,',
'            RESIDUAL_DUE_DATE = TO_DATE(:P3_RESIDUAL_DUE_DATE, ''DD-MON-YYYY''),',
'            RESIDUAL_TREATMENT_PIC = :P3_RESIDUAL_TREATMENT_PIC,',
'            EXPECTED_RISK_IMPACT = :P3_EXPECTED_RISK_IMPACT,',
'            EXPECTED_RISK_LIKELIHOOD = :P3_EXPECTED_RISK_LIKELIHOOD,',
'            EXPECTED_RISK_OVERALL = :P3_EXPECTED_RISK_OVERALL,',
'            UPDATED_DATE = SYSDATE,',
'            UPDATED_BY = :APP_USER,',
'            INHERENT_OVERALL_ID = v_inherent_overall_id,',
'            RISK_ID = v_risk_id,',
'            RESIDUAL_OVERALL_ID = v_residual_overall_id,',
'            EXPECTED_RISK_OVERALL_ID = v_expected_risk_overall_id,',
'            STATUS = ''ON PROGRESS''',
'    WHEN NOT MATCHED THEN',
'        INSERT (',
'            ID, KPI, KPI_ACTIVITY, INHERENT_RISK, INHERENT_LOSS_EVENT, INHERENT_CAUSE,',
'            INHERENT_CONSEQUENCES, INHERENT_OPPORTUNITY, RISK_CATEGORY, INHERENT_IMPACT,',
'            INHERENT_LIKELIHOOD, INHERENT_OVERALL, INHERENT_IMPACT_REASON, INHERENT_LIKELIHOOD_REASON,',
'            INHERENT_EXISTING_CONTROL, RESIDUAL_IMPACT, RESIDUAL_LIKELIHOOD, RESIDUAL_OVERALL,',
'            RISK_ACCEPTED, RESIDUAL_IMPACT_REASON, RESIDUAL_LIKELIHOOD_REASON, RESIDUAL_TREATMENT_PLAN,',
'            RESIDUAL_DUE_DATE, RESIDUAL_TREATMENT_PIC, EXPECTED_RISK_IMPACT, EXPECTED_RISK_LIKELIHOOD,',
'            EXPECTED_RISK_OVERALL, CREATED_DATE, CREATED_BY, UPDATED_DATE, UPDATED_BY,',
'            INHERENT_OVERALL_ID, RISK_ID, RESIDUAL_OVERALL_ID, EXPECTED_RISK_OVERALL_ID, STATUS',
'        )',
'        VALUES (',
'            :P3_ID, :P3_KPI, :P3_KPI_ACTIVITY, :P3_INHERENT_RISK, :P3_INHERENT_LOSS_EVENT, :P3_INHERENT_CAUSE,',
'            :P3_INHERENT_CONSEQUENCES, :P3_INHERENT_OPPORTUNITY, :P3_RISK_CATEGORY, :P3_INHERENT_IMPACT,',
'            :P3_INHERENT_LIKELIHOOD, :P3_INHERENT_OVERALL, :P3_INHERENT_IMPACT_REASON, :P3_INHERENT_LIKELIHOOD_REASON,',
'            :P3_INHERENT_EXISTING_CONTROL, :P3_RESIDUAL_IMPACT, :P3_RESIDUAL_LIKELIHOOD, :P3_RESIDUAL_OVERALL,',
'            :P3_RISK_ACCEPTED, :P3_RESIDUAL_IMPACT_REASON, :P3_RESIDUAL_LIKELIHOOD_REASON, :P3_RESIDUAL_TREATMENT_PLAN,',
'            TO_DATE(:P3_RESIDUAL_DUE_DATE, ''DD-MON-YYYY''), :P3_RESIDUAL_TREATMENT_PIC, :P3_EXPECTED_RISK_IMPACT, :P3_EXPECTED_RISK_LIKELIHOOD,',
'            :P3_EXPECTED_RISK_OVERALL, SYSDATE, :APP_USER, SYSDATE, :APP_USER,',
'            v_inherent_overall_id, v_risk_id, v_residual_overall_id, v_expected_risk_overall_id, ''ON PROGRESS''',
'        );',
'',
'    :P3_STATUS := ''ON PROGRESS'';',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        :P3_STATUS := ''ERROR'';',
'        RAISE_APPLICATION_ERROR(-20999, ''ERROR TIDAK TERDUGA: '' || SQLERRM || ',
'                                           '' pada baris '' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(122824551381843280453)
,p_internal_uid=>88156394521564518
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13788556436908049671)
,p_process_sequence=>240
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert/Update into XTD_PRTDV_DEPT_KPI (solved.)'
,p_static_id=>'insert-update-into-xtd-prtdv-dept-kpi-solved'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_inherent_overall_id NUMBER;',
'    v_risk_id VARCHAR2(255);',
'    v_residual_overall_id NUMBER;',
'    v_expected_risk_overall_id NUMBER;',
'BEGIN',
'    SELECT ID INTO v_inherent_overall_id',
'    FROM XTD_PRTDV_OVERALL OVR',
'    WHERE OVR.IMPACT = :P3_INHERENT_IMPACT',
'    AND OVR.LIKELIHOOD = :P3_INHERENT_LIKELIHOOD;',
'',
'    SELECT RISK_ID INTO v_risk_id',
'    FROM XTD_PRTDV_CATEGORIES',
'    WHERE INHERENT_LOSS_EVENT = :P3_INHERENT_LOSS_EVENT',
'    -- AND PERIOD = ''2025''',
'    AND PERIOD = NVL(',
'    (SELECT MAX(PERIOD) ',
'     FROM XTD_PRTDV_CATEGORIES ',
'     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'    EXTRACT(YEAR FROM SYSDATE) - 1',
');',
'',
'    SELECT ID INTO v_residual_overall_id',
'    FROM XTD_PRTDV_OVERALL OVR',
'    WHERE OVR.IMPACT = :P3_RESIDUAL_IMPACT',
'    AND OVR.LIKELIHOOD = :P3_RESIDUAL_LIKELIHOOD;',
'',
'    IF :P3_EXPECTED_RISK_IMPACT IS NOT NULL AND :P3_EXPECTED_RISK_IMPACT != '''' ',
'       AND :P3_EXPECTED_RISK_LIKELIHOOD IS NOT NULL AND :P3_EXPECTED_RISK_LIKELIHOOD != '''' THEN',
'        BEGIN',
'            SELECT ID INTO v_expected_risk_overall_id',
'            FROM XTD_PRTDV_OVERALL OVR',
'            WHERE OVR.IMPACT = :P3_EXPECTED_RISK_IMPACT',
'            AND OVR.LIKELIHOOD = :P3_EXPECTED_RISK_LIKELIHOOD;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_expected_risk_overall_id := NULL;',
'        END;',
'    ELSE',
'        v_expected_risk_overall_id := NULL;',
'    END IF;',
'',
'    MERGE INTO XTD_PRTDV_DEPT_KPI dt',
'    USING (SELECT :P3_ID AS ID FROM DUAL) src',
'    ON (dt.ID = src.ID)',
'    WHEN MATCHED THEN',
'        UPDATE SET',
'            KPI = :P3_KPI,',
'            KPI_ACTIVITY = :P3_KPI_ACTIVITY,',
'            INHERENT_RISK = :P3_INHERENT_RISK,',
'            INHERENT_LOSS_EVENT = :P3_INHERENT_LOSS_EVENT,',
'            INHERENT_CAUSE = :P3_INHERENT_CAUSE,',
'            INHERENT_CONSEQUENCES = :P3_INHERENT_CONSEQUENCES,',
'            INHERENT_OPPORTUNITY = :P3_INHERENT_OPPORTUNITY,',
'            RISK_CATEGORY = :P3_RISK_CATEGORY,',
'            INHERENT_IMPACT = :P3_INHERENT_IMPACT,',
'            INHERENT_LIKELIHOOD = :P3_INHERENT_LIKELIHOOD,',
'            INHERENT_OVERALL = :P3_INHERENT_OVERALL,',
'            INHERENT_IMPACT_REASON = :P3_INHERENT_IMPACT_REASON,',
'            INHERENT_LIKELIHOOD_REASON = :P3_INHERENT_LIKELIHOOD_REASON,',
'            INHERENT_EXISTING_CONTROL = :P3_INHERENT_EXISTING_CONTROL,',
'            RESIDUAL_IMPACT = :P3_RESIDUAL_IMPACT,',
'            RESIDUAL_LIKELIHOOD = :P3_RESIDUAL_LIKELIHOOD,',
'            RESIDUAL_OVERALL = :P3_RESIDUAL_OVERALL,',
'            RISK_ACCEPTED = :P3_RISK_ACCEPTED,',
'            RESIDUAL_IMPACT_REASON = :P3_RESIDUAL_IMPACT_REASON,',
'            RESIDUAL_LIKELIHOOD_REASON = :P3_RESIDUAL_LIKELIHOOD_REASON,',
'            RESIDUAL_TREATMENT_PLAN = :P3_RESIDUAL_TREATMENT_PLAN,',
'            RESIDUAL_DUE_DATE = TO_DATE(:P3_RESIDUAL_DUE_DATE, ''DD-MON-YYYY''),',
'            RESIDUAL_TREATMENT_PIC = :P3_RESIDUAL_TREATMENT_PIC,',
'            EXPECTED_RISK_IMPACT = :P3_EXPECTED_RISK_IMPACT,',
'            EXPECTED_RISK_LIKELIHOOD = :P3_EXPECTED_RISK_LIKELIHOOD,',
'            EXPECTED_RISK_OVERALL = :P3_EXPECTED_RISK_OVERALL,',
'            UPDATED_DATE = SYSDATE,',
'            UPDATED_BY = :APP_USER,',
'            INHERENT_OVERALL_ID = v_inherent_overall_id,',
'            RISK_ID = v_risk_id,',
'            RESIDUAL_OVERALL_ID = v_residual_overall_id,',
'            EXPECTED_RISK_OVERALL_ID = v_expected_risk_overall_id,',
'            STATUS = ''ON PROGRESS''',
'    WHEN NOT MATCHED THEN',
'        INSERT (',
'            ID, KPI, KPI_ACTIVITY, INHERENT_RISK, INHERENT_LOSS_EVENT, INHERENT_CAUSE,',
'            INHERENT_CONSEQUENCES, INHERENT_OPPORTUNITY, RISK_CATEGORY, INHERENT_IMPACT,',
'            INHERENT_LIKELIHOOD, INHERENT_OVERALL, INHERENT_IMPACT_REASON, INHERENT_LIKELIHOOD_REASON,',
'            INHERENT_EXISTING_CONTROL, RESIDUAL_IMPACT, RESIDUAL_LIKELIHOOD, RESIDUAL_OVERALL,',
'            RISK_ACCEPTED, RESIDUAL_IMPACT_REASON, RESIDUAL_LIKELIHOOD_REASON, RESIDUAL_TREATMENT_PLAN,',
'            RESIDUAL_DUE_DATE, RESIDUAL_TREATMENT_PIC, EXPECTED_RISK_IMPACT, EXPECTED_RISK_LIKELIHOOD,',
'            EXPECTED_RISK_OVERALL, CREATED_DATE, CREATED_BY, UPDATED_DATE, UPDATED_BY,',
'            INHERENT_OVERALL_ID, RISK_ID, RESIDUAL_OVERALL_ID, EXPECTED_RISK_OVERALL_ID, STATUS',
'        )',
'        VALUES (',
'            :P3_ID, :P3_KPI, :P3_KPI_ACTIVITY, :P3_INHERENT_RISK, :P3_INHERENT_LOSS_EVENT, :P3_INHERENT_CAUSE,',
'            :P3_INHERENT_CONSEQUENCES, :P3_INHERENT_OPPORTUNITY, :P3_RISK_CATEGORY, :P3_INHERENT_IMPACT,',
'            :P3_INHERENT_LIKELIHOOD, :P3_INHERENT_OVERALL, :P3_INHERENT_IMPACT_REASON, :P3_INHERENT_LIKELIHOOD_REASON,',
'            :P3_INHERENT_EXISTING_CONTROL, :P3_RESIDUAL_IMPACT, :P3_RESIDUAL_LIKELIHOOD, :P3_RESIDUAL_OVERALL,',
'            :P3_RISK_ACCEPTED, :P3_RESIDUAL_IMPACT_REASON, :P3_RESIDUAL_LIKELIHOOD_REASON, :P3_RESIDUAL_TREATMENT_PLAN,',
'            TO_DATE(:P3_RESIDUAL_DUE_DATE, ''DD-MON-YYYY''), :P3_RESIDUAL_TREATMENT_PIC, :P3_EXPECTED_RISK_IMPACT, :P3_EXPECTED_RISK_LIKELIHOOD,',
'            :P3_EXPECTED_RISK_OVERALL, SYSDATE, :APP_USER, SYSDATE, :APP_USER,',
'            v_inherent_overall_id, v_risk_id, v_residual_overall_id, v_expected_risk_overall_id, ''ON PROGRESS''',
'        );',
'',
'    :P3_STATUS := ''ON PROGRESS'';',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(122824551381843280453)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>63012574180416202
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824549884268280452)
,p_process_sequence=>220
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(218559519137124373048)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form KPI'
,p_static_id=>'process-form-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(122824551381843280453)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090135662409296283
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824556392770280458)
,p_process_sequence=>120
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Expected Overall Value_1'
,p_static_id=>'set-expected-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P3_EXPECTED_RISK_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P3_EXPECTED_RISK_IMPACT',
'--     and likelihood = :P3_EXPECTED_RISK_LIKELIHOOD;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P3_EXPECTED_RISK_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P3_EXPECTED_RISK_IMPACT',
'       and likelihood = :P3_EXPECTED_RISK_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P3_EXPECTED_RISK_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090142170911296289
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824555924213280458)
,p_process_sequence=>100
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Inherent Overall Value_1'
,p_static_id=>'set-inherent-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P3_INHERENT_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P3_INHERENT_IMPACT',
'--     and likelihood = :P3_INHERENT_LIKELIHOOD',
'--     ;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P3_INHERENT_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P3_INHERENT_IMPACT',
'       and likelihood = :P3_INHERENT_LIKELIHOOD;',
'--    exception',
'--        when no_data_found then',
'--            :P3_INHERENT_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090141702354296289
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824558021391280459)
,p_process_sequence=>110
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Residual Overall Value_1'
,p_static_id=>'set-residual-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P3_RESIDUAL_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P3_RESIDUAL_IMPACT',
'--     and likelihood = :P3_RESIDUAL_LIKELIHOOD;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P3_RESIDUAL_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P3_RESIDUAL_IMPACT',
'       and likelihood = :P3_RESIDUAL_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P3_RESIDUAL_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090143799532296290
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122824552805660280454)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk/Loss Event/Issue'
,p_static_id=>'set-value-based-on-risk-loss-event-issue'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P3_RISK_ID, :P3_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where inherent_loss_event = :P3_INHERENT_LOSS_EVENT',
'    -- and PERIOD = ''2025''',
'    and PERIOD = NVL(',
'    (SELECT MAX(PERIOD) ',
'     FROM XTD_PRTDV_CATEGORIES ',
'     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'    EXTRACT(YEAR FROM SYSDATE) - 1',
');',
'',
'exception',
'    when no_data_found then',
'        :P3_RISK_ID := null;',
'        :P3_RISK_CATEGORY := null;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(122824551381843280453)
,p_process_success_message=>'Berhasil.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>109090138583801296285
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13773257807830238011)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value EXPECTED_RISK_OVERALL_ID'
,p_static_id=>'set-value-expected-risk-overall-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.EXPECTED_RISK_OVERALL_ID = (SELECT ID',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.EXPECTED_RISK_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.EXPECTED_RISK_LIKELIHOOD',
'                    )',
'WHERE ID = :P3_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(122824551381843280453)
,p_process_success_message=>'Berhasil.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>47713945102604542
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13773257596696238009)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value INHERENT_OVERALL_ID'
,p_static_id=>'set-value-inherent-overall-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.INHERENT_OVERALL_ID = (SELECT ID',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.INHERENT_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.INHERENT_LIKELIHOOD',
'                    )',
'WHERE ID = :P3_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(122824551381843280453)
,p_process_success_message=>'Berhasil.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>47713733968604540
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13773257702521238010)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value RESIDUAL_OVERALL_ID'
,p_static_id=>'set-value-residual-overall-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE XTD_PRTDV_DEPT_KPI dt',
'SET dt.RESIDUAL_OVERALL_ID = (SELECT ID',
'                    FROM XTD_PRTDV_OVERALL OVR',
'                    WHERE 1=1',
'                    AND OVR.IMPACT = dt.RESIDUAL_IMPACT',
'                    AND OVR.LIKELIHOOD = dt.RESIDUAL_LIKELIHOOD',
'                    )',
'WHERE ID = :P3_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(122824551381843280453)
,p_process_success_message=>'Berhasil.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>47713839793604541
);
wwv_flow_imp.component_end;
end;
/

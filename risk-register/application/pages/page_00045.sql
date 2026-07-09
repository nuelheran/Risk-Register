prompt --application/pages/page_00045
begin
--   Manifest
--     PAGE: 00045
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
 p_id=>45
,p_name=>'Risk Register Edit'
,p_alias=>'RISK-DESCRIPTION-EDIT1'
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
 p_id=>wwv_flow_imp.id(109469415237437076795)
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
 p_id=>wwv_flow_imp.id(109469407937529076787)
,p_plug_name=>'Risk Profile Edit'
,p_static_id=>'risk-profile-edit'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       KPI_ID,',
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
 p_id=>wwv_flow_imp.id(109379197795480864833)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109469415237437076795)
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
 p_id=>wwv_flow_imp.id(109379196986982864833)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109469415237437076795)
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
,p_button_condition=>'P45_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109379198223815864834)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109469415237437076795)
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
 p_id=>wwv_flow_imp.id(109379197444045864833)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109469415237437076795)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P45_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469412309782076800)
,p_name=>'P45_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>360
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109469414343110076802)
,p_name=>'P45_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>410
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469413982997076801)
,p_name=>'P45_CREATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>400
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109401989990259113952)
,p_name=>'P45_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>370
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109469413148111076801)
,p_name=>'P45_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>380
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455739169000947982)
,p_name=>'P45_EXPECTED_RISK_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>330
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455739284244947983)
,p_name=>'P45_EXPECTED_RISK_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>340
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455739341086947984)
,p_name=>'P45_EXPECTED_RISK_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>350
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109469411499597076799)
,p_name=>'P45_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455412678981361815)
,p_name=>'P45_INHERENT_CAUSE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455412790701361816)
,p_name=>'P45_INHERENT_CONSEQUENCES'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455413325823361822)
,p_name=>'P45_INHERENT_EXISTING_CONTROL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455412884361361817)
,p_name=>'P45_INHERENT_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455413187512361820)
,p_name=>'P45_INHERENT_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455413006752361818)
,p_name=>'P45_INHERENT_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455413246253361821)
,p_name=>'P45_INHERENT_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455412426738361813)
,p_name=>'P45_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_prompt=>'Risk/Loss Event/Issue'
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_LOSS_EVENT',
'FROM XTD_PRTDV_CATEGORIES',
'WHERE PERIOD = NVL(',
'    (SELECT MAX(PERIOD) ',
'     FROM XTD_PRTDV_CATEGORIES ',
'     WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'    EXTRACT(YEAR FROM SYSDATE) - 1',
')',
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455412528815361814)
,p_name=>'P45_INHERENT_OPPORTUNITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455413047367361819)
,p_name=>'P45_INHERENT_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109422398420774627797)
,p_name=>'P45_INHERENT_RISK'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109422398370703627796)
,p_name=>'P45_KPI'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455412178245361810)
,p_name=>'P45_KPI_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109422398236100627795)
,p_name=>'P45_KPI_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_source=>'KPI_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469412784016076800)
,p_name=>'P45_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455738954906947980)
,p_name=>'P45_RESIDUAL_DUE_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>310
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_prompt=>'<b> Due Date </b>'
,p_format_mask=>'DD/MM/YYYY'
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
 p_id=>wwv_flow_imp.id(109455413480549361823)
,p_name=>'P45_RESIDUAL_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455738660227947977)
,p_name=>'P45_RESIDUAL_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>280
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455413609427361824)
,p_name=>'P45_RESIDUAL_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455738763666947978)
,p_name=>'P45_RESIDUAL_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>290
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455413677251361825)
,p_name=>'P45_RESIDUAL_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455739031821947981)
,p_name=>'P45_RESIDUAL_TREATMENT_PIC'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>320
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455738830059947979)
,p_name=>'P45_RESIDUAL_TREATMENT_PLAN'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>300
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109455738542960947976)
,p_name=>'P45_RISK_ACCEPTED'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>270
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109457316161350521591)
,p_name=>'P45_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109469411960965076800)
,p_name=>'P45_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109469413515230076801)
,p_name=>'P45_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>390
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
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
 p_id=>wwv_flow_imp.id(109419136299495143315)
,p_name=>'P45_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT status ',
'FROM xtd_prtdv_status ',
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
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469415195149076802)
,p_name=>'P45_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>430
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469414745231076802)
,p_name=>'P45_UPDATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>420
,p_item_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_item_source_plug_id=>wwv_flow_imp.id(109469407937529076787)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109379204280565864841)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109379197795480864833)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109379204706807864841)
,p_event_id=>wwv_flow_imp.id(109379204280565864841)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(114690050419431850982)
,p_name=>'Set Value Inherent Overall'
,p_static_id=>'set-value-inherent-overall'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P45_INHERENT_IMPACT,P45_INHERENT_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(114690050468872850983)
,p_event_id=>wwv_flow_imp.id(114690050419431850982)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P45_INHERENT_OVERALL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P45_INHERENT_IMPACT,P45_INHERENT_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select overall ',
    'from XTD_PRTDV_OVERALL',
    'where IMPACT = :P45_INHERENT_IMPACT',
    'and LIKELIHOOD = :P45_INHERENT_LIKELIHOOD;',
    '')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(114690050564644850984)
,p_name=>'Set Value Residual Overall'
,p_static_id=>'set-value-residual-overall'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P45_RESIDUAL_IMPACT,P45_RESIDUAL_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(114690050675973850985)
,p_event_id=>wwv_flow_imp.id(114690050564644850984)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P45_RESIDUAL_OVERALL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P45_RESIDUAL_IMPACT,P45_RESIDUAL_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select overall ',
    'from XTD_PRTDV_OVERALL',
    'where IMPACT = :P45_RESIDUAL_IMPACT',
    'and LIKELIHOOD = :P45_RESIDUAL_LIKELIHOOD;',
    '')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(114690050954222850988)
,p_name=>'Set Value Residual Overall_1'
,p_static_id=>'set-value-residual-overall-2'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P45_EXPECTED_RISK_IMPACT,P45_EXPECTED_RISK_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(114690051101039850989)
,p_event_id=>wwv_flow_imp.id(114690050954222850988)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P45_EXPECTED_RISK_OVERALL'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P45_EXPECTED_RISK_IMPACT,P45_EXPECTED_RISK_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select overall ',
    'from XTD_PRTDV_OVERALL',
    'where IMPACT = :P45_EXPECTED_RISK_IMPACT',
    'and LIKELIHOOD = :P45_EXPECTED_RISK_LIKELIHOOD;',
    '')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(114690050131446850980)
,p_name=>'Set Value Risk Accepted'
,p_static_id=>'set-value-risk-accepted'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P45_RESIDUAL_IMPACT,P45_RESIDUAL_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(114690050278505850981)
,p_event_id=>wwv_flow_imp.id(114690050131446850980)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P45_RISK_ACCEPTED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P45_RESIDUAL_IMPACT,P45_RESIDUAL_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.RISK_ACCEPTED from XTD_PRTDV_OVERALL p',
    'where p.IMPACT = :P45_RESIDUAL_IMPACT',
    'and p.LIKELIHOOD = :P45_RESIDUAL_LIKELIHOOD')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109379203347613864840)
,p_name=>'Set Value Risk Category'
,p_static_id=>'set-value-risk-category'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P45_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109379203798241864841)
,p_event_id=>wwv_flow_imp.id(109379203347613864840)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P45_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P45_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.category from xtd_prtdv_categories p',
    'where p.inherent_loss_event = :P45_INHERENT_LOSS_EVENT')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109379202440933864839)
,p_name=>'Set Value Risk ID & Category'
,p_static_id=>'set-value-risk-id-category'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P45_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109379202954730864840)
,p_event_id=>wwv_flow_imp.id(109379202440933864839)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P45_RISK_ID,P45_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P45_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P45_INHERENT_LOSS_EVENT',
    '-- and PERIOD = ''2025''',
    'AND PERIOD = NVL(',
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
 p_id=>wwv_flow_imp.id(116807917598189723454)
,p_name=>'Set Value Risk ID & Category'
,p_static_id=>'set-value-risk-id-category-2'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P45_INHERENT_LOSS_EVENT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(116807917971967723455)
,p_event_id=>wwv_flow_imp.id(116807917598189723454)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P45_RISK_ID,P45_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P45_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P45_INHERENT_LOSS_EVENT;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379198882383864834)
,p_process_sequence=>200
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'Create,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>40207095808527474
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(116809742028164759921)
,p_process_sequence=>120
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
,p_internal_uid=>103075327806305775752
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379201676147864839)
,p_process_sequence=>170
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
,p_internal_uid=>40209889572527479
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(116809974195422245817)
,p_process_sequence=>100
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
,p_internal_uid=>103075559973563261648
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(116809740749458758461)
,p_process_sequence=>110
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
,p_internal_uid=>103075326527599774292
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379202068745864839)
,p_process_sequence=>180
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET STATUS'
,p_static_id=>'get-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT STATUS ',
'INTO :P45_STATUS',
'FROM XTD_PRTDV_STATUS',
'WHERE 1=1 ',
'AND ID = 2;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40210282170527479
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379195969431864831)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109469407937529076787)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Kpi'
,p_static_id=>'initialize-form-kpi'
,p_internal_uid=>40204182856527471
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379201269115864838)
,p_process_sequence=>130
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
'AND p.ID = :P45_ID',
'  AND NOT EXISTS (',
'    SELECT 1',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW q',
'    WHERE q.ID = p.ID',
')',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40209482540527478
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379199641726864835)
,p_process_sequence=>140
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
,p_internal_uid=>40207855151527475
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379200013983864835)
,p_process_sequence=>150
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
'    WHERE p.ID = :P45_ID',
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
,p_internal_uid=>40208227408527475
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379200387494864836)
,p_process_sequence=>160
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
'    WHERE ID = :P45_ID;',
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
'            WHERE p.ID = :P45_ID)',
'        WHERE q.ID = :P45_ID;',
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
'        WHERE p.ID = :P45_ID;',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40208600919527476
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379200867590864837)
,p_process_sequence=>190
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
,p_internal_uid=>40209081015527477
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379196293356864832)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109469407937529076787)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form KPI'
,p_static_id=>'process-form-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109379197444045864833)
,p_internal_uid=>40204506781527472
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(116809224120649243178)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Expected Overall Value_1'
,p_static_id=>'set-expected-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P45_EXPECTED_RISK_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P45_EXPECTED_RISK_IMPACT',
'--     and likelihood = :P45_EXPECTED_RISK_LIKELIHOOD;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P45_EXPECTED_RISK_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P45_EXPECTED_RISK_IMPACT',
'       and likelihood = :P45_EXPECTED_RISK_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P45_EXPECTED_RISK_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>103074809898790259009
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(116808609500697741647)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Inherent Overall Value_1'
,p_static_id=>'set-inherent-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P45_INHERENT_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P45_INHERENT_IMPACT',
'--     and likelihood = :P45_INHERENT_LIKELIHOOD',
'--     ;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P45_INHERENT_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P45_INHERENT_IMPACT',
'       and likelihood = :P45_INHERENT_LIKELIHOOD;',
'--    exception',
'--        when no_data_found then',
'--            :P45_INHERENT_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>103074195278838757478
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(116810566135268774998)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Residual Overall Value_1'
,p_static_id=>'set-residual-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P45_RESIDUAL_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P45_RESIDUAL_IMPACT',
'--     and likelihood = :P45_RESIDUAL_LIKELIHOOD;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P45_RESIDUAL_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P45_RESIDUAL_IMPACT',
'       and likelihood = :P45_RESIDUAL_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P45_RESIDUAL_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>103076151913409790829
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379199275156864834)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk/Loss Event/Issue'
,p_static_id=>'set-value-based-on-risk-loss-event-issue'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P45_RISK_ID, :P45_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where inherent_loss_event = :P45_INHERENT_LOSS_EVENT',
'    -- and period = ''2025''',
'    AND PERIOD =  NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
')',
'    ;',
'',
'exception',
'    when no_data_found then',
'        :P45_RISK_ID := null;',
'        :P45_RISK_CATEGORY := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109379197444045864833)
,p_process_success_message=>'Berhasil.'
,p_internal_uid=>40207488581527474
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13773257496244238008)
,p_process_sequence=>40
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
'WHERE ID = :P45_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109379197444045864833)
,p_process_success_message=>'Berhasil.'
,p_internal_uid=>47713633516604539
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13773257286873238006)
,p_process_sequence=>20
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
'WHERE ID = :P45_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109379197444045864833)
,p_process_success_message=>'Berhasil.'
,p_internal_uid=>47713424145604537
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13773257381692238007)
,p_process_sequence=>30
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
'WHERE ID = :P45_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109379197444045864833)
,p_process_success_message=>'Berhasil.'
,p_internal_uid=>47713518964604538
);
wwv_flow_imp.component_end;
end;
/

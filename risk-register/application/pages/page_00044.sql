prompt --application/pages/page_00044
begin
--   Manifest
--     PAGE: 00044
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
 p_id=>44
,p_name=>'Update Status'
,p_alias=>'UPDATE-STATUS'
,p_page_mode=>'MODAL'
,p_step_title=>'Update Status'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_role=>wwv_flow_imp.id(109358412777524470985)
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109469285632001892589)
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
 p_id=>wwv_flow_imp.id(109469278332093892581)
,p_plug_name=>'Update Status'
,p_static_id=>'update-status'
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
 p_id=>wwv_flow_imp.id(109379068189789680638)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109469285632001892589)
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
 p_id=>wwv_flow_imp.id(109379067397060680637)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109469285632001892589)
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
,p_button_condition=>'P44_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109379068616078680638)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109469285632001892589)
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
 p_id=>wwv_flow_imp.id(109379067817166680637)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109469285632001892589)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P44_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469282697106892597)
,p_name=>'P44_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b> Company </b>'
,p_source=>'COMPANY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select COMPANY_NAME ',
'from XTD_PRTDV_COMPANY',
'where COMPANY_NAME = (SELECT company FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);'))
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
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
 p_id=>wwv_flow_imp.id(109469284730434892599)
,p_name=>'P44_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>380
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469284370321892598)
,p_name=>'P44_CREATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>370
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109401860377583929749)
,p_name=>'P44_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b> Directorate </b>'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DIRECTORATE',
'from XTD_PRTDV_DIRECTORATE ',
'where DIRECTORATE = (SELECT DIRECTORATE FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'and ID = (SELECT DIRECTORATE_ID FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);'))
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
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
 p_id=>wwv_flow_imp.id(109469283535435892598)
,p_name=>'P44_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b> Division </b>'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select DIVISION',
'from XTD_PRTDV_DIVISION ',
'where DIVISION = (SELECT DIVISION FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username)',
'and ID = (SELECT DIVISION_ID FROM xtd_user_emp WHERE UPPER(username) = apex_custom_auth.get_username);'))
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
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
 p_id=>wwv_flow_imp.id(109455609556325763779)
,p_name=>'P44_EXPECTED_RISK_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>340
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'EXPECTED_RISK_IMPACT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455609671569763780)
,p_name=>'P44_EXPECTED_RISK_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>350
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455609728411763781)
,p_name=>'P44_EXPECTED_RISK_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>360
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'EXPECTED_RISK_OVERALL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469281886921892596)
,p_name=>'P44_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283066306177612)
,p_name=>'P44_INHERENT_CAUSE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b>Cause</b>'
,p_source=>'INHERENT_CAUSE'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283178026177613)
,p_name=>'P44_INHERENT_CONSEQUENCES'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b>Consequences</b>'
,p_source=>'INHERENT_CONSEQUENCES'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283713148177619)
,p_name=>'P44_INHERENT_EXISTING_CONTROL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'INHERENT_EXISTING_CONTROL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283271686177614)
,p_name=>'P44_INHERENT_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'INHERENT_IMPACT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283574837177617)
,p_name=>'P44_INHERENT_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'INHERENT_IMPACT_REASON'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283394077177615)
,p_name=>'P44_INHERENT_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'INHERENT_LIKELIHOOD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283633578177618)
,p_name=>'P44_INHERENT_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'INHERENT_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455282814063177610)
,p_name=>'P44_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b>Risk/Loss Event/Issue</b>'
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select INHERENT_LOSS_EVENT',
'from XTD_PRTDV_CATEGORIES;'))
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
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
 p_id=>wwv_flow_imp.id(109455282916140177611)
,p_name=>'P44_INHERENT_OPPORTUNITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b>Opportunity</b>'
,p_source=>'INHERENT_OPPORTUNITY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283434692177616)
,p_name=>'P44_INHERENT_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'INHERENT_OVERALL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109422268808099443594)
,p_name=>'P44_INHERENT_RISK'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b>What Could Go Wrong?</b>'
,p_source=>'INHERENT_RISK'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109422268758028443593)
,p_name=>'P44_KPI'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b>KPI</b>'
,p_source=>'KPI'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455282565570177607)
,p_name=>'P44_KPI_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b>Activity</b>'
,p_source=>'KPI_ACTIVITY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109422268623425443592)
,p_name=>'P44_KPI_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'KPI_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469283171340892597)
,p_name=>'P44_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b>Period</b>'
,p_source=>'PERIOD'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>'STATIC:Q1-2024;Q1-2024,Q2-2024;Q2-2024,Q3-2024;Q3-2024,Q4-2024;Q4-2024'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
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
 p_id=>wwv_flow_imp.id(109455609342231763777)
,p_name=>'P44_RESIDUAL_DUE_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>320
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'RESIDUAL_DUE_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283867874177620)
,p_name=>'P44_RESIDUAL_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'RESIDUAL_IMPACT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455609047552763774)
,p_name=>'P44_RESIDUAL_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>290
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'RESIDUAL_IMPACT_REASON'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455283996752177621)
,p_name=>'P44_RESIDUAL_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'RESIDUAL_LIKELIHOOD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455609150991763775)
,p_name=>'P44_RESIDUAL_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>300
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455284064576177622)
,p_name=>'P44_RESIDUAL_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>270
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'RESIDUAL_OVERALL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455609419146763778)
,p_name=>'P44_RESIDUAL_TREATMENT_PIC'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>330
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'RESIDUAL_TREATMENT_PIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455609217384763776)
,p_name=>'P44_RESIDUAL_TREATMENT_PLAN'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>310
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'RESIDUAL_TREATMENT_PLAN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109455608930285763773)
,p_name=>'P44_RISK_ACCEPTED'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>280
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'RISK_ACCEPTED'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109457186548675337388)
,p_name=>'P44_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b> Risk Category </b>'
,p_source=>'RISK_CATEGORY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469282348289892597)
,p_name=>'P44_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b> Risk ID </b>'
,p_source=>'RISK_ID'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469283902554892598)
,p_name=>'P44_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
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
,p_item_css_classes=>'apex_disabled'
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
 p_id=>wwv_flow_imp.id(109419006686819959112)
,p_name=>'P44_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_prompt=>'<b>Status</b>'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select status from xtd_prtdv_status',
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
 p_id=>wwv_flow_imp.id(109469285582473892599)
,p_name=>'P44_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>400
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109469285132555892599)
,p_name=>'P44_UPDATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>390
,p_item_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_item_source_plug_id=>wwv_flow_imp.id(109469278332093892581)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109379074677017680646)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109379068189789680638)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109379075131229680647)
,p_event_id=>wwv_flow_imp.id(109379074677017680646)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109379073726956680646)
,p_name=>'Set Value Risk Category'
,p_static_id=>'set-value-risk-category'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P44_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109379074190916680646)
,p_event_id=>wwv_flow_imp.id(109379073726956680646)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P44_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P44_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.category from xtd_prtdv_categories p',
    'where p.inherent_loss_event = :P44_INHERENT_LOSS_EVENT')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109379072828152680644)
,p_name=>'Set Value Risk ID & Category'
,p_static_id=>'set-value-risk-id-category'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P44_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109379073314311680645)
,p_event_id=>wwv_flow_imp.id(109379072828152680644)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P44_RISK_ID,P44_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P44_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P44_INHERENT_LOSS_EVENT;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379069249627680639)
,p_process_sequence=>110
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'Create,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>40077463052343279
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379072078372680644)
,p_process_sequence=>70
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
,p_internal_uid=>40080291797343284
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379072413257680644)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET STATUS'
,p_static_id=>'get-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT STATUS ',
'INTO :P44_STATUS',
'FROM XTD_PRTDV_STATUS',
'WHERE 1=1 ',
'AND ID = 2;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>40080626682343284
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379066312833680635)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109469278332093892581)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Kpi'
,p_static_id=>'initialize-form-kpi'
,p_internal_uid=>40074526258343275
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379071656410680643)
,p_process_sequence=>20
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
'AND p.ID = :P44_ID',
'  AND NOT EXISTS (',
'    SELECT 1',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW q',
'    WHERE q.ID = p.ID',
')',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40079869835343283
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379069988979680640)
,p_process_sequence=>30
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
,p_internal_uid=>40078202404343280
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379070482984680641)
,p_process_sequence=>40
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
'    WHERE p.ID = :P44_ID',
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
,p_internal_uid=>40078696409343281
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379070811172680641)
,p_process_sequence=>50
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
'    WHERE ID = :P44_ID;',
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
'            WHERE p.ID = :P44_ID)',
'        WHERE q.ID = :P44_ID;',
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
'        WHERE p.ID = :P44_ID;',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>40079024597343281
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379071247543680642)
,p_process_sequence=>100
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
,p_internal_uid=>40079460968343282
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379066702132680636)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109469278332093892581)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form KPI'
,p_static_id=>'process-form-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>40074915557343276
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109379069670114680639)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk/Loss Event/Issue'
,p_static_id=>'set-value-based-on-risk-loss-event-issue'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P44_RISK_ID, :P44_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where inherent_loss_event = :P44_INHERENT_LOSS_EVENT;',
'',
'exception',
'    when no_data_found then',
'        :P44_RISK_ID := null;',
'        :P44_RISK_CATEGORY := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil.'
,p_internal_uid=>40077883539343279
);
wwv_flow_imp.component_end;
end;
/

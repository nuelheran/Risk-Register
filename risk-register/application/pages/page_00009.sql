prompt --application/pages/page_00009
begin
--   Manifest
--     PAGE: 00009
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
 p_id=>9
,p_name=>'Risk Description2 Edit'
,p_alias=>'RISK-DESCRIPTION2-EDIT'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Description Edit'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109429235212920549350)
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
 p_id=>wwv_flow_imp.id(109429227913012549342)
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
 p_id=>wwv_flow_imp.id(109360914360753285772)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109429235212920549350)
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
 p_id=>wwv_flow_imp.id(109360913522460285771)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109429235212920549350)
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
,p_button_condition=>'P9_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109370007974480755433)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109429235212920549350)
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
 p_id=>wwv_flow_imp.id(109360913977771285771)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109429235212920549350)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P9_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109429231630689549353)
,p_name=>'P9_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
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
 p_id=>wwv_flow_imp.id(109429233664017549355)
,p_name=>'P9_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>370
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109429233303904549354)
,p_name=>'P9_CREATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>360
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109361809311166586505)
,p_name=>'P9_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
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
 p_id=>wwv_flow_imp.id(109429232469018549354)
,p_name=>'P9_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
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
 p_id=>wwv_flow_imp.id(109415558489908420535)
,p_name=>'P9_EXPECTED_RISK_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>330
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'EXPECTED_RISK_IMPACT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415558605152420536)
,p_name=>'P9_EXPECTED_RISK_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>340
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415558661994420537)
,p_name=>'P9_EXPECTED_RISK_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>350
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'EXPECTED_RISK_OVERALL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109429230820504549352)
,p_name=>'P9_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415231999888834368)
,p_name=>'P9_INHERENT_CAUSE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_prompt=>'Cause'
,p_source=>'INHERENT_CAUSE'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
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
 p_id=>wwv_flow_imp.id(109415232111608834369)
,p_name=>'P9_INHERENT_CONSEQUENCES'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_prompt=>'Consequences'
,p_source=>'INHERENT_CONSEQUENCES'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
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
 p_id=>wwv_flow_imp.id(109415232646730834375)
,p_name=>'P9_INHERENT_EXISTING_CONTROL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'INHERENT_EXISTING_CONTROL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415232205268834370)
,p_name=>'P9_INHERENT_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'INHERENT_IMPACT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415232508419834373)
,p_name=>'P9_INHERENT_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'INHERENT_IMPACT_REASON'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415232327659834371)
,p_name=>'P9_INHERENT_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'INHERENT_LIKELIHOOD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415232567160834374)
,p_name=>'P9_INHERENT_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'INHERENT_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415231747645834366)
,p_name=>'P9_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_prompt=>'Risk/Loss Event/Issue'
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select INHERENT_LOSS_EVENT',
'from XTD_PRTDV_CATEGORIES;'))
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
 p_id=>wwv_flow_imp.id(109415231849722834367)
,p_name=>'P9_INHERENT_OPPORTUNITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_prompt=>'Opportunity'
,p_source=>'INHERENT_OPPORTUNITY'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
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
 p_id=>wwv_flow_imp.id(109415232368274834372)
,p_name=>'P9_INHERENT_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'INHERENT_OVERALL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109382217741682100350)
,p_name=>'P9_INHERENT_RISK'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_prompt=>'What Could Go Wrong?'
,p_source=>'INHERENT_RISK'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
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
 p_id=>wwv_flow_imp.id(109382217691611100349)
,p_name=>'P9_KPI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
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
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415231499152834363)
,p_name=>'P9_KPI_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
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
 p_id=>wwv_flow_imp.id(109382217557008100348)
,p_name=>'P9_KPI_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'KPI_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109429232104923549353)
,p_name=>'P9_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_prompt=>'Period'
,p_placeholder=>'-- Please select period --'
,p_source=>'PERIOD'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>'STATIC:Q1-2024;Q1-2024,Q2-2024;Q2-2024,Q3-2024;Q3-2024,Q4-2024;Q4-2024'
,p_lov_display_null=>'YES'
,p_cSize=>25
,p_cMaxlength=>4000
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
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
 p_id=>wwv_flow_imp.id(109415558275814420533)
,p_name=>'P9_RESIDUAL_DUE_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>310
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'RESIDUAL_DUE_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415232801456834376)
,p_name=>'P9_RESIDUAL_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'RESIDUAL_IMPACT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415557981135420530)
,p_name=>'P9_RESIDUAL_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>280
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'RESIDUAL_IMPACT_REASON'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415232930334834377)
,p_name=>'P9_RESIDUAL_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'RESIDUAL_LIKELIHOOD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415558084574420531)
,p_name=>'P9_RESIDUAL_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>290
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415232998158834378)
,p_name=>'P9_RESIDUAL_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'RESIDUAL_OVERALL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415558352729420534)
,p_name=>'P9_RESIDUAL_TREATMENT_PIC'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>320
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'RESIDUAL_TREATMENT_PIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415558150967420532)
,p_name=>'P9_RESIDUAL_TREATMENT_PLAN'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>300
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'RESIDUAL_TREATMENT_PLAN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109415557863868420529)
,p_name=>'P9_RISK_ACCEPTED'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>270
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'RISK_ACCEPTED'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109417135482257994144)
,p_name=>'P9_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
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
 p_id=>wwv_flow_imp.id(109429231281872549353)
,p_name=>'P9_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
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
 p_id=>wwv_flow_imp.id(109429232836137549354)
,p_name=>'P9_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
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
 p_id=>wwv_flow_imp.id(109378955620402615868)
,p_name=>'P9_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'STATUS'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109429234516056549355)
,p_name=>'P9_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>390
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109429234066138549355)
,p_name=>'P9_UPDATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>380
,p_item_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_item_source_plug_id=>wwv_flow_imp.id(109429227913012549342)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109360915717973285773)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109360914360753285772)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109360916265493285774)
,p_event_id=>wwv_flow_imp.id(109360915717973285773)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109369827735794492588)
,p_name=>'Set Value Risk Category'
,p_static_id=>'set-value-risk-category'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P9_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109369827855191492589)
,p_event_id=>wwv_flow_imp.id(109369827735794492588)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P9_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P9_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.category from xtd_prtdv_categories p',
    'where p.inherent_loss_event = :P9_INHERENT_LOSS_EVENT')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109369827557729492586)
,p_name=>'Set Value Risk ID & Category'
,p_static_id=>'set-value-risk-id-category'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P9_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109369827616803492587)
,p_event_id=>wwv_flow_imp.id(109369827557729492586)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P9_RISK_ID,P9_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P9_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P9_INHERENT_LOSS_EVENT;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109360914925586285772)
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
,p_internal_uid=>21923139010948412
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377734159055093701)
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
,p_internal_uid=>38742372479756341
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109378994096399832832)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET STATUS'
,p_static_id=>'get-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT STATUS ',
'INTO :P9_STATUS',
'FROM XTD_PRTDV_STATUS',
'WHERE 1=1 ',
'AND ID = 2;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>40002309824495472
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109360912086343285769)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109429227913012549342)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Kpi'
,p_static_id=>'initialize-form-kpi'
,p_internal_uid=>21920299767948409
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377732759178080089)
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
'AND p.ID = :P9_ID',
'  AND NOT EXISTS (',
'    SELECT 1',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW q',
'    WHERE q.ID = p.ID',
')',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38740972602742729
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377115945562262386)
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
,p_internal_uid=>38124158986925026
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377116006398262387)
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
'    WHERE p.ID = :P9_ID',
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
,p_internal_uid=>38124219822925027
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377116686708262394)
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
'    WHERE ID = :P9_ID;',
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
'            WHERE p.ID = :P9_ID)',
'        WHERE q.ID = :P9_ID;',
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
'        WHERE p.ID = :P9_ID;',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38124900132925034
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109377116872584262395)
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
'            WHERE p.ID = :P9_ID',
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
,p_internal_uid=>38125086008925035
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109360912457741285769)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109429227913012549342)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form KPI'
,p_static_id=>'process-form-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>21920671165948409
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109360915322914285773)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk/Loss Event/Issue'
,p_static_id=>'set-value-based-on-risk-loss-event-issue'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P9_RISK_ID, :P9_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where inherent_loss_event = :P9_INHERENT_LOSS_EVENT;',
'',
'exception',
'    when no_data_found then',
'        :P9_RISK_ID := null;',
'        :P9_RISK_CATEGORY := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil.'
,p_internal_uid=>21923536338948413
);
wwv_flow_imp.component_end;
end;
/

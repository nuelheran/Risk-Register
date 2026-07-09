prompt --application/pages/page_00042
begin
--   Manifest
--     PAGE: 00042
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
 p_id=>42
,p_name=>'Risk Review'
,p_alias=>'RISK-REVIEW'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Review'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109449307783265328338)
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
 p_id=>wwv_flow_imp.id(109449284863755328320)
,p_plug_name=>'Risk Review'
,p_static_id=>'risk-review'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID_1,',
'       ID,',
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
'       PERIOD,',
'       DIVISION,',
'       RISK_OWNER,',
'       RISK_DESCRIPTION,',
'       DIRECTORATE,',
'       COMPANY_ID,',
'       DIRECTORATE_ID,',
'       DIVISION_ID,',
'       DEPARTMENT_ID,',
'       INHERENT_OVERALL_ID,',
'       RESIDUAL_OVERALL_ID,',
'       EXPECTED_RISK_OVERALL_ID,',
'       INHERENT_IMPACT_ID,',
'       INHERENT_LIKELIHOOD_ID,',
'       REVIEW_KPI,',
'       REVIEW_KPI_ACTIVITY,',
'       REVIEW_INHERENT_RISK,',
'       REVIEW_INHERENT_LOSS_EVENT,',
'       REVIEW_INHERENT_CAUSE,',
'       REVIEW_INHERENT_CONSEQUENCES,',
'       REVIEW_INHERENT_OPPORTUNITY,',
'       REVIEW_INHERENT_IMPACT,',
'       REVIEW_INHERENT_LIKELIHOOD,',
'       REVIEW_INHERENT_IMPACT_REASON,',
'       REVIEW_INHERENT_LIKELIHOOD_REASON,',
'       REVIEW_INHERENT_EXISTING_CONTROL,',
'       REVIEW_RESIDUAL_IMPACT,',
'       REVIEW_RESIDUAL_LIKELIHOOD,',
'       REVIEW_RESIDUAL_IMPACT_REASON,',
'       REVIEW_RESIDUAL_LIKELIHOOD_REASON,',
'       REVIEW_RESIDUAL_DUE_DATE,',
'       REVIEW_RESIDUAL_TREATMENT_PLAN,',
'       REVIEW_RESIDUAL_TREATMENT_PIC,',
'       REVIEW_EXPECTED_RISK_IMPACT,',
'       REVIEW_EXPECTED_RISK_LIKELIHOOD',
'  from XTD_PRTDV_DEPT_KPI_REVIEW',
'  where ID = :P42_ID'))
,p_is_editable=>true
,p_edit_operations=>'i:u'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP 13-JUN-2025 --',
'',
'select ID_1,',
'       ID,',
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
'       PERIOD,',
'       DIVISION,',
'       RISK_OWNER,',
'       RISK_DESCRIPTION,',
'       DIRECTORATE,',
'       COMPANY_ID,',
'       DIRECTORATE_ID,',
'       DIVISION_ID,',
'       DEPARTMENT_ID,',
'       INHERENT_OVERALL_ID,',
'       RESIDUAL_OVERALL_ID,',
'       EXPECTED_RISK_OVERALL_ID,',
'       INHERENT_IMPACT_ID,',
'       INHERENT_LIKELIHOOD_ID,',
'       REVIEW_KPI,',
'       REVIEW_KPI_ACTIVITY,',
'       REVIEW_INHERENT_RISK,',
'       REVIEW_INHERENT_LOSS_EVENT,',
'       REVIEW_INHERENT_CAUSE,',
'       REVIEW_INHERENT_CONSEQUENCES,',
'       REVIEW_INHERENT_OPPORTUNITY,',
'       REVIEW_INHERENT_IMPACT,',
'       REVIEW_INHERENT_LIKELIHOOD,',
'       REVIEW_INHERENT_IMPACT_REASON,',
'       REVIEW_INHERENT_LIKELIHOOD_REASON,',
'       REVIEW_INHERENT_EXISTING_CONTROL,',
'       REVIEW_RESIDUAL_IMPACT,',
'       REVIEW_RESIDUAL_LIKELIHOOD,',
'       REVIEW_RESIDUAL_IMPACT_REASON,',
'       REVIEW_RESIDUAL_LIKELIHOOD_REASON,',
'       REVIEW_RESIDUAL_DUE_DATE,',
'       REVIEW_RESIDUAL_TREATMENT_PLAN,',
'       REVIEW_RESIDUAL_TREATMENT_PIC,',
'       REVIEW_EXPECTED_RISK_IMPACT,',
'       REVIEW_EXPECTED_RISK_LIKELIHOOD',
'  from XTD_PRTDV_DEPT_KPI_REVIEW',
'  where ID = :P42_ID'))
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13733539961291502770)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109449307783265328338)
,p_button_name=>'APPROVE_ALL'
,p_static_id=>'approve-all'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Approve All'
,p_button_position=>'NEXT'
,p_warn_on_unsaved_changes=>null
,p_button_condition=>'P42_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_icon_css_classes=>'fa-check-circle'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376989129291800342)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109449307783265328338)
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
 p_id=>wwv_flow_imp.id(109376990320002800343)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109449307783265328338)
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
,p_button_condition=>'P42_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376989502725800342)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109449307783265328338)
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
,p_button_condition=>'P42_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376988733053800341)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(109449307783265328338)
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
 p_id=>wwv_flow_imp.id(109376989922195800343)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109449307783265328338)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P42_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109420085506026364230)
,p_name=>'P42_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Company</b>'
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
 p_id=>wwv_flow_imp.id(13733202100212732406)
,p_name=>'P42_COMPANY_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>790
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'COMPANY_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13733201676972732402)
,p_name=>'P42_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>890
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13733201615703732401)
,p_name=>'P42_CREATED_DATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>880
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13733202431284732409)
,p_name=>'P42_DEPARTMENT_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>820
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'DEPARTMENT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109399788150459049466)
,p_name=>'P42_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Directorate</b>'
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
 p_id=>wwv_flow_imp.id(13733202203406732407)
,p_name=>'P42_DIRECTORATE_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>800
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'DIRECTORATE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109420085753114364232)
,p_name=>'P42_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Division</b>'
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
 p_id=>wwv_flow_imp.id(13733202350733732408)
,p_name=>'P42_DIVISION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>810
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'DIVISION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376504718715042395)
,p_name=>'P42_EXPECTED_RISK_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>660
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Expected Risk Impact</b>'
,p_source=>'EXPECTED_RISK_IMPACT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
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
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109376504873402042396)
,p_name=>'P42_EXPECTED_RISK_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>690
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Expected Risk Likelihood</b>'
,p_source=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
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
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109401846941383703032)
,p_name=>'P42_EXPECTED_RISK_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>720
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Expected Risk Overall</b>'
,p_source=>'EXPECTED_RISK_OVERALL'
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
 p_id=>wwv_flow_imp.id(13733202701821732412)
,p_name=>'P42_EXPECTED_RISK_OVERALL_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>850
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'EXPECTED_RISK_OVERALL_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109449287417983328338)
,p_name=>'P42_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109377115779768262384)
,p_name=>'P42_ID_1'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'ID_1'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376504247284042390)
,p_name=>'P42_INHERENT_CAUSE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Cause</b>'
,p_source=>'INHERENT_CAUSE'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109376504342984042391)
,p_name=>'P42_INHERENT_CONSEQUENCES'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Consequences</b>'
,p_source=>'INHERENT_CONSEQUENCES'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109398696363867873332)
,p_name=>'P42_INHERENT_EXISTING_CONTROL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>460
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Existing Control</b>'
,p_source=>'INHERENT_EXISTING_CONTROL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109376503361476042381)
,p_name=>'P42_INHERENT_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>330
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Inherent Risk Impact</b>'
,p_source=>'INHERENT_IMPACT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.impact',
'from xtd_prtdv_impact p'))
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(13733202858414732413)
,p_name=>'P42_INHERENT_IMPACT_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>860
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'INHERENT_IMPACT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109398696189200873330)
,p_name=>'P42_INHERENT_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>400
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Inherent Impact Reason</b>'
,p_source=>'INHERENT_IMPACT_REASON'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109376503459859042382)
,p_name=>'P42_INHERENT_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>360
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Inherent Risk Likelihood</b>'
,p_source=>'INHERENT_LIKELIHOOD'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.likelihood ',
'from xtd_prtdv_likelihood p'))
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(13733202907341732414)
,p_name=>'P42_INHERENT_LIKELIHOOD_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>870
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'INHERENT_LIKELIHOOD_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109398696224245873331)
,p_name=>'P42_INHERENT_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>430
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Inherent Likelihood Reason</b>'
,p_source=>'INHERENT_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109407212107309112145)
,p_name=>'P42_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Risk/Loss Event/Issue</b>'
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109376504392447042392)
,p_name=>'P42_INHERENT_OPPORTUNITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>290
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Opportunity</b>'
,p_source=>'INHERENT_OPPORTUNITY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109398696058193873329)
,p_name=>'P42_INHERENT_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>390
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Inherent Risk Overall</b>'
,p_source=>'INHERENT_OVERALL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_grid_column_css_classes=>'INHERENT_BG_COLOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'INHERENT_BG_COLOR'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13733202559179732410)
,p_name=>'P42_INHERENT_OVERALL_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>830
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'INHERENT_OVERALL_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376504097439042389)
,p_name=>'P42_INHERENT_RISK'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>What Could Go Wrong?</b>'
,p_source=>'INHERENT_RISK'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109401845686812703019)
,p_name=>'P42_KPI'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>KPI</b>'
,p_source=>'KPI'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109401845787299703020)
,p_name=>'P42_KPI_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Activity</b>'
,p_source=>'KPI_ACTIVITY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(13733414029799708700)
,p_name=>'P42_KPI_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>920
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'KPI_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376505221729042400)
,p_name=>'P42_ON_REVIEW_ACTIVITY'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Activity'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT KPI_ACTIVITY',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378432466225910987)
,p_name=>'P42_ON_REVIEW_DUE_DATE'
,p_item_sequence=>750
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Due Date'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RESIDUAL_DUE_DATE',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378431077125910973)
,p_name=>'P42_ON_REVIEW_EXPECTED_RISK_IMPACT'
,p_item_sequence=>680
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Expected Risk Impact'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT EXPECTED_RISK_IMPACT',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378431516030910978)
,p_name=>'P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD'
,p_item_sequence=>710
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Expected Risk Likelihood'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT EXPECTED_RISK_LIKELIHOOD',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109377117317947262400)
,p_name=>'P42_ON_REVIEW_INHERENT_CAUSE'
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Cause'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_CAUSE',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109377117787498262405)
,p_name=>'P42_ON_REVIEW_INHERENT_CONSEQUENCES'
,p_item_sequence=>280
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Consequences'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_CONSEQUENCES',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378098553927195993)
,p_name=>'P42_ON_REVIEW_INHERENT_EXISTING_CONTROL'
,p_item_sequence=>480
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Existing Control'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_EXISTING_CONTROL',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378096213710195970)
,p_name=>'P42_ON_REVIEW_INHERENT_IMPACT'
,p_item_sequence=>350
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Inherent Impact'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_IMPACT',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378097211852195980)
,p_name=>'P42_ON_REVIEW_INHERENT_IMPACT_REASON'
,p_item_sequence=>420
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Inherent Impact Reason'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_IMPACT_REASON',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378096995136195978)
,p_name=>'P42_ON_REVIEW_INHERENT_LIKELIHOOD'
,p_item_sequence=>380
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Inherent Likelihood'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_LIKELIHOOD',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378097701894195985)
,p_name=>'P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON'
,p_item_sequence=>450
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Inherent Likelihood Reason'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_LIKELIHOOD_REASON',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109377114230953262369)
,p_name=>'P42_ON_REVIEW_INHERENT_LOSS_EVENT'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Risk/Loss Event/Issue'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_LOSS_EVENT',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109377118366352262410)
,p_name=>'P42_ON_REVIEW_INHERENT_OPPORTUNITY'
,p_item_sequence=>310
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Opportunity'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_OPPORTUNITY',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376506128288042409)
,p_name=>'P42_ON_REVIEW_KPI'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review KPI'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT KPI FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378433277317910995)
,p_name=>'P42_ON_REVIEW_PIC'
,p_item_sequence=>780
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review PIC'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RESIDUAL_TREATMENT_PIC',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378099065806195998)
,p_name=>'P42_ON_REVIEW_RESIDUAL_IMPACT'
,p_item_sequence=>510
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Residual Impact'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RESIDUAL_IMPACT',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378099986915196008)
,p_name=>'P42_ON_REVIEW_RESIDUAL_IMPACT_REASON'
,p_item_sequence=>590
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Residual Impact Reason'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RESIDUAL_IMPACT_REASON',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378099571538196003)
,p_name=>'P42_ON_REVIEW_RESIDUAL_LIKELIHOOD'
,p_item_sequence=>540
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Residual Likelihood'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RESIDUAL_LIKELIHOOD',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378430051990910963)
,p_name=>'P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON'
,p_item_sequence=>620
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Residual Likelihood Reason'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RESIDUAL_LIKELIHOOD_REASON',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378430534697910968)
,p_name=>'P42_ON_REVIEW_TREATMENT_PLAN'
,p_item_sequence=>650
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review Treatment Plan'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RESIDUAL_TREATMENT_PLAN',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376506232423042410)
,p_name=>'P42_ON_REVIEW_WHAT_COULD_GO_WRONG'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'On Review What Could Go Wrong?'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT INHERENT_RISK',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P42_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_MARKDOWN_EDITOR'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'syntax_highlighting', 'Y',
  'toolbar', 'SIMPLE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109420085648797364231)
,p_name=>'P42_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Period</b>'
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
 p_id=>wwv_flow_imp.id(109401846530968703028)
,p_name=>'P42_RESIDUAL_DUE_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>730
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Due Date</b>'
,p_format_mask=>'DD/MM/YYYY'
,p_source=>'RESIDUAL_DUE_DATE'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109376504583047042393)
,p_name=>'P42_RESIDUAL_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>490
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Residual Risk Impact</b>'
,p_source=>'RESIDUAL_IMPACT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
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
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109401846215953703025)
,p_name=>'P42_RESIDUAL_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>570
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Residual Impact Reason</b>'
,p_source=>'RESIDUAL_IMPACT_REASON'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109376504644694042394)
,p_name=>'P42_RESIDUAL_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>520
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Residual Risk Likelihood</b>'
,p_source=>'RESIDUAL_LIKELIHOOD'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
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
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109401846300750703026)
,p_name=>'P42_RESIDUAL_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>600
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Residual Likelihood Reason</b>'
,p_source=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109401846086859703023)
,p_name=>'P42_RESIDUAL_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>550
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Residual Risk Overall</b>'
,p_source=>'RESIDUAL_OVERALL'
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
 p_id=>wwv_flow_imp.id(13733202655669732411)
,p_name=>'P42_RESIDUAL_OVERALL_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>840
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'RESIDUAL_OVERALL_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109401846675799703029)
,p_name=>'P42_RESIDUAL_TREATMENT_PIC'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>760
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>PIC</b>'
,p_source=>'RESIDUAL_TREATMENT_PIC'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109401846479180703027)
,p_name=>'P42_RESIDUAL_TREATMENT_PLAN'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>630
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Treatment Plan</b>'
,p_source=>'RESIDUAL_TREATMENT_PLAN'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(109376504940835042397)
,p_name=>'P42_REVIEW_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Activity'
,p_source=>'REVIEW_KPI_ACTIVITY'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378432360091910986)
,p_name=>'P42_REVIEW_DUE_DATE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>740
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Due Date'
,p_source=>'REVIEW_RESIDUAL_DUE_DATE'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:Approve;Approve,Need Revision;Need Revision'
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378430961657910972)
,p_name=>'P42_REVIEW_EXPECTED_RISK_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>670
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Expected Risk Impact'
,p_source=>'REVIEW_EXPECTED_RISK_IMPACT'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378431410761910977)
,p_name=>'P42_REVIEW_EXPECTED_RISK_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>700
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Expected Risk Likelihood'
,p_source=>'REVIEW_EXPECTED_RISK_LIKELIHOOD'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109377117259487262399)
,p_name=>'P42_REVIEW_INHERENT_CAUSE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Cause'
,p_source=>'REVIEW_INHERENT_CAUSE'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109377117708849262404)
,p_name=>'P42_REVIEW_INHERENT_CONSEQUENCES'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>270
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Consequences'
,p_source=>'REVIEW_INHERENT_CONSEQUENCES'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378098407324195992)
,p_name=>'P42_REVIEW_INHERENT_EXISTING_CONTROL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>470
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Existing Control'
,p_source=>'REVIEW_INHERENT_EXISTING_CONTROL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378097097404195979)
,p_name=>'P42_REVIEW_INHERENT_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>410
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Inherent Impact Reason'
,p_source=>'REVIEW_INHERENT_IMPACT_REASON'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378097624946195984)
,p_name=>'P42_REVIEW_INHERENT_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>440
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Inherent Likelihood Reason'
,p_source=>'REVIEW_INHERENT_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109377114100666262368)
,p_name=>'P42_REVIEW_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Risk/Loss Event/Issue'
,p_source=>'REVIEW_INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109377118265241262409)
,p_name=>'P42_REVIEW_INHERENT_OPPORTUNITY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>300
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Consequences'
,p_source=>'REVIEW_INHERENT_OPPORTUNITY'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376505015246042398)
,p_name=>'P42_REVIEW_KPI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review KPI'
,p_source=>'REVIEW_KPI'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378433095930910994)
,p_name=>'P42_REVIEW_PIC'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>770
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review PIC'
,p_source=>'REVIEW_RESIDUAL_TREATMENT_PIC'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378098946654195997)
,p_name=>'P42_REVIEW_RESIDUAL_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>500
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Residual Impact'
,p_source=>'REVIEW_RESIDUAL_IMPACT'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378099909918196007)
,p_name=>'P42_REVIEW_RESIDUAL_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>580
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Residual Impact Reason'
,p_source=>'REVIEW_RESIDUAL_IMPACT_REASON'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378099467018196002)
,p_name=>'P42_REVIEW_RESIDUAL_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>530
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Residual Likelihood'
,p_source=>'REVIEW_RESIDUAL_LIKELIHOOD'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378429912712910962)
,p_name=>'P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>610
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Residual Likelihood Reason'
,p_source=>'REVIEW_RESIDUAL_LIKELIHOOD_REASON'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378096180975195969)
,p_name=>'P42_REVIEW_RISK_INHERENT_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>340
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Inherent Impact'
,p_source=>'REVIEW_INHERENT_IMPACT'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378096653241195974)
,p_name=>'P42_REVIEW_RISK_INHERENT_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>370
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Inherent Likelihood'
,p_source=>'REVIEW_INHERENT_LIKELIHOOD'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109378430417054910967)
,p_name=>'P42_REVIEW_TREATMENT_PLAN'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>640
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review Treatment Plan'
,p_source=>'REVIEW_RESIDUAL_TREATMENT_PLAN'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376505177915042399)
,p_name=>'P42_REVIEW_WHAT_COULD_GO_WRONG'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'Review What Could Go Wrong?'
,p_source=>'REVIEW_INHERENT_RISK'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Approve'' AS display_value, ''Approve'' AS return_value FROM dual',
'UNION ALL',
'SELECT ''Need Revision'' AS display_value, ''Need Revision'' AS return_value FROM dual',
''))
,p_begin_on_new_line=>'N'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109401846150501703024)
,p_name=>'P42_RISK_ACCEPTED'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>560
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Risk Accepted?</b>'
,p_source=>'RISK_ACCEPTED'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_css_classes=>'apex_disabled'
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--boldDisplay'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109398696591364873334)
,p_name=>'P42_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>320
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b> Risk Category </b>'
,p_source=>'RISK_CATEGORY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_colspan=>8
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
 p_id=>wwv_flow_imp.id(13733414085403708701)
,p_name=>'P42_RISK_DESCRIPTION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>930
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'RISK_DESCRIPTION'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109450072402135771741)
,p_name=>'P42_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Risk ID</b>'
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
 p_id=>wwv_flow_imp.id(109420085809003364233)
,p_name=>'P42_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_prompt=>'<b>Risk Owner</b>'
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
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13733201881407732404)
,p_name=>'P42_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>910
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13733201807593732403)
,p_name=>'P42_UPDATED_DATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>900
,p_item_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_item_source_plug_id=>wwv_flow_imp.id(109449284863755328320)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733541731636502788)
,p_name=>'Approve All Radio Group'
,p_static_id=>'approve-all-radio-group'
,p_event_sequence=>280
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(13733539961291502770)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733541806232502789)
,p_event_id=>wwv_flow_imp.id(13733541731636502788)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    '// Array of item page radio groups',
    'var radioGroups = [',
    '    ''P42_REVIEW_KPI'',',
    '    ''P42_REVIEW_ACTIVITY'',',
    '    ''P42_REVIEW_WHAT_COULD_GO_WRONG'',',
    '    ''P42_REVIEW_INHERENT_LOSS_EVENT'',',
    '    ''P42_REVIEW_INHERENT_CAUSE'',',
    '    ''P42_REVIEW_INHERENT_CONSEQUENCES'',',
    '    ''P42_REVIEW_INHERENT_OPPORTUNITY'',',
    '    ''P42_REVIEW_RISK_INHERENT_IMPACT'',',
    '    ''P42_REVIEW_RISK_INHERENT_LIKELIHOOD'',',
    '    ''P42_REVIEW_INHERENT_IMPACT_REASON'',',
    '    ''P42_REVIEW_INHERENT_LIKELIHOOD_REASON'',',
    '    ''P42_REVIEW_INHERENT_EXISTING_CONTROL'',',
    '    ''P42_REVIEW_RESIDUAL_IMPACT'',',
    '    ''P42_REVIEW_RESIDUAL_LIKELIHOOD'',',
    '    ''P42_REVIEW_RESIDUAL_IMPACT_REASON'',',
    '    ''P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON'',',
    '    ''P42_REVIEW_DUE_DATE'',',
    '    ''P42_REVIEW_PIC'',',
    '    ''P42_REVIEW_EXPECTED_RISK_IMPACT'',',
    '    ''P42_REVIEW_EXPECTED_RISK_LIKELIHOOD''',
    '];',
    '',
    '// Function to set value of radio group to ''Approve''',
    'function setRadioGroupToApprove(itemName) {',
    '    var radioGroup = document.getElementsByName(itemName);',
    '    for (var i = 0; i < radioGroup.length; i++) {',
    '        if (radioGroup[i].value === ''Approve'') {',
    '            radioGroup[i].checked = true;',
    '        }',
    '    }',
    '    apex.item(itemName).setValue(''Approve''); // Ensure APEX item value is also updated',
    '}',
    '',
    '// Iterate through all radio groups and set their value to ''Approve''',
    'radioGroups.forEach(function(itemName) {',
    '    setRadioGroupToApprove(itemName);',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376995070026800352)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109376989129291800342)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376995524290800352)
,p_event_id=>wwv_flow_imp.id(109376995070026800352)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376505299275042401)
,p_name=>'Choose '
,p_static_id=>'choose'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_ACTIVITY'
,p_condition_element=>'P42_REVIEW_ACTIVITY'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376505508438042403)
,p_event_id=>wwv_flow_imp.id(109376505299275042401)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_ACTIVITY'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733415033297708710)
,p_event_id=>wwv_flow_imp.id(109376505299275042401)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_ACTIVITY'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376505427853042402)
,p_event_id=>wwv_flow_imp.id(109376505299275042401)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_ACTIVITY'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378097349790195981)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1'
,p_static_id=>'choose-10'
,p_event_sequence=>150
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_IMPACT_REASON'
,p_condition_element=>'P42_REVIEW_INHERENT_IMPACT_REASON'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378097554035195983)
,p_event_id=>wwv_flow_imp.id(109378097349790195981)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_IMPACT_REASON'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733540291507502774)
,p_event_id=>wwv_flow_imp.id(109378097349790195981)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_INHERENT_IMPACT_REASON'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378097482107195982)
,p_event_id=>wwv_flow_imp.id(109378097349790195981)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_IMPACT_REASON'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378097822480195986)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1'
,p_static_id=>'choose-11'
,p_event_sequence=>160
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_LIKELIHOOD_REASON'
,p_condition_element=>'P42_REVIEW_INHERENT_LIKELIHOOD_REASON'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378098077895195988)
,p_event_id=>wwv_flow_imp.id(109378097822480195986)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733540382671502775)
,p_event_id=>wwv_flow_imp.id(109378097822480195986)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378097917078195987)
,p_event_id=>wwv_flow_imp.id(109378097822480195986)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378098629142195994)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1'
,p_static_id=>'choose-12'
,p_event_sequence=>170
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_EXISTING_CONTROL'
,p_condition_element=>'P42_REVIEW_INHERENT_EXISTING_CONTROL'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378098802608195996)
,p_event_id=>wwv_flow_imp.id(109378098629142195994)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_EXISTING_CONTROL'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733540482247502776)
,p_event_id=>wwv_flow_imp.id(109378098629142195994)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_INHERENT_EXISTING_CONTROL'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378098734407195995)
,p_event_id=>wwv_flow_imp.id(109378098629142195994)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_EXISTING_CONTROL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378099159094195999)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1_1'
,p_static_id=>'choose-13'
,p_event_sequence=>180
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RESIDUAL_IMPACT'
,p_condition_element=>'P42_REVIEW_RESIDUAL_IMPACT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378099319534196001)
,p_event_id=>wwv_flow_imp.id(109378099159094195999)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RESIDUAL_IMPACT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733540642797502777)
,p_event_id=>wwv_flow_imp.id(109378099159094195999)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_RESIDUAL_IMPACT'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378099215549196000)
,p_event_id=>wwv_flow_imp.id(109378099159094195999)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RESIDUAL_IMPACT'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378099661695196004)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1_1_1'
,p_static_id=>'choose-14'
,p_event_sequence=>190
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RESIDUAL_LIKELIHOOD'
,p_condition_element=>'P42_REVIEW_RESIDUAL_LIKELIHOOD'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378099853391196006)
,p_event_id=>wwv_flow_imp.id(109378099661695196004)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RESIDUAL_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733540680000502778)
,p_event_id=>wwv_flow_imp.id(109378099661695196004)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_RESIDUAL_LIKELIHOOD'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378099731638196005)
,p_event_id=>wwv_flow_imp.id(109378099661695196004)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RESIDUAL_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378100106715196009)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1_1_1_1'
,p_static_id=>'choose-15'
,p_event_sequence=>200
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RESIDUAL_IMPACT_REASON'
,p_condition_element=>'P42_REVIEW_RESIDUAL_IMPACT_REASON'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378429872172910961)
,p_event_id=>wwv_flow_imp.id(109378100106715196009)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RESIDUAL_IMPACT_REASON'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733540779673502779)
,p_event_id=>wwv_flow_imp.id(109378100106715196009)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_RESIDUAL_IMPACT_REASON'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378100267765196010)
,p_event_id=>wwv_flow_imp.id(109378100106715196009)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RESIDUAL_IMPACT_REASON'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378430096310910964)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1_1_1_1_1'
,p_static_id=>'choose-16'
,p_event_sequence=>210
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON'
,p_condition_element=>'P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378430306417910966)
,p_event_id=>wwv_flow_imp.id(109378430096310910964)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733540898175502780)
,p_event_id=>wwv_flow_imp.id(109378430096310910964)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378430197153910965)
,p_event_id=>wwv_flow_imp.id(109378430096310910964)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378430670686910969)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1_1_1_1_1_1'
,p_static_id=>'choose-17'
,p_event_sequence=>220
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_TREATMENT_PLAN'
,p_condition_element=>'P42_REVIEW_TREATMENT_PLAN'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378430798406910971)
,p_event_id=>wwv_flow_imp.id(109378430670686910969)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_TREATMENT_PLAN'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733541056393502781)
,p_event_id=>wwv_flow_imp.id(109378430670686910969)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_TREATMENT_PLAN'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378430697676910970)
,p_event_id=>wwv_flow_imp.id(109378430670686910969)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_TREATMENT_PLAN'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378431173385910974)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1_1_1_1_1_1_1'
,p_static_id=>'choose-18'
,p_event_sequence=>230
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_EXPECTED_RISK_IMPACT'
,p_condition_element=>'P42_REVIEW_EXPECTED_RISK_IMPACT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378431307719910976)
,p_event_id=>wwv_flow_imp.id(109378431173385910974)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_EXPECTED_RISK_IMPACT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733541063496502782)
,p_event_id=>wwv_flow_imp.id(109378431173385910974)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_EXPECTED_RISK_IMPACT'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378431244254910975)
,p_event_id=>wwv_flow_imp.id(109378431173385910974)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_EXPECTED_RISK_IMPACT'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378431966208910982)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1_1_1_1_1_1_1_2'
,p_static_id=>'choose-19'
,p_event_sequence=>240
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_EXPECTED_RISK_LIKELIHOOD'
,p_condition_element=>'P42_REVIEW_EXPECTED_RISK_LIKELIHOOD'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378432179067910984)
,p_event_id=>wwv_flow_imp.id(109378431966208910982)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733541231866502783)
,p_event_id=>wwv_flow_imp.id(109378431966208910982)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378432065498910983)
,p_event_id=>wwv_flow_imp.id(109378431966208910982)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109377113722072262364)
,p_name=>'Choose _2'
,p_static_id=>'choose-2'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_WHAT_COULD_GO_WRONG'
,p_condition_element=>'P42_REVIEW_WHAT_COULD_GO_WRONG'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377113911517262366)
,p_event_id=>wwv_flow_imp.id(109377113722072262364)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_WHAT_COULD_GO_WRONG'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733415215947708712)
,p_event_id=>wwv_flow_imp.id(109377113722072262364)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_WHAT_COULD_GO_WRONG'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377113814816262365)
,p_event_id=>wwv_flow_imp.id(109377113722072262364)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_WHAT_COULD_GO_WRONG'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378432818513910991)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1_1_1_1_1_1_1_2_1'
,p_static_id=>'choose-20'
,p_event_sequence=>250
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_DUE_DATE'
,p_condition_element=>'P42_REVIEW_DUE_DATE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378433068664910993)
,p_event_id=>wwv_flow_imp.id(109378432818513910991)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_DUE_DATE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733541322051502784)
,p_event_id=>wwv_flow_imp.id(109378432818513910991)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_DUE_DATE'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378432968954910992)
,p_event_id=>wwv_flow_imp.id(109378432818513910991)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_DUE_DATE'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378433355936910996)
,p_name=>'Choose _2_1_1_1_1_1_1_1_1_1_1_1_1_1_1_1_1_2_1_1'
,p_static_id=>'choose-21'
,p_event_sequence=>260
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_PIC'
,p_condition_element=>'P42_REVIEW_PIC'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378433517084910998)
,p_event_id=>wwv_flow_imp.id(109378433355936910996)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_PIC'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733541414573502785)
,p_event_id=>wwv_flow_imp.id(109378433355936910996)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_PIC'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378433391253910997)
,p_event_id=>wwv_flow_imp.id(109378433355936910996)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_PIC'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109377114337293262370)
,p_name=>'Choose _2_1'
,p_static_id=>'choose-3'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_LOSS_EVENT'
,p_condition_element=>'P42_REVIEW_INHERENT_LOSS_EVENT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377114550381262372)
,p_event_id=>wwv_flow_imp.id(109377114337293262370)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_LOSS_EVENT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733415309688708713)
,p_event_id=>wwv_flow_imp.id(109377114337293262370)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_INHERENT_LOSS_EVENT'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377114386643262371)
,p_event_id=>wwv_flow_imp.id(109377114337293262370)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_LOSS_EVENT'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109377117394236262401)
,p_name=>'Choose _2_1_1'
,p_static_id=>'choose-4'
,p_event_sequence=>90
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_CAUSE'
,p_condition_element=>'P42_REVIEW_INHERENT_CAUSE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377117683631262403)
,p_event_id=>wwv_flow_imp.id(109377117394236262401)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_CAUSE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733415363301708714)
,p_event_id=>wwv_flow_imp.id(109377117394236262401)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_INHERENT_CAUSE'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377117529360262402)
,p_event_id=>wwv_flow_imp.id(109377117394236262401)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_CAUSE'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109377117981497262406)
,p_name=>'Choose _2_1_1_1'
,p_static_id=>'choose-5'
,p_event_sequence=>100
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_CONSEQUENCES'
,p_condition_element=>'P42_REVIEW_INHERENT_CONSEQUENCES'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377118113211262408)
,p_event_id=>wwv_flow_imp.id(109377117981497262406)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_CONSEQUENCES'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733415516463708715)
,p_event_id=>wwv_flow_imp.id(109377117981497262406)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_INHERENT_CONSEQUENCES'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377118002921262407)
,p_event_id=>wwv_flow_imp.id(109377117981497262406)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_CONSEQUENCES'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378095288652195961)
,p_name=>'Choose _2_1_1_1_1'
,p_static_id=>'choose-6'
,p_event_sequence=>110
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_OPPORTUNITY'
,p_condition_element=>'P42_REVIEW_INHERENT_OPPORTUNITY'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378095541149195963)
,p_event_id=>wwv_flow_imp.id(109378095288652195961)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_OPPORTUNITY'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733415608428708716)
,p_event_id=>wwv_flow_imp.id(109378095288652195961)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_INHERENT_OPPORTUNITY'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378095470395195962)
,p_event_id=>wwv_flow_imp.id(109378095288652195961)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_OPPORTUNITY'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378095786786195966)
,p_name=>'Choose _2_1_1_1_1_1'
,p_static_id=>'choose-7'
,p_event_sequence=>120
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RISK_CATEGORY'
,p_condition_element=>'P42_REVIEW_RISK_CATEGORY'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378096076321195968)
,p_event_id=>wwv_flow_imp.id(109378095786786195966)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RISK_CATEGORY'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378095893801195967)
,p_event_id=>wwv_flow_imp.id(109378095786786195966)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_RISK_CATEGORY'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378096316750195971)
,p_name=>'Choose _2_1_1_1_1_1_1'
,p_static_id=>'choose-8'
,p_event_sequence=>130
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RISK_INHERENT_IMPACT'
,p_condition_element=>'P42_REVIEW_RISK_INHERENT_IMPACT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378096498820195973)
,p_event_id=>wwv_flow_imp.id(109378096316750195971)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_IMPACT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733540157941502772)
,p_event_id=>wwv_flow_imp.id(109378096316750195971)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_INHERENT_IMPACT'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378096484057195972)
,p_event_id=>wwv_flow_imp.id(109378096316750195971)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_IMPACT'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378096786090195975)
,p_name=>'Choose _2_1_1_1_1_1_1_1'
,p_static_id=>'choose-9'
,p_event_sequence=>140
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RISK_INHERENT_LIKELIHOOD'
,p_condition_element=>'P42_REVIEW_RISK_INHERENT_LIKELIHOOD'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378096887210195977)
,p_event_id=>wwv_flow_imp.id(109378096786090195975)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733540185766502773)
,p_event_id=>wwv_flow_imp.id(109378096786090195975)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_INHERENT_LIKELIHOOD'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378096847760195976)
,p_event_id=>wwv_flow_imp.id(109378096786090195975)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_INHERENT_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733542369355502795)
,p_name=>'If ''Need Revision'''
,p_static_id=>'if-need-revision'
,p_event_sequence=>290
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_KPI'
,p_condition_element=>'P42_REVIEW_KPI'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733542574601502797)
,p_event_id=>wwv_flow_imp.id(13733542369355502795)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_KPI"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_ON_REVIEW_KPI'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_KPI"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_KPI"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733542555065502796)
,p_event_id=>wwv_flow_imp.id(13733542369355502795)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_KPI'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_KPI"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_KPI"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733542730956502798)
,p_name=>'If ''Need Revision''_1'
,p_static_id=>'if-need-revision-2'
,p_event_sequence=>300
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_ACTIVITY'
,p_condition_element=>'P42_REVIEW_ACTIVITY'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733542882309502800)
,p_event_id=>wwv_flow_imp.id(13733542730956502798)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_ACTIVITY"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_ACTIVITY'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_ACTIVITY"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_ACTIVITY"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733542788955502799)
,p_event_id=>wwv_flow_imp.id(13733542730956502798)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_ACTIVITY'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_ACTIVITY"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_ACTIVITY"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733543020892502801)
,p_name=>'If ''Need Revision''_1_1'
,p_static_id=>'if-need-revision-3'
,p_event_sequence=>310
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_WHAT_COULD_GO_WRONG'
,p_condition_element=>'P42_REVIEW_WHAT_COULD_GO_WRONG'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733543256379502803)
,p_event_id=>wwv_flow_imp.id(13733543020892502801)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_WHAT_COULD_GO_WRONG"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_WHAT_COULD_GO_WRONG'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_WHAT_COULD_GO_WRONG"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_WHAT_COULD_GO_WRONG"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733543084225502802)
,p_event_id=>wwv_flow_imp.id(13733543020892502801)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_WHAT_COULD_GO_WRONG'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_WHAT_COULD_GO_WRONG"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_WHAT_COULD_GO_WRONG"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733543286785502804)
,p_name=>'If ''Need Revision''_1_1_1'
,p_static_id=>'if-need-revision-4'
,p_event_sequence=>320
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_LOSS_EVENT'
,p_condition_element=>'P42_REVIEW_INHERENT_LOSS_EVENT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733543562149502806)
,p_event_id=>wwv_flow_imp.id(13733543286785502804)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_INHERENT_LOSS_EVENT"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_INHERENT_LOSS_EVENT'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_LOSS_EVENT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_INHERENT_LOSS_EVENT"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733543451521502805)
,p_event_id=>wwv_flow_imp.id(13733543286785502804)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_INHERENT_LOSS_EVENT'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_LOSS_EVENT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_LOSS_EVENT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733543589304502807)
,p_name=>'If ''Need Revision'' Cause'
,p_static_id=>'if-need-revision-cause'
,p_event_sequence=>330
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_CAUSE'
,p_condition_element=>'P42_REVIEW_INHERENT_CAUSE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733543698106502808)
,p_event_id=>wwv_flow_imp.id(13733543589304502807)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_INHERENT_CAUSE'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_CAUSE"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_CAUSE"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733543840157502809)
,p_event_id=>wwv_flow_imp.id(13733543589304502807)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_INHERENT_CAUSE"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_INHERENT_CAUSE'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_CAUSE"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_INHERENT_CAUSE"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734122114277392573)
,p_name=>'If ''Need Revision'' Consequences'
,p_static_id=>'if-need-revision-consequences'
,p_event_sequence=>340
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_CONSEQUENCES'
,p_condition_element=>'P42_REVIEW_INHERENT_CONSEQUENCES'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734122231613392574)
,p_event_id=>wwv_flow_imp.id(13734122114277392573)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_INHERENT_CONSEQUENCES'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_CONSEQUENCES"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_CONSEQUENCES"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734122337943392575)
,p_event_id=>wwv_flow_imp.id(13734122114277392573)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_INHERENT_CONSEQUENCES"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_INHERENT_CONSEQUENCES'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_CONSEQUENCES"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_INHERENT_CONSEQUENCES"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734125662774392609)
,p_name=>'If ''Need Revision Expected Impact'
,p_static_id=>'if-need-revision-expected-impact'
,p_event_sequence=>460
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_EXPECTED_RISK_IMPACT'
,p_condition_element=>'P42_REVIEW_EXPECTED_RISK_IMPACT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734125838957392610)
,p_event_id=>wwv_flow_imp.id(13734125662774392609)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_EXPECTED_RISK_IMPACT'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_EXPECTED_RISK_IMPACT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_EXPECTED_RISK_IMPACT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734125961191392611)
,p_event_id=>wwv_flow_imp.id(13734125662774392609)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_EXPECTED_RISK_IMPACT"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_EXPECTED_RISK_IMPACT'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_EXPECTED_RISK_IMPACT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_EXPECTED_RISK_IMPACT"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734125976756392612)
,p_name=>'If ''Need Revision'' Expected Likelihood'
,p_static_id=>'if-need-revision-expected-likelihood'
,p_event_sequence=>470
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_EXPECTED_RISK_LIKELIHOOD'
,p_condition_element=>'P42_REVIEW_EXPECTED_RISK_LIKELIHOOD'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734126066128392613)
,p_event_id=>wwv_flow_imp.id(13734125976756392612)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_EXPECTED_RISK_LIKELIHOOD'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734126193065392614)
,p_event_id=>wwv_flow_imp.id(13734125976756392612)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_EXPECTED_RISK_LIKELIHOOD'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734123909243392591)
,p_name=>'If ''Need Revision'' Inherent Existing Control'
,p_static_id=>'if-need-revision-inherent-existing-control'
,p_event_sequence=>400
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_EXISTING_CONTROL'
,p_condition_element=>'P42_REVIEW_INHERENT_EXISTING_CONTROL'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734124040490392592)
,p_event_id=>wwv_flow_imp.id(13734123909243392591)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_INHERENT_EXISTING_CONTROL'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_EXISTING_CONTROL"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_EXISTING_CONTROL"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734124113653392593)
,p_event_id=>wwv_flow_imp.id(13734123909243392591)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_INHERENT_EXISTING_CONTROL"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_INHERENT_EXISTING_CONTROL'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_EXISTING_CONTROL"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_INHERENT_EXISTING_CONTROL"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734122679985392579)
,p_name=>'If ''Need Revision'' Inherent Impact'
,p_static_id=>'if-need-revision-inherent-impact'
,p_event_sequence=>360
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RISK_INHERENT_IMPACT'
,p_condition_element=>'P42_REVIEW_RISK_INHERENT_IMPACT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734122796376392580)
,p_event_id=>wwv_flow_imp.id(13734122679985392579)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_RISK_INHERENT_IMPACT'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_IMPACT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_IMPACT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734122955141392581)
,p_event_id=>wwv_flow_imp.id(13734122679985392579)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_INHERENT_IMPACT"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_RISK_INHERENT_IMPACT'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_IMPACT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_INHERENT_IMPACT"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734123337431392585)
,p_name=>'If ''Need Revision'' Inherent Impact Reason'
,p_static_id=>'if-need-revision-inherent-impact-reason'
,p_event_sequence=>380
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_IMPACT_REASON'
,p_condition_element=>'P42_REVIEW_INHERENT_IMPACT_REASON'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734123413512392586)
,p_event_id=>wwv_flow_imp.id(13734123337431392585)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_INHERENT_IMPACT_REASON'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_IMPACT_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_IMPACT_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734123518880392587)
,p_event_id=>wwv_flow_imp.id(13734123337431392585)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_INHERENT_IMPACT_REASON"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_INHERENT_IMPACT_REASON'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_IMPACT_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_INHERENT_IMPACT_REASON"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734122998986392582)
,p_name=>'If ''Need Revision'' Inherent Likelihood'
,p_static_id=>'if-need-revision-inherent-likelihood'
,p_event_sequence=>370
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RISK_INHERENT_LIKELIHOOD'
,p_condition_element=>'P42_REVIEW_RISK_INHERENT_LIKELIHOOD'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734123131902392583)
,p_event_id=>wwv_flow_imp.id(13734122998986392582)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_RISK_INHERENT_LIKELIHOOD'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_LIKELIHOOD"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_LIKELIHOOD"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734123163640392584)
,p_event_id=>wwv_flow_imp.id(13734122998986392582)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_INHERENT_LIKELIHOOD"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_RISK_INHERENT_LIKELIHOOD'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_LIKELIHOOD"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_INHERENT_LIKELIHOOD"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734123597531392588)
,p_name=>'If ''Need Revision'' Inherent Likelihood Reason'
,p_static_id=>'if-need-revision-inherent-likelihood-reason'
,p_event_sequence=>390
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_LIKELIHOOD_REASON'
,p_condition_element=>'P42_REVIEW_INHERENT_LIKELIHOOD_REASON'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734123726733392589)
,p_event_id=>wwv_flow_imp.id(13734123597531392588)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_INHERENT_LIKELIHOOD_REASON'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734123803731392590)
,p_event_id=>wwv_flow_imp.id(13734123597531392588)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_INHERENT_LIKELIHOOD_REASON'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734122391835392576)
,p_name=>'If ''Need Revision'' Opportunity'
,p_static_id=>'if-need-revision-opportunity'
,p_event_sequence=>350
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_INHERENT_OPPORTUNITY'
,p_condition_element=>'P42_REVIEW_INHERENT_OPPORTUNITY'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734122562684392577)
,p_event_id=>wwv_flow_imp.id(13734122391835392576)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_INHERENT_OPPORTUNITY'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_OPPORTUNITY"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_OPPORTUNITY"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734122623113392578)
,p_event_id=>wwv_flow_imp.id(13734122391835392576)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_INHERENT_OPPORTUNITY"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_INHERENT_OPPORTUNITY'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_INHERENT_OPPORTUNITY"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_INHERENT_OPPORTUNITY"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734126638266392618)
,p_name=>'If ''Need Revision'' PIC'
,p_static_id=>'if-need-revision-pic'
,p_event_sequence=>490
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_PIC'
,p_condition_element=>'P42_REVIEW_PIC'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734126682377392619)
,p_event_id=>wwv_flow_imp.id(13734126638266392618)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_PIC'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_PIC"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_PIC"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734570717791617470)
,p_event_id=>wwv_flow_imp.id(13734126638266392618)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_PIC"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_PIC'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_PIC"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_PIC"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734126303020392615)
,p_name=>'If ''Need Revision'' Residual Due Date'
,p_static_id=>'if-need-revision-residual-due-date'
,p_event_sequence=>480
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_DUE_DATE'
,p_condition_element=>'P42_REVIEW_DUE_DATE'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734126450656392616)
,p_event_id=>wwv_flow_imp.id(13734126303020392615)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_DUE_DATE'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_DUE_DATE"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_DUE_DATE"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734126498255392617)
,p_event_id=>wwv_flow_imp.id(13734126303020392615)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_DUE_DATE"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_DUE_DATE'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_DUE_DATE"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_DUE_DATE"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734124256726392594)
,p_name=>'If ''Need Revision'' Residual Impact'
,p_static_id=>'if-need-revision-residual-impact'
,p_event_sequence=>410
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RESIDUAL_IMPACT'
,p_condition_element=>'P42_REVIEW_RESIDUAL_IMPACT'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734124267056392595)
,p_event_id=>wwv_flow_imp.id(13734124256726392594)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_RESIDUAL_IMPACT'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_IMPACT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_IMPACT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734124451595392596)
,p_event_id=>wwv_flow_imp.id(13734124256726392594)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_RESIDUAL_IMPACT"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_RESIDUAL_IMPACT'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_IMPACT"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_RESIDUAL_IMPACT"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734124771550392600)
,p_name=>'If ''Need Revision'' Residual Impact Reason'
,p_static_id=>'if-need-revision-residual-impact-reason'
,p_event_sequence=>430
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RESIDUAL_IMPACT_REASON'
,p_condition_element=>'P42_REVIEW_RESIDUAL_IMPACT_REASON'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734124902606392601)
,p_event_id=>wwv_flow_imp.id(13734124771550392600)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_RESIDUAL_IMPACT_REASON'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_IMPACT_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_IMPACT_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734125028544392602)
,p_event_id=>wwv_flow_imp.id(13734124771550392600)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_RESIDUAL_IMPACT_REASON"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_RESIDUAL_IMPACT_REASON'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_IMPACT_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_RESIDUAL_IMPACT_REASON"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734124491045392597)
,p_name=>'If ''Need Revision'' Residual Likelihood'
,p_static_id=>'if-need-revision-residual-likelihood'
,p_event_sequence=>420
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RESIDUAL_LIKELIHOOD'
,p_condition_element=>'P42_REVIEW_RESIDUAL_LIKELIHOOD'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734124636595392598)
,p_event_id=>wwv_flow_imp.id(13734124491045392597)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_RESIDUAL_LIKELIHOOD'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_LIKELIHOOD"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_LIKELIHOOD"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734124705731392599)
,p_event_id=>wwv_flow_imp.id(13734124491045392597)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_RESIDUAL_LIKELIHOOD"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_RESIDUAL_LIKELIHOOD'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_LIKELIHOOD"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_RESIDUAL_LIKELIHOOD"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734125124308392603)
,p_name=>'If ''Need Revision'' Residual Likelihood Reason'
,p_static_id=>'if-need-revision-residual-likelihood-reason'
,p_event_sequence=>440
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON'
,p_condition_element=>'P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734125180878392604)
,p_event_id=>wwv_flow_imp.id(13734125124308392603)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734125324343392605)
,p_event_id=>wwv_flow_imp.id(13734125124308392603)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734125387842392606)
,p_name=>'If ''Need Revision Treatment Plan'
,p_static_id=>'if-need-revision-treatment-plan'
,p_event_sequence=>450
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_TREATMENT_PLAN'
,p_condition_element=>'P42_REVIEW_TREATMENT_PLAN'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734125463091392607)
,p_event_id=>wwv_flow_imp.id(13734125387842392606)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Required'
,p_static_id=>'required'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v(''P42_REVIEW_TREATMENT_PLAN'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_TREATMENT_PLAN"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item1 = ["#P42_ON_REVIEW_TREATMENT_PLAN"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", false);',
    '        $(item1[i]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734125591104392608)
,p_event_id=>wwv_flow_imp.id(13734125387842392606)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unrequired'
,p_static_id=>'unrequired'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var allItems = ["P42_ON_REVIEW_TREATMENT_PLAN"];',
    'for (var k = 0; k < allItems.length; k++) {',
    '    $(allItems[k]).prop("required", false);',
    '    $(allItems[k]).removeClass("is-required");',
    '    $(allItems[k]).val('''');',
    '}',
    '',
    'if ($v(''P42_REVIEW_TREATMENT_PLAN'') === ''Need Revision'') {',
    '    var item1 = ["#P42_ON_REVIEW_TREATMENT_PLAN"];',
    '    for (var i = 0; i < item1.length; i++) {',
    '        $(item1[i]).prop("required", true);',
    '        $(item1[i]).addClass("is-required");',
    '    }',
    '} else {',
    '    var item2 = ["#P42_ON_REVIEW_TREATMENT_PLAN"];',
    '    for (var j = 0; j < item2.length; j++) {',
    '        $(item2[j]).prop("required", false);',
    '        $(item2[j]).removeClass("is-required");',
    '    }',
    '}')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376996827412800353)
,p_name=>'Set Text Color Likelihood'
,p_static_id=>'set-text-color-likelihood'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_INHERENT_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376997319638800353)
,p_event_id=>wwv_flow_imp.id(109376996827412800353)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_INHERENT_LIKELIHOOD'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'function setImpactColor() {',
    '    var impactValue = $v("P42_INHERENT_LIKELIHOOD");',
    '    var color = "";',
    '    // var selectlist = $x("P42_INHERENT_LIKELIHOOD");',
    '    // var selectListOptions = selectlist.options;',
    '',
    '    // for (var i = 0, len = selectListOptions.length; i < len; i++) {',
    '    //     switch (selectListOptions[i].value){',
    '    //         case ''Rare'': color = ''#4CAF50'';',
    '    //         break;',
    '    //         case ''Unlikely'': color = ''#008000'';',
    '    //         break;',
    '    //         case ''Possible'': color = ''#FFD700'';',
    '    //         break;',
    '    //         case ''Likely'': color = ''#FFA500'';',
    '    //         break;',
    '    //         case ''Almost Certain'': color = ''#FF0000'';',
    '    //         break;',
    '    //     }',
    '    // }',
    '',
    '    switch (impactValue) {',
    '        case ''rare'':',
    '            color = ''#4CAF50''; // Hijau muda',
    '            break;',
    '        case ''unlikely'':',
    '            color = ''#008000''; // Hijau tua',
    '            break;',
    '        case ''possible'':',
    '            color = ''#FFD700''; // Kuning',
    '            break;',
    '        case ''likely'':',
    '            color = ''#FFA500''; // Orange',
    '            break;',
    '        case ''almost certain'':',
    '            color = ''#FF0000''; // Merah',
    '            break;',
    '    }',
    '',
    '    // Atur warna item',
    '    $("#P42_INHERENT_LIKELIHOOD").css("color", color);',
    '}',
    '',
    '// Panggil fungsi setelah halaman dimuat',
    '$(document).ready(function(){',
    '    setImpactColor();',
    '    ',
    '    // Tambahkan event listener untuk perubahan nilai',
    '    $("#P42_INHERENT_LIKELIHOOD").on("change", function(){',
    '        setImpactColor();',
    '    });',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13778508233524682470)
,p_name=>'Set Value Inherent Overall'
,p_static_id=>'set-value-inherent-overall'
,p_event_sequence=>500
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13778508351380682471)
,p_event_id=>wwv_flow_imp.id(13778508233524682470)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    ' begin',
    '       select p.overall',
    '       into :P42_INHERENT_OVERALL',
    '       from xtd_prtdv_overall p',
    '       where impact = :P42_INHERENT_IMPACT',
    '       and likelihood = :P42_INHERENT_LIKELIHOOD;',
    '   exception',
    '       when no_data_found then',
    '           :P42_INHERENT_OVERALL := null;',
    '   end;')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376994182554800350)
,p_name=>'Set Value Risk Accepted'
,p_static_id=>'set-value-risk-accepted'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_RESIDUAL_IMPACT,P42_RESIDUAL_LIKELIHOOD'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376994604636800351)
,p_event_id=>wwv_flow_imp.id(109376994182554800350)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_RISK_ACCEPTED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P42_RESIDUAL_IMPACT,P42_RESIDUAL_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.RISK_ACCEPTED from XTD_PRTDV_OVERALL p',
    'where p.IMPACT = :P42_RESIDUAL_IMPACT',
    'and p.LIKELIHOOD = :P42_RESIDUAL_LIKELIHOOD')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109377113440502262361)
,p_name=>'Show/Hide'
,p_static_id=>'show-hide'
,p_event_sequence=>270
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P42_REVIEW_KPI'
,p_condition_element=>'P42_REVIEW_KPI'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Need Revision'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377113594325262363)
,p_event_id=>wwv_flow_imp.id(109377113440502262361)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_KPI'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733414205277708702)
,p_event_id=>wwv_flow_imp.id(109377113440502262361)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.item(''P42_ON_REVIEW_KPI'').setValue('''');')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377113512200262362)
,p_event_id=>wwv_flow_imp.id(109377113440502262361)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P42_ON_REVIEW_KPI'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733540023923502771)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Approve All'
,p_static_id=>'approve-all'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'IF :P42_REVIEW_KPI != ''NEED REVISION'' THEN',
'    UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'    SET KPI = NULL',
'    WHERE ID = :P42_ID;',
'END IF;',
'',
'IF :P42_REVIEW_KPI = ''NEED REVISION'' THEN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET KPI = :P42_ON_REVIEW_KPI',
'    WHERE ID = :P42_ID;',
'END IF;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13733539961291502770)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>7996161195869302
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376990918128800348)
,p_process_sequence=>140
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>37999131553462988
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376993744867800350)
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
,p_internal_uid=>38001958292462990
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376992962688800349)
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
,p_internal_uid=>38001176113462989
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376993326642800350)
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
,p_internal_uid=>38001540067462990
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376987592997800339)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109449284863755328320)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Dept Kpi'
,p_static_id=>'initialize-form-dept-kpi'
,p_internal_uid=>37995806422462979
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733221926067465497)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVISION'
,p_static_id=>'insert-into-prtdv-dept-kpi-revision'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    BEGIN',
'        MERGE INTO XTD_PRTDV_DEPT_KPI_REVISION q',
'        USING (',
'            SELECT ',
'                :P42_ID AS ID,',
'                :P42_RISK_ID AS risk_id,',
'                :P42_COMPANY AS company,',
'                :P42_DIRECTORATE AS directorate,',
'                :P42_DIVISION AS division,',
'                :P42_RISK_OWNER AS risk_owner,',
'                :P42_PERIOD AS period,',
'                :P42_ON_REVIEW_KPI AS kpi,',
'                :P42_ON_REVIEW_ACTIVITY AS kpi_activity,',
'                :P42_ON_REVIEW_WHAT_COULD_GO_WRONG AS inherent_risk,',
'                :P42_ON_REVIEW_INHERENT_LOSS_EVENT AS inherent_loss_event,',
'                :P42_ON_REVIEW_INHERENT_CAUSE AS inherent_cause,',
'                :P42_ON_REVIEW_INHERENT_CONSEQUENCES AS inherent_consequences,',
'                :P42_ON_REVIEW_INHERENT_OPPORTUNITY AS inherent_opportunity,',
'                :P42_ON_REVIEW_INHERENT_IMPACT AS inherent_impact,',
'                :P42_ON_REVIEW_INHERENT_LIKELIHOOD AS inherent_likelihood,',
'                :P42_ON_REVIEW_INHERENT_IMPACT_REASON AS inherent_impact_reason,',
'                :P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON AS inherent_likelihood_reason,',
'                :P42_ON_REVIEW_INHERENT_EXISTING_CONTROL AS inherent_existing_control,',
'                :P42_ON_REVIEW_RESIDUAL_IMPACT AS residual_impact,',
'                :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD AS residual_likelihood,',
'                :P42_ON_REVIEW_RESIDUAL_IMPACT_REASON AS residual_impact_reason,',
'                :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON AS residual_likelihood_reason,',
'                :P42_ON_REVIEW_TREATMENT_PLAN AS residual_treatment_plan,',
'                :P42_ON_REVIEW_DUE_DATE AS residual_due_date,',
'                :P42_ON_REVIEW_PIC AS residual_treatment_pic,',
'                :P42_ON_REVIEW_EXPECTED_RISK_IMPACT AS expected_risk_impact,',
'                :P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD AS expected_risk_likelihood',
'            FROM dual',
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
'                q.inherent_impact = p.inherent_impact,',
'                q.inherent_likelihood = p.inherent_likelihood,',
'                q.inherent_impact_reason = p.inherent_impact_reason,',
'                q.inherent_likelihood_reason = p.inherent_likelihood_reason,',
'                q.inherent_existing_control = p.inherent_existing_control,',
'                q.residual_impact = p.residual_impact,',
'                q.residual_likelihood = p.residual_likelihood,',
'                q.residual_impact_reason = p.residual_impact_reason,',
'                q.residual_likelihood_reason = p.residual_likelihood_reason,',
'                q.residual_treatment_plan = p.residual_treatment_plan,',
'                q.residual_due_date = p.residual_due_date,',
'                q.residual_treatment_pic = p.residual_treatment_pic,',
'                q.expected_risk_impact = p.expected_risk_impact,',
'                q.expected_risk_likelihood = p.expected_risk_likelihood',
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
'                q.inherent_impact, ',
'                q.inherent_likelihood, ',
'                q.inherent_impact_reason, ',
'                q.inherent_likelihood_reason, ',
'                q.inherent_existing_control, ',
'                q.residual_impact, ',
'                q.residual_likelihood, ',
'                q.residual_impact_reason,',
'                q.residual_likelihood_reason,',
'                q.residual_treatment_plan,',
'                q.residual_due_date,',
'                q.residual_treatment_pic,',
'                q.expected_risk_impact,',
'                q.expected_risk_likelihood',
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
'                p.inherent_impact,',
'                p.inherent_likelihood,',
'                p.inherent_impact_reason,',
'                p.inherent_likelihood_reason,',
'                p.inherent_existing_control,',
'                p.residual_impact,',
'                p.residual_likelihood,',
'                p.residual_impact_reason,',
'                p.residual_likelihood_reason,',
'                p.residual_treatment_plan,',
'                p.residual_due_date,',
'                p.residual_treatment_pic,',
'                p.expected_risk_impact,',
'                p.expected_risk_likelihood',
'            );',
'            ',
'        COMMIT;',
'    END;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376989922195800343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>7678063339832028
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733200990163732395)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVISION_1'
,p_static_id=>'insert-into-prtdv-dept-kpi-revision-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    BEGIN',
'        MERGE INTO XTD_PRTDV_DEPT_KPI_REVISION q',
'        USING (',
'            SELECT ',
'                :P42_ID AS ID,',
'                :P42_COMPANY AS company,',
'                :P42_DIRECTORATE AS directorate,',
'                :P42_DIVISION AS division,',
'                :P42_RISK_OWNER AS risk_owner,',
'                :P42_PERIOD AS period,',
'                :P42_ON_REVIEW_KPI AS kpi,',
'                :P42_ON_REVIEW_ACTIVITY AS kpi_activity,',
'                :P42_ON_REVIEW_WHAT_COULD_GO_WRONG AS inherent_risk,',
'                :P42_ON_REVIEW_INHERENT_LOSS_EVENT AS inherent_loss_event,',
'                :P42_ON_REVIEW_INHERENT_CAUSE AS inherent_cause,',
'                :P42_ON_REVIEW_INHERENT_CONSEQUENCES AS inherent_consequences,',
'                :P42_ON_REVIEW_INHERENT_OPPORTUNITY AS inherent_opportunity,',
'                :P42_ON_REVIEW_INHERENT_IMPACT AS inherent_impact,',
'                :P42_ON_REVIEW_INHERENT_LIKELIHOOD AS inherent_likelihood,',
'                :P42_ON_REVIEW_INHERENT_IMPACT_REASON AS inherent_impact_reason,',
'                :P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON AS inherent_likelihood_reason,',
'                :P42_ON_REVIEW_INHERENT_EXISTING_CONTROL AS inherent_existing_control,',
'                :P42_ON_REVIEW_RESIDUAL_IMPACT AS residual_impact,',
'                :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD AS residual_likelihood,',
'                :P42_ON_REVIEW_RESIDUAL_IMPACT_REASON AS residual_impact_reason,',
'                :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON AS residual_likelihood_reason,',
'                TO_DATE(:P42_ON_REVIEW_DUE_DATE, ''MM/DD/YYYY'') AS residual_due_date, -- Convert to DATE',
'                :P42_ON_REVIEW_PIC AS residual_treatment_pic,',
'                :P42_ON_REVIEW_EXPECTED_RISK_IMPACT AS expected_risk_impact,',
'                :P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD AS expected_risk_likelihood',
'            FROM dual',
'        ) p',
'        ON (q.ID = p.ID)',
'        WHEN MATCHED THEN',
'            UPDATE SET',
'                q.company = p.company,',
'                q.directorate = p.directorate,',
'                q.division = p.division,',
'                q.risk_owner = p.risk_owner,',
'                q.period = p.period,',
'                q.kpi = CASE WHEN :P42_ON_REVIEW_KPI IS NOT NULL THEN :P42_ON_REVIEW_KPI ELSE q.kpi END,',
'                q.kpi_activity = CASE WHEN :P42_ON_REVIEW_ACTIVITY IS NOT NULL THEN :P42_ON_REVIEW_ACTIVITY ELSE q.kpi_activity END,',
'                q.inherent_risk = CASE WHEN :P42_ON_REVIEW_WHAT_COULD_GO_WRONG IS NOT NULL THEN :P42_ON_REVIEW_WHAT_COULD_GO_WRONG ELSE q.inherent_risk END,',
'                q.inherent_loss_event = CASE WHEN :P42_ON_REVIEW_INHERENT_LOSS_EVENT IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_LOSS_EVENT ELSE q.inherent_loss_event END,',
'                q.inherent_cause = CASE WHEN :P42_ON_REVIEW_INHERENT_CAUSE IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_CAUSE ELSE q.inherent_cause END,',
'                q.inherent_consequences = CASE WHEN :P42_ON_REVIEW_INHERENT_CONSEQUENCES IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_CONSEQUENCES ELSE q.inherent_consequences END,',
'                q.inherent_opportunity = CASE WHEN :P42_ON_REVIEW_INHERENT_OPPORTUNITY IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_OPPORTUNITY ELSE q.inherent_opportunity END,',
'                q.inherent_impact = CASE WHEN :P42_ON_REVIEW_INHERENT_IMPACT IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_IMPACT ELSE q.inherent_impact END,',
'                q.inherent_likelihood = CASE WHEN :P42_ON_REVIEW_INHERENT_LIKELIHOOD IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_LIKELIHOOD ELSE q.inherent_likelihood END,',
'                q.inherent_impact_reason = CASE WHEN :P42_ON_REVIEW_INHERENT_IMPACT_REASON IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_IMPACT_REASON ELSE q.inherent_impact_reason END,',
'                q.inherent_likelihood_reason = CASE WHEN :P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON ELSE q.inherent_likelihood_reason END,',
'                q.inherent_existing_control = CASE WHEN :P42_ON_REVIEW_INHERENT_EXISTING_CONTROL IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_EXISTING_CONTROL ELSE q.inherent_existing_control END,',
'                q.residual_impact = CASE WHEN :P42_ON_REVIEW_RESIDUAL_IMPACT IS NOT NULL THEN :P42_ON_REVIEW_RESIDUAL_IMPACT ELSE q.residual_impact END,',
'                q.residual_likelihood = CASE WHEN :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD IS NOT NULL THEN :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD ELSE q.residual_likelihood END,',
'                q.residual_impact_reason = CASE WHEN :P42_ON_REVIEW_RESIDUAL_IMPACT_REASON IS NOT NULL THEN :P42_ON_REVIEW_RESIDUAL_IMPACT_REASON ELSE q.residual_impact_reason END,',
'                q.residual_likelihood_reason = CASE WHEN :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON IS NOT NULL THEN :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON ELSE q.residual_likelihood_reason END,',
'                q.residual_treatment_plan = CASE WHEN :P42_ON_REVIEW_TREATMENT_PLAN IS NOT NULL THEN :P42_ON_REVIEW_TREATMENT_PLAN ELSE q.residual_treatment_plan END,',
'                q.residual_due_date = CASE WHEN :P42_ON_REVIEW_DUE_DATE IS NOT NULL THEN TO_DATE(:P42_ON_REVIEW_DUE_DATE, ''MM/DD/YYYY'') ELSE q.residual_due_date END, -- Convert to DATE',
'                q.residual_treatment_pic = CASE WHEN :P42_ON_REVIEW_PIC IS NOT NULL THEN :P42_ON_REVIEW_PIC ELSE q.residual_treatment_pic END,',
'                q.expected_risk_impact = CASE WHEN :P42_ON_REVIEW_EXPECTED_RISK_IMPACT IS NOT NULL THEN :P42_ON_REVIEW_EXPECTED_RISK_IMPACT ELSE q.expected_risk_impact END,',
'                q.expected_risk_likelihood = CASE WHEN :P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD IS NOT NULL THEN :P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD ELSE q.expected_risk_likelihood END',
'        WHEN NOT MATCHED THEN',
'            INSERT (',
'                q.ID,',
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
'                q.inherent_impact, ',
'                q.inherent_likelihood, ',
'                q.inherent_impact_reason, ',
'                q.inherent_likelihood_reason, ',
'                q.inherent_existing_control, ',
'                q.residual_impact, ',
'                q.residual_likelihood, ',
'                q.residual_impact_reason,',
'                q.residual_likelihood_reason,',
'                q.residual_treatment_plan,',
'                q.residual_due_date,',
'                q.residual_treatment_pic,',
'                q.expected_risk_impact,',
'                q.expected_risk_likelihood',
'            ) VALUES (',
'                p.ID,',
'                p.company,',
'                p.directorate,',
'                p.division,',
'                p.risk_owner,',
'                p.period,',
'                CASE WHEN :P42_ON_REVIEW_KPI IS NOT NULL THEN :P42_ON_REVIEW_KPI ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_ACTIVITY IS NOT NULL THEN :P42_ON_REVIEW_ACTIVITY ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_WHAT_COULD_GO_WRONG IS NOT NULL THEN :P42_ON_REVIEW_WHAT_COULD_GO_WRONG ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_INHERENT_LOSS_EVENT IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_LOSS_EVENT ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_INHERENT_CAUSE IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_CAUSE ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_INHERENT_CONSEQUENCES IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_CONSEQUENCES ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_INHERENT_OPPORTUNITY IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_OPPORTUNITY ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_INHERENT_IMPACT IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_IMPACT ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_INHERENT_LIKELIHOOD IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_LIKELIHOOD ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_INHERENT_IMPACT_REASON IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_IMPACT_REASON ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_INHERENT_EXISTING_CONTROL IS NOT NULL THEN :P42_ON_REVIEW_INHERENT_EXISTING_CONTROL ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_RESIDUAL_IMPACT IS NOT NULL THEN :P42_ON_REVIEW_RESIDUAL_IMPACT ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD IS NOT NULL THEN :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_RESIDUAL_IMPACT_REASON IS NOT NULL THEN :P42_ON_REVIEW_RESIDUAL_IMPACT_REASON ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON IS NOT NULL THEN :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_TREATMENT_PLAN IS NOT NULL THEN :P42_ON_REVIEW_TREATMENT_PLAN ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_DUE_DATE IS NOT NULL THEN TO_DATE(:P42_ON_REVIEW_DUE_DATE, ''MM/DD/YYYY'') ELSE NULL END, -- Convert to DATE',
'                CASE WHEN :P42_ON_REVIEW_PIC IS NOT NULL THEN :P42_ON_REVIEW_PIC ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_EXPECTED_RISK_IMPACT IS NOT NULL THEN :P42_ON_REVIEW_EXPECTED_RISK_IMPACT ELSE NULL END,',
'                CASE WHEN :P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD IS NOT NULL THEN :P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD ELSE NULL END',
'            );',
'            ',
'        COMMIT;',
'    END;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376989922195800343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>7657127436098926
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733415091540708711)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVISION_2'
,p_static_id=>'insert-into-prtdv-dept-kpi-revision-3'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    BEGIN',
'        MERGE INTO XTD_PRTDV_DEPT_KPI_REVISION q',
'        USING (',
'            SELECT ',
'                :P42_ID AS ID,',
'                :P42_COMPANY AS company,',
'                :P42_DIRECTORATE AS directorate,',
'                :P42_DIVISION AS division,',
'                :P42_RISK_OWNER AS risk_owner,',
'                :P42_PERIOD AS period,',
'                :P42_ON_REVIEW_KPI AS kpi,',
'                :P42_ON_REVIEW_ACTIVITY AS kpi_activity,',
'                :P42_ON_REVIEW_WHAT_COULD_GO_WRONG AS inherent_risk,',
'                :P42_ON_REVIEW_INHERENT_LOSS_EVENT AS inherent_loss_event,',
'                :P42_ON_REVIEW_INHERENT_CAUSE AS inherent_cause,',
'                :P42_ON_REVIEW_INHERENT_CONSEQUENCES AS inherent_consequences,',
'                :P42_ON_REVIEW_INHERENT_OPPORTUNITY AS inherent_opportunity,',
'                :P42_ON_REVIEW_INHERENT_IMPACT AS inherent_impact,',
'                :P42_ON_REVIEW_INHERENT_LIKELIHOOD AS inherent_likelihood,',
'                :P42_ON_REVIEW_INHERENT_IMPACT_REASON AS inherent_impact_reason,',
'                :P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON AS inherent_likelihood_reason,',
'                :P42_ON_REVIEW_INHERENT_EXISTING_CONTROL AS inherent_existing_control,',
'                :P42_ON_REVIEW_RESIDUAL_IMPACT AS residual_impact,',
'                :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD AS residual_likelihood,',
'                :P42_ON_REVIEW_RESIDUAL_IMPACT_REASON AS residual_impact_reason,',
'                :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON AS residual_likelihood_reason,',
'                :P42_ON_REVIEW_DUE_DATE AS residual_due_date, ',
'                :P42_ON_REVIEW_PIC AS residual_treatment_pic,',
'                :P42_ON_REVIEW_EXPECTED_RISK_IMPACT AS expected_risk_impact,',
'                :P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD AS expected_risk_likelihood',
'            FROM dual',
'        ) p',
'        ON (q.ID = p.ID)',
'        WHEN MATCHED THEN',
'            UPDATE SET',
'                q.company = p.company,',
'                q.directorate = p.directorate,',
'                q.division = p.division,',
'                q.risk_owner = p.risk_owner,',
'                q.period = p.period,',
'                q.kpi = NVL(:P42_ON_REVIEW_KPI, q.kpi),',
'                q.kpi_activity = NVL(:P42_ON_REVIEW_ACTIVITY, q.kpi_activity),',
'                q.inherent_risk = NVL(:P42_ON_REVIEW_WHAT_COULD_GO_WRONG, q.inherent_risk),',
'                q.inherent_loss_event = NVL(:P42_ON_REVIEW_INHERENT_LOSS_EVENT, q.inherent_loss_event),',
'                q.inherent_cause = NVL(:P42_ON_REVIEW_INHERENT_CAUSE, q.inherent_cause),',
'                q.inherent_consequences = NVL(:P42_ON_REVIEW_INHERENT_CONSEQUENCES, q.inherent_consequences),',
'                q.inherent_opportunity = NVL(:P42_ON_REVIEW_INHERENT_OPPORTUNITY, q.inherent_opportunity),',
'                q.inherent_impact = NVL(:P42_ON_REVIEW_INHERENT_IMPACT, q.inherent_impact),',
'                q.inherent_likelihood = NVL(:P42_ON_REVIEW_INHERENT_LIKELIHOOD, q.inherent_likelihood),',
'                q.inherent_impact_reason = NVL(:P42_ON_REVIEW_INHERENT_IMPACT_REASON, q.inherent_impact_reason),',
'                q.inherent_likelihood_reason = NVL(:P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON, q.inherent_likelihood_reason),',
'                q.inherent_existing_control = NVL(:P42_ON_REVIEW_INHERENT_EXISTING_CONTROL, q.inherent_existing_control),',
'                q.residual_impact = NVL(:P42_ON_REVIEW_RESIDUAL_IMPACT, q.residual_impact),',
'                q.residual_likelihood = NVL(:P42_ON_REVIEW_RESIDUAL_LIKELIHOOD, q.residual_likelihood),',
'                q.residual_impact_reason = NVL(:P42_ON_REVIEW_RESIDUAL_IMPACT_REASON, q.residual_impact_reason),',
'                q.residual_likelihood_reason = NVL(:P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON, q.residual_likelihood_reason),',
'                q.residual_treatment_plan = NVL(:P42_ON_REVIEW_TREATMENT_PLAN, q.residual_treatment_plan),',
'                q.residual_due_date = NVL(:P42_ON_REVIEW_DUE_DATE, q.residual_due_date), ',
'                q.residual_treatment_pic = NVL(:P42_ON_REVIEW_PIC, q.residual_treatment_pic),',
'                q.expected_risk_impact = NVL(:P42_ON_REVIEW_EXPECTED_RISK_IMPACT, q.expected_risk_impact),',
'                q.expected_risk_likelihood = NVL(:P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD, q.expected_risk_likelihood)',
'        WHEN NOT MATCHED THEN',
'            INSERT (',
'                q.ID,',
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
'                q.inherent_impact, ',
'                q.inherent_likelihood, ',
'                q.inherent_impact_reason, ',
'                q.inherent_likelihood_reason, ',
'                q.inherent_existing_control, ',
'                q.residual_impact, ',
'                q.residual_likelihood, ',
'                q.residual_impact_reason,',
'                q.residual_likelihood_reason,',
'                q.residual_treatment_plan,',
'                q.residual_due_date, -- Use VARCHAR',
'                q.residual_treatment_pic,',
'                q.expected_risk_impact,',
'                q.expected_risk_likelihood',
'            ) VALUES (',
'                p.ID,',
'                p.company,',
'                p.directorate,',
'                p.division,',
'                p.risk_owner,',
'                p.period,',
'                NVL(:P42_ON_REVIEW_KPI, NULL),',
'                NVL(:P42_ON_REVIEW_ACTIVITY, NULL),',
'                NVL(:P42_ON_REVIEW_WHAT_COULD_GO_WRONG, NULL),',
'                NVL(:P42_ON_REVIEW_INHERENT_LOSS_EVENT, NULL),',
'                NVL(:P42_ON_REVIEW_INHERENT_CAUSE, NULL),',
'                NVL(:P42_ON_REVIEW_INHERENT_CONSEQUENCES, NULL),',
'                NVL(:P42_ON_REVIEW_INHERENT_OPPORTUNITY, NULL),',
'                NVL(:P42_ON_REVIEW_INHERENT_IMPACT, NULL),',
'                NVL(:P42_ON_REVIEW_INHERENT_LIKELIHOOD, NULL),',
'                NVL(:P42_ON_REVIEW_INHERENT_IMPACT_REASON, NULL),',
'                NVL(:P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON, NULL),',
'                NVL(:P42_ON_REVIEW_INHERENT_EXISTING_CONTROL, NULL),',
'                NVL(:P42_ON_REVIEW_RESIDUAL_IMPACT, NULL),',
'                NVL(:P42_ON_REVIEW_RESIDUAL_LIKELIHOOD, NULL),',
'                NVL(:P42_ON_REVIEW_RESIDUAL_IMPACT_REASON, NULL),',
'                NVL(:P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON, NULL),',
'                NVL(:P42_ON_REVIEW_TREATMENT_PLAN, NULL),',
'                NVL(:P42_ON_REVIEW_DUE_DATE, NULL), ',
'                NVL(:P42_ON_REVIEW_PIC, NULL),',
'                NVL(:P42_ON_REVIEW_EXPECTED_RISK_IMPACT, NULL),',
'                NVL(:P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD, NULL)',
'            );',
'            ',
'        COMMIT;',
'    END;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376989922195800343)
,p_internal_uid=>7871228813075242
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376988013002800340)
,p_process_sequence=>130
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109449284863755328320)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Dept Kpi'
,p_static_id=>'process-form-dept-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>37996226427462980
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733415960194708719)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Process Radio Group'
,p_static_id=>'process-radio-group'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    -- KPI',
'    IF :P42_REVIEW_KPI != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET KPI = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_KPI = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET KPI = :P42_ON_REVIEW_KPI',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- KPI Activity',
'    IF :P42_REVIEW_ACTIVITY != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET KPI_ACTIVITY = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_ACTIVITY = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET KPI_ACTIVITY = :P42_ON_REVIEW_ACTIVITY',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- WHAT COULD GO WRONG?',
'    IF :P42_REVIEW_WHAT_COULD_GO_WRONG != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_RISK = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_WHAT_COULD_GO_WRONG = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_RISK = :P42_ON_REVIEW_WHAT_COULD_GO_WRONG',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- INHERENT LOSS EVENT',
'    IF :P42_REVIEW_INHERENT_LOSS_EVENT != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_LOSS_EVENT = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_INHERENT_LOSS_EVENT = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_LOSS_EVENT = :P42_ON_REVIEW_INHERENT_LOSS_EVENT',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- INHERENT CAUSE',
'    IF :P42_REVIEW_INHERENT_CAUSE != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_CAUSE = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_INHERENT_CAUSE = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_CAUSE = :P42_ON_REVIEW_INHERENT_CAUSE',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- INHERENT CONSEQUENCES',
'    IF :P42_REVIEW_INHERENT_CONSEQUENCES != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_CONSEQUENCES = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_INHERENT_CONSEQUENCES = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_CONSEQUENCES = :P42_ON_REVIEW_INHERENT_CONSEQUENCES',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- INHERENT OPPORTUNITY',
'    IF :P42_REVIEW_INHERENT_OPPORTUNITY != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_OPPORTUNITY = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_INHERENT_OPPORTUNITY = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_OPPORTUNITY = :P42_ON_REVIEW_INHERENT_OPPORTUNITY',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- INHERENT IMPACT',
'    IF :P42_REVIEW_RISK_INHERENT_IMPACT != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_IMPACT = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_RISK_INHERENT_IMPACT = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_IMPACT = :P42_ON_REVIEW_INHERENT_IMPACT',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- INHERENT LIKELIHOOD',
'    IF :P42_REVIEW_RISK_INHERENT_LIKELIHOOD != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_LIKELIHOOD = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_RISK_INHERENT_LIKELIHOOD = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_LIKELIHOOD = :P42_ON_REVIEW_INHERENT_LIKELIHOOD',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- INHERENT IMPACT REASON',
'    IF :P42_REVIEW_INHERENT_IMPACT_REASON != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_IMPACT_REASON = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_INHERENT_IMPACT_REASON = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_IMPACT_REASON = :P42_ON_REVIEW_INHERENT_IMPACT_REASON',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- INHERENT LIKELIHOOD REASON',
'    IF :P42_REVIEW_INHERENT_LIKELIHOOD_REASON != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_LIKELIHOOD_REASON = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_INHERENT_LIKELIHOOD_REASON = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_LIKELIHOOD_REASON = :P42_ON_REVIEW_INHERENT_LIKELIHOOD_REASON',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- INHERENT EXISTING CONTROL',
'    IF :P42_REVIEW_INHERENT_EXISTING_CONTROL != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_EXISTING_CONTROL = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_INHERENT_EXISTING_CONTROL = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET INHERENT_EXISTING_CONTROL = :P42_ON_REVIEW_INHERENT_EXISTING_CONTROL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- RESIDUAL IMPACT',
'    IF :P42_REVIEW_RESIDUAL_IMPACT != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_IMPACT = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_RESIDUAL_IMPACT = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_IMPACT = :P42_ON_REVIEW_RESIDUAL_IMPACT',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- RESIDUAL LIKELIHOOD',
'    IF :P42_REVIEW_RESIDUAL_LIKELIHOOD != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_LIKELIHOOD = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_RESIDUAL_LIKELIHOOD = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_LIKELIHOOD = :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- RESIDUAL IMPACT REASON',
'    IF :P42_REVIEW_RESIDUAL_IMPACT_REASON != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_IMPACT_REASON = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_RESIDUAL_IMPACT_REASON = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_IMPACT_REASON = :P42_ON_REVIEW_RESIDUAL_IMPACT_REASON',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- RESIDUAL LIKELIHOOD REASON',
'    IF :P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_LIKELIHOOD_REASON = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_RESIDUAL_LIKELIHOOD_REASON = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_LIKELIHOOD_REASON = :P42_ON_REVIEW_RESIDUAL_LIKELIHOOD_REASON',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- RESIDUAL TREATMENT PLAN',
'    IF :P42_REVIEW_TREATMENT_PLAN != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_TREATMENT_PLAN = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_TREATMENT_PLAN = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_TREATMENT_PLAN = :P42_ON_REVIEW_TREATMENT_PLAN',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- RESIDUAL DUE DATE',
'    IF :P42_REVIEW_DUE_DATE != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_DUE_DATE = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_DUE_DATE = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_DUE_DATE = :P42_ON_REVIEW_DUE_DATE',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- RESIDUAL TREATMENT PIC',
'    IF :P42_REVIEW_PIC != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_TREATMENT_PIC = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_PIC = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET RESIDUAL_TREATMENT_PIC = :P42_ON_REVIEW_PIC',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- EXPECTED RISK IMPACT',
'    IF :P42_REVIEW_EXPECTED_RISK_IMPACT != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET EXPECTED_RISK_IMPACT = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_EXPECTED_RISK_IMPACT = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET EXPECTED_RISK_IMPACT = :P42_ON_REVIEW_EXPECTED_RISK_IMPACT',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    -- EXPECTED RISK LIKELIHOOD',
'    IF :P42_REVIEW_EXPECTED_RISK_LIKELIHOOD != ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET EXPECTED_RISK_LIKELIHOOD = NULL',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'    IF :P42_REVIEW_EXPECTED_RISK_LIKELIHOOD = ''NEED REVISION'' THEN',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET EXPECTED_RISK_LIKELIHOOD = :P42_ON_REVIEW_EXPECTED_RISK_LIKELIHOOD',
'        WHERE ID = :P42_ID;',
'    END IF;',
'',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376989922195800343)
,p_internal_uid=>7872097467075250
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733413097265708691)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Expected Overall '
,p_static_id=>'set-expected-overall'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'       select p.overall',
'       into :P42_EXPECTED_RISK_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P42_EXPECTED_RISK_IMPACT',
'       and likelihood = :P42_EXPECTED_RISK_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P42_EXPECTED_RISK_OVERALL := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>7869234538075222
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376992137016800348)
,p_process_sequence=>50
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Expected Overall Value'
,p_static_id=>'set-expected-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P42_EXPECTED_RISK_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P42_EXPECTED_RISK_IMPACT',
'--     and likelihood = :P42_EXPECTED_RISK_LIKELIHOOD;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P42_EXPECTED_RISK_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P42_EXPECTED_RISK_IMPACT',
'       and likelihood = :P42_EXPECTED_RISK_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P42_EXPECTED_RISK_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_internal_uid=>38000350441462988
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733412880716708689)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Inherent Overall '
,p_static_id=>'set-inherent-overall'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
' begin',
'       select p.overall',
'       into :P42_INHERENT_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P42_INHERENT_IMPACT',
'       and likelihood = :P42_INHERENT_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P42_INHERENT_OVERALL := null;',
'   end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>7869017989075220
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376991349226800348)
,p_process_sequence=>20
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Inherent Overall Value'
,p_static_id=>'set-inherent-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P42_INHERENT_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P42_INHERENT_IMPACT',
'--     and likelihood = :P42_INHERENT_LIKELIHOOD',
'--     ;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P42_INHERENT_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P42_INHERENT_IMPACT',
'       and likelihood = :P42_INHERENT_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P42_INHERENT_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_internal_uid=>37999562651462988
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733201376109732399)
,p_process_sequence=>60
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Radio Group Old Value'
,p_static_id=>'set-radio-group-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT KPI',
'    INTO :P42_KPI',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW',
'    WHERE ID = :P42_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>7657513382098930
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733413051934708690)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Residual Overall '
,p_static_id=>'set-residual-overall'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'       select p.overall',
'       into :P42_RESIDUAL_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P42_RESIDUAL_IMPACT',
'       and likelihood = :P42_RESIDUAL_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P42_RESIDUAL_OVERALL := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>7869189207075221
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376991725249800348)
,p_process_sequence=>40
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Residual Overall Value'
,p_static_id=>'set-residual-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P42_RESIDUAL_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P42_RESIDUAL_IMPACT',
'--     and likelihood = :P42_RESIDUAL_LIKELIHOOD;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P42_RESIDUAL_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P42_RESIDUAL_IMPACT',
'       and likelihood = :P42_RESIDUAL_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P42_RESIDUAL_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_internal_uid=>37999938674462988
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376992538778800349)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Risk Accepted'
,p_static_id=>'set-risk-accepted'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'   begin',
'       select p.risk_accepted',
'       into :P42_RISK_ACCEPTED',
'       from xtd_prtdv_overall p',
'       where impact = :P42_RESIDUAL_IMPACT',
'       and likelihood = :P42_RESIDUAL_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P42_RISK_ACCEPTED := null;',
'   end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_internal_uid=>38000752203462989
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733201174627732397)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Store Radio Group Value'
,p_static_id=>'store-radio-group-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_count NUMBER;',
'    v_id XTD_PRTDV_DEPT_KPI_REVISION.ID%TYPE;',
'BEGIN',
'    -- Check if a record already exists for the current user',
'    SELECT COUNT(*)',
'    INTO v_count',
'    FROM XTD_PRTDV_DEPT_KPI_REVISION',
'    WHERE USER_ID = :APP_USER;',
'',
'    IF v_count > 0 THEN',
'        -- Update the existing record',
'        UPDATE XTD_PRTDV_DEPT_KPI_REVISION',
'        SET KPI_ACTIVITY = :P42_REVIEW_ACTIVITY,',
'            INHERENT_RISK = :P42_REVIEW_WHAT_COULD_GO_WRONG,',
'            INHERENT_LOSS_EVENT = :P42_REVIEW_INHERENT_LOSS_EVENT,',
'            INHERENT_CAUSE = :P42_REVIEW_INHERENT_CAUSE,',
'            INHERENT_CONSEQUENCES = :P42_REVIEW_INHERENT_CONSEQUENCES,',
'            INHERENT_OPPORTUNITY = :P42_REVIEW_INHERENT_OPPORTUNITY,',
'            INHERENT_IMPACT = :P42_REVIEW_RISK_INHERENT_IMPACT,',
'            INHERENT_LIKELIHOOD = :P42_REVIEW_RISK_INHERENT_LIKELIHOOD,',
'            INHERENT_IMPACT_REASON = :P42_REVIEW_INHERENT_IMPACT_REASON,',
'            INHERENT_LIKELIHOOD_REASON = :P42_REVIEW_INHERENT_LIKELIHOOD_REASON,',
'            INHERENT_EXISTING_CONTROL = :P42_REVIEW_INHERENT_EXISTING_CONTROL',
'        WHERE USER_ID = :APP_USER;',
'    ELSE',
'        -- Generate ID using sequence (example)',
'        SELECT XTD_PRTDV_DEPT_KPI_REVISION_SEQ.NEXTVAL INTO v_id FROM DUAL;',
'',
'        -- Insert a new record with explicit ID',
'        INSERT INTO XTD_PRTDV_DEPT_KPI_REVISION (',
'            ID,',
'            USER_ID,',
'            KPI_ACTIVITY,',
'            INHERENT_RISK,',
'            INHERENT_LOSS_EVENT,',
'            INHERENT_CAUSE,',
'            INHERENT_CONSEQUENCES,',
'            INHERENT_OPPORTUNITY,',
'            INHERENT_IMPACT,',
'            INHERENT_LIKELIHOOD,',
'            INHERENT_IMPACT_REASON,',
'            INHERENT_LIKELIHOOD_REASON,',
'            INHERENT_EXISTING_CONTROL',
'        ) VALUES (',
'            v_id,',
'            :APP_USER,',
'            :P42_REVIEW_ACTIVITY,',
'            :P42_REVIEW_WHAT_COULD_GO_WRONG,',
'            :P42_REVIEW_INHERENT_LOSS_EVENT,',
'            :P42_REVIEW_INHERENT_CAUSE,',
'            :P42_REVIEW_INHERENT_CONSEQUENCES,',
'            :P42_REVIEW_INHERENT_OPPORTUNITY,',
'            :P42_REVIEW_RISK_INHERENT_IMPACT,',
'            :P42_REVIEW_RISK_INHERENT_LIKELIHOOD,',
'            :P42_REVIEW_INHERENT_IMPACT_REASON,',
'            :P42_REVIEW_INHERENT_LIKELIHOOD_REASON,',
'            :P42_REVIEW_INHERENT_EXISTING_CONTROL',
'        );',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376989922195800343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>7657311900098928
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733201277709732398)
,p_process_sequence=>70
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Store Value Radio Group'
,p_static_id=>'store-value-radio-group'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_review_activity VARCHAR2(20);',
'    v_review_what_could_go_wrong VARCHAR2(20);',
'    v_review_inherent_loss_event VARCHAR2(20);',
'    v_review_inherent_cause VARCHAR2(20);',
'    v_review_inherent_consequences VARCHAR2(20);',
'    v_review_inherent_opportunity VARCHAR2(20);',
'    v_review_risk_inherent_impact VARCHAR2(20);',
'    v_review_risk_inherent_likelihood VARCHAR2(20);',
'    v_review_inherent_impact_reason VARCHAR2(100);',
'    v_review_inherent_likelihood_reason VARCHAR2(100);',
'    v_review_inherent_existing_control VARCHAR2(20);',
'BEGIN',
'    -- Get the stored values for the current user',
'    SELECT KPI_ACTIVITY,',
'           INHERENT_RISK,',
'           INHERENT_LOSS_EVENT,',
'           INHERENT_CAUSE,',
'           INHERENT_CONSEQUENCES,',
'           INHERENT_OPPORTUNITY,',
'           INHERENT_IMPACT,',
'           INHERENT_LIKELIHOOD,',
'           INHERENT_IMPACT_REASON,',
'           INHERENT_LIKELIHOOD_REASON,',
'           INHERENT_EXISTING_CONTROL',
'    INTO v_review_activity,',
'         v_review_what_could_go_wrong,',
'         v_review_inherent_loss_event,',
'         v_review_inherent_cause,',
'         v_review_inherent_consequences,',
'         v_review_inherent_opportunity,',
'         v_review_risk_inherent_impact,',
'         v_review_risk_inherent_likelihood,',
'         v_review_inherent_impact_reason,',
'         v_review_inherent_likelihood_reason,',
'         v_review_inherent_existing_control',
'    FROM XTD_PRTDV_DEPT_KPI_REVISION',
'    WHERE USER_ID = :APP_USER;',
'',
'    -- Set the values of the radio groups',
'    :P42_REVIEW_ACTIVITY := v_review_activity;',
'    :P42_REVIEW_WHAT_COULD_GO_WRONG := v_review_what_could_go_wrong;',
'    :P42_REVIEW_INHERENT_LOSS_EVENT := v_review_inherent_loss_event;',
'    :P42_REVIEW_INHERENT_CAUSE := v_review_inherent_cause;',
'    :P42_REVIEW_INHERENT_CONSEQUENCES := v_review_inherent_consequences;',
'    :P42_REVIEW_INHERENT_OPPORTUNITY := v_review_inherent_opportunity;',
'    :P42_REVIEW_RISK_INHERENT_IMPACT := v_review_risk_inherent_impact;',
'    :P42_REVIEW_RISK_INHERENT_LIKELIHOOD := v_review_risk_inherent_likelihood;',
'    :P42_REVIEW_INHERENT_IMPACT_REASON := v_review_inherent_impact_reason;',
'    :P42_REVIEW_INHERENT_LIKELIHOOD_REASON := v_review_inherent_likelihood_reason;',
'    :P42_REVIEW_INHERENT_EXISTING_CONTROL := v_review_inherent_existing_control;',
'EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'        -- Handle the case where no data is found',
'        :P42_REVIEW_ACTIVITY := NULL;',
'        :P42_REVIEW_WHAT_COULD_GO_WRONG := NULL;',
'        :P42_REVIEW_INHERENT_LOSS_EVENT := NULL;',
'        :P42_REVIEW_INHERENT_CAUSE := NULL;',
'        :P42_REVIEW_INHERENT_CONSEQUENCES := NULL;',
'        :P42_REVIEW_INHERENT_OPPORTUNITY := NULL;',
'        :P42_REVIEW_RISK_INHERENT_IMPACT := NULL;',
'        :P42_REVIEW_RISK_INHERENT_LIKELIHOOD := NULL;',
'        :P42_REVIEW_INHERENT_IMPACT_REASON := NULL;',
'        :P42_REVIEW_INHERENT_LIKELIHOOD_REASON := NULL;',
'        :P42_REVIEW_INHERENT_EXISTING_CONTROL := NULL;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>7657414982098929
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733199915423732384)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update XTD_PRTDV_DEPT_KPI_REVISION'
,p_static_id=>'update-xtd-prtdv-dept-kpi-revision'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P41_COMPANY_NEW := :P41_COMPANY;',
'',
'    UPDATE XTD_PRTDV_DEPTLIST XPDL',
'    SET XPDL.COMPANY = :P41_COMPANY_NEW',
'    WHERE XPDL.COMPANY = :P41_COMPANY_OLD;',
'    ',
'    UPDATE XTD_PRTDV_COMPANY XPC',
'    SET XPC.COMPANY_NAME = :P41_COMPANY_NEW',
'    WHERE XPC.COMPANY_NAME = :P41_COMPANY_OLD;',
'',
'    UPDATE XTD_PRTDV_DIRECTORATE XPDR',
'    SET XPDR.COMPANY = :P41_COMPANY_NEW',
'    WHERE XPDR.COMPANY = :P41_COMPANY_OLD;',
'',
'    UPDATE XTD_PRTDV_DIVISION XPDV',
'    SET XPDV.COMPANY = :P41_COMPANY_NEW',
'    WHERE XPDV.COMPANY = :P41_COMPANY_OLD;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>7656052696098915
);
wwv_flow_imp.component_end;
end;
/

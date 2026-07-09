prompt --application/pages/page_00046
begin
--   Manifest
--     PAGE: 00046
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
 p_id=>46
,p_name=>'Risk Edit on Revision'
,p_alias=>'RISK-EDIT-ON-REVISION'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Edit on Revision'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function checkAndDisplayItems() {',
'    var items = [',
'        // ''P46_KPI_REVIEW_CONTAINER'',',
'        // ''P46_KPI_ACTIVITY_REVIEW_CONTAINER'',',
'        // ''P46_INHERENT_RISK_REVIEW_CONTAINER'',',
'        // ''P46_INHERENT_LOSS_EVENT_REVIEW_CONTAINER'',',
'        ',
'        // ''P46_INHERENT_LOSS_EVENT_REVIEW_LABEL'',',
'        ',
'        ''P46_KPI_REVIEW_DISPLAY'',',
'        ''P46_KPI_ACTIVITY_REVIEW_DISPLAY'',',
'        ''P46_INHERENT_RISK_REVIEW_DISPLAY'',',
'        ''P46_INHERENT_LOSS_EVENT_REVIEW_1_DISPLAY'',',
'        ''P46_INHERENT_CAUSE_REVIEW_DISPLAY'',',
'        ''P46_INHERENT_CONSEQUENCES_REVIEW_DISPLAY'',',
'        ''P46_INHERENT_OPPORTUNITY_REVIEW_DISPLAY'',',
'        ''P46_INHERENT_IMPACT_REVIEW_1_DISPLAY'',',
'        ''P46_INHERENT_LIKELIHOOD_REVIEW_1_DISPLAY'',',
'        ''P46_INHERENT_IMPACT_REASON_REVIEW_DISPLAY'',',
'        ''P46_INHERENT_LIKELIHOOD_REASON_REVIEW_DISPLAY'',',
'        ''P46_INHERENT_EXISTING_CONTROL_REVIEW_DISPLAY'',',
'        ''P46_RESIDUAL_IMPACT_1_1_DISPLAY'',',
'        ''P46_RESIDUAL_LIKELIHOOD_1_1_DISPLAY'',',
'        ''P46_RESIDUAL_IMPACT_REASON_1_DISPLAY'',',
'        ''P46_RESIDUAL_LIKELIHOOD_REASON_1_DISPLAY'',',
'        ''P46_RESIDUAL_TREATMENT_PLAN_1_DISPLAY'',',
'        ''P46_EXPECTED_RISK_IMPACT_1_1_DISPLAY'',',
'        ''P46_EXPECTED_RISK_LIKELIHOOD_1_1_DISPLAY'',',
'        ''P46_RESIDUAL_DUE_DATE_1_1_DISPLAY'',',
'        ''P46_RESIDUAL_TREATMENT_PIC_1_DISPLAY''',
'    ];',
'',
'    // items.forEach(function(itemId) {',
'    //     var itemValue = $v(itemId);',
'    //     var itemContainer = $(''#'' + itemId).closest(''.t-Form-fieldContainer'');',
'    //     if (!itemValue) {',
'    //         itemContainer.hide(); ',
'    //     } else {',
'    //         itemContainer.show();',
'    //     }',
'    // });',
'',
'    items.forEach(function(itemId) {',
'        var itemValue = $v(itemId);',
'        if (!itemValue) {',
'            $(''#'' + itemId).hide(); ',
'        } else {',
'            $(''#'' + itemId).show(); ',
'        }',
'    });',
'}',
'',
'$(document).ready(function() {',
'    checkAndDisplayItems();',
'});',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* #P46_RISK_ID_CONTAINER{',
'    opacity: 0.75;',
'} */',
'',
'/* .P46_KPI_REVIEW_CONTAINER {',
'    display: none; ',
'}',
'',
'.P46_KPI_ACTIVITY_REVIEW_CONTAINER {',
'    display: none; ',
'}',
'',
'.P46_INHERENT_RISK_REVIEW_CONTAINER {',
'    display: none; ',
'}',
'',
'.P46_INHERENT_LOSS_EVENT_REVIEW_CONTAINER {',
'    display: none; ',
'}',
'',
'.P46_INHERENT_CAUSE_REVIEW_CONTAINER {',
'    display: none; ',
'}',
'',
'.P46_INHERENT_CONSEQUENCES_REVIEW_CONTAINER {',
'    display: none; ',
'}',
'',
'.P46_INHERENT_OPPORTUNITY_REVIEW_CONTAINER {',
'    display: none; ',
'} */',
'',
'/* #P46_INHERENT_LOSS_EVENT_REVIEW_LABEL {',
'    display: none;',
'} */',
'',
'.t-Form-fieldContainer:hover {',
'    background-color: transparent !important;',
'}',
'',
'.t-Form-label {',
'    background-color: transparent !important;',
'}',
'',
'.t-Form-input, .t-Form-inputWrapper input, .t-Form-inputWrapper textarea {',
'    outline: none;',
'}',
'',
'/* Ensure the textarea is not resizable',
'textarea {',
'    resize: none;',
'} */',
'',
'textarea[readonly], input[readonly] {',
'    border: 1px dashed lightgray;',
'    cursor: default;',
'    background-color: transparent;',
'}',
'',
'#P46_KPI_REVIEW_DISPLAY {',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_KPI_ACTIVITY_REVIEW_DISPLAY {',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_RISK_REVIEW_DISPLAY {',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_LOSS_EVENT_REVIEW_1_DISPLAY {',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_CAUSE_REVIEW_DISPLAY {',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_CONSEQUENCES_REVIEW_DISPLAY {',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_OPPORTUNITY_REVIEW_DISPLAY {',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_IMPACT_REVIEW_1_DISPLAY {',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_LIKELIHOOD_REVIEW_1_DISPLAY {',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_IMPACT_REASON_REVIEW_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_LIKELIHOOD_REASON_REVIEW_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_INHERENT_EXISTING_CONTROL_REVIEW_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_RESIDUAL_IMPACT_1_1_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_RESIDUAL_LIKELIHOOD_1_1_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_RESIDUAL_IMPACT_REASON_1_DISPLAY{ ',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_RESIDUAL_LIKELIHOOD_REASON_1_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_RESIDUAL_TREATMENT_PLAN_1_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_EXPECTED_RISK_IMPACT_1_1_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_EXPECTED_RISK_LIKELIHOOD_1_1_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_RESIDUAL_DUE_DATE_1_1_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}',
'',
'#P46_RESIDUAL_TREATMENT_PIC_1_DISPLAY{',
'    background-color: yellow !important;',
'    /* color: white;  */',
'    display: none;',
'}'))
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(208598890776376439805)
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
 p_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(112904095404395874658)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(208598890776376439805)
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
 p_id=>wwv_flow_imp.id(112904096199736874659)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(208598890776376439805)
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
,p_button_condition=>'P46_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(112904095771222874658)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(208598890776376439805)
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
 p_id=>wwv_flow_imp.id(112904094975186874658)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(208598890776376439805)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P46_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(208598887799601439819)
,p_name=>'P46_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208598889832929439821)
,p_name=>'P46_CREATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>870
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_source=>'CREATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(208598889472816439820)
,p_name=>'P46_CREATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>860
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_source=>'CREATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(208531465480078476971)
,p_name=>'P46_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208598888637930439820)
,p_name=>'P46_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208585214658820311001)
,p_name=>'P46_EXPECTED_RISK_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>690
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(13733200640305732391)
,p_name=>'P46_EXPECTED_RISK_IMPACT_1'
,p_item_sequence=>720
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Expected Risk Impact Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select expected_risk_impact',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734056467134983115)
,p_name=>'P46_EXPECTED_RISK_IMPACT_1_1'
,p_item_sequence=>700
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Expected Risk Impact Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select expected_risk_impact',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734056462007983114)
,p_name=>'P46_EXPECTED_RISK_IMPACT_2'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>710
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Expected Risk Impact </b>'
,p_source=>'EXPECTED_RISK_IMPACT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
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
 p_id=>wwv_flow_imp.id(208585214774064311002)
,p_name=>'P46_EXPECTED_RISK_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>740
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Expected Risk Likelihood </b>'
,p_placeholder=>'--Please select expected risk likelihood--'
,p_source=>'EXPECTED_RISK_LIKELIHOOD'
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
 p_id=>wwv_flow_imp.id(13733200703569732392)
,p_name=>'P46_EXPECTED_RISK_LIKELIHOOD_1'
,p_item_sequence=>770
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Expected Risk Likelihood Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select expected_risk_likelihood',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.likelihood ',
'from xtd_prtdv_likelihood p',
'order by ID'))
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734100818736269276)
,p_name=>'P46_EXPECTED_RISK_LIKELIHOOD_1_1'
,p_item_sequence=>750
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Expected Risk Likelihood Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select expected_risk_likelihood',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.likelihood ',
'from xtd_prtdv_likelihood p',
'order by ID'))
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734100758206269275)
,p_name=>'P46_EXPECTED_RISK_LIKELIHOOD_2'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>760
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Expected Risk Likelihood </b>'
,p_source=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.likelihood ',
'from xtd_prtdv_likelihood p',
'order by ID'))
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
 p_id=>wwv_flow_imp.id(208585214830906311003)
,p_name=>'P46_EXPECTED_RISK_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>790
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208598886989416439818)
,p_name=>'P46_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(208584888168800724834)
,p_name=>'P46_INHERENT_CAUSE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>270
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Cause </b>'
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
 p_id=>wwv_flow_imp.id(112720407759242815784)
,p_name=>'P46_INHERENT_CAUSE_REVIEW'
,p_item_sequence=>280
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Cause Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_cause',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208584888280520724835)
,p_name=>'P46_INHERENT_CONSEQUENCES'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>290
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Consequences </b>'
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
 p_id=>wwv_flow_imp.id(112720407850959815785)
,p_name=>'P46_INHERENT_CONSEQUENCES_REVIEW'
,p_item_sequence=>300
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Consequences Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_consequences',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208584888815642724841)
,p_name=>'P46_INHERENT_EXISTING_CONTROL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>490
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Existing Control </b>'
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
 p_id=>wwv_flow_imp.id(112720408495922815791)
,p_name=>'P46_INHERENT_EXISTING_CONTROL_REVIEW'
,p_item_sequence=>500
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Existing Control Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_existing_control',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208584888374180724836)
,p_name=>'P46_INHERENT_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>340
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(13733872210750605407)
,p_name=>'P46_INHERENT_IMPACT_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>360
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Impact </b>'
,p_source=>'INHERENT_IMPACT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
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
 p_id=>wwv_flow_imp.id(208584888677331724839)
,p_name=>'P46_INHERENT_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>450
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Impact Reason </b>'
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
 p_id=>wwv_flow_imp.id(112720408305092815789)
,p_name=>'P46_INHERENT_IMPACT_REASON_REVIEW'
,p_item_sequence=>460
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Impact Reason Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_impact_reason',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(112720408079917815787)
,p_name=>'P46_INHERENT_IMPACT_REVIEW'
,p_item_sequence=>370
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Impact Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_impact',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13733872274931605408)
,p_name=>'P46_INHERENT_IMPACT_REVIEW_1'
,p_item_sequence=>350
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Impact Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_impact',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208584888496571724837)
,p_name=>'P46_INHERENT_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>390
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(13734052034653983070)
,p_name=>'P46_INHERENT_LIKELIHOOD_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>410
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Likelihood </b>'
,p_source=>'INHERENT_LIKELIHOOD'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.likelihood ',
'from xtd_prtdv_likelihood p',
'order by ID'))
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
 p_id=>wwv_flow_imp.id(208584888736072724840)
,p_name=>'P46_INHERENT_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>470
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Likelihood Reason </b>'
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
 p_id=>wwv_flow_imp.id(112720408349245815790)
,p_name=>'P46_INHERENT_LIKELIHOOD_REASON_REVIEW'
,p_item_sequence=>480
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Likelihood Reason Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_likelihood_reason',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(112720408174657815788)
,p_name=>'P46_INHERENT_LIKELIHOOD_REVIEW'
,p_item_sequence=>420
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Likelihood Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_likelihood',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734052089451983071)
,p_name=>'P46_INHERENT_LIKELIHOOD_REVIEW_1'
,p_item_sequence=>400
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Inherent Likelihood Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_likelihood',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208584887916557724832)
,p_name=>'P46_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Risk/Loss Event/Issue </b>'
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select INHERENT_LOSS_EVENT',
'from XTD_PRTDV_CATEGORIES;'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_colspan=>6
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
 p_id=>wwv_flow_imp.id(13733868567457605371)
,p_name=>'P46_INHERENT_LOSS_EVENT_1'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Risk/Loss Event/Issue </b>'
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select INHERENT_LOSS_EVENT',
'from XTD_PRTDV_CATEGORIES;'))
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
 p_id=>wwv_flow_imp.id(112720407672837815783)
,p_name=>'P46_INHERENT_LOSS_EVENT_REVIEW'
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b class="INHERENT_LOSS_EVENT_REVIEW_DISPLAY"> Risk/Loss Event/Issue Review by RM</b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_loss_event',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13733869827265605383)
,p_name=>'P46_INHERENT_LOSS_EVENT_REVIEW_1'
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b class="INHERENT_LOSS_EVENT_REVIEW_DISPLAY"> Risk/Loss Event/Issue Review by RM</b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_loss_event',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208584888018634724833)
,p_name=>'P46_INHERENT_OPPORTUNITY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>310
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Opportunity </b>'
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
 p_id=>wwv_flow_imp.id(112720407988576815786)
,p_name=>'P46_INHERENT_OPPORTUNITY_REVIEW'
,p_item_sequence=>320
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Opportunity Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_opportunity',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208584888537186724838)
,p_name=>'P46_INHERENT_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>440
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208551873910593990816)
,p_name=>'P46_INHERENT_RISK'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> What Could Go Wrong? </b>'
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
 p_id=>wwv_flow_imp.id(112720407610108815782)
,p_name=>'P46_INHERENT_RISK_REVIEW'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> What Could Go Wrong? Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select inherent_risk',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208551873860522990815)
,p_name=>'P46_KPI'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> KPI </b>'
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
 p_id=>wwv_flow_imp.id(208584887668064724829)
,p_name=>'P46_KPI_ACTIVITY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Activity </b>'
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
 p_id=>wwv_flow_imp.id(112720407436946815781)
,p_name=>'P46_KPI_ACTIVITY_REVIEW'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Activity Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT KPI_ACTIVITY',
'FROM XTD_PRTDV_DEPT_KPI_REVISION',
'WHERE ID = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208551873725919990814)
,p_name=>'P46_KPI_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_source=>'KPI_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(112720407404544815780)
,p_name=>'P46_KPI_REVIEW'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b class="KPI_REVIEW_DISPLAY"> KPI Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select kpi',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208598888273835439819)
,p_name=>'P46_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Period </b>'
,p_source=>'PERIOD'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>'STATIC:Q1-2024;Q1-2024,Q2-2024;Q2-2024,Q3-2024;Q3-2024,Q4-2024;Q4-2024'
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
 p_id=>wwv_flow_imp.id(208585214444726310999)
,p_name=>'P46_RESIDUAL_DUE_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>800
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Due Date </b>'
,p_placeholder=>'-- Please choose the date --'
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
 p_id=>wwv_flow_imp.id(13733200841281732393)
,p_name=>'P46_RESIDUAL_DUE_DATE_1'
,p_item_sequence=>830
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Due Date Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_due_date',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734053224503983082)
,p_name=>'P46_RESIDUAL_DUE_DATE_1_1'
,p_item_sequence=>810
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Due Date Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_due_date',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734053152503983081)
,p_name=>'P46_RESIDUAL_DUE_DATE_2'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>820
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Due Date </b>'
,p_source=>'RESIDUAL_DUE_DATE'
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
 p_id=>wwv_flow_imp.id(208584888970368724842)
,p_name=>'P46_RESIDUAL_IMPACT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>510
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(13733200129543732386)
,p_name=>'P46_RESIDUAL_IMPACT_1'
,p_item_sequence=>540
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Residual Impact Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_impact',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734054360870983093)
,p_name=>'P46_RESIDUAL_IMPACT_1_1'
,p_item_sequence=>520
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Residual Impact Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_impact',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734054185752983092)
,p_name=>'P46_RESIDUAL_IMPACT_2'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>530
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Residual Impact </b>'
,p_source=>'RESIDUAL_IMPACT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select impact',
'from xtd_prtdv_impact',
'order by ID'))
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
 p_id=>wwv_flow_imp.id(208585214150047310996)
,p_name=>'P46_RESIDUAL_IMPACT_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>630
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(13733200302294732388)
,p_name=>'P46_RESIDUAL_IMPACT_REASON_1'
,p_item_sequence=>640
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Residual Impact Reason Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_impact_reason',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208584889099246724843)
,p_name=>'P46_RESIDUAL_LIKELIHOOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>560
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Residual Likelihood </b>'
,p_placeholder=>'--Please select residual risk likelihood--'
,p_source=>'RESIDUAL_LIKELIHOOD'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select likelihood',
'from xtd_prtdv_likelihood',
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
 p_id=>wwv_flow_imp.id(13733200166774732387)
,p_name=>'P46_RESIDUAL_LIKELIHOOD_1'
,p_item_sequence=>590
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Residual Likelihood Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_likelihood',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select likelihood',
'from xtd_prtdv_likelihood',
'order by ID'))
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734055372920983104)
,p_name=>'P46_RESIDUAL_LIKELIHOOD_1_1'
,p_item_sequence=>570
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Residual Likelihood Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_likelihood',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select likelihood',
'from xtd_prtdv_likelihood',
'order by ID'))
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(13734055278514983103)
,p_name=>'P46_RESIDUAL_LIKELIHOOD_2'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>580
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Residual Likelihood </b>'
,p_source=>'RESIDUAL_LIKELIHOOD'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select likelihood',
'from xtd_prtdv_likelihood',
'order by ID'))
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
 p_id=>wwv_flow_imp.id(208585214253486310997)
,p_name=>'P46_RESIDUAL_LIKELIHOOD_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>650
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(13733200380974732389)
,p_name=>'P46_RESIDUAL_LIKELIHOOD_REASON_1'
,p_item_sequence=>660
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Residual Likelihood Reason Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_likelihood_reason',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208584889167070724844)
,p_name=>'P46_RESIDUAL_OVERALL'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>610
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208585214521641311000)
,p_name=>'P46_RESIDUAL_TREATMENT_PIC'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>840
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> PIC </b>'
,p_source=>'RESIDUAL_TREATMENT_PIC'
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
 p_id=>wwv_flow_imp.id(13733200870154732394)
,p_name=>'P46_RESIDUAL_TREATMENT_PIC_1'
,p_item_sequence=>850
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> PIC Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_treatment_pic',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208585214319879310998)
,p_name=>'P46_RESIDUAL_TREATMENT_PLAN'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>670
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(13733200520422732390)
,p_name=>'P46_RESIDUAL_TREATMENT_PLAN_1'
,p_item_sequence=>680
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_prompt=>'<b> Treatment Plan Review by RM </b>'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select residual_treatment_plan',
'from xtd_prtdv_dept_kpi_revision',
'where id = :P46_ID'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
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
 p_id=>wwv_flow_imp.id(208585214032780310995)
,p_name=>'P46_RISK_ACCEPTED'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>620
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208586791651169884610)
,p_name=>'P46_RISK_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>330
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208598887450784439819)
,p_name=>'P46_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208598889005049439820)
,p_name=>'P46_RISK_OWNER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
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
 p_id=>wwv_flow_imp.id(208548611789314506334)
,p_name=>'P46_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_source=>'STATUS'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(208598890684968439821)
,p_name=>'P46_UPDATED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>890
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_source=>'UPDATED_BY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(208598890235050439821)
,p_name=>'P46_UPDATED_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>880
,p_item_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_item_source_plug_id=>wwv_flow_imp.id(208598883476468439797)
,p_source=>'UPDATED_DATE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(112904100488406874670)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(112904095404395874658)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(112904100982084874672)
,p_event_id=>wwv_flow_imp.id(112904100488406874670)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733544488269502816)
,p_name=>'Check Reviewed Item'
,p_static_id=>'check-reviewed-item'
,p_event_sequence=>30
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733544737221502818)
,p_event_id=>wwv_flow_imp.id(13733544488269502816)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_name=>'3'
,p_static_id=>'action'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var itemsToCheck = [',
    '    [''P46_KPI'', ''P46_KPI_REVIEW'', ''textarea''],',
    '    [''P46_KPI_ACTIVITY'', ''P46_KPI_ACTIVITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_RISK'', ''P46_INHERENT_RISK_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LOSS_EVENT'', ''P46_INHERENT_LOSS_EVENT_REVIEW'', ''popup_lov''],',
    '    [''P46_INHERENT_CAUSE'', ''P46_INHERENT_CAUSE_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_CONSEQUENCES'', ''P46_INHERENT_CONSEQUENCES_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_OPPORTUNITY'', ''P46_INHERENT_OPPORTUNITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT'', ''P46_INHERENT_IMPACT_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD'', ''P46_INHERENT_LIKELIHOOD_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT_REASON'', ''P46_INHERENT_IMPACT_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD_REASON'', ''P46_INHERENT_LIKELIHOOD_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_EXISTING_CONTROL'', ''P46_INHERENT_EXISTING_CONTROL_REVIEW'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT'', ''P46_RESIDUAL_IMPACT_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD'', ''P46_RESIDUAL_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT_REASON'', ''P46_RESIDUAL_IMPACT_REASON_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD_REASON'', ''P46_RESIDUAL_LIKELIHOOD_REASON_1'', ''textarea''],',
    '    [''P46_RESIDUAL_TREATMENT_PLAN'', ''P46_RESIDUAL_TREATMENT_PLAN_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_IMPACT'', ''P46_EXPECTED_RISK_IMPACT_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_LIKELIHOOD'', ''P46_EXPECTED_RISK_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_DUE_DATE'', ''P46_RESIDUAL_DUE_DATE_1'', ''textarea''],',
    '    [''P46_RESIDUAL_TREATMENT_PIC'', ''P46_RESIDUAL_TREATMENT_PIC_1'', ''textarea'']',
    '    ',
    '];',
    '',
    'itemsToCheck.forEach(function(pair) {',
    '    var mainItem = pair[0];',
    '    var reviewItem = pair[1];',
    '    var type = pair[2];',
    '    var reviewValue = $v(reviewItem);',
    '',
    '    if (reviewValue === null || reviewValue.trim() === '''') {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).attr(''readonly'', true).css({',
    '                ''border'': ''1px dashed lightgray'',',
    '                ''cursor'': ''default'',',
    '                ''resize'': ''none'',',
    '                ''outline'': ''none'',',
    '                ''background-color'': ''transparent''',
    '            }).focus(function() {',
    '                $(this).css(''outline'', ''none'');',
    '            });',
    '',
    '            $(''#'' + mainItem).closest(''.t-Form-fieldContainer'').css({',
    '                ''background-color'': ''transparent''',
    '            });',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').attr(''readonly'', true).css({',
    '                ''border'': ''1px dashed lightgray'', ',
    '                ''cursor'': ''default'',',
    '                ''outline'': ''none'', ',
    '                ''background-color'': ''transparent'' ',
    '            }).focus(function() {',
    '                $(this).css(''outline'', ''none'');',
    '            });',
    '            $(''#'' + mainItem).parent().find(''button'').attr(''disabled'', true);',
    '            ',
    '            $(''#'' + mainItem + ''_DISPLAY'').closest(''.t-Form-fieldContainer'').css({',
    '                ''background-color'': ''transparent'' ',
    '            });',
    '        }',
    '    } else {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).removeAttr(''readonly'').css({',
    '                ''border'': '''',',
    '                ''cursor'': '''',',
    '                ''resize'': '''',',
    '                ''background-color'': ''''',
    '            });',
    '',
    '            $(''#'' + mainItem).closest(''.t-Form-fieldContainer'').css({',
    '                ''background-color'': ''''',
    '            });',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').removeAttr(''readonly'').css({',
    '                ''border'': '''',',
    '                ''cursor'': '''',',
    '                ''background-color'': ''''',
    '            });',
    '            $(''#'' + mainItem).parent().find(''button'').removeAttr(''disabled'');',
    '',
    '            $(''#'' + mainItem + ''_DISPLAY'').closest(''.t-Form-fieldContainer'').css({',
    '                ''background-color'': ''''',
    '            });',
    '        }',
    '    }',
    '});')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733873262971605418)
,p_event_id=>wwv_flow_imp.id(13733544488269502816)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_name=>'2'
,p_static_id=>'action-2'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var itemsToCheck = [',
    '    [''P46_KPI'', ''P46_KPI_REVIEW'', ''textarea''],',
    '    [''P46_KPI_ACTIVITY'', ''P46_KPI_ACTIVITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_RISK'', ''P46_INHERENT_RISK_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LOSS_EVENT'', ''P46_INHERENT_LOSS_EVENT_REVIEW'', ''popup_lov''],',
    '    [''P46_INHERENT_CAUSE'', ''P46_INHERENT_CAUSE_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_CONSEQUENCES'', ''P46_INHERENT_CONSEQUENCES_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_OPPORTUNITY'', ''P46_INHERENT_OPPORTUNITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT'', ''P46_INHERENT_IMPACT_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD'', ''P46_INHERENT_LIKELIHOOD_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT_REASON'', ''P46_INHERENT_IMPACT_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD_REASON'', ''P46_INHERENT_LIKELIHOOD_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_EXISTING_CONTROL'', ''P46_INHERENT_EXISTING_CONTROL_REVIEW'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT'', ''P46_RESIDUAL_IMPACT_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD'', ''P46_RESIDUAL_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT_REASON'', ''P46_RESIDUAL_IMPACT_REASON_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD_REASON'', ''P46_RESIDUAL_LIKELIHOOD_REASON_1'', ''textarea''],',
    '    [''P46_RESIDUAL_TREATMENT_PLAN'', ''P46_RESIDUAL_TREATMENT_PLAN_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_IMPACT'', ''P46_EXPECTED_RISK_IMPACT_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_LIKELIHOOD'', ''P46_EXPECTED_RISK_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_DUE_DATE'', ''P46_RESIDUAL_DUE_DATE_1'', ''textarea''],',
    '    [''P46_RESIDUAL_TREATMENT_PIC'', ''P46_RESIDUAL_TREATMENT_PIC_1'', ''textarea'']',
    '    ',
    '];',
    '',
    'itemsToCheck.forEach(function(pair) {',
    '    var mainItem = pair[0];',
    '    var reviewItem = pair[1];',
    '    var type = pair[2];',
    '    var reviewValue = $v(reviewItem);',
    '',
    '    var itemLabel = $(''label[for="'' + mainItem + ''"]'');',
    '',
    '    if (reviewValue === null || reviewValue.trim() === '''') {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).attr(''readonly'', true).css({',
    '                ''border'': ''1px dashed lightgray'', ',
    '                ''cursor'': ''default'',',
    '                ''resize'': ''none'',',
    '                ''outline'': ''none'',',
    '                ''background-color'': ''transparent''',
    '            }).focus(function() {',
    '                $(this).css(''outline'', ''none'');',
    '            });',
    '            itemLabel.css({',
    '                ''background-color'': ''transparent'' // No background color for label',
    '            });',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').attr(''readonly'', true).css({',
    '                ''border'': ''1px dashed lightgray'', ',
    '                ''cursor'': ''default'',',
    '                ''outline'': ''none'',',
    '                ''background-color'': ''transparent''',
    '            }).focus(function() {',
    '                $(this).css(''outline'', ''none'');',
    '            });',
    '            $(''#'' + mainItem).parent().find(''button'').attr(''disabled'', true);',
    '            itemLabel.css({',
    '                ''background-color'': ''transparent'' // No background color for label',
    '            });',
    '        }',
    '    } else {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).removeAttr(''readonly'').css({',
    '                ''border'': '''',',
    '                ''cursor'': '''',',
    '                ''resize'': '''',',
    '                ''background-color'': ''''',
    '            });',
    '            itemLabel.css({',
    '                ''background-color'': ''transparent''',
    '            });',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').removeAttr(''readonly'').css({',
    '                ''border'': '''',',
    '                ''cursor'': '''',',
    '                ''background-color'': ''''',
    '            });',
    '            $(''#'' + mainItem).parent().find(''button'').removeAttr(''disabled'');',
    '            itemLabel.css({',
    '                ''background-color'': ''transparent''',
    '            });',
    '        }',
    '    }',
    '});')))).to_clob
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733544564758502817)
,p_event_id=>wwv_flow_imp.id(13733544488269502816)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_name=>'1'
,p_static_id=>'action-3'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_KPI_REVIEW'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if ($v("P46_KPI_REVIEW") === "") {',
    '    $s("P46_KPI", "");',
    '    apex.item("P46_KPI").disable();',
    '} else {',
    '    apex.item("P46_KPI").enable();',
    '}')))).to_clob
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733544114393502812)
,p_name=>'Disable Editable'
,p_static_id=>'disable-editable'
,p_event_sequence=>50
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733544238885502813)
,p_event_id=>wwv_flow_imp.id(13733544114393502812)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'function setReadOnlyIfReviewed(item, reviewStatus) {',
    '    var reviewValue = $v(reviewStatus);',
    '    if (reviewValue === null || reviewValue === ''Approve'') {',
    '        $s(item, $v(item)); ',
    '        $x(item).readOnly = true; ',
    '    }',
    '}',
    '',
    'setReadOnlyIfReviewed(''P46_KPI'', ''P46_KPI_REVIEW'');',
    '',
    'setReadOnlyIfReviewed(''P46_KPI_ACTIVITY'', ''P46_KPI_ACTIVITY_REVIEW'');',
    '',
    'setReadOnlyIfReviewed(''P46_INHERENT_RISK'', ''P46_INHERENT_RISK_REVIEW'');',
    '',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733877039488703689)
,p_name=>'Disable Inspect'
,p_static_id=>'disable-inspect'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734983027658070396)
,p_event_id=>wwv_flow_imp.id(13733877039488703689)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    '$(document).ready(function () {',
    '    // Fungsi untuk menampilkan layar putih',
    '    function showWhiteScreen() {',
    '        $(''body'').append(''<div id="whiteScreenOverlay" style="position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: white; z-index: 9999;"></div>'');',
    '        setTimeout(function() {',
    '            $(''#whiteScreenOverlay'').remove();',
    '        }, 3000); // Layar putih akan muncul selama 3 detik',
    '    }',
    '',
    '    // Deteksi penekanan tombol',
    '    $(document).keydown(function (event) {',
    '        // Mencegah F12',
    '        if (event.keyCode === 123) {',
    '            return false;',
    '        }',
    '        // Mencegah Ctrl+Shift+I',
    '        if (event.ctrlKey && event.shiftKey && event.keyCode === 73) {',
    '            return false;',
    '        }',
    '        // Mencegah PrintScreen',
    '        if (event.keyCode === 44 || event.keyCode === 154) {',
    '            showWhiteScreen();',
    '            return false;',
    '        }',
    '        // Mencegah Ctrl+U',
    '        if (event.ctrlKey && event.keyCode === 85) {',
    '            return false;',
    '        }',
    '    });',
    '',
    '    // Mencegah klik kanan',
    '    $(document).on("contextmenu", function (e) {',
    '        e.preventDefault();',
    '    });',
    '',
    '    // Menampilkan layar putih jika user mencoba mengambil screenshot menggunakan PrintScreen',
    '    $(window).keyup(function (e) {',
    '        if (e.keyCode === 44) {',
    '            showWhiteScreen();',
    '        }',
    '    });',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733877462645703693)
,p_event_id=>wwv_flow_imp.id(13733877039488703689)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_static_id=>'native-javascript-code-2'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    '$(document).keydown(function (event) {',
    '    // Prevent F12',
    '    if (event.keyCode === 123) {',
    '        return false;',
    '    }',
    '    // Prevent Ctrl+Shift+I',
    '    if (event.ctrlKey && event.shiftKey && event.keyCode === 73) {',
    '        return false;',
    '    }',
    '    // Prevent PrintScreen',
    '    if (event.keyCode === 44 || event.keyCode === 154) {',
    '        return false;',
    '    }',
    '    // Prevent Ctrl+U',
    '    if (event.ctrlKey && event.keyCode === 85) {',
    '        return false;',
    '    }',
    '});',
    '',
    '$(document).on("contextmenu", function (e) {',
    '    e.preventDefault();',
    '});',
    '',
    '// Additional protection for PrintScreen',
    '$(window).keyup(function (e) {',
    '    if (e.keyCode === 44) {',
    '        navigator.clipboard.writeText('''');',
    '        alert(''PrintScreen is disabled.'');',
    '    }',
    '});',
    '')))).to_clob
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733543903812502810)
,p_name=>'If Approve'
,p_static_id=>'if-approve'
,p_event_sequence=>40
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733544002019502811)
,p_event_id=>wwv_flow_imp.id(13733543903812502810)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_submit', 'P46_ID',
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'DECLARE',
    '    l_review_kpi_status VARCHAR2(255);',
    '    l_review_activity_status VARCHAR2(255);',
    '    l_review_inherent_risk_status VARCHAR2(255);',
    'BEGIN',
    '    -- Ambil status review dari tabel XTD_PRTDV_DEPT_KPI_REVIEW',
    '    SELECT REVIEW_KPI, REVIEW_KPI_ACTIVITY, REVIEW_INHERENT_RISK',
    '    INTO l_review_kpi_status, l_review_activity_status, l_review_inherent_risk_status',
    '    FROM XTD_PRTDV_DEPT_KPI_REVIEW',
    '    WHERE ID = :P46_ID;',
    '',
    '    -- Set nilai item review',
    '    :P46_KPI_REVIEW := l_review_kpi_status;',
    '    :P46_KPI_ACTIVITY_REVIEW := l_review_activity_status;',
    '    :P46_INHERENT_RISK_REVIEW := l_review_inherent_risk_status;',
    '',
    '    -- Tambahkan nilai untuk item review lainnya jika diperlukan',
    '    -- ...',
    '',
    'END;',
    '')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733544827600502819)
,p_name=>'Review Item'
,p_static_id=>'review-item'
,p_event_sequence=>60
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_KPI_REVIEW,P46_KPI_ACTIVITY_REVIEW,P46_INHERENT_RISK_REVIEW,P46_INHERENT_LOSS_EVENT_REVIEW,P46_INHERENT_CAUSE_REVIEW,P46_INHERENT_CONSEQUENCES_REVIEW,P46_INHERENT_OPPORTUNITY_REVIEW,P46_INHERENT_IMPACT_REVIEW,P46_INHERENT_LIKELIHOOD_REVIEW,P46_IN'
||'HERENT_IMPACT_REASON_REVIEW,P46_INHERENT_LIKELIHOOD_REASON_REVIEW,P46_INHERENT_EXISTING_CONTROL_REVIEW,P46_RESIDUAL_IMPACT_1,P46_RESIDUAL_LIKELIHOOD_1,P46_RESIDUAL_IMPACT_REASON_1,P46_RESIDUAL_LIKELIHOOD_REASON_1,P46_RESIDUAL_TREATMENT_PLAN_1,P46_EXP'
||'ECTED_RISK_IMPACT_1,P46_EXPECTED_RISK_LIKELIHOOD_1,P46_RESIDUAL_DUE_DATE_1,P46_RESIDUAL_TREATMENT_PIC_1'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733868538765605370)
,p_event_id=>wwv_flow_imp.id(13733544827600502819)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'3'
,p_static_id=>'action'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var itemsToCheck = [',
    '    [''P46_KPI'', ''P46_KPI_REVIEW'', ''textarea''],',
    '    [''P46_KPI_ACTIVITY'', ''P46_KPI_ACTIVITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_RISK'', ''P46_INHERENT_RISK_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LOSS_EVENT'', ''P46_INHERENT_LOSS_EVENT_REVIEW'', ''popup_lov''],',
    '    [''P46_INHERENT_CAUSE'', ''P46_INHERENT_CAUSE_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_CONSEQUENCES'', ''P46_INHERENT_CONSEQUENCES_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_OPPORTUNITY'', ''P46_INHERENT_OPPORTUNITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT'', ''P46_INHERENT_IMPACT_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD'', ''P46_INHERENT_LIKELIHOOD_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT_REASON'', ''P46_INHERENT_IMPACT_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD_REASON'', ''P46_INHERENT_LIKELIHOOD_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_EXISTING_CONTROL'', ''P46_INHERENT_EXISTING_CONTROL_REVIEW'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT'', ''P46_RESIDUAL_IMPACT_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD'', ''P46_RESIDUAL_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT_REASON'', ''P46_RESIDUAL_IMPACT_REASON_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD_REASON'', ''P46_RESIDUAL_LIKELIHOOD_REASON_1'', ''textarea'']',
    '    [''P46_RESIDUAL_TREATMENT_PLAN'', ''P46_RESIDUAL_TREATMENT_PLAN_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_IMPACT'', ''P46_EXPECTED_RISK_IMPACT_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_LIKELIHOOD'', ''P46_EXPECTED_RISK_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_DUE_DATE'', ''P46_RESIDUAL_DUE_DATE_1'', ''textarea''],',
    '    [''P46_RESIDUAL_TREATMENT_PIC'', ''P46_RESIDUAL_TREATMENT_PIC_1'', ''textarea'']',
    '    ',
    '];',
    '',
    'itemsToCheck.forEach(function(pair) {',
    '    var mainItem = pair[0];',
    '    var reviewItem = pair[1];',
    '    var type = pair[2];',
    '    var reviewValue = $v(reviewItem);',
    '',
    '    if (reviewValue === null || reviewValue.trim() === '''') {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).attr(''readonly'', true).css({',
    '                ''border'': ''1px dashed lightgray'', ',
    '                ''cursor'': ''default'',',
    '                ''resize'': ''none'',',
    '                ''outline'': ''none'', ',
    '                ''background-color'': ''transparent''',
    '            }).focus(function() {',
    '                $(this).css(''outline'', ''none'');',
    '            });',
    '',
    '            $(''#'' + mainItem).closest(''.t-Form-fieldContainer'').css({',
    '                ''background-color'': ''transparent'' ',
    '            });',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').attr(''readonly'', true).css({',
    '                ''border'': ''1px dashed lightgray'',',
    '                ''cursor'': ''default'',',
    '                ''outline'': ''none'', ',
    '                ''background-color'': ''transparent'' ',
    '            }).focus(function() {',
    '                $(this).css(''outline'', ''none'');',
    '            });',
    '            $(''#'' + mainItem).parent().find(''button'').attr(''disabled'', true);',
    '            ',
    '            $(''#'' + mainItem + ''_DISPLAY'').closest(''.t-Form-fieldContainer'').css({',
    '                ''background-color'': ''transparent'' ',
    '            });',
    '        }',
    '    } else {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).removeAttr(''readonly'').css({',
    '                ''border'': '''',',
    '                ''cursor'': '''',',
    '                ''resize'': '''',',
    '                ''background-color'': ''''',
    '            });',
    '',
    '            $(''#'' + mainItem).closest(''.t-Form-fieldContainer'').css({',
    '                ''background-color'': ''''',
    '            });',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').removeAttr(''readonly'').css({',
    '                ''border'': '''',',
    '                ''cursor'': '''',',
    '                ''background-color'': '''' ',
    '            });',
    '            $(''#'' + mainItem).parent().find(''button'').removeAttr(''disabled'');',
    '',
    '            $(''#'' + mainItem + ''_DISPLAY'').closest(''.t-Form-fieldContainer'').css({',
    '                ''background-color'': '''' ',
    '            });',
    '        }',
    '    }',
    '});')))).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733873458035605419)
,p_event_id=>wwv_flow_imp.id(13733544827600502819)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_name=>'2'
,p_static_id=>'action-2'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var itemsToCheck = [',
    '    [''P46_KPI'', ''P46_KPI_REVIEW'', ''textarea''],',
    '    [''P46_KPI_ACTIVITY'', ''P46_KPI_ACTIVITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_RISK'', ''P46_INHERENT_RISK_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LOSS_EVENT'', ''P46_INHERENT_LOSS_EVENT_REVIEW'', ''popup_lov''],',
    '    [''P46_INHERENT_CAUSE'', ''P46_INHERENT_CAUSE_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_CONSEQUENCES'', ''P46_INHERENT_CONSEQUENCES_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_OPPORTUNITY'', ''P46_INHERENT_OPPORTUNITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT'', ''P46_INHERENT_IMPACT_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD'', ''P46_INHERENT_LIKELIHOOD_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT_REASON'', ''P46_INHERENT_IMPACT_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD_REASON'', ''P46_INHERENT_LIKELIHOOD_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_EXISTING_CONTROL'', ''P46_INHERENT_EXISTING_CONTROL_REVIEW'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT'', ''P46_RESIDUAL_IMPACT_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD'', ''P46_RESIDUAL_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT_REASON'', ''P46_RESIDUAL_IMPACT_REASON_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD_REASON'', ''P46_RESIDUAL_LIKELIHOOD_REASON_1'', ''textarea'']',
    '    [''P46_RESIDUAL_TREATMENT_PLAN'', ''P46_RESIDUAL_TREATMENT_PLAN_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_IMPACT'', ''P46_EXPECTED_RISK_IMPACT_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_LIKELIHOOD'', ''P46_EXPECTED_RISK_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_DUE_DATE'', ''P46_RESIDUAL_DUE_DATE_1'', ''textarea''],',
    '    [''P46_RESIDUAL_TREATMENT_PIC'', ''P46_RESIDUAL_TREATMENT_PIC_1'', ''textarea'']',
    '    ',
    '];',
    '',
    'itemsToCheck.forEach(function(pair) {',
    '    var mainItem = pair[0];',
    '    var reviewItem = pair[1];',
    '    var type = pair[2];',
    '    var reviewValue = $v(reviewItem);',
    '',
    '    var itemLabel = $(''label[for="'' + mainItem + ''"]'');',
    '',
    '    if (reviewValue === null || reviewValue.trim() === '''') {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).attr(''readonly'', true).css({',
    '                ''border'': ''1px dashed lightgray'', ',
    '                ''cursor'': ''default'',',
    '                ''resize'': ''none'',',
    '                ''outline'': ''none'',',
    '                ''background-color'': ''transparent''',
    '            }).focus(function() {',
    '                $(this).css(''outline'', ''none'');',
    '            });',
    '            itemLabel.css({',
    '                ''background-color'': ''transparent'' // No background color for label',
    '            });',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').attr(''readonly'', true).css({',
    '                ''border'': ''1px dashed lightgray'',',
    '                ''cursor'': ''default'',',
    '                ''outline'': ''none'',',
    '                ''background-color'': ''transparent''',
    '            }).focus(function() {',
    '                $(this).css(''outline'', ''none'');',
    '            });',
    '            $(''#'' + mainItem).parent().find(''button'').attr(''disabled'', true);',
    '            itemLabel.css({',
    '                ''background-color'': ''transparent'' // No background color for label',
    '            });',
    '        }',
    '    } else {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).removeAttr(''readonly'').css({',
    '                ''border'': '''',',
    '                ''cursor'': '''',',
    '                ''resize'': '''',',
    '                ''background-color'': ''''',
    '            });',
    '            itemLabel.css({',
    '                ''background-color'': '''' ',
    '            });',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').removeAttr(''readonly'').css({',
    '                ''border'': '''',',
    '                ''cursor'': '''',',
    '                ''background-color'': ''''',
    '            });',
    '            $(''#'' + mainItem).parent().find(''button'').removeAttr(''disabled'');',
    '            itemLabel.css({',
    '                ''background-color'': '''' ',
    '            });',
    '        }',
    '    }',
    '});')))).to_clob
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733872156189605406)
,p_event_id=>wwv_flow_imp.id(13733544827600502819)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_name=>'1'
,p_static_id=>'action-3'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'var itemsToCheck = [',
    '    [''P46_KPI'', ''P46_KPI_REVIEW'', ''textarea''],',
    '    [''P46_KPI_ACTIVITY'', ''P46_KPI_ACTIVITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_RISK'', ''P46_INHERENT_RISK_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LOSS_EVENT'', ''P46_INHERENT_LOSS_EVENT_REVIEW'', ''popup_lov''],',
    '    [''P46_INHERENT_CAUSE'', ''P46_INHERENT_CAUSE_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_CONSEQUENCES'', ''P46_INHERENT_CONSEQUENCES_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_OPPORTUNITY'', ''P46_INHERENT_OPPORTUNITY_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT'', ''P46_INHERENT_IMPACT_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD'', ''P46_INHERENT_LIKELIHOOD_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_IMPACT_REASON'', ''P46_INHERENT_IMPACT_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_LIKELIHOOD_REASON'', ''P46_INHERENT_LIKELIHOOD_REASON_REVIEW'', ''textarea''],',
    '    [''P46_INHERENT_EXISTING_CONTROL'', ''P46_INHERENT_EXISTING_CONTROL_REVIEW'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT'', ''P46_RESIDUAL_IMPACT_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD'', ''P46_RESIDUAL_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_IMPACT_REASON'', ''P46_RESIDUAL_IMPACT_REASON_1'', ''textarea''],',
    '    [''P46_RESIDUAL_LIKELIHOOD_REASON'', ''P46_RESIDUAL_LIKELIHOOD_REASON_1'', ''textarea'']',
    '    [''P46_RESIDUAL_TREATMENT_PLAN'', ''P46_RESIDUAL_TREATMENT_PLAN_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_IMPACT'', ''P46_EXPECTED_RISK_IMPACT_1'', ''textarea''],',
    '    [''P46_EXPECTED_RISK_LIKELIHOOD'', ''P46_EXPECTED_RISK_LIKELIHOOD_1'', ''textarea''],',
    '    [''P46_RESIDUAL_DUE_DATE'', ''P46_RESIDUAL_DUE_DATE_1'', ''textarea''],',
    '    [''P46_RESIDUAL_TREATMENT_PIC'', ''P46_RESIDUAL_TREATMENT_PIC_1'', ''textarea'']',
    '    ',
    '];',
    '',
    'itemsToCheck.forEach(function(pair) {',
    '    var mainItem = pair[0];',
    '    var reviewItem = pair[1];',
    '    var type = pair[2];',
    '    var reviewValue = $v(reviewItem);',
    '    ',
    '    if (reviewValue === null || reviewValue.trim() === '''') {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).attr(''readonly'', true).css(''background-color'');',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').attr(''readonly'', true).css(''background-color'');',
    '            $(''#'' + mainItem).parent().find(''button'').attr(''disabled'', true);',
    '        }',
    '    } else {',
    '        if (type === ''textarea'') {',
    '            $(''#'' + mainItem).removeAttr(''readonly'').css(''background-color'', '''');',
    '        } else if (type === ''popup_lov'') {',
    '            $(''#'' + mainItem + ''_DISPLAY'').removeAttr(''readonly'').css(''background-color'', '''');',
    '            $(''#'' + mainItem).parent().find(''button'').removeAttr(''disabled'');',
    '        }',
    '    }',
    '});',
    '',
    '',
    '// var itemsToCheck = [',
    '//     [''P46_KPI'', ''P46_KPI_REVIEW''],',
    '//     [''P46_KPI_ACTIVITY'', ''P46_KPI_ACTIVITY_REVIEW''],',
    '//     [''P46_INHERENT_RISK'', ''P46_INHERENT_RISK_REVIEW'']',
    '//     [''P46_INHERENT_LOSS_EVENT'', ''P46_INHERENT_LOSS_EVENT_REVIEW'']',
    '// ];',
    '',
    '// itemsToCheck.forEach(function(pair) {',
    '//     var mainItem = pair[0];',
    '//     var reviewItem = pair[1];',
    '//     var reviewValue = $v(reviewItem);',
    '    ',
    '//     if (reviewValue === null || reviewValue.trim() === '''') {',
    '//         $(''#'' + mainItem).attr(''readonly'', true).css(''background-color'');',
    '//     } else {',
    '//         $(''#'' + mainItem).removeAttr(''readonly'').css(''background-color'', '''');',
    '//     }',
    '// });',
    '')))).to_clob
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(112904102275679874672)
,p_name=>'Set Value Risk Category'
,p_static_id=>'set-value-risk-category'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(112904102751560874673)
,p_event_id=>wwv_flow_imp.id(112904102275679874672)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P46_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.category from xtd_prtdv_categories p',
    'where p.inherent_loss_event = :P46_INHERENT_LOSS_EVENT')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(112904101413812874672)
,p_name=>'Set Value Risk ID & Category'
,p_static_id=>'set-value-risk-id-category'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_INHERENT_LOSS_EVENT'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(112904101849222874672)
,p_event_id=>wwv_flow_imp.id(112904101413812874672)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RISK_ID,P46_RISK_CATEGORY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P46_INHERENT_LOSS_EVENT',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select risk_id, category ',
    'from xtd_prtdv_categories ',
    'where inherent_loss_event = :P46_INHERENT_LOSS_EVENT;')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734053313003983083)
,p_name=>'Show/Hide Due Date'
,p_static_id=>'show-hide-due-date'
,p_event_sequence=>100
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_RESIDUAL_DUE_DATE_1'
,p_condition_element=>'P46_RESIDUAL_DUE_DATE_1'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734053504490983085)
,p_event_id=>wwv_flow_imp.id(13734053313003983083)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_DUE_DATE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734053600461983086)
,p_event_id=>wwv_flow_imp.id(13734053313003983083)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_DUE_DATE_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734054006637983090)
,p_event_id=>wwv_flow_imp.id(13734053313003983083)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_DUE_DATE_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734054162481983091)
,p_event_id=>wwv_flow_imp.id(13734053313003983083)
,p_event_result=>'FALSE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-4'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_DUE_DATE_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734053419115983084)
,p_event_id=>wwv_flow_imp.id(13734053313003983083)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_DUE_DATE_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734053772268983088)
,p_event_id=>wwv_flow_imp.id(13734053313003983083)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_DUE_DATE'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734053903923983089)
,p_event_id=>wwv_flow_imp.id(13734053313003983083)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-3'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_DUE_DATE_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734053727323983087)
,p_event_id=>wwv_flow_imp.id(13734053313003983083)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-4'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_DUE_DATE_1'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734056648138983116)
,p_name=>'Show/Hide Expected Impact'
,p_static_id=>'show-hide-expected-impact'
,p_event_sequence=>130
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_EXPECTED_RISK_IMPACT_1'
,p_condition_element=>'P46_EXPECTED_RISK_IMPACT_1'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734056857054983118)
,p_event_id=>wwv_flow_imp.id(13734056648138983116)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_IMPACT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734056896054983119)
,p_event_id=>wwv_flow_imp.id(13734056648138983116)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_IMPACT_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734100512863269273)
,p_event_id=>wwv_flow_imp.id(13734056648138983116)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_IMPACT_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734100565507269274)
,p_event_id=>wwv_flow_imp.id(13734056648138983116)
,p_event_result=>'FALSE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-4'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_IMPACT_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734056705427983117)
,p_event_id=>wwv_flow_imp.id(13734056648138983116)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_IMPACT_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734100324103269271)
,p_event_id=>wwv_flow_imp.id(13734056648138983116)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_IMPACT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734100409745269272)
,p_event_id=>wwv_flow_imp.id(13734056648138983116)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-3'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_IMPACT_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734100196952269270)
,p_event_id=>wwv_flow_imp.id(13734056648138983116)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-4'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_IMPACT_1'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734100885451269277)
,p_name=>'Show/Hide Expected Likelihood'
,p_static_id=>'show-hide-expected-likelihood'
,p_event_sequence=>140
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_EXPECTED_RISK_LIKELIHOOD_1'
,p_condition_element=>'P46_EXPECTED_RISK_LIKELIHOOD_1'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734101077301269279)
,p_event_id=>wwv_flow_imp.id(13734100885451269277)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734101209492269280)
,p_event_id=>wwv_flow_imp.id(13734100885451269277)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_LIKELIHOOD_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734101602116269284)
,p_event_id=>wwv_flow_imp.id(13734100885451269277)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_LIKELIHOOD_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734101705517269285)
,p_event_id=>wwv_flow_imp.id(13734100885451269277)
,p_event_result=>'FALSE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-4'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_LIKELIHOOD_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734101047892269278)
,p_event_id=>wwv_flow_imp.id(13734100885451269277)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_LIKELIHOOD_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734101450700269282)
,p_event_id=>wwv_flow_imp.id(13734100885451269277)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734101558034269283)
,p_event_id=>wwv_flow_imp.id(13734100885451269277)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-3'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_LIKELIHOOD_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734101322544269281)
,p_event_id=>wwv_flow_imp.id(13734100885451269277)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-4'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_EXPECTED_RISK_LIKELIHOOD_1'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733872437802605409)
,p_name=>'Show/Hide Inherent Impact'
,p_static_id=>'show-hide-inherent-impact'
,p_event_sequence=>80
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_INHERENT_IMPACT_REVIEW'
,p_condition_element=>'P46_INHERENT_IMPACT_REVIEW'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733872625229605411)
,p_event_id=>wwv_flow_imp.id(13733872437802605409)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_IMPACT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733872693118605412)
,p_event_id=>wwv_flow_imp.id(13733872437802605409)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_IMPACT_REVIEW_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733873105676605416)
,p_event_id=>wwv_flow_imp.id(13733872437802605409)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_IMPACT_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733873185733605417)
,p_event_id=>wwv_flow_imp.id(13733872437802605409)
,p_event_result=>'FALSE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-4'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_IMPACT_REVIEW'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733872510417605410)
,p_event_id=>wwv_flow_imp.id(13733872437802605409)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_IMPACT_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733872930852605414)
,p_event_id=>wwv_flow_imp.id(13733872437802605409)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_IMPACT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733873051190605415)
,p_event_id=>wwv_flow_imp.id(13733872437802605409)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-3'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_IMPACT_REVIEW_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733872791189605413)
,p_event_id=>wwv_flow_imp.id(13733872437802605409)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-4'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_IMPACT_REVIEW'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734052206472983072)
,p_name=>'Show/Hide Inherent Likelihood'
,p_static_id=>'show-hide-inherent-likelihood'
,p_event_sequence=>90
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_INHERENT_LIKELIHOOD_REVIEW'
,p_condition_element=>'P46_INHERENT_LIKELIHOOD_REVIEW'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734052367662983074)
,p_event_id=>wwv_flow_imp.id(13734052206472983072)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734052507780983075)
,p_event_id=>wwv_flow_imp.id(13734052206472983072)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LIKELIHOOD_REVIEW_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734052958387983079)
,p_event_id=>wwv_flow_imp.id(13734052206472983072)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LIKELIHOOD_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734052985225983080)
,p_event_id=>wwv_flow_imp.id(13734052206472983072)
,p_event_result=>'FALSE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-4'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LIKELIHOOD_REVIEW'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734052333125983073)
,p_event_id=>wwv_flow_imp.id(13734052206472983072)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LIKELIHOOD_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734052743376983077)
,p_event_id=>wwv_flow_imp.id(13734052206472983072)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734052857492983078)
,p_event_id=>wwv_flow_imp.id(13734052206472983072)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-3'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LIKELIHOOD_REVIEW_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734052662105983076)
,p_event_id=>wwv_flow_imp.id(13734052206472983072)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-4'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LIKELIHOOD_REVIEW'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734054364659983094)
,p_name=>'Show/Hide Residual Impact'
,p_static_id=>'show-hide-residual-impact'
,p_event_sequence=>110
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_RESIDUAL_IMPACT_1'
,p_condition_element=>'P46_RESIDUAL_IMPACT_1'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734054631457983096)
,p_event_id=>wwv_flow_imp.id(13734054364659983094)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_IMPACT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734054695087983097)
,p_event_id=>wwv_flow_imp.id(13734054364659983094)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_IMPACT_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734055131564983101)
,p_event_id=>wwv_flow_imp.id(13734054364659983094)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_IMPACT_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734055169928983102)
,p_event_id=>wwv_flow_imp.id(13734054364659983094)
,p_event_result=>'FALSE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-4'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_IMPACT_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734054472584983095)
,p_event_id=>wwv_flow_imp.id(13734054364659983094)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_IMPACT_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734054920677983099)
,p_event_id=>wwv_flow_imp.id(13734054364659983094)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_IMPACT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734055019993983100)
,p_event_id=>wwv_flow_imp.id(13734054364659983094)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-3'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_IMPACT_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734054858133983098)
,p_event_id=>wwv_flow_imp.id(13734054364659983094)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-4'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_IMPACT_1'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13734055474289983105)
,p_name=>'Show/Hide Residual Likelihood'
,p_static_id=>'show-hide-residual-likelihood'
,p_event_sequence=>120
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_RESIDUAL_LIKELIHOOD_1'
,p_condition_element=>'P46_RESIDUAL_LIKELIHOOD_1'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734055663019983107)
,p_event_id=>wwv_flow_imp.id(13734055474289983105)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734055829104983108)
,p_event_id=>wwv_flow_imp.id(13734055474289983105)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_LIKELIHOOD_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734056198669983112)
,p_event_id=>wwv_flow_imp.id(13734055474289983105)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_LIKELIHOOD_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734056274913983113)
,p_event_id=>wwv_flow_imp.id(13734055474289983105)
,p_event_result=>'FALSE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-4'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_LIKELIHOOD_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734055587791983106)
,p_event_id=>wwv_flow_imp.id(13734055474289983105)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_LIKELIHOOD_2'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734056013489983110)
,p_event_id=>wwv_flow_imp.id(13734055474289983105)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_LIKELIHOOD'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734056143447983111)
,p_event_id=>wwv_flow_imp.id(13734055474289983105)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-3'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_LIKELIHOOD_1_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13734055934646983109)
,p_event_id=>wwv_flow_imp.id(13734055474289983105)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-4'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_RESIDUAL_LIKELIHOOD_1'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13733868761769605372)
,p_name=>'Show/Hide Risk Loss Event'
,p_static_id=>'show-hide-risk-loss-event'
,p_event_sequence=>70
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P46_INHERENT_LOSS_EVENT_REVIEW'
,p_condition_element=>'P46_INHERENT_LOSS_EVENT_REVIEW'
,p_triggering_condition_type=>'NULL'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733869060378605375)
,p_event_id=>wwv_flow_imp.id(13733868761769605372)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LOSS_EVENT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733868945434605374)
,p_event_id=>wwv_flow_imp.id(13733868761769605372)
,p_event_result=>'FALSE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-2'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LOSS_EVENT_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733870023316605385)
,p_event_id=>wwv_flow_imp.id(13733868761769605372)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-3'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LOSS_EVENT_REVIEW_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733870273839605388)
,p_event_id=>wwv_flow_imp.id(13733868761769605372)
,p_event_result=>'FALSE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide-4'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LOSS_EVENT_REVIEW'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733868766069605373)
,p_event_id=>wwv_flow_imp.id(13733868761769605372)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LOSS_EVENT_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733870156420605386)
,p_event_id=>wwv_flow_imp.id(13733868761769605372)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-2'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LOSS_EVENT'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733869950201605384)
,p_event_id=>wwv_flow_imp.id(13733868761769605372)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-3'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LOSS_EVENT_REVIEW_1'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13733870441063605389)
,p_event_id=>wwv_flow_imp.id(13733868761769605372)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show-4'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P46_INHERENT_LOSS_EVENT_REVIEW'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904096844208874666)
,p_process_sequence=>170
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'Create,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>99169682622349890497
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112977047895830610737)
,p_process_sequence=>70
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
'WHERE ID = :P46_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>99242633673971626568
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904099630477874670)
,p_process_sequence=>130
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
,p_internal_uid=>99169685408618890501
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112976125301198606757)
,p_process_sequence=>50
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
'WHERE ID = :P46_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>99241711079339622588
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112976141562378608733)
,p_process_sequence=>60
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
'WHERE ID = :P46_ID',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>99241727340519624564
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904100120833874670)
,p_process_sequence=>140
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'GET STATUS'
,p_static_id=>'get-status'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT STATUS ',
'INTO :P46_STATUS',
'FROM XTD_PRTDV_STATUS',
'WHERE 1=1 ',
'AND STATUS = ''ON REVISION'';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>99169685898974890501
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(114690051301302850991)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(208598883476468439797)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form KPI'
,p_static_id=>'initialize-form-kpi'
,p_internal_uid=>100955637079443866822
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904099285578874669)
,p_process_sequence=>90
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
'AND p.ID = :P46_ID',
'  AND NOT EXISTS (',
'    SELECT 1',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW q',
'    WHERE q.ID = p.ID',
')',
';'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>99169685063719890500
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904097692084874667)
,p_process_sequence=>100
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
,p_internal_uid=>99169683470225890498
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904098081047874667)
,p_process_sequence=>110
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
'    WHERE p.ID = :P46_ID',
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
,p_internal_uid=>99169683859188890498
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904098488816874668)
,p_process_sequence=>120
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
'    WHERE ID = :P46_ID;',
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
'            WHERE p.ID = :P46_ID)',
'        WHERE q.ID = :P46_ID;',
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
'        WHERE p.ID = :P46_ID;',
'    END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>99169684266957890499
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904098919204874669)
,p_process_sequence=>150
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
'            WHERE p.ID = :P46_ID',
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
,p_internal_uid=>99169684697345890500
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904094243979874657)
,p_process_sequence=>160
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(208598883476468439797)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form KPI'
,p_static_id=>'process-form-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>99169680022120890488
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112975905921382113404)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Expected Overall Value_1'
,p_static_id=>'set-expected-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P46_EXPECTED_RISK_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P46_EXPECTED_RISK_IMPACT',
'--     and likelihood = :P46_EXPECTED_RISK_LIKELIHOOD;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P46_EXPECTED_RISK_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P46_EXPECTED_RISK_IMPACT',
'       and likelihood = :P46_EXPECTED_RISK_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P46_EXPECTED_RISK_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_internal_uid=>99241491699523129235
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112975349476989597901)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Inherent Overall Value_1'
,p_static_id=>'set-inherent-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P46_INHERENT_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P46_INHERENT_IMPACT',
'--     and likelihood = :P46_INHERENT_LIKELIHOOD',
'--     ;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P46_INHERENT_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P46_INHERENT_IMPACT',
'       and likelihood = :P46_INHERENT_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P46_INHERENT_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_internal_uid=>99240935255130613732
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112975862338541111606)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Residual Overall Value_1'
,p_static_id=>'set-residual-overall-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- begin',
'--     select p.overall',
'--     into :P46_RESIDUAL_OVERALL',
'--     from xtd_prtdv_overall p',
'--     where impact = :P46_RESIDUAL_IMPACT',
'--     and likelihood = :P46_RESIDUAL_LIKELIHOOD;',
'-- end;',
'',
'   begin',
'       select p.overall',
'       into :P46_RESIDUAL_OVERALL',
'       from xtd_prtdv_overall p',
'       where impact = :P46_RESIDUAL_IMPACT',
'       and likelihood = :P46_RESIDUAL_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P46_RESIDUAL_OVERALL := null;',
'   end;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_internal_uid=>99241448116682127437
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112975226138543594002)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Risk Accepted'
,p_static_id=>'set-risk-accepted'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'   begin',
'       select p.risk_accepted',
'       into :P46_RISK_ACCEPTED',
'       from xtd_prtdv_overall p',
'       where impact = :P46_RESIDUAL_IMPACT',
'       and likelihood = :P46_RESIDUAL_LIKELIHOOD;',
'   exception',
'       when no_data_found then',
'           :P46_RISK_ACCEPTED := null;',
'   end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil. '
,p_internal_uid=>99240811916684609833
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112904097309489874667)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Value based on Risk/Loss Event/Issue'
,p_static_id=>'set-value-based-on-risk-loss-event-issue'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    select p.risk_id, p.category ',
'    into :P46_RISK_ID, :P46_RISK_CATEGORY ',
'    from xtd_prtdv_categories p',
'    where inherent_loss_event = :P46_INHERENT_LOSS_EVENT',
'    -- and period = ''2025''',
'    and PERIOD = NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    );',
'',
'exception',
'    when no_data_found then',
'        :P46_RISK_ID := null;',
'        :P46_RISK_CATEGORY := null;',
'end;',
''))
,p_process_clob_language=>'PLSQL'
,p_process_error_message=>'Gagal'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Berhasil.'
,p_internal_uid=>99169683087630890498
);
wwv_flow_imp.component_end;
end;
/

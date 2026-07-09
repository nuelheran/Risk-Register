prompt --application/pages/page_00041
begin
--   Manifest
--     PAGE: 00041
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
 p_id=>41
,p_name=>'Risk Owner List Edit'
,p_alias=>'RISK-OWNER-LIST-EDIT'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Owner List Edit'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109485472668337142967)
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
 p_id=>wwv_flow_imp.id(109485449748827142949)
,p_plug_name=>'Risk Library Edit'
,p_static_id=>'risk-library-edit'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       COMPANY,',
'       DIRECTORATE,',
'       DIVISION,',
'       DEPARTMENT,',
'       COMPANY_ID,',
'       DIRECTORATE_ID,',
'       DIVISION_ID',
'  from XTD_PRTDV_DEPTLIST'))
,p_is_editable=>true
,p_edit_operations=>'i:u'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376096479977196343)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109485472668337142967)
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
 p_id=>wwv_flow_imp.id(109376097624640196344)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109485472668337142967)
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
,p_button_condition=>'P41_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376096852367196343)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109485472668337142967)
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
,p_button_condition=>'P41_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376096029314196342)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(109485472668337142967)
,p_button_name=>'Help'
,p_static_id=>'help'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922054159419828)
,p_button_image_alt=>'Help'
,p_button_position=>'CREATE'
,p_button_redirect_url=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::P11_ID:&P11_ID.'
,p_icon_css_classes=>'fa-question-circle-o'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376097233479196343)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109485472668337142967)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P41_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376079457868165369)
,p_name=>'P41_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_item_source_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_prompt=>'<b> Company </b>'
,p_source=>'COMPANY'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select company_name from xtd_prtdv_company',
'order by ID'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_cMaxlength=>4000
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
 p_id=>wwv_flow_imp.id(109376079862763165373)
,p_name=>'P41_COMPANY_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>200
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_item_source_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source=>'COMPANY_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736504823035027347)
,p_name=>'P41_COMPANY_NEW'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736504691177027346)
,p_name=>'P41_COMPANY_OLD'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376079705331165372)
,p_name=>'P41_DEPARTMENT'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_item_source_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_prompt=>'<b> Department </b>'
,p_source=>'DEPARTMENT'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>4000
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
 p_id=>wwv_flow_imp.id(13736506036212027359)
,p_name=>'P41_DEPARTMENT_NEW'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736505847927027358)
,p_name=>'P41_DEPARTMENT_OLD'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376079512586165370)
,p_name=>'P41_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_item_source_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_prompt=>'<b> Directorate </b>'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select directorate from xtd_prtdv_directorate',
'order by ID'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_cMaxlength=>4000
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
 p_id=>wwv_flow_imp.id(109376079943803165374)
,p_name=>'P41_DIRECTORATE_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>210
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_item_source_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source=>'DIRECTORATE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736505235072027351)
,p_name=>'P41_DIRECTORATE_NEW'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736505079112027350)
,p_name=>'P41_DIRECTORATE_OLD'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109376079639358165371)
,p_name=>'P41_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_item_source_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_prompt=>'<b> Division </b>'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select division from xtd_prtdv_division',
'order by ID'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_cMaxlength=>4000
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
 p_id=>wwv_flow_imp.id(109376080004337165375)
,p_name=>'P41_DIVISION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_item_source_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source=>'DIVISION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736505507350027354)
,p_name=>'P41_DIVISION_NEW'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736505418364027353)
,p_name=>'P41_DIVISION_OLD'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109485452919015142974)
,p_name=>'P41_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_item_source_plug_id=>wwv_flow_imp.id(109485449748827142949)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376102383672196348)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109376096479977196343)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376102864534196349)
,p_event_id=>wwv_flow_imp.id(109376102383672196348)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376103285497196349)
,p_name=>'Set Text Color Impact'
,p_static_id=>'set-text-color-impact'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P41_INHERENT_IMPACT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376103758475196349)
,p_event_id=>wwv_flow_imp.id(109376103285497196349)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P41_INHERENT_IMPACT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'function setImpactColor() {',
    '    var impactValue = $v("P41_INHERENT_IMPACT");',
    '    var color = "";',
    '',
    '    switch (impactValue) {',
    '        case ''insignificant'':',
    '            color = ''#4CAF50''; ',
    '            break;',
    '        case ''minor'':',
    '            color = ''#008000''; ',
    '            break;',
    '        case ''moderate'':',
    '            color = ''#FFD700''; ',
    '            break;',
    '        case ''major'':',
    '            color = ''#FFA500''; ',
    '            break;',
    '        case ''catastrophic'':',
    '            color = ''#FF0000'';',
    '            break;',
    '    }',
    '',
    '    ',
    '    $("#P41_INHERENT_IMPACT").css("color", color);',
    '}',
    '',
    '$(document).ready(function(){',
    '    setImpactColor();',
    '    ',
    '    $("#P41_INHERENT_IMPACT").on("change", function(){',
    '        setImpactColor();',
    '    });',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376104177521196350)
,p_name=>'Set Text Color Likelihood'
,p_static_id=>'set-text-color-likelihood'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P41_INHERENT_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376104586926196350)
,p_event_id=>wwv_flow_imp.id(109376104177521196350)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P41_INHERENT_LIKELIHOOD'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'function setImpactColor() {',
    '    var impactValue = $v("P41_INHERENT_LIKELIHOOD");',
    '    var color = "";',
    '    // var selectlist = $x("P41_INHERENT_LIKELIHOOD");',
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
    '    $("#P41_INHERENT_LIKELIHOOD").css("color", color);',
    '}',
    '',
    '// Panggil fungsi setelah halaman dimuat',
    '$(document).ready(function(){',
    '    setImpactColor();',
    '    ',
    '    // Tambahkan event listener untuk perubahan nilai',
    '    $("#P41_INHERENT_LIKELIHOOD").on("change", function(){',
    '        setImpactColor();',
    '    });',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376101398739196348)
,p_name=>'Set Value Risk Accepted'
,p_static_id=>'set-value-risk-accepted'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P41_RESIDUAL_IMPACT,P41_RESIDUAL_LIKELIHOOD'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376101907436196348)
,p_event_id=>wwv_flow_imp.id(109376101398739196348)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P41_RISK_ACCEPTED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'Y',
  'items_to_submit', 'P41_RESIDUAL_IMPACT,P41_RESIDUAL_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.RISK_ACCEPTED from XTD_PRTDV_OVERALL p',
    'where p.IMPACT = :P41_RESIDUAL_IMPACT',
    'and p.LIKELIHOOD = :P41_RESIDUAL_LIKELIHOOD')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376098190777196344)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>37106404201858984
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736504933850027348)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Company Old Value'
,p_static_id=>'company-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT COMPANY',
'    INTO :P41_COMPANY_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P41_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>6525891556718529
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736506555245027365)
,p_process_sequence=>50
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create New Risk Owner'
,p_static_id=>'create-new-risk-owner'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    INSERT INTO XTD_PRTDV_DEPTLIST (COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'    VALUES (:P41_COMPANY, :P41_DIRECTORATE, :P41_DIVISION, :P41_DEPARTMENT, :P41_COMPANY_ID, :P41_DIRECTORATE_ID, :P41_DIVISION_ID);',
'',
'    INSERT INTO XTD_PRTDV_COMPANY (COMPANY_NAME)',
'    VALUES (:P41_COMPANY);',
'',
'    INSERT INTO XTD_PRTDV_DIRECTORATE (DIRECTORATE)',
'    VALUES (:P41_DIRECTORATE);',
'',
'    INSERT INTO XTD_PRTDV_DIVISION (DIVISION)',
'    VALUES (:P41_DIVISION);',
'',
'    INSERT INTO XTD_PRTDV_DEPARTMENT (DEPARTMENT)',
'    VALUES (:P41_DEPARTMENT);',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376097624640196344)
,p_internal_uid=>6527512951718546
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736506167127027361)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Company Value'
,p_static_id=>'delete-company-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.COMPANY = :P41_COMPANY;',
'',
'    DELETE FROM XTD_PRTDV_COMPANY XPC',
'    WHERE XPC.COMPANY_NAME = :P41_COMPANY;',
'',
'    DELETE FROM XTD_PRTDV_DIRECTORATE XPDR',
'    WHERE XPDR.COMPANY = :P41_COMPANY;',
'',
'    DELETE FROM XTD_PRTDV_DIVISION XPDV',
'    WHERE XPDV.COMPANY = :P41_COMPANY;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376096852367196343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>6527124833718542
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736506524650027364)
,p_process_sequence=>40
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Department Value'
,p_static_id=>'delete-department-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.DEPARTMENT = :P41_DEPARTMENT',
'    AND ID = :P41_ID;',
'',
'    DELETE FROM XTD_PRTDV_DEPARTMENT XPDP',
'    WHERE XPDP.DEPARTMENT = :P41_DEPARTMENT',
'    AND ID = :P41_ID;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376096852367196343)
,p_internal_uid=>6527482356718545
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736506284553027362)
,p_process_sequence=>20
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Directorate Value'
,p_static_id=>'delete-directorate-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.DIRECTORATE = :P41_DIRECTORATE;',
'',
'    DELETE FROM XTD_PRTDV_DIRECTORATE XPDR',
'    WHERE XPDR.DIRECTORATE = :P41_DIRECTORATE;',
'',
'    DELETE FROM XTD_PRTDV_DIVISION XPDV',
'    WHERE XPDV.DIRECTORATE = :P41_DIRECTORATE;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376096852367196343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>6527242259718543
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736506392242027363)
,p_process_sequence=>30
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Division Value'
,p_static_id=>'delete-division-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_DEPTLIST XPDL',
'    WHERE XPDL.DIVISION = :P41_DIVISION;',
'',
'    DELETE FROM XTD_PRTDV_DIVISION XPDV',
'    WHERE XPDV.DIVISION = :P41_DIVISION;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376096852367196343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>6527349948718544
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736506064604027360)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Department Old Value'
,p_static_id=>'department-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT DEPARTMENT',
'    INTO :P41_DEPARTMENT_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P41_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>6527022310718541
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736504947461027349)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Directorate Old Value'
,p_static_id=>'directorate-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT DIRECTORATE',
'    INTO :P41_DIRECTORATE_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P41_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>6525905167718530
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736505577926027355)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Division Old Value'
,p_static_id=>'division-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT DIVISION',
'    INTO :P41_DIVISION_OLD',
'    FROM XTD_PRTDV_DEPTLIST',
'    WHERE ID = :P41_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>6526535632718536
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376094891436196341)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109485449748827142949)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Dept Kpi'
,p_static_id=>'initialize-form-dept-kpi'
,p_internal_uid=>37103104860858981
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13743316522255850671)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109485449748827142949)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process Form '
,p_static_id=>'process-form'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376097233479196343)
,p_internal_uid=>17772659528217202
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736504624865027345)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Company New Value'
,p_static_id=>'update-company-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_company_id XTD_PRTDV_COMPANY.ID%TYPE;',
'BEGIN',
'    :P41_COMPANY_NEW := :P41_COMPANY;',
'',
'    -- Cek apakah COMPANY sudah ada di XTD_PRTDV_COMPANY',
'    BEGIN',
'        SELECT ID INTO v_company_id',
'        FROM XTD_PRTDV_COMPANY',
'        WHERE COMPANY_NAME = :P41_COMPANY_NEW;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            -- Jika COMPANY tidak ditemukan, tambahkan ke XTD_PRTDV_COMPANY',
'            INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'            VALUES ((SELECT COALESCE(MAX(ID), 0) + 1 FROM XTD_PRTDV_COMPANY), :P41_COMPANY_NEW);',
'    END;',
'',
'    -- Update XTD_PRTDV_DEPTLIST untuk COMPANY',
'    UPDATE XTD_PRTDV_DEPTLIST',
'    SET COMPANY = :P41_COMPANY_NEW',
'    WHERE COMPANY = :P41_COMPANY_OLD;',
'',
'    -- Update XTD_PRTDV_COMPANY hanya jika COMPANY_ID cocok dengan yang lama',
'    UPDATE XTD_PRTDV_COMPANY',
'    SET COMPANY_NAME = :P41_COMPANY_NEW',
'    WHERE COMPANY_NAME = :P41_COMPANY_OLD',
'    AND ID = v_company_id;',
'',
'    -- Update XTD_PRTDV_DIRECTORATE hanya jika COMPANY_ID cocok dengan yang lama',
'    UPDATE XTD_PRTDV_DIRECTORATE',
'    SET COMPANY = :P41_COMPANY_NEW',
'    WHERE COMPANY = :P41_COMPANY_OLD',
'    AND (SELECT ID FROM XTD_PRTDV_COMPANY WHERE COMPANY_NAME = :P41_COMPANY_OLD) = v_company_id;',
'',
'    -- Update XTD_PRTDV_DIVISION hanya jika COMPANY_ID cocok dengan yang lama',
'    UPDATE XTD_PRTDV_DIVISION',
'    SET COMPANY = :P41_COMPANY_NEW',
'    WHERE COMPANY = :P41_COMPANY_OLD',
'    AND (SELECT ID FROM XTD_PRTDV_COMPANY WHERE COMPANY_NAME = :P41_COMPANY_OLD) = v_company_id;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376097233479196343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>6525582571718526
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736505796897027357)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Department New Value'
,p_static_id=>'update-department-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P41_DEPARTMENT_NEW := :P41_DEPARTMENT;',
'',
'    -- UPDATE XTD_PRTDV_DEPTLIST',
'    -- SET DEPARTMENT = :P41_DEPARTMENT_NEW',
'    -- WHERE DEPARTMENT = :P41_DEPARTMENT_OLD',
'    -- AND ID = :P41_ID;',
'    ',
'    UPDATE XTD_PRTDV_DEPARTMENT',
'    SET DEPARTMENT = :P41_DEPARTMENT_NEW',
'    WHERE DEPARTMENT = :P41_DEPARTMENT_OLD',
'    AND DIVISION_ID = :P41_DIVISION_ID',
'    AND DIRECTORATE_ID = :P41_DIRECTORATE_ID',
'    AND COMPANY_ID = :P41_COMPANY_ID;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376097233479196343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>6526754603718538
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736505247076027352)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Directorate New Value'
,p_static_id=>'update-directorate-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_directorate_id XTD_PRTDV_DIRECTORATE.ID%TYPE;',
'BEGIN',
'    :P41_DIRECTORATE_NEW := :P41_DIRECTORATE;',
'',
'    -- Cek apakah DIRECTORATE sudah ada di XTD_PRTDV_DIRECTORATE',
'    BEGIN',
'        SELECT ID INTO v_directorate_id',
'        FROM XTD_PRTDV_DIRECTORATE',
'        WHERE DIRECTORATE = :P41_DIRECTORATE_NEW;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            -- Jika DIRECTORATE tidak ditemukan, tambahkan ke XTD_PRTDV_DIRECTORATE',
'            INSERT INTO XTD_PRTDV_DIRECTORATE (ID, DIRECTORATE)',
'            VALUES ((SELECT COALESCE(MAX(ID), 0) + 1 FROM XTD_PRTDV_DIRECTORATE), :P41_DIRECTORATE_NEW);',
'            SELECT ID INTO v_directorate_id',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE DIRECTORATE = :P41_DIRECTORATE_NEW;',
'    END;',
'',
'    -- Update XTD_PRTDV_DEPTLIST untuk DIRECTORATE',
'    UPDATE XTD_PRTDV_DEPTLIST',
'    SET DIRECTORATE = :P41_DIRECTORATE_NEW',
'    WHERE DIRECTORATE = :P41_DIRECTORATE_OLD',
'    AND (SELECT ID FROM XTD_PRTDV_DIRECTORATE WHERE DIRECTORATE = :P41_DIRECTORATE_OLD) = v_directorate_id;',
'',
'    -- Update XTD_PRTDV_DIRECTORATE hanya jika DIRECTORATE_ID cocok dengan yang lama',
'    UPDATE XTD_PRTDV_DIRECTORATE',
'    SET DIRECTORATE = :P41_DIRECTORATE_NEW',
'    WHERE DIRECTORATE = :P41_DIRECTORATE_OLD',
'    AND ID = v_directorate_id;',
'',
'    -- Update XTD_PRTDV_DIVISION hanya jika DIRECTORATE_ID cocok dengan yang lama',
'    UPDATE XTD_PRTDV_DIVISION',
'    SET DIRECTORATE = :P41_DIRECTORATE_NEW',
'    WHERE DIRECTORATE = :P41_DIRECTORATE_OLD',
'    AND (SELECT ID FROM XTD_PRTDV_DIRECTORATE WHERE DIRECTORATE = :P41_DIRECTORATE_OLD) = v_directorate_id;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376097233479196343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>6526204782718533
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736505661104027356)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Division New Value'
,p_static_id=>'update-division-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_division_id XTD_PRTDV_DIVISION.ID%TYPE;',
'BEGIN',
'    :P41_DIVISION_NEW := :P41_DIVISION;',
'',
'    -- Cek apakah DIVISION sudah ada di XTD_PRTDV_DIVISION',
'    SELECT ID INTO v_division_id',
'    FROM XTD_PRTDV_DIVISION',
'    WHERE DIVISION = :P41_DIVISION_NEW;',
'',
'    -- Jika DIVISION tidak ditemukan, tambahkan ke XTD_PRTDV_DIVISION',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            INSERT INTO XTD_PRTDV_DIVISION (ID, DIVISION)',
'            VALUES ((SELECT COALESCE(MAX(ID), 0) + 1 FROM XTD_PRTDV_DIVISION), :P41_DIVISION_NEW);',
'    ',
'    -- -- Update XTD_PRTDV_DEPTLIST',
'    -- UPDATE XTD_PRTDV_DEPTLIST',
'    -- SET DIVISION = :P41_DIVISION_NEW',
'    -- WHERE DIVISION = :P41_DIVISION_OLD',
'    -- AND DEPARTMENT = :P41_DEPARTMENT_OLD;',
'',
'    -- Update XTD_PRTDV_DIVISION',
'    UPDATE XTD_PRTDV_DIVISION',
'    SET DIVISION = :P41_DIVISION_NEW',
'    WHERE DIVISION = :P41_DIVISION_OLD',
'    AND ID = v_division_id;',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376097233479196343)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>6526618810718537
);
wwv_flow_imp.component_end;
end;
/

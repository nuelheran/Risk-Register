prompt --application/pages/page_00040
begin
--   Manifest
--     PAGE: 00040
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
 p_id=>40
,p_name=>'Risk Library Edit'
,p_alias=>'RISK-LIBRARY-EDIT'
,p_page_mode=>'MODAL'
,p_step_title=>'Risk Library Edit'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109448372577920283990)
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
 p_id=>wwv_flow_imp.id(109448349658410283972)
,p_plug_name=>'Risk Library '
,p_static_id=>'risk-library'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       RISK_ID,',
'       CATEGORY,',
'       INHERENT_LOSS_EVENT,',
'       PERIOD,',
'       FRAUD_FLAG',
'  from XTD_PRTDV_CATEGORIES'))
,p_is_editable=>true
,p_edit_operations=>'i:u'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376053836458756001)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109448372577920283990)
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
 p_id=>wwv_flow_imp.id(109376055067695756002)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109448372577920283990)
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
,p_button_condition=>'P40_RISK_LIBRARY_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376054262412756001)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109448372577920283990)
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
,p_button_condition=>'P40_RISK_LIBRARY_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109376053472417756000)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(109448372577920283990)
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
 p_id=>wwv_flow_imp.id(109376054590380756002)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109448372577920283990)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P40_RISK_LIBRARY_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(13813699992850197985)
,p_branch_name=>'Go to Page 16 (Risk Library)'
,p_branch_action=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.:RP,::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_branch_condition_type=>'REQUEST_IN_CONDITION'
,p_branch_condition=>'CREATE,SAVE,DELETE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109375983142404532669)
,p_name=>'P40_CATEGORY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>280
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_prompt=>'<b> Category </b>'
,p_source=>'CATEGORY'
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
 p_id=>wwv_flow_imp.id(13739031496167292576)
,p_name=>'P40_CATEGORY_NEW'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>320
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source=>'CATEGORY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13739031459948292575)
,p_name=>'P40_CATEGORY_OLD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>300
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source=>'CATEGORY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812725675247450116)
,p_name=>'P40_FRAUD_FLAG'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>370
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_prompt=>'<b> Fraud? </b>'
,p_source=>'FRAUD_FLAG'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Yes'' as d, ''Y'' as r FROM DUAL',
'UNION ALL',
'SELECT ''No'' as d, ''N'' as r FROM DUAL'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'Don''t know yet'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812898541714147571)
,p_name=>'P40_FRAUD_FLAG_NEW'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>390
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source=>'CATEGORY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812898461148147570)
,p_name=>'P40_FRAUD_FLAG_OLD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>380
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source=>'CATEGORY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109448352288408283995)
,p_name=>'P40_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109406276977734067802)
,p_name=>'P40_INHERENT_LOSS_EVENT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>250
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_prompt=>'<b> Risk/Loss Event/Issue </b>'
,p_source=>'INHERENT_LOSS_EVENT'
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
 p_id=>wwv_flow_imp.id(13739031306379292574)
,p_name=>'P40_INHERENT_LOSS_EVENT_NEW'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>270
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13739031162830292573)
,p_name=>'P40_INHERENT_LOSS_EVENT_OLD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>260
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source=>'INHERENT_LOSS_EVENT'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13813699389901197979)
,p_name=>'P40_PERIOD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>340
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_prompt=>'<b> Period </b>'
,p_source=>'PERIOD'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>255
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
 p_id=>wwv_flow_imp.id(13813699745078197982)
,p_name=>'P40_PERIOD_NEW'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>360
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source=>'CATEGORY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13813699661733197981)
,p_name=>'P40_PERIOD_OLD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>350
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source=>'CATEGORY'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109449137272560727398)
,p_name=>'P40_RISK_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>220
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_item_source_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_prompt=>'<b> Risk ID </b>'
,p_source=>'RISK_ID'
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
 p_id=>wwv_flow_imp.id(13739031118836292572)
,p_name=>'P40_RISK_ID_NEW'
,p_item_sequence=>240
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13739031046288292571)
,p_name=>'P40_RISK_ID_OLD'
,p_item_sequence=>230
,p_item_plug_id=>wwv_flow_imp.id(109448349658410283972)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13813699236941197977)
,p_name=>'P40_RISK_LIBRARY_ID'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376059730547756014)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(109376053836458756001)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376060207968756015)
,p_event_id=>wwv_flow_imp.id(109376059730547756014)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376060685289756015)
,p_name=>'Set Text Color Impact'
,p_static_id=>'set-text-color-impact'
,p_event_sequence=>40
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P40_INHERENT_IMPACT'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376061183153756016)
,p_event_id=>wwv_flow_imp.id(109376060685289756015)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P40_INHERENT_IMPACT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'function setImpactColor() {',
    '    var impactValue = $v("P40_INHERENT_IMPACT");',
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
    '    $("#P40_INHERENT_IMPACT").css("color", color);',
    '}',
    '',
    '$(document).ready(function(){',
    '    setImpactColor();',
    '    ',
    '    $("#P40_INHERENT_IMPACT").on("change", function(){',
    '        setImpactColor();',
    '    });',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376061492273756016)
,p_name=>'Set Text Color Likelihood'
,p_static_id=>'set-text-color-likelihood'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P40_INHERENT_LIKELIHOOD'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376062049128756016)
,p_event_id=>wwv_flow_imp.id(109376061492273756016)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P40_INHERENT_LIKELIHOOD'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'function setImpactColor() {',
    '    var impactValue = $v("P40_INHERENT_LIKELIHOOD");',
    '    var color = "";',
    '    // var selectlist = $x("P40_INHERENT_LIKELIHOOD");',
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
    '    $("#P40_INHERENT_LIKELIHOOD").css("color", color);',
    '}',
    '',
    '// Panggil fungsi setelah halaman dimuat',
    '$(document).ready(function(){',
    '    setImpactColor();',
    '    ',
    '    // Tambahkan event listener untuk perubahan nilai',
    '    $("#P40_INHERENT_LIKELIHOOD").on("change", function(){',
    '        setImpactColor();',
    '    });',
    '});',
    '')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376058858826756012)
,p_name=>'Set Value Risk Accepted'
,p_static_id=>'set-value-risk-accepted'
,p_event_sequence=>50
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P40_RESIDUAL_IMPACT,P40_RESIDUAL_LIKELIHOOD'
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376059288969756014)
,p_event_id=>wwv_flow_imp.id(109376058858826756012)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P40_RISK_ACCEPTED'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P40_RESIDUAL_IMPACT,P40_RESIDUAL_LIKELIHOOD',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'select p.RISK_ACCEPTED from XTD_PRTDV_OVERALL p',
    'where p.IMPACT = :P40_RESIDUAL_IMPACT',
    'and p.LIKELIHOOD = :P40_RESIDUAL_LIKELIHOOD')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376055625222756010)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>37063838647418650
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13737152878107585091)
,p_process_sequence=>20
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create New Risk ID, Risk/Loss Event, Category'
,p_static_id=>'create-new-risk-id-risk-loss-event-category'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_library_id NUMBER;',
'',
'BEGIN',
'    SELECT NVL(MAX(ID), 0) + 1',
'    INTO v_library_id',
'    FROM XTD_PRTDV_CATEGORIES;',
'',
'    -- INSERT INTO XTD_PRTDV_CATEGORIES (ID, INHERENT_LOSS_EVENT, RISK_ID, CATEGORY, PERIOD)',
'    -- VALUES (v_library_id, :P40_INHERENT_LOSS_EVENT, :P40_RISK_ID, :P40_CATEGORY, ''2025'');',
'',
'    INSERT INTO XTD_PRTDV_CATEGORIES (ID, INHERENT_LOSS_EVENT, RISK_ID, CATEGORY, PERIOD)',
'    VALUES (v_library_id, :P40_INHERENT_LOSS_EVENT, :P40_RISK_ID, :P40_CATEGORY, NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    ));',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376055067695756002)
,p_internal_uid=>7173835814276272
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13737154430631629507)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Delete Risk ID, Risk/Loss Event, Category Value'
,p_static_id=>'delete-risk-id-risk-loss-event-category-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    DELETE FROM XTD_PRTDV_CATEGORIES XPDC',
'    WHERE XPDC.ID = :P40_ID',
'    AND XPDC.INHERENT_LOSS_EVENT = :P40_INHERENT_LOSS_EVENT',
'    AND XPDC.RISK_ID = :P40_RISK_ID',
'    AND XPDC.CATEGORY = :P40_CATEGORY',
'    -- AND XPDC.PERIOD = ''2025''',
'    AND XPDC.PERIOD = NVL(',
'        (SELECT MAX(XPDC.PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE XPDC.PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    );',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376054262412756001)
,p_internal_uid=>7175388338320688
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376052324287755998)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(109448349658410283972)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Dept Kpi'
,p_static_id=>'initialize-form-dept-kpi'
,p_internal_uid=>37060537712418638
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109376052746100755999)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(109448349658410283972)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Dept Kpi'
,p_static_id=>'process-form-dept-kpi'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>37060959525418639
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13739031693455292578)
,p_process_sequence=>50
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Category Old Value'
,p_static_id=>'set-category-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT CATEGORY',
'    INTO :P40_CATEGORY_OLD',
'    FROM XTD_PRTDV_CATEGORIES',
'    WHERE ID = :P40_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>13487830727659109
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13812898568209147572)
,p_process_sequence=>70
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Fraud Flag Old Value'
,p_static_id=>'set-fraud-flag-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT FRAUD_FLAG',
'    INTO :P40_FRAUD_FLAG_OLD',
'    FROM XTD_PRTDV_CATEGORIES',
'    WHERE ID = :P40_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>87354705481514103
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13813699356827197978)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set P40_RISK_LIBRARY_ID'
,p_static_id=>'set-p40-risk-library-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'SELECT ID, ID',
'INTO :P40_RISK_LIBRARY_ID, :P40_ID',
'FROM XTD_PRTDV_CATEGORIES',
'WHERE ID = :P40_RISK_LIBRARY_ID;',
'',
'EXCEPTION ',
'    WHEN NO_DATA_FOUND THEN NULL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>88155494099564509
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13813699818500197983)
,p_process_sequence=>60
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Period Old Value'
,p_static_id=>'set-period-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT CATEGORY',
'    INTO :P40_CATEGORY_OLD',
'    FROM XTD_PRTDV_CATEGORIES',
'    WHERE ID = :P40_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>88155955772564514
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13740230383693921759)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Risk ID Old Value'
,p_static_id=>'set-risk-id-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT RISK_ID',
'    INTO :P40_RISK_ID_OLD',
'    FROM XTD_PRTDV_CATEGORIES',
'    WHERE ID = :P40_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>14686520966288290
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13739031626522292577)
,p_process_sequence=>40
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Risk/Loss Event Old Value'
,p_static_id=>'set-risk-loss-event-old-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT INHERENT_LOSS_EVENT',
'    INTO :P40_INHERENT_LOSS_EVENT_OLD',
'    FROM XTD_PRTDV_CATEGORIES',
'    WHERE ID = :P40_ID;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>13487763794659108
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13739031950710292580)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Category New Value'
,p_static_id=>'update-category-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P40_CATEGORY_NEW := :P40_CATEGORY;',
'',
'    UPDATE XTD_PRTDV_CATEGORIES',
'    SET CATEGORY = :P40_CATEGORY_NEW',
'    WHERE CATEGORY = :P40_CATEGORY_OLD',
'    -- AND PERIOD = ''2025''',
'    AND PERIOD = NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    )',
'    AND ID = :P40_ID;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376054590380756002)
,p_internal_uid=>13488087982659111
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13812725971512450119)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Fraud Flag New Value'
,p_static_id=>'update-fraud-flag-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P40_FRAUD_FLAG_NEW := :P40_FRAUD_FLAG;',
'',
'    UPDATE XTD_PRTDV_CATEGORIES',
'    SET FRAUD_FLAG = :P40_FRAUD_FLAG_NEW',
'    WHERE ',
'    ID = :P40_ID',
'    -- FRAUD_FLAG = :P40_FRAUD_FLAG_OLD',
'    -- AND PERIOD = ''2025''',
'',
'    AND PERIOD = NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    )',
'    AND ID = :P40_ID;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376054590380756002)
,p_internal_uid=>87182108784816650
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13740232062473982049)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Risk ID New Value'
,p_static_id=>'update-risk-id-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P40_RISK_ID_NEW := :P40_RISK_ID;',
'',
'    UPDATE XTD_PRTDV_CATEGORIES',
'    SET RISK_ID = :P40_RISK_ID_NEW',
'    WHERE RISK_ID = :P40_RISK_ID_OLD',
'    -- AND PERIOD = ''2025''',
'    AND PERIOD = NVL(',
'        (SELECT MAX(PERIOD) ',
'         FROM XTD_PRTDV_CATEGORIES ',
'         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'        EXTRACT(YEAR FROM SYSDATE) - 1',
'    )',
'    AND ID = :P40_ID;',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376054590380756002)
,p_internal_uid=>14688199746348580
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13739031853026292579)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update Risk/Loss Event New Value'
,p_static_id=>'update-risk-loss-event-new-value'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P40_INHERENT_LOSS_EVENT_NEW := :P40_INHERENT_LOSS_EVENT;',
'',
'    UPDATE XTD_PRTDV_CATEGORIES',
'    SET INHERENT_LOSS_EVENT = :P40_INHERENT_LOSS_EVENT_NEW',
'    WHERE INHERENT_LOSS_EVENT = :P40_INHERENT_LOSS_EVENT_OLD',
'    -- AND PERIOD = NVL(',
'    --     (SELECT MAX(PERIOD) ',
'    --      FROM XTD_PRTDV_CATEGORIES ',
'    --      WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'    --     EXTRACT(YEAR FROM SYSDATE) - 1',
'    -- )',
'    AND PERIOD = :P40_PERIOD',
'    AND ID = :P40_ID;',
'    ',
'    -- Success message',
'    IF SQL%ROWCOUNT > 0 THEN',
'        APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := ''Inherent Loss Event telah diubah dari "'' ',
'                                                    || :P40_INHERENT_LOSS_EVENT_OLD ',
'                                                    || ''" menjadi "'' ',
'                                                    || :P40_INHERENT_LOSS_EVENT_NEW',
'                                                    || ''"'';',
'        COMMIT;',
'    ELSE',
'        RAISE_APPLICATION_ERROR(-20001, ''Tidak ada data yang diupdate. Pastikan data dengan kriteria tersebut ditemukan.'');',
'    END IF;',
'    ',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        -- Set error message with inline notification',
'        APEX_ERROR.ADD_ERROR(',
'            p_message          => SQLERRM,',
'            p_display_location => APEX_ERROR.C_INLINE_IN_NOTIFICATION',
'        );',
'        ',
'        RAISE;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109376054590380756002)
,p_internal_uid=>13487990298659110
);
wwv_flow_imp.component_end;
end;
/

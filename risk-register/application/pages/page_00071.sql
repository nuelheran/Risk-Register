prompt --application/pages/page_00071
begin
--   Manifest
--     PAGE: 00071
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
 p_id=>71
,p_name=>'Create New Risk Owner'
,p_alias=>'CREATE-NEW-RISK-OWNER'
,p_page_mode=>'MODAL'
,p_step_title=>'Create New Risk Owner'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(109357746999258419724)
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13736504346076027343)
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
 p_id=>wwv_flow_imp.id(13736503297976027332)
,p_plug_name=>'Create New Risk Owner'
,p_static_id=>'create-new-risk-owner'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>40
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
,p_is_editable=>false
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13737143035449515416)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(13736504346076027343)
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
 p_id=>wwv_flow_imp.id(13736504276526027342)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13736504346076027343)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P71_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736503574178027335)
,p_name=>'P71_COMPANY'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_item_source_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_prompt=>'<b>Company</b>'
,p_source=>'COMPANY'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT COMPANY_NAME FROM XTD_PRTDV_COMPANY',
'ORDER BY ID;'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Please select Company --'
,p_cSize=>30
,p_cMaxlength=>255
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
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
 p_id=>wwv_flow_imp.id(13736504032042027339)
,p_name=>'P71_COMPANY_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_item_source_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_source=>'COMPANY_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736503928818027338)
,p_name=>'P71_DEPARTMENT'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_item_source_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_prompt=>'<b>Department</b>'
,p_source=>'DEPARTMENT'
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
 p_id=>wwv_flow_imp.id(13736503696799027336)
,p_name=>'P71_DIRECTORATE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_item_source_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_prompt=>'<b>Directorate</b>'
,p_source=>'DIRECTORATE'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DIRECTORATE FROM XTD_PRTDV_DIRECTORATE',
'WHERE 1=1',
'-- AND COMPANY_ID = NVL(:P71_COMPANY_ID, COMPANY_ID) ',
'AND (:P71_COMPANY_ID IS NULL OR COMPANY_ID = :P71_COMPANY_ID)',
'ORDER BY ID;'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Please select Directorate --'
,p_lov_cascade_parent_items=>'P71_COMPANY_ID'
,p_ajax_items_to_submit=>'P71_COMPANY_ID'
,p_ajax_optimize_refresh=>'N'
,p_cSize=>30
,p_cMaxlength=>255
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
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
 p_id=>wwv_flow_imp.id(13736504107804027340)
,p_name=>'P71_DIRECTORATE_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_item_source_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_source=>'DIRECTORATE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736503751783027337)
,p_name=>'P71_DIVISION'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_item_source_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_prompt=>'<b>Division</b>'
,p_source=>'DIVISION'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DIVISION ',
'FROM XTD_PRTDV_DIVISION',
'WHERE 1=1',
'-- AND COMPANY_ID = NVL(:P71_COMPANY_ID, COMPANY_ID)',
'AND (:P71_COMPANY_ID IS NULL OR COMPANY_ID = :P71_COMPANY_ID)',
'-- AND DIRECTORATE_ID = NVL(:P71_DIRECTORATE_ID, DIRECTORATE_ID)',
'AND (:P71_DIRECTORATE_ID IS NULL OR DIRECTORATE_ID = :P71_DIRECTORATE_ID)',
'ORDER BY ID;'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Please select Division --'
,p_lov_cascade_parent_items=>'P71_COMPANY_ID,P71_DIRECTORATE_ID'
,p_ajax_optimize_refresh=>'N'
,p_cSize=>30
,p_cMaxlength=>255
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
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
 p_id=>wwv_flow_imp.id(13736504215681027341)
,p_name=>'P71_DIVISION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_item_source_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_source=>'DIVISION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13736503456177027334)
,p_name=>'P71_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_item_source_plug_id=>wwv_flow_imp.id(13736503297976027332)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13737143621881523734)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(13737143035449515416)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13737143976926523736)
,p_event_id=>wwv_flow_imp.id(13737143621881523734)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13788560763389049715)
,p_name=>'Set Value Company ID'
,p_static_id=>'set-value-company-id'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P71_COMPANY'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13788560863378049716)
,p_event_id=>wwv_flow_imp.id(13788560763389049715)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P71_COMPANY_ID'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P71_COMPANY',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT DISTINCT ID',
    'FROM XTD_PRTDV_COMPANY',
    'WHERE 1=1 ',
    'AND COMPANY_NAME = NVL(:P71_COMPANY, COMPANY_NAME);')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13788560968543049717)
,p_name=>'Set Value Directorate ID'
,p_static_id=>'set-value-directorate-id'
,p_event_sequence=>30
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P71_DIRECTORATE'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13788561102202049718)
,p_event_id=>wwv_flow_imp.id(13788560968543049717)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-set-value'
,p_action=>'NATIVE_SET_VALUE'
,p_affected_elements_type=>'ITEM'
,p_affected_elements=>'P71_DIRECTORATE_ID'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'escape_special_characters', 'N',
  'items_to_submit', 'P71_COMPANY,P71_DIRECTORATE',
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT DISTINCT ID',
    'FROM XTD_PRTDV_DIRECTORATE',
    'WHERE 1=1 ',
    'AND COMPANY = NVL(:P71_COMPANY, COMPANY)',
    'AND DIRECTORATE = NVL(:P71_DIRECTORATE, DIRECTORATE);')),
  'suppress_change_event', 'N',
  'type', 'SQL_STATEMENT')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736961320486970673)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>6982278193661854
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13737141555951500338)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create New Risk Owner'
,p_static_id=>'create-new-risk-owner'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BEGIN',
'--     INSERT INTO XTD_PRTDV_DEPTLIST (COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'--     VALUES (:P71_COMPANY, :P71_DIRECTORATE, :P71_DIVISION, :P71_DEPARTMENT, :P71_COMPANY_ID, :P71_DIRECTORATE_ID, :P71_DIVISION_ID);',
'',
'--     INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'--     VALUES (:P71_COMPANY_ID, :P71_COMPANY);',
'',
'--     INSERT INTO XTD_PRTDV_DIRECTORATE (COMPANY_ID, COMPANY, ID, DIRECTORATE)',
'--     VALUES (:P71_COMPANY_ID, :P71_COMPANY, :P71_DIRECTORATE_ID, :P71_DIRECTORATE);',
'',
'--     INSERT INTO XTD_PRTDV_DIVISION (COMPANY_ID, COMPANY, DIRECTORATE_ID, DIRECTORATE, ID, DIVISION)',
'--     VALUES (:P71_COMPANY_ID, :P71_COMPANY, :P71_DIRECTORATE_ID, :P71_DIRECTORATE, :P71_DIVISION_ID, :P71_DIVISION);',
'',
'--     INSERT INTO XTD_PRTDV_DEPARTMENT (ID, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'--     VALUES (:P71_ID, :P71_DEPARTMENT, :P71_COMPANY_ID, :P71_DIRECTORATE_ID, :P71_DIVISION_ID);',
'',
'--     COMMIT;',
'-- END; ',
'',
'DECLARE',
'    v_company_id NUMBER;',
'    v_directorate_id NUMBER;',
'    v_division_id NUMBER;',
'    v_department_id NUMBER;',
'BEGIN',
'    SELECT NVL(MAX(ID), 0) + 1',
'    INTO v_company_id',
'    FROM XTD_PRTDV_COMPANY;',
'',
'    INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'    VALUES (v_company_id, :P71_COMPANY);',
'',
'    SELECT NVL(MAX(ID), 0) + 1',
'    INTO v_directorate_id',
'    FROM XTD_PRTDV_DIRECTORATE;',
'',
'    INSERT INTO XTD_PRTDV_DIRECTORATE (ID, COMPANY_ID, COMPANY, DIRECTORATE)',
'    VALUES (v_directorate_id, v_company_id, :P71_COMPANY, :P71_DIRECTORATE);',
'',
'    SELECT NVL(MAX(ID), 0) + 1',
'    INTO v_division_id',
'    FROM XTD_PRTDV_DIVISION;',
'',
'    INSERT INTO XTD_PRTDV_DIVISION (ID, COMPANY_ID, COMPANY, DIRECTORATE_ID, DIRECTORATE, DIVISION)',
'    VALUES (v_division_id, v_company_id, :P71_COMPANY, v_directorate_id, :P71_DIRECTORATE, :P71_DIVISION);',
'',
'    SELECT NVL(MAX(ID), 0) + 1',
'    INTO v_department_id',
'    FROM XTD_PRTDV_DEPTLIST;',
'',
'    INSERT INTO XTD_PRTDV_DEPTLIST (ID, COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'    VALUES (v_department_id, :P71_COMPANY, :P71_DIRECTORATE, :P71_DIVISION, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'',
'    SELECT NVL(MAX(ID), 0) + 1',
'    INTO v_department_id',
'    FROM XTD_PRTDV_DEPARTMENT;',
'',
'    INSERT INTO XTD_PRTDV_DEPARTMENT (ID, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'    VALUES (v_department_id, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13736504276526027342)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>7162513658191519
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13768023989886181378)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create New Risk Owner_1'
,p_static_id=>'create-new-risk-owner-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_company_id NUMBER;',
'    v_directorate_id NUMBER;',
'    v_division_id NUMBER;',
'    v_department_id NUMBER;',
'    v_company_exists BOOLEAN := FALSE;',
'    v_directorate_exists BOOLEAN := FALSE;',
'    v_division_exists BOOLEAN := FALSE;',
'    v_department_exists BOOLEAN := FALSE;',
'BEGIN',
'    -- Check if COMPANY already exists',
'    BEGIN',
'        SELECT ID INTO v_company_id',
'        FROM XTD_PRTDV_COMPANY',
'        WHERE COMPANY_NAME = :P71_COMPANY;',
'        v_company_exists := TRUE;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            v_company_exists := FALSE;',
'    END;',
'',
'    -- Check if DIRECTORATE already exists',
'    IF v_company_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_directorate_id',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE COMPANY_ID = v_company_id AND DIRECTORATE = :P71_DIRECTORATE;',
'            v_directorate_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_directorate_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DIVISION already exists',
'    IF v_directorate_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_division_id',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE DIRECTORATE_ID = v_directorate_id AND DIVISION = :P71_DIVISION;',
'            v_division_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_division_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DEPARTMENT already exists',
'    IF v_division_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_department_id',
'            FROM XTD_PRTDV_DEPARTMENT',
'            WHERE DIVISION_ID = v_division_id AND DEPARTMENT = :P71_DEPARTMENT;',
'            v_department_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_department_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- If all exist, raise an error',
'    IF v_company_exists AND v_directorate_exists AND v_division_exists AND v_department_exists THEN',
'        raise_application_error(-20001, ''Risk Owner sudah ada terdaftar di database sebelumnya.'');',
'    END IF;',
'',
'    -- Insert COMPANY if it doesn''t exist',
'    IF NOT v_company_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_company_id FROM XTD_PRTDV_COMPANY;',
'        INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'        VALUES (v_company_id, :P71_COMPANY);',
'    END IF;',
'',
'    -- Insert DIRECTORATE if it doesn''t exist',
'    IF NOT v_directorate_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_directorate_id FROM XTD_PRTDV_DIRECTORATE;',
'        INSERT INTO XTD_PRTDV_DIRECTORATE (ID, COMPANY_ID, COMPANY, DIRECTORATE)',
'        VALUES (v_directorate_id, v_company_id, :P71_COMPANY, :P71_DIRECTORATE);',
'    END IF;',
'',
'    -- Insert DIVISION if it doesn''t exist',
'    IF NOT v_division_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_division_id FROM XTD_PRTDV_DIVISION;',
'        INSERT INTO XTD_PRTDV_DIVISION (ID, COMPANY_ID, COMPANY, DIRECTORATE_ID, DIRECTORATE, DIVISION)',
'        VALUES (v_division_id, v_company_id, :P71_COMPANY, v_directorate_id, :P71_DIRECTORATE, :P71_DIVISION);',
'    END IF;',
'',
'    -- Insert DEPARTMENT if it doesn''t exist',
'    IF NOT v_department_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPTLIST;',
'        INSERT INTO XTD_PRTDV_DEPTLIST (ID, COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'        VALUES (v_department_id, :P71_COMPANY, :P71_DIRECTORATE, :P71_DIVISION, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPARTMENT;',
'        INSERT INTO XTD_PRTDV_DEPARTMENT (ID, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'        VALUES (v_department_id, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'    END IF;',
'',
'    COMMIT;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        raise_application_error(-20002, ''An error occurred: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13736504276526027342)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>42480127158547909
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13768024082008181379)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create New Risk Owner_1_1'
,p_static_id=>'create-new-risk-owner-3'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_company_id NUMBER;',
'    v_directorate_id NUMBER;',
'    v_division_id NUMBER;',
'    v_department_id NUMBER;',
'    v_company_exists BOOLEAN := FALSE;',
'    v_directorate_exists BOOLEAN := FALSE;',
'    v_division_exists BOOLEAN := FALSE;',
'    v_department_exists BOOLEAN := FALSE;',
'    v_company_name VARCHAR2(100); ',
'BEGIN',
'    IF UPPER(:P71_COMPANY) = ''HOLDING'' THEN',
'        v_company_name := ''Holding'';',
'    ELSE',
'        v_company_name := :P71_COMPANY;',
'    END IF;',
'',
'    -- Check if COMPANY already exists',
'    BEGIN',
'        SELECT ID INTO v_company_id',
'        FROM XTD_PRTDV_COMPANY',
'        WHERE COMPANY_NAME = v_company_name;',
'        v_company_exists := TRUE;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            v_company_exists := FALSE;',
'    END;',
'',
'    -- If COMPANY is ''Holding'' and already exists, raise an error',
'    IF v_company_name = ''Holding'' AND v_company_exists THEN',
'        raise_application_error(-20001, ''Company "Holding" already exists in the database.'');',
'    END IF;',
'',
'    -- Check if DIRECTORATE already exists',
'    IF v_company_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_directorate_id',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE COMPANY_ID = v_company_id AND DIRECTORATE = :P71_DIRECTORATE;',
'            v_directorate_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_directorate_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DIVISION already exists',
'    IF v_directorate_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_division_id',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE DIRECTORATE_ID = v_directorate_id AND DIVISION = :P71_DIVISION;',
'            v_division_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_division_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DEPARTMENT already exists',
'    IF v_division_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_department_id',
'            FROM XTD_PRTDV_DEPARTMENT',
'            WHERE DIVISION_ID = v_division_id AND DEPARTMENT = :P71_DEPARTMENT;',
'            v_department_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_department_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- If all exist, raise an error',
'    IF v_company_exists AND v_directorate_exists AND v_division_exists AND v_department_exists THEN',
'        raise_application_error(-20002, ''Risk Owner already exists in the database.'');',
'    END IF;',
'',
'    -- Insert COMPANY if it doesn''t exist',
'    IF NOT v_company_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_company_id FROM XTD_PRTDV_COMPANY;',
'        INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'        VALUES (v_company_id, v_company_name);',
'    END IF;',
'',
'    -- Insert DIRECTORATE if it doesn''t exist',
'    IF NOT v_directorate_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_directorate_id FROM XTD_PRTDV_DIRECTORATE;',
'        INSERT INTO XTD_PRTDV_DIRECTORATE (ID, COMPANY_ID, COMPANY, DIRECTORATE)',
'        VALUES (v_directorate_id, v_company_id, v_company_name, :P71_DIRECTORATE);',
'    END IF;',
'',
'    -- Insert DIVISION if it doesn''t exist',
'    IF NOT v_division_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_division_id FROM XTD_PRTDV_DIVISION;',
'        INSERT INTO XTD_PRTDV_DIVISION (ID, COMPANY_ID, COMPANY, DIRECTORATE_ID, DIRECTORATE, DIVISION)',
'        VALUES (v_division_id, v_company_id, v_company_name, v_directorate_id, :P71_DIRECTORATE, :P71_DIVISION);',
'    END IF;',
'',
'    -- Insert DEPARTMENT if it doesn''t exist',
'    IF NOT v_department_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPTLIST;',
'        INSERT INTO XTD_PRTDV_DEPTLIST (ID, COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'        VALUES (v_department_id, v_company_name, :P71_DIRECTORATE, :P71_DIVISION, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPARTMENT;',
'        INSERT INTO XTD_PRTDV_DEPARTMENT (ID, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'        VALUES (v_department_id, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'    END IF;',
'',
'    COMMIT;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        raise_application_error(-20003, ''An error occurred: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13736504276526027342)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>42480219280547910
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13788556614523049673)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create New Risk Owner (251016)'
,p_static_id=>'create-new-risk-owner-4'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_company_id NUMBER;',
'    v_directorate_id NUMBER;',
'    v_division_id NUMBER;',
'    v_department_id NUMBER;',
'    v_company_exists BOOLEAN := FALSE;',
'    v_directorate_exists BOOLEAN := FALSE;',
'    v_division_exists BOOLEAN := FALSE;',
'    v_department_exists BOOLEAN := FALSE;',
'    v_department_in_deptlist_exists BOOLEAN := FALSE;',
'    v_company_name VARCHAR2(100); ',
'BEGIN',
'    IF UPPER(:P71_COMPANY) = ''HOLDING'' THEN',
'        v_company_name := ''Holding'';',
'    ELSE',
'        v_company_name := :P71_COMPANY;',
'    END IF;',
'',
'    -- Check if COMPANY already exists',
'    BEGIN',
'        SELECT ID INTO v_company_id',
'        FROM XTD_PRTDV_COMPANY',
'        WHERE COMPANY_NAME = v_company_name;',
'        v_company_exists := TRUE;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            v_company_exists := FALSE;',
'    END;',
'    ',
'    -- Check if DIRECTORATE already exists',
'    IF v_company_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_directorate_id',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE COMPANY_ID = v_company_id AND DIRECTORATE = :P71_DIRECTORATE;',
'            v_directorate_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_directorate_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DIVISION already exists',
'    IF v_directorate_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_division_id',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE DIRECTORATE_ID = v_directorate_id AND DIVISION = :P71_DIVISION;',
'            v_division_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_division_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DEPARTMENT already exists in XTD_PRTDV_DEPARTMENT',
'    IF v_division_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_department_id',
'            FROM XTD_PRTDV_DEPARTMENT',
'            WHERE DIVISION_ID = v_division_id AND DEPARTMENT = :P71_DEPARTMENT;',
'            v_department_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_department_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DEPARTMENT already exists in XTD_PRTDV_DEPTLIST',
'    IF v_department_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_department_id',
'            FROM XTD_PRTDV_DEPTLIST',
'            WHERE DIVISION_ID = v_division_id AND DEPARTMENT = :P71_DEPARTMENT;',
'            v_department_in_deptlist_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_department_in_deptlist_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    IF v_department_exists AND v_department_in_deptlist_exists THEN',
'        raise_application_error(-20002, ''Department "'' || :P71_DEPARTMENT || ''" already exists in this Division.'');',
'    END IF;',
'',
'    -- Insert COMPANY if it doesn''t exist',
'    IF NOT v_company_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_company_id FROM XTD_PRTDV_COMPANY;',
'        INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'        VALUES (v_company_id, v_company_name);',
'    END IF;',
'',
'    -- Insert DIRECTORATE if it doesn''t exist',
'    IF NOT v_directorate_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_directorate_id FROM XTD_PRTDV_DIRECTORATE;',
'        INSERT INTO XTD_PRTDV_DIRECTORATE (ID, COMPANY_ID, COMPANY, DIRECTORATE)',
'        VALUES (v_directorate_id, v_company_id, v_company_name, :P71_DIRECTORATE);',
'    END IF;',
'',
'    -- Insert DIVISION if it doesn''t exist',
'    IF NOT v_division_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_division_id FROM XTD_PRTDV_DIVISION;',
'        INSERT INTO XTD_PRTDV_DIVISION (ID, COMPANY_ID, COMPANY, DIRECTORATE_ID, DIRECTORATE, DIVISION)',
'        VALUES (v_division_id, v_company_id, v_company_name, v_directorate_id, :P71_DIRECTORATE, :P71_DIVISION);',
'    END IF;',
'',
'    -- Insert DEPARTMENT if it doesn''t exist in both tables',
'    IF NOT v_department_exists OR NOT v_department_in_deptlist_exists THEN',
'        IF NOT v_department_in_deptlist_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPTLIST;',
'            INSERT INTO XTD_PRTDV_DEPTLIST (ID, COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'            VALUES (v_department_id, v_company_name, :P71_DIRECTORATE, :P71_DIVISION, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'        END IF;',
'',
'        IF NOT v_department_exists THEN',
'            SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPARTMENT;',
'            INSERT INTO XTD_PRTDV_DEPARTMENT (ID, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'            VALUES (v_department_id, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'        END IF;',
'    END IF;',
'',
'    COMMIT;',
'    ',
'    -- Success message',
'    APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := ''Department "'' || :P71_DEPARTMENT || ''" has been successfully added.'';',
'    ',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        raise_application_error(-20003, ''An error occurred: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13736504276526027342)
,p_internal_uid=>63012751795416204
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13780153082563869271)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create New Risk Owner (FINAL)'
,p_static_id=>'create-new-risk-owner-final'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_company_id NUMBER;',
'    v_directorate_id NUMBER;',
'    v_division_id NUMBER;',
'    v_department_id NUMBER;',
'    v_company_exists BOOLEAN := FALSE;',
'    v_directorate_exists BOOLEAN := FALSE;',
'    v_division_exists BOOLEAN := FALSE;',
'    v_department_exists BOOLEAN := FALSE;',
'    v_department_in_deptlist_exists BOOLEAN := FALSE;',
'    v_company_name VARCHAR2(100); ',
'BEGIN',
'    IF UPPER(:P71_COMPANY) = ''HOLDING'' THEN',
'        v_company_name := ''Holding'';',
'    ELSE',
'        v_company_name := :P71_COMPANY;',
'    END IF;',
'',
'    -- Check if COMPANY already exists',
'    BEGIN',
'        SELECT ID INTO v_company_id',
'        FROM XTD_PRTDV_COMPANY',
'        WHERE COMPANY_NAME = v_company_name;',
'        v_company_exists := TRUE;',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN',
'            v_company_exists := FALSE;',
'    END;',
'',
'    -- If COMPANY is ''Holding'' and already exists, raise an error',
'    IF v_company_name = ''Holding'' AND v_company_exists THEN',
'        raise_application_error(-20001, ''Company "Holding" already exists in the database.'');',
'    END IF;',
'',
'    -- Check if DIRECTORATE already exists',
'    IF v_company_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_directorate_id',
'            FROM XTD_PRTDV_DIRECTORATE',
'            WHERE COMPANY_ID = v_company_id AND DIRECTORATE = :P71_DIRECTORATE;',
'            v_directorate_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_directorate_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DIVISION already exists',
'    IF v_directorate_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_division_id',
'            FROM XTD_PRTDV_DIVISION',
'            WHERE DIRECTORATE_ID = v_directorate_id AND DIVISION = :P71_DIVISION;',
'            v_division_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_division_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DEPARTMENT already exists in XTD_PRTDV_DEPARTMENT',
'    IF v_division_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_department_id',
'            FROM XTD_PRTDV_DEPARTMENT',
'            WHERE DIVISION_ID = v_division_id AND DEPARTMENT = :P71_DEPARTMENT;',
'            v_department_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_department_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- Check if DEPARTMENT already exists in XTD_PRTDV_DEPTLIST',
'    IF v_department_exists THEN',
'        BEGIN',
'            SELECT ID INTO v_department_id',
'            FROM XTD_PRTDV_DEPTLIST',
'            WHERE DIVISION_ID = v_division_id AND DEPARTMENT = :P71_DEPARTMENT;',
'            v_department_in_deptlist_exists := TRUE;',
'        EXCEPTION',
'            WHEN NO_DATA_FOUND THEN',
'                v_department_in_deptlist_exists := FALSE;',
'        END;',
'    END IF;',
'',
'    -- If all exist, raise an error',
'    IF v_company_exists AND v_directorate_exists AND v_division_exists AND v_department_exists AND v_department_in_deptlist_exists THEN',
'        raise_application_error(-20002, ''Risk Owner already exists in the database.'');',
'    END IF;',
'',
'    -- Insert COMPANY if it doesn''t exist',
'    IF NOT v_company_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_company_id FROM XTD_PRTDV_COMPANY;',
'        INSERT INTO XTD_PRTDV_COMPANY (ID, COMPANY_NAME)',
'        VALUES (v_company_id, v_company_name);',
'    END IF;',
'',
'    -- Insert DIRECTORATE if it doesn''t exist',
'    IF NOT v_directorate_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_directorate_id FROM XTD_PRTDV_DIRECTORATE;',
'        INSERT INTO XTD_PRTDV_DIRECTORATE (ID, COMPANY_ID, COMPANY, DIRECTORATE)',
'        VALUES (v_directorate_id, v_company_id, v_company_name, :P71_DIRECTORATE);',
'    END IF;',
'',
'    -- Insert DIVISION if it doesn''t exist',
'    IF NOT v_division_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_division_id FROM XTD_PRTDV_DIVISION;',
'        INSERT INTO XTD_PRTDV_DIVISION (ID, COMPANY_ID, COMPANY, DIRECTORATE_ID, DIRECTORATE, DIVISION)',
'        VALUES (v_division_id, v_company_id, v_company_name, v_directorate_id, :P71_DIRECTORATE, :P71_DIVISION);',
'    END IF;',
'',
'    -- Insert DEPARTMENT if it doesn''t exist',
'    IF NOT v_department_exists THEN',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPTLIST;',
'        INSERT INTO XTD_PRTDV_DEPTLIST (ID, COMPANY, DIRECTORATE, DIVISION, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'        VALUES (v_department_id, v_company_name, :P71_DIRECTORATE, :P71_DIVISION, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'',
'        SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM XTD_PRTDV_DEPARTMENT;',
'        INSERT INTO XTD_PRTDV_DEPARTMENT (ID, DEPARTMENT, COMPANY_ID, DIRECTORATE_ID, DIVISION_ID)',
'        VALUES (v_department_id, :P71_DEPARTMENT, v_company_id, v_directorate_id, v_division_id);',
'    END IF;',
'',
'    COMMIT;',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        ROLLBACK;',
'        raise_application_error(-20003, ''An error occurred: '' || SQLERRM);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13736504276526027342)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>54609219836235802
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13736503408080027333)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(13736503297976027332)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Create New Risk Owner'
,p_static_id=>'initialize-form-create-new-risk-owner'
,p_internal_uid=>6524365786718514
);
wwv_flow_imp.component_end;
end;
/

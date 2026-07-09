prompt --application/pages/page_00096
begin
--   Manifest
--     PAGE: 00096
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
 p_id=>96
,p_name=>'Download Template Data Load Risk Register 2026'
,p_alias=>'DOWNLOAD-TEMPLATE-DATA-LOAD-RISK-REGISTER-2026'
,p_step_title=>'Download Template Data Load Risk Register 2026'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13813652735889877355)
,p_plug_name=>'Download Template'
,p_static_id=>'download-template'
,p_region_name=>'download_template_risk_register'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357839698895419778)
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       company,',
'       period, ',
'       directorate, ',
'       division, ',
'       risk_owner, ',
'       risk_id,',
'       kpi, ',
'       kpi_activity, ',
'       inherent_risk, ',
'       inherent_loss_event, ',
'       inherent_cause, ',
'       inherent_consequences, ',
'       inherent_opportunity,',
'       risk_category, ',
'       inherent_impact, ',
'       inherent_likelihood, ',
'       inherent_overall, ',
'       inherent_impact_reason, ',
'       inherent_likelihood_reason, ',
'       inherent_existing_control, ',
'       residual_impact, ',
'       residual_likelihood, ',
'       residual_overall,',
'       risk_accepted,',
'       residual_impact_reason,',
'       residual_likelihood_reason,',
'       residual_treatment_plan,',
'       residual_due_date,',
'       residual_treatment_pic,',
'       expected_risk_impact,',
'       expected_risk_likelihood,',
'       expected_risk_overall',
'  from XTD_PRTDV_DEPT_KPI',
'where ID = :P96_ID',
'order by ID ASC;  '))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Download Template'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(13813652891197877356)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_download_filename=>'&P96_FILE_NAME.'
,p_enable_mail_download=>'Y'
,p_internal_uid=>88109028470243887
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13813653222106877360)
,p_db_column_name=>'COMPANY'
,p_display_order=>20
,p_column_identifier=>'D'
,p_column_label=>'COMPANY'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13813653435061877362)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>40
,p_column_identifier=>'F'
,p_column_label=>'DIRECTORATE'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13814920586374836814)
,p_db_column_name=>'DIVISION'
,p_display_order=>50
,p_column_identifier=>'H'
,p_column_label=>'DIVISION'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253725585122593)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>320
,p_column_identifier=>'AI'
,p_column_label=>'EXPECTED RISK IMPACT'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253785094122594)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>330
,p_column_identifier=>'AJ'
,p_column_label=>'EXPECTED RISK LIKELIHOOD'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253895333122595)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>340
,p_column_identifier=>'AK'
,p_column_label=>'EXPECTED RISK OVERALL'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13813652914401877357)
,p_db_column_name=>'ID'
,p_display_order=>10
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774251769138122574)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>130
,p_column_identifier=>'P'
,p_column_label=>'CAUSE'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774251873290122575)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>140
,p_column_identifier=>'Q'
,p_column_label=>'CONSEQUENCES'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774252693788122583)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>220
,p_column_identifier=>'Y'
,p_column_label=>'EXISTING CONTROL'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774252183264122578)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>170
,p_column_identifier=>'T'
,p_column_label=>'INHERENT IMPACT'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774252514252122581)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>200
,p_column_identifier=>'W'
,p_column_label=>'INHERENT IMPACT REASON'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774252291139122579)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>180
,p_column_identifier=>'U'
,p_column_label=>'INHERENT LIKELIHOOD'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774252605714122582)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>210
,p_column_identifier=>'X'
,p_column_label=>'INHERENT LIKELIHOOD REASON'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774251703669122573)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>120
,p_column_identifier=>'O'
,p_column_label=>'RISK/LOSS EVENT/ISSUE'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774251987385122576)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>150
,p_column_identifier=>'R'
,p_column_label=>'OPPORTUNITY'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774252365282122580)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>190
,p_column_identifier=>'V'
,p_column_label=>'INHERENT OVERALL'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774251613867122572)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>110
,p_column_identifier=>'N'
,p_column_label=>'WHAT COULD GO WRONG?'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774251455976122570)
,p_db_column_name=>'KPI'
,p_display_order=>90
,p_column_identifier=>'L'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774251538712122571)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>100
,p_column_identifier=>'M'
,p_column_label=>'ACTIVITY'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774131041183877417)
,p_db_column_name=>'PERIOD'
,p_display_order=>30
,p_column_identifier=>'I'
,p_column_label=>'PERIOD'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253533586122591)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>300
,p_column_identifier=>'AG'
,p_column_label=>'DUE DATE'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774252791962122584)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>230
,p_column_identifier=>'Z'
,p_column_label=>'RESIDUAL IMPACT'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253220038122588)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>270
,p_column_identifier=>'AD'
,p_column_label=>'RESIDUAL IMPACT REASON'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774252912687122585)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>240
,p_column_identifier=>'AA'
,p_column_label=>'RESIDUAL LIKELIHOOD'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253284227122589)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>280
,p_column_identifier=>'AE'
,p_column_label=>'RESIDUAL LIKELIHOOD REASON'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253045339122586)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>250
,p_column_identifier=>'AB'
,p_column_label=>'RESIDUAL OVERALL'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253585958122592)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>310
,p_column_identifier=>'AH'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253367915122590)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>290
,p_column_identifier=>'AF'
,p_column_label=>'TREATMENT PLAN'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774253102435122587)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>260
,p_column_identifier=>'AC'
,p_column_label=>'RISK ACCEPTED'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774252077183122577)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>160
,p_column_identifier=>'S'
,p_column_label=>'RISK CATEGORY'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774131181868877419)
,p_db_column_name=>'RISK_ID'
,p_display_order=>80
,p_column_identifier=>'K'
,p_column_label=>'RISK ID'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13774131131176877418)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>70
,p_column_identifier=>'J'
,p_column_label=>'RISK OWNER'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13814930780502911663)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'406858'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'COMPANY:PERIOD:DIRECTORATE:DIVISION:RISK_OWNER:RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:RISK_CATEGORY:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REA'
||'SON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RI'
||'SK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814924049936836831)
,p_name=>'P96_FILE_NAME'
,p_item_sequence=>60
,p_prompt=>'P96_FILE_NAME'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13814924284327836833)
,p_name=>'P96_ID'
,p_item_sequence=>50
,p_prompt=>'P96_ID'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>wwv_flow_imp.id(109357920213444419827)
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774249067863934130)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get File Name'
,p_static_id=>'get-file-name'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_highest_xxx NUMBER;',
'    v_new_xxx NUMBER;',
'    v_department_id NUMBER;',
'BEGIN',
'    SELECT NVL(MAX(TO_NUMBER(REGEXP_SUBSTR(file_name, ''[0-9]+$''))), 0)',
'    INTO v_highest_xxx',
'    FROM UPLOAD_TRACKING_FILE_NAMES_RISK_REGISTER;',
'',
'    v_new_xxx := v_highest_xxx;',
'',
'    IF v_new_xxx < 0 THEN',
'        v_new_xxx := 0;',
'    END IF;',
'',
'    :P96_FILE_NAME := ''Risk Register Upload Template - '' || LPAD(v_highest_xxx + 1, 3, ''0'');',
'',
'    APEX_UTIL.SET_SESSION_STATE(''P96_FILE_NAME'', ''Risk Register Upload Template - '' || LPAD(v_new_xxx, 3, ''0''));',
'    ',
'',
'    SELECT NVL(MAX(ID), 0) + 1 INTO v_department_id FROM UPLOAD_TRACKING_FILE_NAMES_RISK_REGISTER;',
'    INSERT INTO UPLOAD_TRACKING_FILE_NAMES_RISK_REGISTER (ID, file_name, created_date)',
'    VALUES (v_department_id, :P96_FILE_NAME, sysdate);',
'    ',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RAISE_APPLICATION_ERROR(-20001, ''Terjadi kesalahan: '' || SQLERRM);',
'    ',
'    COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>48705205136300661
);
wwv_flow_imp.component_end;
end;
/

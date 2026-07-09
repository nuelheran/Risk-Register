prompt --application/pages/page_00019
begin
--   Manifest
--     PAGE: 00019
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
 p_id=>19
,p_name=>'Risk Details'
,p_alias=>'RISK-DETAILS1'
,p_step_title=>'Risk Details'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// function openLink(link) {',
'//   if (link) {',
'//     apex.navigation.dialog(link, {',
'//       title: "STATUS",',
'//       height: "auto",',
'//       width: "auto",',
'//       maxWidth: 800,',
'//       modal: true',
'//     });',
'//   }',
'// }',
''))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#R106741886324330118545_heading{',
'    font-weight: bold;',
'}',
'',
'#R106741883473962118516_heading{',
'    font-weight: bold;',
'}',
'',
'#R95636436050911798406_heading{',
'    font-weight: bold;',
'}',
'',
'#Need_Revision_button {',
'    color: #b81313;',
'}',
'',
'#Need_Revision_button:hover {',
'    color: #ffffff;',
'    background-color: #b81313;',
'}',
'',
'button#Sent_for_Revision{',
'    pointer-events: none;',
'    opacity: 0.5;',
'    color: #b81313;',
'}',
'',
'#claim_button:hover {',
'    background-color: green;',
'}',
'button#claimed_button {',
'    pointer-events: none; ',
'    opacity: 0.5; ',
'    color: green;',
'}',
'',
'button#Submitted_for_Approval_button {',
'    pointer-events: none; ',
'    opacity: 0.5; ',
'    color: green;',
'}',
'',
'button#Approved_button {',
'    pointer-events: none; ',
'    opacity: 0.5; ',
'}',
'',
'tr.highlight_row1 {',
'   border: 2px dotted #ffffff;',
'   background-color: #7CFC00;',
'   color: #000000;',
'   font-style: italic;',
'}',
'tr.highlight_row1:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
'',
'tr.highlight_row2 {',
'   border: 2px dotted #ffffff;',
'   background-color: #4CBB17;',
'   color: #000000;',
'   font-style: italic;',
'}',
'tr.highlight_row2:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
'',
'tr.highlight_row3 {',
'   border: 2px dotted #ffffff;',
'   background-color: #FFFF00;',
'   color: #000000;',
'   font-style: italic;',
'}',
'tr.highlight_row3:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
'',
'tr.highlight_row4 {',
'   border: 2px dotted #ffffff;',
'   background-color: #FF0000;',
'   color: #ffffff;',
'   font-style: italic;',
'}',
'tr.highlight_row4:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
' ',
'tr.highlight_row5 {',
'   border: 2px dotted #ffffff;',
'   background-color: #FF0000;',
'   color: #ffffff;',
'   font-style: italic;',
'}',
'tr.highlight_row5:hover {',
'   color: #777777;',
'   font-style: italic;',
'}',
''))
,p_step_template=>wwv_flow_imp.id(13775000895959246085)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(121987237267844668394)
,p_plug_name=>'After Revision'
,p_static_id=>'after-revision'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>130
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_categories AS (',
'    SELECT c.*,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY c.RISK_ID, c.CATEGORY, c.INHERENT_LOSS_EVENT ',
'               ORDER BY c.PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES c',
'    WHERE c.PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'select p.ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       p.RISK_ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.INHERENT_OVERALL_ID,',
'       p.RESIDUAL_OVERALL_ID,',
'       p.EXPECTED_RISK_OVERALL_ID,',
'       p.INHERENT_IMPACT_ID,',
'       p.INHERENT_LIKELIHOOD_ID,',
'       p.STATUS,',
'       p.SOURCE,',
'       p.DEPT_KPI_MASTER_ID,',
'       case ',
'        when p.INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when p.RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when p.EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case',
'        when p.INHERENT_OVERALL = ''Low'' then ''#000000'' ',
'        when p.INHERENT_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''Medium'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case',
'        when p.RESIDUAL_OVERALL = ''Low'' then ''#000000'' ',
'        when p.RESIDUAL_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''Medium'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case',
'        when p.EXPECTED_RISK_OVERALL = ''Low'' then ''#000000'' ',
'        when p.EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color,',
'       -- Column FRAUD_FLAG',
'       CASE ',
'           WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'           ELSE NULL',
'       END AS FRAUD_FLAG',
'  from XTD_PRTDV_DEPT_KPI_AFTER p',
'  left join ranked_categories c ON ',
'      c.RISK_ID = p.RISK_ID',
'      AND c.CATEGORY = p.RISK_CATEGORY',
'      AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'      AND c.rn = 1',
'  where p.id = :P19_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'After Revision'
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
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260408) --',
'',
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
'       PERIOD,',
'       DIVISION,',
'       RISK_OWNER,',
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
'       STATUS,',
'       SOURCE,',
'       DEPT_KPI_MASTER_ID,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case',
'        when INHERENT_OVERALL = ''Low'' then ''#000000'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#000000''',
'        when INHERENT_OVERALL = ''Medium'' then ''#000000''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#000000''',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case',
'        when RESIDUAL_OVERALL = ''Low'' then ''#000000'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#000000'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI_AFTER p',
'  where p.id = :P19_RISK_ID;'))
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(121987237386261668395)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>108252823164402684226
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987237869307668400)
,p_db_column_name=>'COMPANY'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987237789074668399)
,p_db_column_name=>'COMPANY_ID'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Company ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239842890121386)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>420
,p_column_identifier=>'AO'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239808372121385)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>410
,p_column_identifier=>'AN'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238414111668405)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Department Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181936774493897397)
,p_db_column_name=>'DEPT_KPI_MASTER_ID'
,p_display_order=>580
,p_column_identifier=>'BE'
,p_column_label=>'Dept Kpi Master Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238042645668402)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987237951957668401)
,p_db_column_name=>'DIRECTORATE_ID'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Directorate Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238272849668404)
,p_db_column_name=>'DIVISION'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238141096668403)
,p_db_column_name=>'DIVISION_ID'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Division Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997240373375121391)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>470
,p_column_identifier=>'AT'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997240676182121394)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>500
,p_column_identifier=>'AW'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239498365121382)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>380
,p_column_identifier=>'AK'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239611657121383)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>390
,p_column_identifier=>'AL'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239685905121384)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>400
,p_column_identifier=>'AM'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color:#EXPECTED_RISK_BG_COLOR#; text-align: center; color:#EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181936311642897392)
,p_db_column_name=>'EXPECTED_RISK_OVERALL_ID'
,p_display_order=>530
,p_column_identifier=>'AZ'
,p_column_label=>'Expected Risk Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13813698972784197975)
,p_db_column_name=>'FRAUD_FLAG'
,p_display_order=>220
,p_column_identifier=>'BF'
,p_column_label=>'Fraud Risk'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987237560722668397)
,p_db_column_name=>'ID'
,p_display_order=>20
,p_is_primary_key=>'Y'
,p_column_identifier=>'B'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997240142863121389)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>450
,p_column_identifier=>'AR'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987239204205668413)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>180
,p_column_identifier=>'R'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997240456584121392)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>480
,p_column_identifier=>'AU'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987239293158668414)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>190
,p_column_identifier=>'S'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997238485021121372)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>280
,p_column_identifier=>'AA'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987239524829668417)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>230
,p_column_identifier=>'V'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181936397982897393)
,p_db_column_name=>'INHERENT_IMPACT_ID'
,p_display_order=>540
,p_column_identifier=>'BA'
,p_column_label=>'Inherent Impact Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997238282057121370)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>260
,p_column_identifier=>'Y'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987239679837668418)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>240
,p_column_identifier=>'W'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181936500056897394)
,p_db_column_name=>'INHERENT_LIKELIHOOD_ID'
,p_display_order=>550
,p_column_identifier=>'BB'
,p_column_label=>'Inherent Likelihood Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997238420442121371)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>270
,p_column_identifier=>'Z'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987239092899668412)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987239396918668415)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>200
,p_column_identifier=>'T'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987239761258668419)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>250
,p_column_identifier=>'X'
,p_column_label=>'Inherent Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#INHERENT_OVERALL#</div> -->',
'',
'<div style="background-color:#INHERENT_BG_COLOR#; text-align: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</div>',
''))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181936052085897390)
,p_db_column_name=>'INHERENT_OVERALL_ID'
,p_display_order=>510
,p_column_identifier=>'AX'
,p_column_label=>'Inherent Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238957623668411)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>160
,p_column_identifier=>'P'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238815270668409)
,p_db_column_name=>'KPI'
,p_display_order=>140
,p_column_identifier=>'N'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238834423668410)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>150
,p_column_identifier=>'O'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238658506668408)
,p_db_column_name=>'KPI_ID'
,p_display_order=>130
,p_column_identifier=>'M'
,p_column_label=>'KPI ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987237646600668398)
,p_db_column_name=>'PERIOD'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997240272354121390)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>460
,p_column_identifier=>'AS'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997240595026121393)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>490
,p_column_identifier=>'AV'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239226657121380)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>360
,p_column_identifier=>'AI'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997238547145121373)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>290
,p_column_identifier=>'AB'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997238984800121377)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>330
,p_column_identifier=>'AF'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997238660582121374)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>300
,p_column_identifier=>'AC'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239110307121378)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>340
,p_column_identifier=>'AG'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997238726602121375)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>310
,p_column_identifier=>'AD'
,p_column_label=>'Residual Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color: #RESIDUAL_BG_COLOR#; text-align: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181936158968897391)
,p_db_column_name=>'RESIDUAL_OVERALL_ID'
,p_display_order=>520
,p_column_identifier=>'AY'
,p_column_label=>'Residual Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239411058121381)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>370
,p_column_identifier=>'AJ'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239135479121379)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>350
,p_column_identifier=>'AH'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997238856616121376)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>320
,p_column_identifier=>'AE'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987239424459668416)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>210
,p_column_identifier=>'U'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238580478668407)
,p_db_column_name=>'RISK_ID'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121987238487409668406)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181936721389897396)
,p_db_column_name=>'SOURCE'
,p_display_order=>570
,p_column_identifier=>'BD'
,p_column_label=>'Source'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181936577802897395)
,p_db_column_name=>'STATUS'
,p_display_order=>560
,p_column_identifier=>'BC'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997240061129121388)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>440
,p_column_identifier=>'AQ'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997239970701121387)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>430
,p_column_identifier=>'AP'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(121997778005260123459)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1082633638'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:FRAUD_FLAG:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_C'
||'ONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_O'
||'VERALL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109363610719067414288)
,p_plug_name=>'Before Revision'
,p_static_id=>'before-revision'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>100
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_categories AS (',
'    SELECT c.*,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY c.RISK_ID, c.CATEGORY, c.INHERENT_LOSS_EVENT ',
'               ORDER BY c.PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES c',
'    WHERE c.PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'select p.ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       p.RISK_ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.INHERENT_OVERALL_ID,',
'       p.RESIDUAL_OVERALL_ID,',
'       p.EXPECTED_RISK_OVERALL_ID,',
'       p.INHERENT_IMPACT_ID,',
'       p.INHERENT_LIKELIHOOD_ID,',
'       p.STATUS,',
'       p.SOURCE,',
'       p.DEPT_KPI_MASTER_ID,',
'       case ',
'        when p.INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when p.RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when p.EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when p.EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when p.EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case',
'        when p.INHERENT_OVERALL = ''Low'' then ''#000000'' ',
'        when p.INHERENT_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''Medium'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case',
'        when p.RESIDUAL_OVERALL = ''Low'' then ''#000000'' ',
'        when p.RESIDUAL_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''Medium'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case',
'        when p.EXPECTED_RISK_OVERALL = ''Low'' then ''#000000'' ',
'        when p.EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#000000''',
'        when p.EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color,',
'       -- Column FRAUD_FLAG',
'       CASE ',
'           WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'           ELSE NULL',
'       END AS FRAUD_FLAG',
'  from XTD_PRTDV_DEPT_KPI_BEFORE p',
'  left join ranked_categories c ON ',
'      c.RISK_ID = p.RISK_ID',
'      AND c.CATEGORY = p.RISK_CATEGORY',
'      AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'      AND c.rn = 1',
'  where p.id = :P19_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Before Revision'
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
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260408) --',
'',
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
'       PERIOD,',
'       DIVISION,',
'       RISK_OWNER,',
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
'       STATUS,',
'       SOURCE,',
'       DEPT_KPI_MASTER_ID,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case',
'        when INHERENT_OVERALL = ''Low'' then ''#000000'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#000000''',
'        when INHERENT_OVERALL = ''Medium'' then ''#000000''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#000000''',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case',
'        when RESIDUAL_OVERALL = ''Low'' then ''#000000'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#000000'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI_BEFORE p',
'  where p.id = :P19_RISK_ID;'))
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109363610809206414289)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.:RP,:P12_ID:&P19_RISK_ID.'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_condition_type=>'FUNCTION_BODY'
,p_detail_link_cond=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    AND ',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    THEN',
'        IF v_status IN (''OPEN'', ''ON PROGRESS'', ''NEED REVISION'', ''ON REVISION'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_detail_link_cond2=>'PLSQL'
,p_internal_uid=>24619022631076929
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997242671606121414)
,p_db_column_name=>'COMPANY'
,p_display_order=>560
,p_column_identifier=>'AZ'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997243195771121419)
,p_db_column_name=>'COMPANY_ID'
,p_display_order=>600
,p_column_identifier=>'BD'
,p_column_label=>'Company Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611883690414299)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>460
,p_column_identifier=>'J'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611725734414298)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>450
,p_column_identifier=>'I'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934252869897372)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>630
,p_column_identifier=>'BG'
,p_column_label=>'Department Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181935054671897380)
,p_db_column_name=>'DEPT_KPI_MASTER_ID'
,p_display_order=>710
,p_column_identifier=>'BO'
,p_column_label=>'Dept Kpi Master Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997243050719121418)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>590
,p_column_identifier=>'BC'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934101406897370)
,p_db_column_name=>'DIRECTORATE_ID'
,p_display_order=>610
,p_column_identifier=>'BE'
,p_column_label=>'Directorate Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997242749904121415)
,p_db_column_name=>'DIVISION'
,p_display_order=>570
,p_column_identifier=>'BA'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934130703897371)
,p_db_column_name=>'DIVISION_ID'
,p_display_order=>620
,p_column_identifier=>'BF'
,p_column_label=>'Division Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109364935218213457963)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>510
,p_column_identifier=>'AC'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109364935544516457966)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>540
,p_column_identifier=>'AF'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363869092613240081)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>420
,p_column_identifier=>'X'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363869268682240082)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>430
,p_column_identifier=>'Y'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363869362390240083)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>440
,p_column_identifier=>'Z'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color:#EXPECTED_RISK_BG_COLOR#; text-align: center; color:#EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934594960897375)
,p_db_column_name=>'EXPECTED_RISK_OVERALL_ID'
,p_display_order=>660
,p_column_identifier=>'BJ'
,p_column_label=>'Expected Risk Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13813698673904197972)
,p_db_column_name=>'FRAUD_FLAG'
,p_display_order=>260
,p_column_identifier=>'BP'
,p_column_label=>'Fraud Risk'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363610976424414290)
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
 p_id=>wwv_flow_imp.id(109364935039228457961)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>490
,p_column_identifier=>'AA'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109374448642811445182)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>220
,p_column_identifier=>'AU'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109364935293823457964)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>520
,p_column_identifier=>'AD'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109374448774899445183)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>230
,p_column_identifier=>'AV'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611668965414297)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>320
,p_column_identifier=>'H'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611126346414292)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>270
,p_column_identifier=>'C'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934709429897376)
,p_db_column_name=>'INHERENT_IMPACT_ID'
,p_display_order=>670
,p_column_identifier=>'BK'
,p_column_label=>'Inherent Impact Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611460044414295)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>300
,p_column_identifier=>'F'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611255016414293)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>280
,p_column_identifier=>'D'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934746100897377)
,p_db_column_name=>'INHERENT_LIKELIHOOD_ID'
,p_display_order=>680
,p_column_identifier=>'BL'
,p_column_label=>'Inherent Likelihood Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611493191414296)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>310
,p_column_identifier=>'G'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109374448525047445181)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>210
,p_column_identifier=>'AT'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109374448827118445184)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>240
,p_column_identifier=>'AW'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611337143414294)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>290
,p_column_identifier=>'E'
,p_column_label=>'Inherent Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#INHERENT_OVERALL#</div> -->',
'',
'<div style="background-color:#INHERENT_BG_COLOR#; text-align: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</div>',
''))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934357030897373)
,p_db_column_name=>'INHERENT_OVERALL_ID'
,p_display_order=>640
,p_column_identifier=>'BH'
,p_column_label=>'Inherent Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109374448427320445180)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>200
,p_column_identifier=>'AS'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109374448194514445178)
,p_db_column_name=>'KPI'
,p_display_order=>180
,p_column_identifier=>'AQ'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109374448373372445179)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>190
,p_column_identifier=>'AR'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997240823631121396)
,p_db_column_name=>'KPI_ID'
,p_display_order=>550
,p_column_identifier=>'AY'
,p_column_label=>'Kpi Id'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109374447362644445169)
,p_db_column_name=>'PERIOD'
,p_display_order=>70
,p_column_identifier=>'AH'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109364935119483457962)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>500
,p_column_identifier=>'AB'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109364935401916457965)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>530
,p_column_identifier=>'AE'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363867246894240062)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>400
,p_column_identifier=>'W'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363612320832414304)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>330
,p_column_identifier=>'O'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363612729797414308)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>370
,p_column_identifier=>'S'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363612386983414305)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>340
,p_column_identifier=>'P'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363612832374414309)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>380
,p_column_identifier=>'T'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363612541997414306)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>350
,p_column_identifier=>'Q'
,p_column_label=>'Residual Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color: #RESIDUAL_BG_COLOR#; text-align: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934507727897374)
,p_db_column_name=>'RESIDUAL_OVERALL_ID'
,p_display_order=>650
,p_column_identifier=>'BI'
,p_column_label=>'Residual Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363867122133240061)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>410
,p_column_identifier=>'V'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363612941040414310)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>390
,p_column_identifier=>'U'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363612643485414307)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>360
,p_column_identifier=>'R'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109374448981955445185)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>250
,p_column_identifier=>'AX'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611068911414291)
,p_db_column_name=>'RISK_ID'
,p_display_order=>160
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997242848679121416)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>580
,p_column_identifier=>'BB'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934960304897379)
,p_db_column_name=>'SOURCE'
,p_display_order=>700
,p_column_identifier=>'BN'
,p_column_label=>'Source'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122181934905897897378)
,p_db_column_name=>'STATUS'
,p_display_order=>690
,p_column_identifier=>'BM'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363612052901414301)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>480
,p_column_identifier=>'L'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363611970737414300)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>470
,p_column_identifier=>'K'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109363865104914189996)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'248734'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PERIOD:RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:FRAUD_FLAG:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXI'
||'STING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED'
||'_RISK_OVERALL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109392351315337016558)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357861984244419791)
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(109357746248383419721)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>wwv_flow_imp.id(109357924295601419830)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13899440482182611285)
,p_plug_name=>'Buttons Container'
,p_static_id=>'buttons-container'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>5
,p_plug_display_point=>'REGION_POSITION_02'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP Server-side Condition (PL/SQL Function Body):',
'',
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI',
'    WHERE ID = :P51_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => ''MANUEL.NICHOLAS@LIMAMAIL.NET'',',
'                    p_role_static_id  => ''CONTRIBUTOR'')',
'    THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109393193748108838458)
,p_plug_name=>'Expected Risks'
,p_static_id=>'expected-risks'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>160
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.ID,',
'       p.RISK_ID,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'       end color',
'  from XTD_PRTDV_DEPT_KPI p',
'where p.id = :P19_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Expected Risks'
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
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109393193838685838459)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:14:&SESSION.::&DEBUG.:RP,:P14_ID:&P19_RISK_ID.'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>54202052110501099
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109362761069083158202)
,p_db_column_name=>'BG_COLOR'
,p_display_order=>350
,p_column_identifier=>'AG'
,p_column_label=>'Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109362761119075158203)
,p_db_column_name=>'COLOR'
,p_display_order=>360
,p_column_identifier=>'AH'
,p_column_label=>'Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393196848456838489)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>320
,p_column_identifier=>'AD'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393196761128838488)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>310
,p_column_identifier=>'AC'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393196464227838485)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>260
,p_column_identifier=>'Z'
,p_column_label=>'Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393196621348838486)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>270
,p_column_identifier=>'AA'
,p_column_label=>'Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393196661253838487)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>280
,p_column_identifier=>'AB'
,p_column_label=>'Overall'
,p_column_html_expression=>'<div style="background-color:#BG_COLOR#; color:#COLOR#; width: 100%">#EXPECTED_RISK_OVERALL#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393193997297838460)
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
 p_id=>wwv_flow_imp.id(109393194099015838461)
,p_db_column_name=>'RISK_ID'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393197045762838491)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>340
,p_column_identifier=>'AF'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393196984438838490)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>330
,p_column_identifier=>'AE'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109393219699526842298)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'152524'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:RISK_ID:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109393222725815848069)
,p_plug_name=>'Inherent Risks'
,p_static_id=>'inherent-risks'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>90
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- select p.ID,',
'--        p.RISK_ID,',
'--        p.INHERENT_IMPACT,',
'--        p.INHERENT_LIKELIHOOD,',
'--        p.INHERENT_OVERALL,',
'--        p.INHERENT_IMPACT_REASON,',
'--        p.INHERENT_LIKELIHOOD_REASON,',
'--        p.INHERENT_EXISTING_CONTROL,',
'--        p.CREATED_DATE,',
'--        p.CREATED_BY,',
'--        p.UPDATED_DATE,',
'--        p.UPDATED_BY,',
'--        case ',
'--         when INHERENT_OVERALL = ''Low'' then ''highlight_row1'' ',
'--         when INHERENT_OVERALL = ''Low to Medium'' then ''highlight_row2''',
'--         when INHERENT_OVERALL = ''Medium'' then ''#highlight_row3''',
'--         when INHERENT_OVERALL = ''Medium to High'' then ''highlight_row4''',
'--         when INHERENT_OVERALL = ''High'' then ''highlight_row5''',
'--        end css_color,',
'--        case ',
'--         when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'--        end color',
'--   from XTD_PRTDV_DEPT_KPI p',
'--   where p.id = :P19_RISK_ID;',
'',
'select p.ID,',
'       p.RISK_ID,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end bg_color,',
'       case ',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'       end color',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.id = :P19_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Inherent Risks'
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
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109393222738320848070)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.:RP,:P12_ID:&P19_RISK_ID.'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>54230951745510710
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109363608403497414265)
,p_db_column_name=>'BG_COLOR'
,p_display_order=>450
,p_column_identifier=>'AJ'
,p_column_label=>'Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109362760757391158199)
,p_db_column_name=>'COLOR'
,p_display_order=>440
,p_column_identifier=>'AH'
,p_column_label=>'Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393272153953887250)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>400
,p_column_identifier=>'AD'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393272063365887249)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>390
,p_column_identifier=>'AC'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393222918534848071)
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
 p_id=>wwv_flow_imp.id(109393224382122848086)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>260
,p_column_identifier=>'P'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393223840766848081)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>210
,p_column_identifier=>'K'
,p_column_label=>'Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393224221448848084)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>240
,p_column_identifier=>'N'
,p_column_label=>'Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393224000219848082)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>220
,p_column_identifier=>'L'
,p_column_label=>'Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393224228263848085)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>250
,p_column_identifier=>'O'
,p_column_label=>'Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393224089542848083)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>230
,p_column_identifier=>'M'
,p_column_label=>'Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#INHERENT_OVERALL#</div> -->',
'',
'<div style="background-color:#BG_COLOR#">#INHERENT_OVERALL#</div>',
''))
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393222934930848072)
,p_db_column_name=>'RISK_ID'
,p_display_order=>60
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393272380947887252)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>420
,p_column_identifier=>'AF'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393272245121887251)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>410
,p_column_identifier=>'AE'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109393295644951900900)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'153284'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:RISK_ID:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109401725446148264360)
,p_plug_name=>'Region Display Selector'
,p_static_id=>'region-display-selector'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357782921180419746)
,p_plug_display_sequence=>80
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'REGION_POSITION_02'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_region_icons', 'N',
  'include_show_all', 'N',
  'rds_mode', 'STANDARD',
  'remember_selection', 'SESSION')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109393179644781836374)
,p_plug_name=>'Residual Risks'
,p_static_id=>'residual-risks'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>150
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.ID,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'       end color',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.id = :P19_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Residual Risks'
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
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109393179819812836375)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:13:&SESSION.::&DEBUG.:RP,:P13_ID:&P19_RISK_ID.'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>54188033237499015
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109362760810776158200)
,p_db_column_name=>'BG_COLOR'
,p_display_order=>330
,p_column_identifier=>'AG'
,p_column_label=>'Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109362760944000158201)
,p_db_column_name=>'COLOR'
,p_display_order=>340
,p_column_identifier=>'AH'
,p_column_label=>'Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393193480878838455)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>300
,p_column_identifier=>'AD'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393193379668838454)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>290
,p_column_identifier=>'AC'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393179827626836376)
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
 p_id=>wwv_flow_imp.id(109393192916200838449)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>240
,p_column_identifier=>'X'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393181460609836392)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393181905952836396)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>210
,p_column_identifier=>'U'
,p_column_label=>'Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393181550600836393)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>180
,p_column_identifier=>'R'
,p_column_label=>'Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393182013741836397)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>220
,p_column_identifier=>'V'
,p_column_label=>'Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393181713140836394)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>190
,p_column_identifier=>'S'
,p_column_label=>'Overall'
,p_column_html_expression=>'<div style="background-color:#BG_COLOR#; color:#COLOR#; width: 100%">#RESIDUAL_OVERALL#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393192973828838450)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>250
,p_column_identifier=>'Y'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393192748288838448)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>230
,p_column_identifier=>'W'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393181767870836395)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>200
,p_column_identifier=>'T'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393193658486838457)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>320
,p_column_identifier=>'AF'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393193605731838456)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>310
,p_column_identifier=>'AE'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109393219029859842295)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'152518'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109375061066240180990)
,p_plug_name=>'Review by RM'
,p_static_id=>'review-by-rm'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>110
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.ID_1,',
'       p.ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.RISK_ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case ',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI_REVIEW p',
'  where p.id = :P19_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Review by RM'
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
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109375061104458180991)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>36069317882843631
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375061561010180995)
,p_db_column_name=>'COMPANY'
,p_display_order=>50
,p_column_identifier=>'D'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375061438247180994)
,p_db_column_name=>'COMPANY_ID'
,p_display_order=>40
,p_column_identifier=>'C'
,p_column_label=>'Company ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603465440282781)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>410
,p_column_identifier=>'AN'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603317158282780)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>400
,p_column_identifier=>'AM'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375062057965181000)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>100
,p_column_identifier=>'I'
,p_column_label=>'Department Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375061724937180997)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>70
,p_column_identifier=>'F'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375061609517180996)
,p_db_column_name=>'DIRECTORATE_ID'
,p_display_order=>60
,p_column_identifier=>'E'
,p_column_label=>'Directorate Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375061962505180999)
,p_db_column_name=>'DIVISION'
,p_display_order=>90
,p_column_identifier=>'H'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375061802187180998)
,p_db_column_name=>'DIVISION_ID'
,p_display_order=>80
,p_column_identifier=>'G'
,p_column_label=>'Division Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603903976282786)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>460
,p_column_identifier=>'AS'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375604216558282789)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>490
,p_column_identifier=>'AV'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603022478282777)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>370
,p_column_identifier=>'AJ'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603105038282778)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>380
,p_column_identifier=>'AK'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603224652282779)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>390
,p_column_identifier=>'AL'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color:#EXPECTED_RISK_BG_COLOR#; text-align: center; color:#EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375061188628180992)
,p_db_column_name=>'ID'
,p_display_order=>20
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109377115666801262383)
,p_db_column_name=>'ID_1'
,p_display_order=>10
,p_column_identifier=>'AX'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603737570282784)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>440
,p_column_identifier=>'AQ'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375062799910181008)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>180
,p_column_identifier=>'Q'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603989600282787)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>470
,p_column_identifier=>'AT'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375062898848181009)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>190
,p_column_identifier=>'R'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602068570282767)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>270
,p_column_identifier=>'Z'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375601517252282762)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>220
,p_column_identifier=>'U'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375601805697282765)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>250
,p_column_identifier=>'X'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375601625225282763)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>230
,p_column_identifier=>'V'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375601954852282766)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>260
,p_column_identifier=>'Y'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375062750514181007)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>170
,p_column_identifier=>'P'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375063043326181010)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>200
,p_column_identifier=>'S'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375601718224282764)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>240
,p_column_identifier=>'W'
,p_column_label=>'Inherent Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#INHERENT_OVERALL#</div> -->',
'',
'<div style="background-color:#INHERENT_BG_COLOR#; text-align: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</div>',
''))
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375062671442181006)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>160
,p_column_identifier=>'O'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375062430569181004)
,p_db_column_name=>'KPI'
,p_display_order=>140
,p_column_identifier=>'M'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375062542671181005)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>150
,p_column_identifier=>'N'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(121997240740328121395)
,p_db_column_name=>'KPI_ID'
,p_display_order=>500
,p_column_identifier=>'AY'
,p_column_label=>'Kpi Id'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375061322581180993)
,p_db_column_name=>'PERIOD'
,p_display_order=>30
,p_column_identifier=>'B'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603876954282785)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>450
,p_column_identifier=>'AR'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375604115483282788)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>480
,p_column_identifier=>'AU'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602868689282775)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>350
,p_column_identifier=>'AH'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602180492282768)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>280
,p_column_identifier=>'AA'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602497597282772)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>320
,p_column_identifier=>'AE'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602249715282769)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>290
,p_column_identifier=>'AB'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602628285282773)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>330
,p_column_identifier=>'AF'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602294896282770)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>300
,p_column_identifier=>'AC'
,p_column_label=>'Residual Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color: #RESIDUAL_BG_COLOR#; text-align: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602920781282776)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>360
,p_column_identifier=>'AI'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602755525282774)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>340
,p_column_identifier=>'AG'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375602462167282771)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>310
,p_column_identifier=>'AD'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375601387794282761)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>210
,p_column_identifier=>'T'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375062226297181002)
,p_db_column_name=>'RISK_ID'
,p_display_order=>120
,p_column_identifier=>'K'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375062146728181001)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>110
,p_column_identifier=>'J'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603642052282783)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>430
,p_column_identifier=>'AP'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375603566341282782)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>420
,p_column_identifier=>'AO'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109375622591931286960)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'366309'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:PERIOD:COMPANY_ID:COMPANY:DIRECTORATE_ID:DIRECTORATE:DIVISION_ID:DIVISION:DEPARTMENT_ID:RISK_OWNER:RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:RISK_CATEGORY:INHERENT_IMPACT:I'
||'NHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PL'
||'AN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY:INHERENT_BG_COLOR:RESIDUAL_BG_COLOR:EXPECTED_RISK_BG_COLOR:INHERENT_COLOR:RESIDUAL_COLOR:E'
||'XPECTED_RISK_COLOR'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(120476297695821102685)
,p_name=>'Risk Assessment'
,p_static_id=>'risk-assessment'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  select p.ID, ',
'       '': '' || NVL(p.INHERENT_IMPACT, ''-'') as INHERENT_IMPACT,',
'       '': '' || NVL(p.INHERENT_LIKELIHOOD, ''-'') as INHERENT_LIKELIHOOD,',
'       NVL(p.INHERENT_OVERALL, ''-'') as INHERENT_OVERALL,',
'       '': '' || NVL(p.INHERENT_IMPACT_REASON, ''-'') as INHERENT_IMPACT_REASON,',
'       '': '' || NVL(p.INHERENT_LIKELIHOOD_REASON, ''-'') as INHERENT_LIKELIHOOD_REASON,',
'       '': '' || NVL(p.INHERENT_EXISTING_CONTROL, ''-'') as INHERENT_EXISTING_CONTROL,',
'       '': '' || NVL(p.RESIDUAL_IMPACT, ''-'') as RESIDUAL_IMPACT,',
'       '': '' || NVL(p.RESIDUAL_LIKELIHOOD, ''-'') as RESIDUAL_LIKELIHOOD,',
'       NVL(p.RESIDUAL_OVERALL, ''-'') as RESIDUAL_OVERALL,',
'       '': '' || NVL(p.RISK_ACCEPTED, ''-'') as RISK_ACCEPTED,',
'       '': '' || NVL(p.RESIDUAL_IMPACT_REASON, ''-'') as RESIDUAL_IMPACT_REASON,',
'       '': '' || NVL(p.RESIDUAL_LIKELIHOOD_REASON, ''-'') as RESIDUAL_LIKELIHOOD_REASON,',
'       '': '' || NVL(p.RESIDUAL_TREATMENT_PLAN, ''-'') as RESIDUAL_TREATMENT_PLAN,',
'       '': '' || TO_CHAR(p.RESIDUAL_DUE_DATE, ''DD/MM/YYYY'') as RESIDUAL_DUE_DATE,',
'       '': '' || NVL(p.RESIDUAL_TREATMENT_PIC, ''-'') as RESIDUAL_TREATMENT_PIC,',
'       '': '' || NVL(p.EXPECTED_RISK_IMPACT, ''-'') as EXPECTED_RISK_IMPACT,',
'       '': '' || NVL(p.EXPECTED_RISK_LIKELIHOOD, ''-'') as EXPECTED_RISK_LIKELIHOOD,',
'       NVL(p.EXPECTED_RISK_OVERALL, ''-'') as EXPECTED_RISK_OVERALL,',
'',
'       '': '' || p.CREATED_DATE as CREATED_DATE,',
'       '': '' || p.CREATED_BY as CREATED_BY,',
'       '': '' || p.UPDATED_DATE as UPDATED_DATE,',
'       '': '' || p.UPDATED_BY as UPDATED_BY,',
'',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case',
'        when INHERENT_OVERALL = ''Low'' then ''#000000'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#000000''',
'        when INHERENT_OVERALL = ''Medium'' then ''#000000''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#000000''',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case',
'        when RESIDUAL_OVERALL = ''Low'' then ''#000000'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#000000''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#000000'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#000000''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P19_RISK_ID;'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476299689752102705)
,p_query_column_id=>21
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>360
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476299540073102704)
,p_query_column_id=>20
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>350
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476300165164102710)
,p_query_column_id=>26
,p_column_alias=>'EXPECTED_RISK_BG_COLOR'
,p_column_display_sequence=>410
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476300515683102713)
,p_query_column_id=>29
,p_column_alias=>'EXPECTED_RISK_COLOR'
,p_column_display_sequence=>440
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236072580668382)
,p_query_column_id=>17
,p_column_alias=>'EXPECTED_RISK_IMPACT'
,p_column_display_sequence=>310
,p_column_heading=>'Expected Risk Impact'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236132533668383)
,p_query_column_id=>18
,p_column_alias=>'EXPECTED_RISK_LIKELIHOOD'
,p_column_display_sequence=>320
,p_column_heading=>'Expected Risk Likelihood'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236258556668384)
,p_query_column_id=>19
,p_column_alias=>'EXPECTED_RISK_OVERALL'
,p_column_display_sequence=>330
,p_column_heading=>'Expected Risk Overall'
,p_column_html_expression=>'<span>: </span><span style="background-color:#EXPECTED_RISK_BG_COLOR#; display: inline-flex; min-width: fit-content; width: 42px; justify-content: center; align-items: center; color: #EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</span>'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476297744334102686)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476299963501102708)
,p_query_column_id=>24
,p_column_alias=>'INHERENT_BG_COLOR'
,p_column_display_sequence=>390
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476300278879102711)
,p_query_column_id=>27
,p_column_alias=>'INHERENT_COLOR'
,p_column_display_sequence=>420
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236538732668387)
,p_query_column_id=>7
,p_column_alias=>'INHERENT_EXISTING_CONTROL'
,p_column_display_sequence=>210
,p_column_heading=>'Inherent Existing Control'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476299234717102701)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_IMPACT'
,p_column_display_sequence=>160
,p_column_heading=>'Inherent Impact'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236387003668385)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_IMPACT_REASON'
,p_column_display_sequence=>190
,p_column_heading=>'Inherent Impact Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476299338959102702)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_LIKELIHOOD'
,p_column_display_sequence=>170
,p_column_heading=>'Inherent Likelihood'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236431609668386)
,p_query_column_id=>6
,p_column_alias=>'INHERENT_LIKELIHOOD_REASON'
,p_column_display_sequence=>200
,p_column_heading=>'Inherent Likelihood Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476299488519102703)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_OVERALL'
,p_column_display_sequence=>180
,p_column_heading=>'Inherent Overall'
,p_column_html_expression=>'<span>: </span><span style="background-color:#INHERENT_BG_COLOR#; display: inline-flex; min-width: fit-content; width: 42px; justify-content: center; align-items: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</span>'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476300069530102709)
,p_query_column_id=>25
,p_column_alias=>'RESIDUAL_BG_COLOR'
,p_column_display_sequence=>400
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476300388552102712)
,p_query_column_id=>28
,p_column_alias=>'RESIDUAL_COLOR'
,p_column_display_sequence=>430
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987237103570668392)
,p_query_column_id=>15
,p_column_alias=>'RESIDUAL_DUE_DATE'
,p_column_display_sequence=>290
,p_column_heading=>'Due Date'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987235745155668379)
,p_query_column_id=>8
,p_column_alias=>'RESIDUAL_IMPACT'
,p_column_display_sequence=>220
,p_column_heading=>'Residual Impact'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236755383668389)
,p_query_column_id=>12
,p_column_alias=>'RESIDUAL_IMPACT_REASON'
,p_column_display_sequence=>260
,p_column_heading=>'Residual Impact Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987235913236668380)
,p_query_column_id=>9
,p_column_alias=>'RESIDUAL_LIKELIHOOD'
,p_column_display_sequence=>230
,p_column_heading=>'Residual Likelihood'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236904033668390)
,p_query_column_id=>13
,p_column_alias=>'RESIDUAL_LIKELIHOOD_REASON'
,p_column_display_sequence=>270
,p_column_heading=>'Residual Likelihood Reason'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987235976174668381)
,p_query_column_id=>10
,p_column_alias=>'RESIDUAL_OVERALL'
,p_column_display_sequence=>240
,p_column_heading=>'Residual Overall'
,p_column_html_expression=>'<span>: </span><span style="background-color:#RESIDUAL_BG_COLOR#; display: inline-flex; min-width: fit-content; width: 42px; justify-content: center; align-items: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</span>'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987237196280668393)
,p_query_column_id=>16
,p_column_alias=>'RESIDUAL_TREATMENT_PIC'
,p_column_display_sequence=>300
,p_column_heading=>'PIC'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236964601668391)
,p_query_column_id=>14
,p_column_alias=>'RESIDUAL_TREATMENT_PLAN'
,p_column_display_sequence=>280
,p_column_heading=>'Treatment Plan'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987236712498668388)
,p_query_column_id=>11
,p_column_alias=>'RISK_ACCEPTED'
,p_column_display_sequence=>250
,p_column_heading=>'Risk Accepted?'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476299890427102707)
,p_query_column_id=>23
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>380
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476299816635102706)
,p_query_column_id=>22
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>370
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(109370850272770782575)
,p_name=>'Risk Description'
,p_static_id=>'risk-description'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_categories AS (',
'    SELECT c.*,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY c.RISK_ID, c.CATEGORY, c.INHERENT_LOSS_EVENT ',
'               ORDER BY c.PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES c',
'    WHERE c.PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'select p.ID,',
'       '': '' || NVL(p.INHERENT_RISK, ''-'') as INHERENT_RISK,',
'       '': '' || NVL(p.INHERENT_CAUSE, ''-'') as INHERENT_CAUSE,',
'       '': '' || NVL(p.INHERENT_CONSEQUENCES, ''-'') as INHERENT_CONSEQUENCES,',
'       '': '' || NVL(p.INHERENT_OPPORTUNITY, ''-'') as INHERENT_OPPORTUNITY,',
'       '': '' || p.KPI as KPI,',
'       '': '' || p.KPI_ACTIVITY as KPI_ACTIVITY,',
'       '': '' || p.RISK_ID as RISK_ID,',
'       '': '' || p.COMPANY as COMPANY,',
'       '': '' || p.DIRECTORATE as DIRECTORATE,',
'       '': '' || p.PERIOD as PERIOD,',
'       '': '' || p.DIVISION as DIVISION,',
'       '': '' || p.RISK_OWNER as RISK_OWNER,',
'       '': '' || p.RISK_CATEGORY as RISK_CATEGORY,',
'       '': '' || CASE ',
'           WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'           ELSE NULL',
'       END AS FRAUD_FLAG,',
'       '': '' || p.INHERENT_LOSS_EVENT as INHERENT_LOSS_EVENT,',
'       '': '' || p.CREATED_DATE as CREATED_DATE,',
'       '': '' || p.CREATED_BY as CREATED_BY,',
'       '': '' || p.UPDATED_DATE as UPDATED_DATE,',
'       '': '' || p.UPDATED_BY as UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'  left join ranked_categories c ON ',
'      c.RISK_ID = p.RISK_ID',
'      AND c.CATEGORY = p.RISK_CATEGORY',
'      AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'      AND c.rn = 1',
'  where p.ID = :P19_RISK_ID;'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
,p_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260402)',
'',
'-- select p.ID,',
'--        p.RISK_ID,',
'--        c.COMPANY_NAME as COMPANY,',
'--        p.PERIOD,',
'--        a.DIVISION as DIVISION,',
'--        b.DEPARTMENT as RISK_OWNER,',
'--        p.CREATED_DATE,',
'--        p.CREATED_BY,',
'--        p.UPDATED_DATE,',
'--        p.UPDATED_BY,',
'--        p.RISK_CATEGORY,',
'--        p.RISK_DESCRIPTION',
'--   from XTD_PRTDV_DEPT_KPI p',
'--   left join',
'--     xtd_prtdv_company c on p.company = c.id',
'--   left join',
'--     xtd_prtdv_division a on p.division = a.id',
'--   left join',
'--     xtd_prtdv_department b on p.risk_owner = b.id',
'--   where p.id = :P19_RISK_ID;',
'',
'select p.ID,',
'       '': '' || NVL(p.INHERENT_RISK, ''-'') as INHERENT_RISK,',
'       '': '' || NVL(p.INHERENT_CAUSE, ''-'') as INHERENT_CAUSE,',
'       '': '' || NVL(p.INHERENT_CONSEQUENCES, ''-'') as INHERENT_CONSEQUENCES,',
'       '': '' || NVL(p.INHERENT_OPPORTUNITY, ''-'') as INHERENT_OPPORTUNITY,',
'       '': '' || NVL(p.KPI, ''-'') as KPI,',
'       '': '' || NVL(p.KPI_ACTIVITY, ''-'') as KPI_ACTIVITY,',
'       '': '' || p.RISK_ID as RISK_ID,',
'       '': '' || p.COMPANY as COMPANY,',
'       '': '' || p.DIRECTORATE as DIRECTORATE,',
'       '': '' || p.PERIOD as PERIOD,',
'       '': '' || p.DIVISION as DIVISION,',
'       '': '' || p.RISK_OWNER as RISK_OWNER,',
'       '': '' || p.RISK_CATEGORY as RISK_CATEGORY,',
'       '': '' || CASE ',
'                   WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'                   WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'               ELSE NULL',
'               END AS FRAUD_FLAG,',
'       '': '' || p.INHERENT_LOSS_EVENT as INHERENT_LOSS_EVENT,',
'       '': '' || p.CREATED_DATE as CREATED_DATE,',
'       '': '' || p.CREATED_BY as CREATED_BY,',
'       '': '' || p.UPDATED_DATE as UPDATED_DATE,',
'       '': '' || p.UPDATED_BY as UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'  left join XTD_PRTDV_CATEGORIES c ON ',
'      c.RISK_ID = p.RISK_ID',
'  AND c.CATEGORY = p.RISK_CATEGORY',
'  AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'  AND c.PERIOD = NVL(',
'                        (SELECT MAX(PERIOD) ',
'                         FROM XTD_PRTDV_CATEGORIES ',
'                         WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'                        EXTRACT(YEAR FROM SYSDATE) - 1',
'                    )',
'  where p.ID = :P19_RISK_ID;'))
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370850463265782577)
,p_query_column_id=>9
,p_column_alias=>'COMPANY'
,p_column_display_sequence=>20
,p_column_heading=>'Company'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370851819411782591)
,p_query_column_id=>18
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370851784449782590)
,p_query_column_id=>17
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370852198566782595)
,p_query_column_id=>10
,p_column_alias=>'DIRECTORATE'
,p_column_display_sequence=>30
,p_column_heading=>'Directorate'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370850541285782578)
,p_query_column_id=>12
,p_column_alias=>'DIVISION'
,p_column_display_sequence=>40
,p_column_heading=>'Division'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13812725915756450118)
,p_query_column_id=>15
,p_column_alias=>'FRAUD_FLAG'
,p_column_display_sequence=>180
,p_column_heading=>'Fraud Risk'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370850355108782576)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370851287594782586)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_CAUSE'
,p_column_display_sequence=>140
,p_column_heading=>'Cause'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370851412974782587)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_CONSEQUENCES'
,p_column_display_sequence=>150
,p_column_heading=>'Consequences'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370851260902782585)
,p_query_column_id=>16
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>130
,p_column_heading=>'Risk/Loss Event/Issue'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370851544406782588)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_OPPORTUNITY'
,p_column_display_sequence=>160
,p_column_heading=>'Opportunity'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370851110303782584)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_RISK'
,p_column_display_sequence=>120
,p_column_heading=>'What Could Go Wrong?'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370850870133782581)
,p_query_column_id=>6
,p_column_alias=>'KPI'
,p_column_display_sequence=>90
,p_column_heading=>'KPI'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370850945484782582)
,p_query_column_id=>7
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>100
,p_column_heading=>'Activity'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370850729805782580)
,p_query_column_id=>11
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>70
,p_column_heading=>'Period'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370851660005782589)
,p_query_column_id=>14
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>170
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370850989151782583)
,p_query_column_id=>8
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>80
,p_column_heading=>'Risk ID'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370850617135782579)
,p_query_column_id=>13
,p_column_alias=>'RISK_OWNER'
,p_column_display_sequence=>50
,p_column_heading=>'Risk Owner'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370852013947782593)
,p_query_column_id=>20
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>220
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370851966941782592)
,p_query_column_id=>19
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>210
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109393097401973833390)
,p_plug_name=>'Risk Description'
,p_static_id=>'risk-description-2'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:js-showMaximizeButton:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>70
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.ID,',
'       p.RISK_ID,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'where p.id = :P19_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Risk Description'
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
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109393097485707833391)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:RP,:P11_ID:&P19_RISK_ID.'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>54105699132496031
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393179378179836371)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>120
,p_column_identifier=>'AD'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393179265897836370)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>110
,p_column_identifier=>'AC'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393097532886833392)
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
 p_id=>wwv_flow_imp.id(109393177323884836350)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>70
,p_column_identifier=>'I'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393177398497836351)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>90
,p_column_identifier=>'J'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109369826910053492580)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>60
,p_column_identifier=>'AR'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393177194369836349)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>100
,p_column_identifier=>'H'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109360320762913151969)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>50
,p_column_identifier=>'AP'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109395616714133391388)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>30
,p_column_identifier=>'AK'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393097680085833393)
,p_db_column_name=>'RISK_ID'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393179604069836373)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>140
,p_column_identifier=>'AF'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109393179443628836372)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>130
,p_column_identifier=>'AE'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109393218542623842292)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'152513'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109368554438858014986)
,p_plug_name=>'Risk Profile'
,p_static_id=>'risk-profile'
,p_region_name=>'Risk_Profile2'
,p_region_template_options=>'t-Region--noPadding:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>70
,p_plug_display_point=>'REGION_POSITION_02'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.ID, ',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.RISK_ID,',
'       p.COMPANY,',
'       p.DIRECTORATE,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.RISK_CATEGORY,',
'       p.RISK_DESCRIPTION,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P19_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IG'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370853170183782604)
,p_name=>'COMPANY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COMPANY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Company'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109371403572910084262)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Created By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>170
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>1020
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109371403396238084261)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370853248735782605)
,p_name=>'DIRECTORATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DIRECTORATE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Directorate'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370853429106782607)
,p_name=>'DIVISION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DIVISION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Division'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370852756719782600)
,p_name=>'ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370852881338782601)
,p_name=>'KPI'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'KPI'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Kpi'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>16000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370852916748782602)
,p_name=>'KPI_ACTIVITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'KPI_ACTIVITY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Kpi Activity'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>16000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370853373396782606)
,p_name=>'PERIOD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PERIOD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Period'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370853649226782609)
,p_name=>'RISK_CATEGORY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_CATEGORY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Risk Category'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>16000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370853714519782610)
,p_name=>'RISK_DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Risk Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>150
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>32767
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370853050750782603)
,p_name=>'RISK_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_ID'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Risk Id'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>12
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109370853494182782608)
,p_name=>'RISK_OWNER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RISK_OWNER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Risk Owner'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109371403767105084264)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>190
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>1020
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109371403678210084263)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>180
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(109368555902411015001)
,p_internal_uid=>29564115835677641
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_show_nulls_as=>'-'
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>false
,p_show_toolbar=>false
,p_toolbar_buttons=>null
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>false
,p_define_chart_view=>false
,p_enable_download=>false
,p_download_formats=>null
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function(config) {',
'    var toolbarData = $.apex.interactiveGrid.copyDefaultToolbar();',
'',
'    // new getNestedObject function makes it easy to set a property',
'    // on a nested object that may or may not yet exist.',
'    // If all nested objects always existed could just do this',
'    //    config.views.grid.features.gridView = false;',
'    // but they don''t',
'    apex.util.getNestedObject(config, "views.grid.features").gridView = false;',
'',
'    // remove some toolbar action menu items that don''t make sense',
'    toolbarData.toolbarRemove( "show-aggregate-dialog" );',
'    toolbarData.toolbarRemove( "format_submenu" );',
'    toolbarData.toolbarRemove( "selection_submenu" );',
'    config.toolbarData = toolbarData;',
'',
'    return config; // don''t forget to return this!',
'}'))
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(109368562731310032910)
,p_interactive_grid_id=>wwv_flow_imp.id(109368555902411015001)
,p_static_id=>'295710'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(109368562930558032910)
,p_report_id=>wwv_flow_imp.id(109368562731310032910)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371409394645087628)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(109370852756719782600)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371410333476087632)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>17
,p_column_id=>wwv_flow_imp.id(109370852881338782601)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371411285619087635)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>18
,p_column_id=>wwv_flow_imp.id(109370852916748782602)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371412179528087638)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>19
,p_column_id=>wwv_flow_imp.id(109370853050750782603)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371413043332087641)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>20
,p_column_id=>wwv_flow_imp.id(109370853170183782604)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371413912760087644)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>21
,p_column_id=>wwv_flow_imp.id(109370853248735782605)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371414856195087648)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>22
,p_column_id=>wwv_flow_imp.id(109370853373396782606)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371415774075087652)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>23
,p_column_id=>wwv_flow_imp.id(109370853429106782607)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371416587116087655)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>24
,p_column_id=>wwv_flow_imp.id(109370853494182782608)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371417538951087658)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>25
,p_column_id=>wwv_flow_imp.id(109370853649226782609)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371418432383087661)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>26
,p_column_id=>wwv_flow_imp.id(109370853714519782610)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371419333579087665)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>27
,p_column_id=>wwv_flow_imp.id(109371403396238084261)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371420202648087667)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>28
,p_column_id=>wwv_flow_imp.id(109371403572910084262)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371421137853087670)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>29
,p_column_id=>wwv_flow_imp.id(109371403678210084263)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109371422029111087673)
,p_view_id=>wwv_flow_imp.id(109368562930558032910)
,p_display_seq=>30
,p_column_id=>wwv_flow_imp.id(109371403767105084264)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(109407548230978137461)
,p_name=>'Risk Profile'
,p_static_id=>'risk-profile-2'
,p_region_name=>'Risk_Profile'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>20
,p_region_sub_css_classes=>'mx-auto d-block'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- select p.ID,',
'--        p.RISK_ID,',
'--        c.COMPANY_NAME as COMPANY,',
'--        p.PERIOD,',
'--        a.DIVISION as DIVISION,',
'--        b.DEPARTMENT as RISK_OWNER,',
'--        p.CREATED_DATE,',
'--        p.CREATED_BY,',
'--        p.UPDATED_DATE,',
'--        p.UPDATED_BY,',
'--        p.RISK_CATEGORY,',
'--        p.RISK_DESCRIPTION',
'--   from XTD_PRTDV_DEPT_KPI p',
'--   left join',
'--     xtd_prtdv_company c on p.company = c.id',
'--   left join',
'--     xtd_prtdv_division a on p.division = a.id',
'--   left join',
'--     xtd_prtdv_department b on p.risk_owner = b.id',
'--   where p.id = :P19_RISK_ID;',
'',
'  select p.ID,',
'       p.INHERENT_RISK,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       ''<b>'' || p.COMPANY || ''</b>'' as COMPANY,',
'       ''<b>'' || p.DIRECTORATE || ''</b>'' as DIRECTORATE,',
'       ''<b>'' || p.RISK_OWNER || ''</b>'' as RISK_OWNER,',
'       ''<b>'' || p.DIVISION || ''</b>'' as DIVISION,',
'       p.RISK_ID,',
'       p.PERIOD,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_LOSS_EVENT,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       p.STATUS',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P19_RISK_ID;',
''))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109371404281829084269)
,p_query_column_id=>8
,p_column_alias=>'COMPANY'
,p_column_display_sequence=>20
,p_column_heading=>'Company'
,p_column_alignment=>'CENTER'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357390482976843189)
,p_query_column_id=>17
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>180
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357390341362843188)
,p_query_column_id=>16
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>170
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109370852169480782594)
,p_query_column_id=>9
,p_column_alias=>'DIRECTORATE'
,p_column_display_sequence=>30
,p_column_heading=>'Directorate '
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357391138329843196)
,p_query_column_id=>11
,p_column_alias=>'DIVISION'
,p_column_display_sequence=>40
,p_column_heading=>'Division'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357387851051843163)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109369826649088492577)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_CAUSE'
,p_column_display_sequence=>130
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109369826689779492578)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_CONSEQUENCES'
,p_column_display_sequence=>140
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109369233597051649187)
,p_query_column_id=>15
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>120
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109369826792546492579)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_OPPORTUNITY'
,p_column_display_sequence=>150
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109369826470947492575)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_RISK'
,p_column_display_sequence=>110
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109363610468812414285)
,p_query_column_id=>6
,p_column_alias=>'KPI'
,p_column_display_sequence=>80
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109363610545829414286)
,p_query_column_id=>7
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>90
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357391016550843195)
,p_query_column_id=>13
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>70
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357391386390843198)
,p_query_column_id=>14
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>160
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357390787588843193)
,p_query_column_id=>12
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>100
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357391236304843197)
,p_query_column_id=>10
,p_column_alias=>'RISK_OWNER'
,p_column_display_sequence=>50
,p_column_heading=>'Risk Owner'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378920685861528970)
,p_query_column_id=>20
,p_column_alias=>'STATUS'
,p_column_display_sequence=>60
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357390603149843191)
,p_query_column_id=>19
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109357390559250843190)
,p_query_column_id=>18
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109376080246168165377)
,p_plug_name=>'Risk Review by RM'
,p_static_id=>'risk-review-by-rm'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>120
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_categories AS (',
'    SELECT c.*,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY c.RISK_ID, c.CATEGORY, c.INHERENT_LOSS_EVENT ',
'               ORDER BY c.PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES c',
'    WHERE c.PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'select p.ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.RISK_ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       CASE ',
'         WHEN p.UPDATED_DATE IS NOT NULL THEN ',
'           CASE ',
'             WHEN TRUNC(SYSDATE) = TRUNC(p.UPDATED_DATE) THEN ',
'               CASE ',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 1 THEN ',
'                   CASE ',
'                     WHEN (SYSDATE - p.UPDATED_DATE) * 24 * 60 < 1 THEN ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60 * 60)) || '' second(s) ago''',
'                     ELSE ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60)) || '' minute(s) ago''',
'                   END',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 24 THEN ',
'                   TO_CHAR(TRUNC((SYSDATE - p.UPDATED_DATE) * 24)) || '' hour(s), '' || ',
'                   TO_CHAR(TRUNC(MOD((SYSDATE - p.UPDATED_DATE) * 24 * 60, 60))) || '' minute(s) ago''',
'                 ELSE ',
'                   TO_CHAR(p.UPDATED_DATE, ''DD/MM/YYYY'')',
'               END',
'             ELSE ',
'               TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' day(s) ago''',
'           END',
'         ELSE',
'           ''-''',
'       END AS UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case ',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color,',
'       -- Column FRAUD_FLAG',
'       CASE ',
'           WHEN c.FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN c.FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'           ELSE NULL',
'       END AS FRAUD_FLAG',
'  from XTD_PRTDV_DEPT_KPI_REVISION p',
'  left join ranked_categories c ON ',
'      c.RISK_ID = p.RISK_ID',
'      AND c.CATEGORY = p.RISK_CATEGORY',
'      AND c.INHERENT_LOSS_EVENT = p.INHERENT_LOSS_EVENT',
'      AND c.rn = 1',
'  where p.id = :P19_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Risk Review by RM'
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
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260408) --',
'',
'select p.ID,',
'       p.COMPANY,',
'       p.PERIOD,',
'       p.DIVISION,',
'       p.RISK_OWNER,',
'       p.DIRECTORATE,',
'       p.COMPANY_ID,',
'       p.DIRECTORATE_ID,',
'       p.DIVISION_ID,',
'       p.DEPARTMENT_ID,',
'       p.RISK_ID,',
'       p.KPI_ID,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       p.INHERENT_RISK,',
'       p.INHERENT_LOSS_EVENT,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_IMPACT,',
'       p.INHERENT_LIKELIHOOD,',
'       p.INHERENT_OVERALL,',
'       p.INHERENT_IMPACT_REASON,',
'       p.INHERENT_LIKELIHOOD_REASON,',
'       p.INHERENT_EXISTING_CONTROL,',
'       p.RESIDUAL_IMPACT,',
'       p.RESIDUAL_LIKELIHOOD,',
'       p.RESIDUAL_OVERALL,',
'       p.RISK_ACCEPTED,',
'       p.RESIDUAL_IMPACT_REASON,',
'       p.RESIDUAL_LIKELIHOOD_REASON,',
'       p.RESIDUAL_TREATMENT_PLAN,',
'       p.RESIDUAL_DUE_DATE,',
'       p.RESIDUAL_TREATMENT_PIC,',
'       p.EXPECTED_RISK_IMPACT,',
'       p.EXPECTED_RISK_LIKELIHOOD,',
'       p.EXPECTED_RISK_OVERALL,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'    --    p.UPDATED_DATE,',
'       CASE ',
'         WHEN p.UPDATED_DATE IS NOT NULL THEN ',
'           CASE ',
'             WHEN TRUNC(SYSDATE) = TRUNC(p.UPDATED_DATE) THEN ',
'               CASE ',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 1 THEN ',
'                   CASE ',
'                     WHEN (SYSDATE - p.UPDATED_DATE) * 24 * 60 < 1 THEN ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60 * 60)) || '' second(s) ago''',
'                     ELSE ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60)) || '' minute(s) ago''',
'                   END',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 24 THEN ',
'                   TO_CHAR(TRUNC((SYSDATE - p.UPDATED_DATE) * 24)) || '' hour(s), '' || ',
'                   TO_CHAR(TRUNC(MOD((SYSDATE - p.UPDATED_DATE) * 24 * 60, 60))) || '' minute(s) ago''',
'                 ELSE ',
'                   TO_CHAR(p.UPDATED_DATE, ''DD/MM/YYYY'')',
'               END',
'             ELSE ',
'               TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' day(s) ago''',
'           END',
'         ELSE',
'           ''-''',
'       END AS UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when INHERENT_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when INHERENT_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when INHERENT_OVERALL = ''Medium'' then ''#FFFF00''',
'        when INHERENT_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when INHERENT_OVERALL = ''High'' then ''#FF0000''',
'       end as INHERENT_bg_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when RESIDUAL_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when RESIDUAL_OVERALL = ''Medium'' then ''#FFFF00''',
'        when RESIDUAL_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when RESIDUAL_OVERALL = ''High'' then ''#FF0000''',
'       end as RESIDUAL_bg_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''Low'' then ''#7CFC00'' ',
'        when EXPECTED_RISK_OVERALL = ''Low to Medium'' then ''#4CBB17''',
'        when EXPECTED_RISK_OVERALL = ''Medium'' then ''#FFFF00''',
'        when EXPECTED_RISK_OVERALL = ''Medium to High'' then ''#FFAA1D''',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FF0000''',
'       end as EXPECTED_RISK_bg_color,',
'       case ',
'        when INHERENT_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as INHERENT_color,',
'       case ',
'        when RESIDUAL_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as RESIDUAL_color,',
'       case ',
'        when EXPECTED_RISK_OVERALL = ''High'' then ''#FFFFFF''',
'        else null',
'       end as EXPECTED_RISK_color',
'  from XTD_PRTDV_DEPT_KPI_REVISION p',
'  where p.id = :P19_RISK_ID;'))
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109376080341080165378)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_show_nulls_as=>'-'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>37088554504828018
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376080715281165382)
,p_db_column_name=>'COMPANY'
,p_display_order=>50
,p_column_identifier=>'D'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376080680975165381)
,p_db_column_name=>'COMPANY_ID'
,p_display_order=>40
,p_column_identifier=>'C'
,p_column_label=>'Company ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376114372551413268)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>430
,p_column_identifier=>'AN'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376114217848413267)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>410
,p_column_identifier=>'AM'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376081226645165387)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>100
,p_column_identifier=>'I'
,p_column_label=>'Department Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376080984025165384)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>70
,p_column_identifier=>'F'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376080845855165383)
,p_db_column_name=>'DIRECTORATE_ID'
,p_display_order=>60
,p_column_identifier=>'E'
,p_column_label=>'Directorate Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376081148734165386)
,p_db_column_name=>'DIVISION'
,p_display_order=>90
,p_column_identifier=>'H'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376080986590165385)
,p_db_column_name=>'DIVISION_ID'
,p_display_order=>80
,p_column_identifier=>'G'
,p_column_label=>'Division Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376114870619413273)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>470
,p_column_identifier=>'AS'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376115093607413276)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>500
,p_column_identifier=>'AV'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376113983358413264)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>380
,p_column_identifier=>'AJ'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376114083357413265)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>390
,p_column_identifier=>'AK'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376114118734413266)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>400
,p_column_identifier=>'AL'
,p_column_label=>'Expected Risk Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color:#EXPECTED_RISK_BG_COLOR#; text-align: center; color:#EXPECTED_RISK_COLOR#;">#EXPECTED_RISK_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13813698886443197974)
,p_db_column_name=>'FRAUD_FLAG'
,p_display_order=>220
,p_column_identifier=>'BC'
,p_column_label=>'Fraud Risk'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376080465247165379)
,p_db_column_name=>'ID'
,p_display_order=>20
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376114618119413271)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>450
,p_column_identifier=>'AQ'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376081997442165395)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>180
,p_column_identifier=>'Q'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376114955966413274)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>480
,p_column_identifier=>'AT'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082088638165396)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>190
,p_column_identifier=>'R'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082922808165404)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>280
,p_column_identifier=>'Z'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082432410165399)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>230
,p_column_identifier=>'U'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082727632165402)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>260
,p_column_identifier=>'X'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082521035165400)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>240
,p_column_identifier=>'V'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082816192165403)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>270
,p_column_identifier=>'Y'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376081958448165394)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>170
,p_column_identifier=>'P'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082270876165397)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>200
,p_column_identifier=>'S'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082589695165401)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>250
,p_column_identifier=>'W'
,p_column_label=>'Inherent Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#INHERENT_OVERALL#</div> -->',
'',
'<div style="background-color:#INHERENT_BG_COLOR#; text-align: center; color: #INHERENT_COLOR#;">#INHERENT_OVERALL#</div>',
''))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376081835553165393)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>160
,p_column_identifier=>'O'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376081663913165391)
,p_db_column_name=>'KPI'
,p_display_order=>140
,p_column_identifier=>'M'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376081736173165392)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>150
,p_column_identifier=>'N'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13813698815222197973)
,p_db_column_name=>'KPI_ID'
,p_display_order=>130
,p_column_identifier=>'BB'
,p_column_label=>'KPI ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376080564297165380)
,p_db_column_name=>'PERIOD'
,p_display_order=>30
,p_column_identifier=>'B'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376114692258413272)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>460
,p_column_identifier=>'AR'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376115011131413275)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>490
,p_column_identifier=>'AU'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13733541551327502786)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>360
,p_column_identifier=>'AX'
,p_column_label=>'Residual Due Date'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082998163165405)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>290
,p_column_identifier=>'AA'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376083459212165409)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>330
,p_column_identifier=>'AE'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376083142400165406)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>300
,p_column_identifier=>'AB'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376083560318165410)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>340
,p_column_identifier=>'AF'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376083219064165407)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>310
,p_column_identifier=>'AC'
,p_column_label=>'Residual Overall'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<!-- <div class="#CSS_COLOR#">#RESIDUAL_OVERALL#</div> -->',
'',
'<div style="background-color: #RESIDUAL_BG_COLOR#; text-align: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</div>'))
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376113841563413263)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>370
,p_column_identifier=>'AI'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376113674859413261)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>350
,p_column_identifier=>'AG'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376083334091165408)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>320
,p_column_identifier=>'AD'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376082356722165398)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>210
,p_column_identifier=>'T'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376081454565165389)
,p_db_column_name=>'RISK_ID'
,p_display_order=>120
,p_column_identifier=>'K'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376081376429165388)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>110
,p_column_identifier=>'J'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109376114583642413270)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>440
,p_column_identifier=>'AP'
,p_column_label=>'Reviewed By'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13733542029265502791)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>420
,p_column_identifier=>'BA'
,p_column_label=>'Updated Date'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109376134549111425483)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'371428'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:FRAUD_FLAG:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_C'
||'ONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_O'
||'VERALL:UPDATED_BY'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(109378922804235528992)
,p_name=>'Status'
,p_static_id=>'status'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>10
,p_region_sub_css_classes=>'mx-auto d-block'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select p.ID,',
'       p.INHERENT_RISK,',
'       p.INHERENT_CAUSE,',
'       p.INHERENT_CONSEQUENCES,',
'       p.INHERENT_OPPORTUNITY,',
'       p.KPI,',
'       p.KPI_ACTIVITY,',
'       ''<b>'' || p.COMPANY || ''</b>'' as COMPANY,',
'       ''<b>'' || p.DIRECTORATE || ''</b>'' as DIRECTORATE,',
'       ''<b>'' || p.RISK_OWNER || ''</b>'' as RISK_OWNER,',
'       ''<b>'' || p.DIVISION || ''</b>'' as DIVISION,',
'       ''<b>'' || p.STATUS || ''</b>'' as STATUS,',
'       p.RISK_ID,',
'       p.PERIOD,',
'       p.RISK_CATEGORY,',
'       p.INHERENT_LOSS_EVENT,',
'       p.CREATED_DATE,',
'       p.CREATED_BY,',
'       p.UPDATED_DATE,',
'       p.UPDATED_BY,',
'       case ',
'        when STATUS = ''OPEN'' then ''#A9A9A9'' ',
'        when STATUS = ''ON PROGRESS'' then ''#00AF50''',
'        when STATUS = ''SUBMITTED FOR REVIEW'' then ''#FFFF00''',
'        when STATUS = ''ON REVIEW'' then ''#FFFF00''',
'        when STATUS = ''SUBMITTED FOR APPROVAL'' then ''#4CBB17''',
'        when STATUS = ''APPROVED'' then ''#7CFC00''',
'        when STATUS = ''NEED REVISION'' then ''#FFAA1D''',
'        when STATUS = ''ON REVISION'' then ''#FFCC99''',
'        when STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' then ''#FFFF00''',
'       end as STATUS_bg_color,',
'       CASE ',
'        WHEN STATUS = ''OPEN'' THEN ''#000000'' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''#000000''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''#000000''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''#000000''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''#000000''',
'        WHEN STATUS = ''APPROVED'' THEN ''#000000''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''#000000''',
'        WHEN STATUS = ''ON REVISION'' THEN ''#000000''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''#000000''',
'       END AS STATUS_text_color',
'    --   ,CASE ',
'    --     WHEN STATUS = ''OPEN'' THEN ''f?p=&APP_ID.:73:&APP_SESSION.::::'' ',
'    --     WHEN STATUS = ''ON PROGRESS'' THEN ''f?p=&APP_ID.:74:&APP_SESSION.::::''',
'    --     WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''f?p=&APP_ID.:75:&APP_SESSION.::::''',
'    --     WHEN STATUS = ''ON REVIEW'' THEN ''f?p=&APP_ID.:76:&APP_SESSION.::::''',
'    --     WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''f?p=&APP_ID.:80:&APP_SESSION.::::''',
'    --     WHEN STATUS = ''APPROVED'' THEN ''f?p=&APP_ID.:81:&APP_SESSION.::::''',
'    --     WHEN STATUS = ''NEED REVISION'' THEN ''f?p=&APP_ID.:77:&APP_SESSION.::::''',
'    --     WHEN STATUS = ''ON REVISION'' THEN ''f?p=&APP_ID.:78:&APP_SESSION.::::''',
'    --     WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''f?p=&APP_ID.:79:&APP_SESSION.::::''',
'    --    END AS STATUS_link',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P19_RISK_ID;',
''))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923063776528994)
,p_query_column_id=>8
,p_column_alias=>'COMPANY'
,p_column_display_sequence=>20
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378924645425529010)
,p_query_column_id=>18
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378924524337529009)
,p_query_column_id=>17
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>180
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923123755528995)
,p_query_column_id=>9
,p_column_alias=>'DIRECTORATE'
,p_column_display_sequence=>30
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923260807528996)
,p_query_column_id=>11
,p_column_alias=>'DIVISION'
,p_column_display_sequence=>40
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378922974509528993)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378924142773529005)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_CAUSE'
,p_column_display_sequence=>140
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378924209665529006)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_CONSEQUENCES'
,p_column_display_sequence=>150
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378924043613529004)
,p_query_column_id=>16
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>130
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378924290403529007)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_OPPORTUNITY'
,p_column_display_sequence=>160
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923889808529003)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_RISK'
,p_column_display_sequence=>120
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923586886529000)
,p_query_column_id=>6
,p_column_alias=>'KPI'
,p_column_display_sequence=>90
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923716287529001)
,p_query_column_id=>7
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>100
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923533964528999)
,p_query_column_id=>14
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>80
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378924392099529008)
,p_query_column_id=>15
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>170
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923786720529002)
,p_query_column_id=>13
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>110
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923359593528997)
,p_query_column_id=>10
,p_column_alias=>'RISK_OWNER'
,p_column_display_sequence=>50
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378923434905528998)
,p_query_column_id=>12
,p_column_alias=>'STATUS'
,p_column_display_sequence=>60
,p_column_heading=>'Status'
,p_column_html_expression=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<tr>',
'    <td>',
'        <span style="background-color:#STATUS_BG_COLOR#; color: #STATUS_TEXT_COLOR#; font-weight:bold; text-align:center; max-width:50px; min-width:fit-content;">#STATUS#</span>',
'    </td>',
'    <td>',
'        <a href="f?p=&APP_ID.:82:&APP_SESSION.::::" style="color: inherit; text-decoration: none;"><i class="fa fa-question-circle-o"></i></a>',
'    </td>',
'</tr>',
''))
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378955323472615865)
,p_query_column_id=>21
,p_column_alias=>'STATUS_BG_COLOR'
,p_column_display_sequence=>220
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13734102457566269292)
,p_query_column_id=>22
,p_column_alias=>'STATUS_TEXT_COLOR'
,p_column_display_sequence=>230
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378955003570615862)
,p_query_column_id=>20
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>210
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109378954948422615861)
,p_query_column_id=>19
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(120476300546189102714)
,p_name=>'Version History'
,p_static_id=>'version-history'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>60
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-AVPList--leftAligned'
,p_display_point=>'REGION_POSITION_02'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'  select p.ID,',
'       '': '' || TO_CHAR(p.CREATED_DATE, ''DD/MM/YYYY'') as CREATED_DATE,',
'       '': '' || p.CREATED_BY as CREATED_BY,',
'    --    CASE ',
'    --      WHEN p.UPDATED_DATE IS NOT NULL THEN ',
'    --        CASE ',
'    --          WHEN TRUNC(SYSDATE) = TRUNC(p.UPDATED_DATE) THEN ',
'    --            CASE ',
'    --              WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 1 THEN ',
'    --                CASE ',
'    --                  WHEN (SYSDATE - p.UPDATED_DATE) * 24 * 60 < 1 THEN ',
'    --                    '': '' || TO_CHAR((SYSDATE - p.UPDATED_DATE) * 24 * 60 * 60, ''FM99990'') || '' second(s) ago''',
'    --                  ELSE ',
'    --                    '': '' || TO_CHAR((SYSDATE - p.UPDATED_DATE) * 24 * 60, ''FM99990'') || '' minute(s) ago''',
'    --                END',
'    --              ELSE ',
'    --                '': '' || TO_CHAR((SYSDATE - p.UPDATED_DATE) * 24, ''FM99990'') || '' hour(s) ago''',
'    --            END',
'    --          ELSE ',
'    --         --    '': '' || TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' days ago''',
'    --            CASE',
'    --              WHEN (SYSDATE - p.UPDATED_DATE) >= 1 THEN ',
'    --                '': '' || TO_CHAR(p.UPDATED_DATE, ''DD/MM/YYYY'')',
'    --              ELSE ',
'    --                '': '' || TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' day(s) ago''',
'    --            END',
'    --        END',
'       '': '' || CASE ',
'         WHEN p.UPDATED_DATE IS NOT NULL THEN ',
'           CASE ',
'             WHEN TRUNC(SYSDATE) = TRUNC(p.UPDATED_DATE) THEN ',
'               CASE ',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 1 THEN ',
'                   CASE ',
'                     WHEN (SYSDATE - p.UPDATED_DATE) * 24 * 60 < 1 THEN ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60 * 60)) || '' second(s) ago''',
'                     ELSE ',
'                       TO_CHAR(ROUND((SYSDATE - p.UPDATED_DATE) * 24 * 60)) || '' minute(s) ago''',
'                   END',
'                 WHEN (SYSDATE - p.UPDATED_DATE) * 24 < 24 THEN ',
'                   TO_CHAR(TRUNC((SYSDATE - p.UPDATED_DATE) * 24)) || '' hour(s), '' || ',
'                   TO_CHAR(TRUNC(MOD((SYSDATE - p.UPDATED_DATE) * 24 * 60, 60))) || '' minute(s) ago''',
'                 ELSE ',
'                   TO_CHAR(p.UPDATED_DATE, ''DD/MM/YYYY'')',
'               END',
'             ELSE ',
'               TO_CHAR(TRUNC(SYSDATE) - TRUNC(p.UPDATED_DATE)) || '' day(s) ago''',
'           END',
'         ELSE',
'           ''-''',
'       END AS UPDATED_DATE,',
'       '': '' || NVL(p.UPDATED_BY, ''-'') as UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P19_RISK_ID;'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357890764207419808)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_show_nulls_as=>'-'
,p_query_no_data_found=>'No data found.'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987234876701668370)
,p_query_column_id=>3
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>60
,p_column_heading=>'Created By'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476301095056102719)
,p_query_column_id=>2
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>50
,p_column_heading=>'<em> Created Date </em>'
,p_column_format=>'DD/MM/YYYY'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(120476300631334102715)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987235063622668372)
,p_query_column_id=>5
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>80
,p_column_heading=>'Updated By'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(121987234956159668371)
,p_query_column_id=>4
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>70
,p_column_heading=>'Updated Date'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(110835999644491498303)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Approve'
,p_static_id=>'approve'
,p_button_static_id=>'Approve_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Approve'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''SUPERVISOR'') ',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''UNIT_HEAD'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status IN (''SUBMITTED FOR APPROVAL'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(110835999737319498304)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Approved'
,p_static_id=>'approved'
,p_button_static_id=>'Approved_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Approved'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status IN (''APPROVED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(110835997729166498284)
,p_button_sequence=>90
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Claim'
,p_static_id=>'claim'
,p_button_static_id=>'claim_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Claim'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''SUBMITTED FOR REVIEW'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13733148917463972905)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Claim_Revision'
,p_static_id=>'claim-revision'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Claim'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''SUBMITTED FOR REVIEW (REVISION)'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(110835997912359498285)
,p_button_sequence=>110
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Claimed'
,p_static_id=>'claimed'
,p_button_static_id=>'claimed_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Claimed'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''ON REVIEW'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109358597459810506711)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109393222725815848069)
,p_button_name=>'Create_1'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Create'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:19:&SESSION.::&DEBUG.::P6_ID:&P6_ID.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109358620740400506734)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109393179644781836374)
,p_button_name=>'Create_2'
,p_static_id=>'create-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Create'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::P19_ID:&P19_ID.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109358631179722506745)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109393193748108838458)
,p_button_name=>'Create_3'
,p_static_id=>'create-3'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Create'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P8_ID:&P8_ID.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109358609922702506723)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109393097401973833390)
,p_button_name=>'Create'
,p_static_id=>'create-4'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Create'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.:::'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13812818794487512982)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(13899440482182611285)
,p_button_name=>'DOWNLOAD'
,p_static_id=>'download'
,p_button_static_id=>'download_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Download .xlsx'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:99:&SESSION.:IR[risk_register]_XLSX_N:&DEBUG.::P99_HEADER_ID,P99_PERIOD,P99_RISK_OWNER:&P19_RISK_ID.,&P19_PERIOD.,&P19_RISK_OWNER.'
,p_icon_css_classes=>'fa-download'
,p_button_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP Server-side Condition (PL/SQL Function Body):',
'',
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI',
'    WHERE ID = :P51_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => ''MANUEL.NICHOLAS@LIMAMAIL.NET'',',
'                    p_role_static_id  => ''CONTRIBUTOR'')',
'    THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109369826187904492573)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109368554438858014986)
,p_button_name=>'Edit_1'
,p_static_id=>'edit'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P9_ID:&P19_RISK_ID.#ID#'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109358584535928506695)
,p_button_sequence=>120
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Edit'
,p_static_id=>'edit-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P9_ID:&P19_RISK_ID.#ID#'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    AND ',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    THEN',
'        IF v_status IN (''OPEN'', ''ON PROGRESS'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109378956213818615874)
,p_button_sequence=>140
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Edit_Admin'
,p_static_id=>'edit-admin'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:45:&SESSION.::&DEBUG.::P45_ID:&P19_RISK_ID.'
,p_confirm_message=>'Apakah Anda yakin ingin melakukan aksi ini?'
,p_confirm_style=>'information'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status IN (',
'            ''OPEN'', ',
'            ''ON PROGRESS'', ',
'            ''SUBMITTED FOR REVIEW'', ',
'            ''ON REVIEW'', ',
'            ''SUBMITTED FOR APPROVAL'', ',
'            ''ON REVISION'',',
'            ''NEED REVISION'',',
'            ''SUBMITTED FOR REVIEW (REVISION)'',',
'            ''APPROVED'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-exclamation-triangle'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(112720407210966815778)
,p_button_sequence=>130
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Edit_Revision'
,p_static_id=>'edit-revision'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:46:&SESSION.::&DEBUG.::P46_ID:&P19_RISK_ID.'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    AND ',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    THEN',
'        IF v_status IN (''NEED REVISION'', ''ON REVISION'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(112720406886103815775)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Need_Revision'
,p_static_id=>'need-revision'
,p_button_static_id=>'Need_Revision_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Need Revision!'
,p_button_position=>'PREVIOUS'
,p_confirm_message=>'Apakah Anda yakin akan <b> mengirimkan kembali </b> risk ini kepada risk owner untuk <b> dilakukan revisi </b>?'
,p_confirm_style=>'information'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'    l_need_revision_count NUMBER;',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    SELECT COUNT(*)',
'    INTO l_need_revision_count',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW',
'    WHERE ID = :P19_RISK_ID',
'      AND (',
'            REVIEW_KPI = ''Need Revision''',
'            OR REVIEW_KPI_ACTIVITY = ''Need Revision''',
'            OR REVIEW_INHERENT_RISK = ''Need Revision''',
'            OR REVIEW_INHERENT_LOSS_EVENT = ''Need Revision''',
'            OR REVIEW_INHERENT_CAUSE = ''Need Revision''',
'            OR REVIEW_INHERENT_CONSEQUENCES = ''Need Revision''',
'            OR REVIEW_INHERENT_OPPORTUNITY = ''Need Revision''',
'            OR REVIEW_INHERENT_IMPACT = ''Need Revision''',
'            OR REVIEW_INHERENT_LIKELIHOOD = ''Need Revision''',
'            OR REVIEW_INHERENT_IMPACT_REASON = ''Need Revision''',
'            OR REVIEW_INHERENT_LIKELIHOOD_REASON = ''Need Revision''',
'            OR REVIEW_INHERENT_EXISTING_CONTROL = ''Need Revision''',
'            OR REVIEW_RESIDUAL_IMPACT = ''Need Revision''',
'            OR REVIEW_RESIDUAL_LIKELIHOOD = ''Need Revision''',
'            OR REVIEW_RESIDUAL_IMPACT_REASON = ''Need Revision''',
'            OR REVIEW_RESIDUAL_LIKELIHOOD_REASON = ''Need Revision''',
'            OR REVIEW_RESIDUAL_TREATMENT_PLAN = ''Need Revision''',
'            OR REVIEW_RESIDUAL_DUE_DATE = ''Need Revision''',
'            OR REVIEW_RESIDUAL_TREATMENT_PIC = ''Need Revision''',
'            OR REVIEW_EXPECTED_RISK_IMPACT = ''Need Revision''',
'            OR REVIEW_EXPECTED_RISK_LIKELIHOOD = ''Need Revision''',
'      );',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'            p_application_id  => :APP_ID,',
'            p_user_name       => :APP_USER,',
'            p_role_static_id  => ''RISK_MANAGEMENT'') ',
'        AND NOT APEX_ACL.HAS_USER_ROLE (',
'            p_application_id  => :APP_ID,',
'            p_user_name       => :APP_USER,',
'            p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status = ''ON REVIEW'' AND l_need_revision_count > 0 THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-minus-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(110835997585522498282)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Review'
,p_static_id=>'review'
,p_button_static_id=>'Review_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Review'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:42:&SESSION.::&DEBUG.::P42_ID:&P19_RISK_ID.'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''ON REVIEW'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-pencil-square-o'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109368558261903019674)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109368554438858014986)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_static_id=>'SAVE_BUTTON'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_confirm_message=>'Apakah Anda yakin informasi yang diberikan berikan sudah benar?'
,p_button_condition=>'P19_RISK_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(114690051122807850990)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Sent_for_Revision'
,p_static_id=>'sent-for-revision'
,p_button_static_id=>'Sent_for_Revision'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sent for Revision'
,p_button_position=>'NEXT'
,p_confirm_message=>'Apakah Anda yakin akan <b> mengirimkan kembali </b> risk ini kepada risk owner untuk <b> dilakukan revisi </b>?'
,p_confirm_style=>'information'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'    OR ',
'        APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'') ',
'    AND',
'    NOT APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'') ',
'    THEN',
'        IF v_status IN (''NEED REVISION'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-minus-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109360719709604410393)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Submit_for_Approval'
,p_static_id=>'submit-for-approval'
,p_button_static_id=>'Submit_for_Approval_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit For Approval'
,p_button_position=>'PREVIOUS'
,p_confirm_message=>'Apakah Anda yakin akan mengirimkan risk ini kepada supervisor atau unit head dari risk owner terkait untuk <b> dilakukan approval </b>?'
,p_confirm_style=>'information'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'    l_approve_count NUMBER;',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    SELECT COUNT(*)',
'    INTO l_approve_count',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW',
'    WHERE ID = :P19_RISK_ID',
'      AND REVIEW_KPI = ''Approve''',
'      AND REVIEW_KPI_ACTIVITY = ''Approve''',
'      AND REVIEW_INHERENT_RISK = ''Approve''',
'      AND REVIEW_INHERENT_LOSS_EVENT = ''Approve''',
'      AND REVIEW_INHERENT_CAUSE = ''Approve''',
'      AND REVIEW_INHERENT_CONSEQUENCES = ''Approve''',
'      AND REVIEW_INHERENT_OPPORTUNITY = ''Approve''',
'      AND REVIEW_INHERENT_IMPACT = ''Approve''',
'      AND REVIEW_INHERENT_LIKELIHOOD = ''Approve''',
'      AND REVIEW_INHERENT_IMPACT_REASON = ''Approve''',
'      AND REVIEW_INHERENT_LIKELIHOOD_REASON = ''Approve''',
'      AND REVIEW_INHERENT_EXISTING_CONTROL = ''Approve''',
'      AND REVIEW_RESIDUAL_IMPACT = ''Approve''',
'      AND REVIEW_RESIDUAL_LIKELIHOOD = ''Approve''',
'      AND REVIEW_RESIDUAL_IMPACT_REASON = ''Approve''',
'      AND REVIEW_RESIDUAL_LIKELIHOOD_REASON = ''Approve''',
'      AND REVIEW_RESIDUAL_TREATMENT_PLAN = ''Approve''',
'      AND REVIEW_RESIDUAL_DUE_DATE = ''Approve''',
'      AND REVIEW_RESIDUAL_TREATMENT_PIC = ''Approve''',
'      AND REVIEW_EXPECTED_RISK_IMPACT = ''Approve''',
'      AND REVIEW_EXPECTED_RISK_LIKELIHOOD = ''Approve'';',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''ON REVIEW'' AND l_approve_count = 1 THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-angle-double-up'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(110835997676034498283)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Submit_for_Review'
,p_static_id=>'submit-for-review'
,p_button_static_id=>'Submit_for_Review_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit For Review'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR''',
'       )',
'    THEN',
'        IF l_status IN (''ON PROGRESS'', ''ON REVISION'') THEN',
'            RETURN TRUE;',
'        ELSE',
'            RETURN FALSE;',
'        END IF;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-angle-double-up'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(110835998397283498290)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_button_name=>'Submitted_for_Approval'
,p_static_id=>'submitted-for-approval'
,p_button_static_id=>'Submitted_for_Approval_button'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submitted For Approval'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P19_RISK_ID;',
'',
'    IF APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT''',
'       ) AND l_status = ''SUBMITTED FOR APPROVAL'' THEN',
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'FUNCTION_BODY'
,p_icon_css_classes=>'fa-check-circle'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812725302632450112)
,p_name=>'P19_PERIOD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(109407548230978137461)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(109357392241558843207)
,p_name=>'P19_RISK_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109407548230978137461)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812725458416450113)
,p_name=>'P19_RISK_OWNER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(109407548230978137461)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13735764998654981672)
,p_name=>'P19_STATUS_LINK'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109378922804235528992)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13761508837493552193)
,p_name=>'P19_URL_APP'
,p_item_sequence=>20
,p_item_default=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    APEX_UTIL.HOST_URL(NULL)',
'FROM DUAL'))
,p_item_default_type=>'SQL_QUERY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109362760398280158196)
,p_name=>'Background Color Change'
,p_static_id=>'background-color-change'
,p_event_sequence=>70
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109393222725815848069)
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterrefresh'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109362760510227158197)
,p_event_id=>wwv_flow_imp.id(109362760398280158196)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    '$(''td>div.highlight_row1'').each(function() {',
    '    $(this).closest(''tr'').addClass( $(this).attr("class") ) ;',
    '});')))).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109362758145901158173)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109393222725815848069)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109362758254298158174)
,p_event_id=>wwv_flow_imp.id(109362758145901158173)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109393222725815848069)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109371403968337084266)
,p_name=>'Refresh_1_1_1'
,p_static_id=>'refresh-10'
,p_event_sequence=>110
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109370850272770782575)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109371404018535084267)
,p_event_id=>wwv_flow_imp.id(109371403968337084266)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109370850272770782575)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109377116576900262392)
,p_name=>'Refresh_1_1_1_1'
,p_static_id=>'refresh-11'
,p_event_sequence=>120
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109370850272770782575)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377116651337262393)
,p_event_id=>wwv_flow_imp.id(109377116576900262392)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109375061066240180990)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109378955960264615871)
,p_name=>'Refresh_1_1_1_1_1'
,p_static_id=>'refresh-12'
,p_event_sequence=>130
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109370850272770782575)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109378956066771615872)
,p_event_id=>wwv_flow_imp.id(109378955960264615871)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109378922804235528992)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109363868740399240077)
,p_name=>'Refresh_5'
,p_static_id=>'refresh-2'
,p_event_sequence=>20
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109363610719067414288)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109363868806754240078)
,p_event_id=>wwv_flow_imp.id(109363868740399240077)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109363610719067414288)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109377116998557262397)
,p_name=>'Refresh_5_2'
,p_static_id=>'refresh-3'
,p_event_sequence=>30
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109363610719067414288)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109377117116919262398)
,p_event_id=>wwv_flow_imp.id(109377116998557262397)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109376080246168165377)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376505777641042405)
,p_name=>'Refresh_5_1'
,p_static_id=>'refresh-4'
,p_event_sequence=>40
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109375061066240180990)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376505805867042406)
,p_event_id=>wwv_flow_imp.id(109376505777641042405)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109375061066240180990)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109376505974604042407)
,p_name=>'Refresh_5_1_1'
,p_static_id=>'refresh-5'
,p_event_sequence=>50
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109376080246168165377)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109376505994149042408)
,p_event_id=>wwv_flow_imp.id(109376505974604042407)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109376080246168165377)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109362759502910158187)
,p_name=>'Refresh_4'
,p_static_id=>'refresh-6'
,p_event_sequence=>60
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109393193748108838458)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109362759635068158188)
,p_event_id=>wwv_flow_imp.id(109362759502910158187)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109393193748108838458)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109362759098369158183)
,p_name=>'Refresh_2'
,p_static_id=>'refresh-7'
,p_event_sequence=>80
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109393097401973833390)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109362759215114158184)
,p_event_id=>wwv_flow_imp.id(109362759098369158183)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109393097401973833390)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109362758746964158179)
,p_name=>'Refresh_1'
,p_static_id=>'refresh-8'
,p_event_sequence=>90
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109393179644781836374)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109362758818778158180)
,p_event_id=>wwv_flow_imp.id(109362758746964158179)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109393179644781836374)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(109362758903651158181)
,p_name=>'Refresh_1_1'
,p_static_id=>'refresh-9'
,p_event_sequence=>100
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109407548230978137461)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(109362758994817158182)
,p_event_id=>wwv_flow_imp.id(109362758903651158181)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109407548230978137461)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(110835998196695498288)
,p_name=>'Reload Page'
,p_static_id=>'reload-page'
,p_event_sequence=>140
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109378922804235528992)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(110835999499327498301)
,p_event_id=>wwv_flow_imp.id(110835998196695498288)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'location.reload();')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13735765133385981673)
,p_name=>'Set STATUS_LINK Value'
,p_static_id=>'set-status-link-value'
,p_event_sequence=>160
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13735765206009981674)
,p_event_id=>wwv_flow_imp.id(13735765133385981673)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_submit', 'P19_RISK_ID,P19_STATUS_LINK',
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'declare',
    '  v_status_link varchar2(4000);',
    'begin',
    '  select case ',
    '         when STATUS = ''OPEN'' then ''f?p=&APP_ID.:73:&APP_SESSION.::::'' ',
    '         when STATUS = ''ON PROGRESS'' then ''f?p=&APP_ID.:74:&APP_SESSION.::::''',
    '         when STATUS = ''SUBMITTED FOR REVIEW'' then ''f?p=&APP_ID.:75:&APP_SESSION.::::''',
    '         when STATUS = ''ON REVIEW'' then ''f?p=&APP_ID.:76:&APP_SESSION.::::''',
    '         when STATUS = ''SUBMITTED FOR APPROVAL'' then ''f?p=&APP_ID.:80:&APP_SESSION.::::''',
    '         when STATUS = ''APPROVED'' then ''f?p=&APP_ID.:81:&APP_SESSION.::::''',
    '         when STATUS = ''NEED REVISION'' then ''f?p=&APP_ID.:77:&APP_SESSION.::::''',
    '         when STATUS = ''ON REVISION'' then ''f?p=&APP_ID.:78:&APP_SESSION.::::''',
    '         when STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' then ''f?p=&APP_ID.:79:&APP_SESSION.::::''',
    '         end as STATUS_LINK',
    '  into v_status_link',
    '  from XTD_PRTDV_DEPT_KPI',
    '  where ID = :P19_RISK_ID;',
    '  ',
    '  :P19_STATUS_LINK := v_status_link;',
    'end;',
    '')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13735765564265981678)
,p_name=>'Set STATUS_LINK Value on Change'
,p_static_id=>'set-status-link-value-on-change'
,p_event_sequence=>170
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P19_STATUS_LINK'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13735765722958981679)
,p_event_id=>wwv_flow_imp.id(13735765564265981678)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_submit', 'P19_RISK_ID,P19_STATUS_LINK',
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'declare',
    '  v_status_link varchar2(4000);',
    'begin',
    '  select case ',
    '         when STATUS = ''OPEN'' then ''f?p=&APP_ID.:73:&APP_SESSION.::::'' ',
    '         when STATUS = ''ON PROGRESS'' then ''f?p=&APP_ID.:74:&APP_SESSION.::::''',
    '         when STATUS = ''SUBMITTED FOR REVIEW'' then ''f?p=&APP_ID.:75:&APP_SESSION.::::''',
    '         when STATUS = ''ON REVIEW'' then ''f?p=&APP_ID.:76:&APP_SESSION.::::''',
    '         when STATUS = ''SUBMITTED FOR APPROVAL'' then ''f?p=&APP_ID.:80:&APP_SESSION.::::''',
    '         when STATUS = ''APPROVED'' then ''f?p=&APP_ID.:81:&APP_SESSION.::::''',
    '         when STATUS = ''NEED REVISION'' then ''f?p=&APP_ID.:77:&APP_SESSION.::::''',
    '         when STATUS = ''ON REVISION'' then ''f?p=&APP_ID.:78:&APP_SESSION.::::''',
    '         when STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' then ''f?p=&APP_ID.:79:&APP_SESSION.::::''',
    '         end as STATUS_LINK',
    '  into v_status_link',
    '  from XTD_PRTDV_DEPT_KPI',
    '  where ID = :P19_RISK_ID;',
    '  ',
    '  :P19_STATUS_LINK := v_status_link;',
    'end;',
    '')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(110835999827463498305)
,p_process_sequence=>120
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Approve'
,p_static_id=>'approve'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 6)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P19_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(110835999644491498303)
,p_internal_uid=>97101585605604514136
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(110835998093324498287)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Claim'
,p_static_id=>'claim'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 4)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P19_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(110835997729166498284)
,p_internal_uid=>97101583871465514118
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733199821609732383)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Claim_Revision'
,p_static_id=>'claim-revision'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 4)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P19_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13733148917463972905)
,p_internal_uid=>7655958882098914
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122600784264185699768)
,p_process_sequence=>190
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Clear Button'
,p_static_id=>'clear-button'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DELETE FROM  XTD_PRTDV_DEPT_KPI_AFTER',
'WHERE DEPT_KPI_MASTER_ID = :P19_RISK_ID;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(112720406886103815775)
,p_internal_uid=>108866370042326715599
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(122181936997282897399)
,p_process_sequence=>150
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_BEFORE'
,p_static_id=>'insert-into-prtdv-dept-kpi-before'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    ',
'    BEGIN',
'        MERGE INTO XTD_PRTDV_DEPT_KPI_BEFORE q',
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
'            WHERE p.ID = :P19_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(110835997676034498283)
,p_internal_uid=>108447522775423913230
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112863694277710434384)
,p_process_sequence=>160
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVIEW (Claim)'
,p_static_id=>'insert-into-prtdv-dept-kpi-review-claim'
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
'            WHERE p.ID = :P19_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(110835997729166498284)
,p_internal_uid=>99129280055851450215
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733199719292732382)
,p_process_sequence=>170
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVIEW (Claim Revision)'
,p_static_id=>'insert-into-prtdv-dept-kpi-review-claim-revision'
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
'            WHERE p.ID = :P19_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(13733148917463972905)
,p_internal_uid=>7655856565098913
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13733149003174972906)
,p_process_sequence=>180
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Insert into PRTDV_DEPT_KPI_REVIEW_REVISION'
,p_static_id=>'insert-into-prtdv-dept-kpi-review-revision'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    ',
'    BEGIN',
'        MERGE INTO XTD_PRTDV_DEPT_KPI_REVISION q',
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
'            WHERE p.ID = :P19_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(13733148917463972905)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>7605140447339437
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(112720406924420815776)
,p_process_sequence=>130
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Need Revision'
,p_static_id=>'need-revision'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 7)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P19_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(112720406886103815775)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>98985992702561831607
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13763561054295259927)
,p_process_sequence=>140
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Need Revision 2'
,p_static_id=>'need-revision-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- DECLARE',
'-- BEGIN',
'--     UPDATE XTD_PRTDV_DEPT_KPI',
'--     SET ',
'--         -- APPROVED_RISK_REGISTER = :APP_USER,',
'--         STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 7)',
'--         -- APPROVED_DATE = SYSDATE',
'--     WHERE ID = :P19_RISK_ID;',
'--     COMMIT;',
'-- END;',
'',
'DECLARE',
'  v_user_name    VARCHAR(2000);',
'  v_risk_id      VARCHAR2(50);',
'  v_risk_issue   VARCHAR2(255);',
'  v_date_submit  VARCHAR2(50);',
'  v_due_date     VARCHAR2(50);',
'  v_placeholders VARCHAR2(4000);',
'  v_revision_link VARCHAR(2000);',
'  v_risk_item_id VARCHAR(2000);',
'  ',
'BEGIN',
'  UPDATE XTD_PRTDV_DEPT_KPI',
'  SET ',
'    STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 7)',
'  WHERE ID = :P19_RISK_ID;',
'',
'  COMMIT;',
'',
'  SELECT RISK_ID, INHERENT_LOSS_EVENT',
'    INTO v_risk_id, v_risk_issue',
'    FROM XTD_PRTDV_DEPT_KPI',
'   WHERE ID = :P19_RISK_ID;',
'',
'  SELECT UPDATED_BY',
'    INTO v_user_name',
'    FROM XTD_PRTDV_DEPT_KPI',
'  WHERE ID = :P19_RISK_ID;',
'  ',
'  v_date_submit := TO_CHAR(',
'                     CAST(CURRENT_TIMESTAMP AT TIME ZONE ''Asia/Jakarta'' AS DATE),',
'                     ''DD-MON-YYYY HH24:MI:SS''',
'                   );',
'',
'  v_due_date := TO_CHAR(',
'                  CAST(CURRENT_TIMESTAMP AT TIME ZONE ''Asia/Jakarta'' AS DATE) + 3,',
'                  ''DD-MON-YYYY HH24:MI:SS''',
'                );',
'',
'  v_revision_link := :P19_URL_APP || apex_util.prepare_url(p_url => ''f?p=''',
'				|| :APP_ID',
'				|| '':51:''',
'				|| ''0::NO::P51_RISK_ID:''',
'				|| :P19_RISK_ID',
'				|| '''');',
'',
'  v_placeholders := ''{',
'    "USER_NAME": "'' ||v_user_name || ''",',
'    "RISK_ID": "'' || v_risk_id || ''",',
'    "RISK_ISSUE": "'' || v_risk_issue || ''",',
'    "DATE_SUBMIT": "'' || v_date_submit || ''",',
'    "DUE_DATE": "'' || v_due_date || ''",',
'    "REVISION_LINK": "''|| v_revision_link  ||''"',
'  }'';',
'',
'  apex_mail.send(',
'    p_template_static_id => ''NEED_REVISION'',',
'    p_placeholders       => v_placeholders,',
'    p_to                 => v_user_name,',
'    -- p_to                 => ''manuel.nicholas@limamail.net'',',
'    -- p_bcc                 => ''manuel.nicholas@limamail.net'', -- commented out on 11-JUL-2025 by manuelnic',
'    p_from               => ''risk.management@limamail.net''',
'  );',
'  COMMIT;',
'',
'  APEX_MAIL.PUSH_QUEUE;',
'  ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(112720406886103815775)
,p_internal_uid=>38017191567626458
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13812816478197498066)
,p_process_sequence=>210
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set P19_PERIOD'
,p_static_id=>'set-p19-period'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PERIOD',
'INTO :P19_PERIOD',
'FROM ',
'    XTD_PRTDV_DEPT_KPI',
'WHERE',
'    ID = :P19_RISK_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>87272615469864597
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13812816256295497159)
,p_process_sequence=>200
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set P19_RISK_ID'
,p_static_id=>'set-p19-risk-id'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ID',
'INTO :P19_RISK_ID',
'FROM XTD_PRTDV_DEPT_KPI',
'WHERE ID = :P19_RISK_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>87272393567863690
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13812816860013498674)
,p_process_sequence=>220
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set P19_RISK_OWNER'
,p_static_id=>'set-p19-risk-owner'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT RISK_OWNER',
'INTO :P19_RISK_OWNER',
'FROM ',
'    XTD_PRTDV_DEPT_KPI',
'WHERE',
'    ID = :P19_RISK_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>87272997285865205
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(109378956371857615875)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Approval'
,p_static_id=>'submit-for-approval'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P19_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109360719709604410393)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>39964585282278515
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13763567411973571350)
,p_process_sequence=>60
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Approval 2'
,p_static_id=>'submit-for-approval-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- DECLARE ',
'-- BEGIN',
'--     UPDATE XTD_PRTDV_DEPT_KPI',
'--     SET ',
'--         -- APPROVED_RISK_REGISTER = :APP_USER,',
'--         STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'--         -- APPROVED_DATE = SYSDATE',
'--     WHERE ID = :P19_RISK_ID;',
'--     COMMIT;',
'-- END;',
'',
'DECLARE',
'  v_user_name    VARCHAR(2000);',
'  v_risk_id      VARCHAR2(50);',
'  v_risk_issue   VARCHAR2(255);',
'  v_date_submit  VARCHAR2(50);',
'  v_due_date     VARCHAR2(50);',
'  v_placeholders VARCHAR2(4000);',
'  v_approval_link VARCHAR(2000);',
'  ',
'BEGIN',
'  UPDATE XTD_PRTDV_DEPT_KPI',
'  SET ',
'    STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'  WHERE ID = :P19_RISK_ID;',
'',
'  COMMIT;',
'',
'  SELECT RISK_ID, INHERENT_LOSS_EVENT',
'    INTO v_risk_id, v_risk_issue',
'    FROM XTD_PRTDV_DEPT_KPI',
'   WHERE ID = :P19_RISK_ID;',
'',
'--    SELECT USERNAME',
'--     INTO v_user_name',
'--     FROM XTD_USER_EMP',
'--   WHERE JABATAN = ''UNIT_HEAD''',
'--   AND DIVISION = (SELECT DIVISION FROM XTD_PRTDV_DEPT_KPI WHERE ID = :P19_RISK_ID);',
'',
'  SELECT DISTINCT EMAIL',
'    INTO v_user_name',
'    FROM XTD_USER_EMP',
'   WHERE JABATAN IN (''SUPERVISOR'', ''UNIT_HEAD'')',
'     AND (',
'           (SELECT DISTINCT RISK_OWNER ',
'              FROM XTD_PRTDV_DEPT_KPI ',
'             WHERE ID = :P51_RISK_ID) IS NOT NULL',
'           AND DEPARTMENT = (SELECT DISTINCT RISK_OWNER ',
'                               FROM XTD_PRTDV_DEPT_KPI ',
'                              WHERE ID = :P51_RISK_ID)',
'           OR',
'           (SELECT DISTINCT RISK_OWNER ',
'              FROM XTD_PRTDV_DEPT_KPI ',
'             WHERE ID = :P51_RISK_ID) IS NULL',
'           AND DIVISION = (SELECT DISTINCT DIVISION ',
'                             FROM XTD_PRTDV_DEPT_KPI ',
'                            WHERE ID = :P51_RISK_ID)',
'         );',
'',
'  v_approval_link := :P19_URL_APP || apex_util.prepare_url(p_url => ''f?p=''',
'				|| :APP_ID',
'				|| '':51:''',
'				|| ''0::NO::P51_RISK_ID:''',
'				|| :P19_RISK_ID',
'				|| '''');',
'  ',
'  v_date_submit := TO_CHAR(',
'                     CAST(CURRENT_TIMESTAMP AT TIME ZONE ''Asia/Jakarta'' AS DATE),',
'                     ''DD-MON-YYYY HH24:MI:SS''',
'                   );',
'',
'  v_due_date := TO_CHAR(',
'                  CAST(CURRENT_TIMESTAMP AT TIME ZONE ''Asia/Jakarta'' AS DATE) + 3,',
'                  ''DD-MON-YYYY HH24:MI:SS''',
'                );',
'',
'',
'  v_placeholders := ''{',
'    "USER_NAME": "'' ||v_user_name || ''",',
'    "RISK_ID": "'' || v_risk_id || ''",',
'    "RISK_ISSUE": "'' || v_risk_issue || ''",',
'    "DATE_SUBMIT": "'' || v_date_submit || ''",',
'    "DUE_DATE": "'' || v_due_date || ''",',
'    "APPROVAL_LINK": "''|| v_approval_link  ||''"',
'  }'';',
'',
'  apex_mail.send(',
'    p_template_static_id => ''SUBMITTED_FOR_APPROVAL'',',
'    p_placeholders       => v_placeholders,',
'    p_to                 => v_user_name,',
'    -- p_to                 => ''manuel.nicholas@limamail.net'',',
'    p_cc                 => ''manuel.nicholas@limamail.net'',',
'    p_from               => ''risk.management@limamail.net''',
'  );',
'  COMMIT;',
'',
'  APEX_MAIL.PUSH_QUEUE;',
'  ',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109360719709604410393)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>38023549245937881
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13764949877585576694)
,p_process_sequence=>70
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Approval 3'
,p_static_id=>'submit-for-approval-3'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_user_name      VARCHAR2(2000);',
'  v_risk_id        VARCHAR2(50);',
'  v_risk_issue     VARCHAR2(255);',
'  v_date_submit    VARCHAR2(50);',
'  v_due_date       VARCHAR2(50);',
'  v_placeholders   VARCHAR2(4000);',
'  v_approval_link  VARCHAR2(2000);',
'  v_risk_owner     VARCHAR2(255);',
'  v_division       VARCHAR2(255);',
'  v_directorate    VARCHAR2(255);',
'  v_company        VARCHAR2(255);',
'  ',
'BEGIN',
'  SELECT RISK_ID, INHERENT_LOSS_EVENT, RISK_OWNER, DIVISION, DIRECTORATE, COMPANY',
'    INTO v_risk_id, v_risk_issue, v_risk_owner, v_division, v_directorate, v_company',
'    FROM XTD_PRTDV_DEPT_KPI',
'   WHERE ID = :P19_RISK_ID;',
'',
'  SELECT DISTINCT EMAIL',
'    INTO v_user_name',
'    FROM XTD_USER_EMP',
'   WHERE JABATAN IN (''SUPERVISOR'', ''UNIT_HEAD'')',
'     AND DEPARTMENT = v_risk_owner',
'     AND DIVISION = v_division',
'     AND DIRECTORATE = v_directorate',
'     AND COMPANY = v_company;',
'',
'  v_approval_link := :P19_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P19_RISK_ID',
'                     );',
'',
'  v_date_submit := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'', ''DD-MON-YYYY HH24:MI:SS'');',
'  v_due_date := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'' + 3, ''DD-MON-YYYY HH24:MI:SS'');',
'',
'  v_placeholders := JSON_OBJECT(',
'    ''USER_NAME'' VALUE v_user_name,',
'    ''RISK_ID'' VALUE v_risk_id,',
'    ''RISK_ISSUE'' VALUE v_risk_issue,',
'    ''DATE_SUBMIT'' VALUE v_date_submit,',
'    ''DUE_DATE'' VALUE v_due_date,',
'    ''APPROVAL_LINK'' VALUE v_approval_link',
'  );',
'',
'  apex_mail.send(',
'    p_template_static_id => ''SUBMITTED_FOR_APPROVAL'',',
'    p_placeholders       => v_placeholders,',
'    p_to                 => v_user_name,',
'    p_cc                 => ''manuel.nicholas@limamail.net'',',
'    p_from               => ''risk.management@limamail.net''',
'  );',
'',
'  APEX_MAIL.PUSH_QUEUE;',
'',
'  UPDATE XTD_PRTDV_DEPT_KPI',
'  SET STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'  WHERE ID = :P19_RISK_ID;',
'',
'  COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109360719709604410393)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>39406014857943225
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13774696595919072515)
,p_process_sequence=>80
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Approval (FINAL)'
,p_static_id=>'submit-for-approval-final'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_user_name      VARCHAR2(2000);',
'  v_risk_id        VARCHAR2(50);',
'  v_risk_issue     VARCHAR2(255);',
'  v_date_submit    VARCHAR2(50);',
'  v_due_date       VARCHAR2(50);',
'  v_placeholders   VARCHAR2(4000);',
'  v_approval_link  VARCHAR2(2000);',
'  v_risk_owner     VARCHAR2(255);',
'  v_division       VARCHAR2(255);',
'  v_directorate    VARCHAR2(255);',
'  v_company        VARCHAR2(255);',
'  v_email_list     VARCHAR2(4000);',
'  ',
'BEGIN',
'  SELECT RISK_ID, INHERENT_LOSS_EVENT, RISK_OWNER, DIVISION, DIRECTORATE, COMPANY',
'    INTO v_risk_id, v_risk_issue, v_risk_owner, v_division, v_directorate, v_company',
'    FROM XTD_PRTDV_DEPT_KPI',
'   WHERE ID = :P19_RISK_ID;',
'',
'  FOR rec IN (',
'    SELECT DISTINCT EMAIL',
'      FROM XTD_USER_EMP',
'     WHERE JABATAN IN (''SUPERVISOR'', ''UNIT_HEAD'')',
'       AND (DEPARTMENT = v_risk_owner OR DEPARTMENT IS NULL)',
'       AND DIVISION = v_division',
'       AND DIRECTORATE = v_directorate',
'       AND COMPANY = v_company',
'  ) LOOP',
'    IF v_email_list IS NULL THEN',
'      v_email_list := rec.EMAIL;',
'    ELSE',
'      v_email_list := v_email_list || '','' || rec.EMAIL;',
'    END IF;',
'  END LOOP;',
'',
'  IF v_email_list IS NULL THEN',
'    RAISE_APPLICATION_ERROR(-20001, ''Tidak ada email yang ditemukan untuk kondisi yang diberikan.'');',
'  END IF;',
'',
'  v_approval_link := :P19_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P19_RISK_ID',
'                     );',
'',
'  v_date_submit := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'', ''DD-MON-YYYY HH24:MI:SS'');',
'  v_due_date := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'' + 3, ''DD-MON-YYYY HH24:MI:SS'');',
'',
'  v_placeholders := JSON_OBJECT(',
'    ''USER_NAME'' VALUE v_user_name,',
'    ''RISK_ID'' VALUE v_risk_id,',
'    ''RISK_ISSUE'' VALUE v_risk_issue,',
'    ''DATE_SUBMIT'' VALUE v_date_submit,',
'    ''DUE_DATE'' VALUE v_due_date,',
'    ''APPROVAL_LINK'' VALUE v_approval_link',
'  );',
'',
'  apex_mail.send(',
'    p_template_static_id => ''SUBMITTED_FOR_APPROVAL'',',
'    p_placeholders       => v_placeholders,',
'    p_to                 => v_email_list,',
'    -- p_to                 => ''manuel.nicholas@limamail.net'',',
'    p_cc                 => ''manuel.nicholas@limamail.net'',',
'    p_from               => ''risk.management@limamail.net''',
'  );',
'',
'  APEX_MAIL.PUSH_QUEUE;',
'',
'  UPDATE XTD_PRTDV_DEPT_KPI',
'     SET STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'   WHERE ID = :P19_RISK_ID;',
'',
'  COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109360719709604410393)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>49152733191439046
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13780153217036869272)
,p_process_sequence=>90
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Approval (FINAL) (rev.)'
,p_static_id=>'submit-for-approval-final-rev'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_user_name      VARCHAR2(2000) := :APP_USER;',
'  v_risk_id        VARCHAR2(50);',
'  v_risk_issue     VARCHAR2(255);',
'  v_date_submit    VARCHAR2(50);',
'  v_due_date       VARCHAR2(50);',
'  v_placeholders   CLOB;',
'  v_approval_link  VARCHAR2(2000);',
'  v_risk_owner     VARCHAR2(255);',
'  v_division       VARCHAR2(255);',
'  v_directorate    VARCHAR2(255);',
'  v_company        VARCHAR2(255);',
'  v_email_list     VARCHAR2(4000) := '''';',
'  v_status_id      NUMBER := 5;',
'  v_email_count    NUMBER := 0;',
'  ',
'BEGIN',
'  BEGIN',
'    SELECT RISK_ID, INHERENT_LOSS_EVENT, RISK_OWNER, DIVISION, DIRECTORATE, COMPANY',
'      INTO v_risk_id, v_risk_issue, v_risk_owner, v_division, v_directorate, v_company',
'      FROM XTD_PRTDV_DEPT_KPI',
'     WHERE ID = :P19_RISK_ID;',
'  EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'      RAISE_APPLICATION_ERROR(-20002, ''Risk Register dengan ID '' || :P19_RISK_ID || '' tidak ditemukan.'');',
'    WHEN OTHERS THEN',
'      RAISE_APPLICATION_ERROR(-20003, ''Gagal mengambil Risk Register: '' || SQLERRM);',
'  END;',
'',
'  FOR rec IN (',
'    SELECT DISTINCT EMAIL',
'      FROM XTD_USER_EMP',
'     WHERE JABATAN IN (''SUPERVISOR'', ''UNIT_HEAD'')',
'       AND (DEPARTMENT = v_risk_owner OR DEPARTMENT IS NULL)',
'       AND DIVISION = v_division',
'       AND DIRECTORATE = v_directorate',
'       AND COMPANY = v_company',
'       AND EMAIL IS NOT NULL',
'  ) LOOP',
'    IF rec.EMAIL IS NOT NULL THEN',
'      IF v_email_list IS NOT NULL AND LENGTH(v_email_list) > 0 THEN',
'        v_email_list := v_email_list || '','';',
'      END IF;',
'      v_email_list := v_email_list || rec.EMAIL;',
'      v_email_count := v_email_count + 1;',
'    END IF;',
'  END LOOP;',
'',
'  IF v_email_count = 0 THEN',
'    RAISE_APPLICATION_ERROR(-20001, ''Tidak ada email yang ditemukan untuk kondisi yang diberikan. '' ||',
'                                   ''Risk Owner: '' || v_risk_owner || '', '' ||',
'                                   ''Division: '' || v_division || '', '' ||',
'                                   ''Directorate: '' || v_directorate || '', '' ||',
'                                   ''Company: '' || v_company);',
'  END IF;',
'',
'  v_approval_link := :P19_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P19_RISK_ID,',
'                       p_checksum_type => ''SESSION''',
'                     );',
'',
'  v_date_submit := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'', ''DD-MON-YYYY HH24:MI:SS'');',
'  v_due_date := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'' + INTERVAL ''3'' DAY, ''DD-MON-YYYY HH24:MI:SS'');',
'',
'  BEGIN',
'    v_placeholders := ''{"USER_NAME":"'' || REPLACE(v_user_name, ''"'', ''\"'') || ',
'                      ''","RISK_ID":"'' || REPLACE(v_risk_id, ''"'', ''\"'') || ',
'                      ''","RISK_ISSUE":"'' || REPLACE(v_risk_issue, ''"'', ''\"'') || ',
'                      ''","DATE_SUBMIT":"'' || v_date_submit || ',
'                      ''","DUE_DATE":"'' || v_due_date || ',
'                      ''","APPROVAL_LINK":"'' || REPLACE(v_approval_link, ''"'', ''\"'') || ''"}'';',
'  EXCEPTION',
'    WHEN OTHERS THEN',
'      RAISE_APPLICATION_ERROR(-20004, ''Gagal membuat JSON untuk email template: '' || SQLERRM);',
'  END;',
'',
'  BEGIN',
'    apex_mail.send(',
'      p_to                 => v_email_list,',
'      p_from               => ''risk.management@limamail.net'',',
'      p_template_static_id => ''SUBMITTED_FOR_APPROVAL'',',
'      p_placeholders       => v_placeholders',
'    );',
'    ',
'    APEX_MAIL.PUSH_QUEUE;',
'  EXCEPTION',
'    WHEN OTHERS THEN',
'      RAISE_APPLICATION_ERROR(-20005, ''Gagal mengirim email: '' || SQLERRM);',
'  END;',
'',
'  BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'       SET STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = v_status_id),',
'           UPDATED_DATE = SYSDATE,',
'           UPDATED_BY = v_user_name',
'     WHERE ID = :P19_RISK_ID;',
'     ',
'    COMMIT;',
'  EXCEPTION',
'    WHEN OTHERS THEN',
'      ROLLBACK;',
'      RAISE_APPLICATION_ERROR(-20006, ''Gagal update status risiko: '' || SQLERRM);',
'  END;',
'  ',
'  APEX_APPLICATION.G_PRINT_SUCCESS_MESSAGE := ''Risk '' || v_risk_id || '' berhasil diajukan untuk approval. Email notifikasi telah dikirim ke '' || v_email_count || '' penerima.'';',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109360719709604410393)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>54609354309235803
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13780153451289869274)
,p_process_sequence=>100
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Approval (FINAL) (rev.)_1'
,p_static_id=>'submit-for-approval-final-rev-2'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_risk_id        VARCHAR2(50);',
'  v_risk_issue     VARCHAR2(255);',
'  v_date_submit    VARCHAR2(50);',
'  v_due_date       VARCHAR2(50);',
'  v_placeholders   VARCHAR2(4000);',
'  v_approval_link  VARCHAR2(2000);',
'  v_risk_owner     VARCHAR2(255);',
'  v_division       VARCHAR2(255);',
'  v_directorate    VARCHAR2(255);',
'  v_company        VARCHAR2(255);',
'  v_user_name      VARCHAR2(255);',
'  ',
'  CURSOR c_recipients IS',
'    SELECT DISTINCT EMAIL',
'    FROM XTD_USER_EMP',
'    WHERE JABATAN IN (''SUPERVISOR'', ''UNIT_HEAD'')',
'      AND DEPARTMENT = v_risk_owner',
'      AND DIVISION = v_division',
'      AND DIRECTORATE = v_directorate',
'      AND COMPANY = v_company;',
'  ',
'  v_recipient_list VARCHAR2(4000) := '''';',
'  ',
'BEGIN',
'  SELECT RISK_ID, INHERENT_LOSS_EVENT, RISK_OWNER, DIVISION, DIRECTORATE, COMPANY',
'    INTO v_risk_id, v_risk_issue, v_risk_owner, v_division, v_directorate, v_company',
'    FROM XTD_PRTDV_DEPT_KPI',
'   WHERE ID = :P19_RISK_ID;',
'',
'  v_approval_link := :P19_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P19_RISK_ID',
'                     );',
'',
'  v_date_submit := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'', ''DD-MON-YYYY HH24:MI:SS'');',
'  v_due_date := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'' + 3, ''DD-MON-YYYY HH24:MI:SS'');',
'',
'  v_placeholders := JSON_OBJECT(',
'    ''USER_NAME'' VALUE ''Approver'',',
'    ''RISK_ID'' VALUE v_risk_id,',
'    ''RISK_ISSUE'' VALUE v_risk_issue,',
'    ''DATE_SUBMIT'' VALUE v_date_submit,',
'    ''DUE_DATE'' VALUE v_due_date,',
'    ''APPROVAL_LINK'' VALUE v_approval_link',
'  );',
'',
'  FOR rec IN c_recipients LOOP',
'    IF v_recipient_list IS NOT NULL THEN',
'      v_recipient_list := v_recipient_list || '','';',
'    END IF;',
'    v_recipient_list := v_recipient_list || rec.EMAIL;',
'    ',
'    /*',
'    apex_mail.send(',
'      p_template_static_id => ''SUBMITTED_FOR_APPROVAL'',',
'      p_placeholders       => JSON_MERGE_PATCH(v_placeholders, JSON_OBJECT(''USER_NAME'' VALUE rec.EMAIL)),',
'      p_to                 => rec.EMAIL,',
'      p_cc                 => ''manuel.nicholas@limamail.net'',',
'      p_from               => ''risk.management@limamail.net''',
'    );',
'    */',
'  END LOOP;',
'  ',
'  IF v_recipient_list IS NOT NULL THEN',
'    apex_mail.send(',
'      p_template_static_id => ''SUBMITTED_FOR_APPROVAL'',',
'      p_placeholders       => v_placeholders,',
'      p_to                 => v_recipient_list,',
'    --   p_bcc                 => ''manuel.nicholas@limamail.net'', -- commented out on 11-JUL-2025 by manuelnic',
'      p_from               => ''risk.management@limamail.net''',
'    );',
'    ',
'    APEX_MAIL.PUSH_QUEUE;',
'  END IF;',
'',
'  UPDATE XTD_PRTDV_DEPT_KPI',
'  SET STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'  WHERE ID = :P19_RISK_ID;',
'',
'  COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109360719709604410393)
,p_internal_uid=>54609588562235805
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13780153583870869276)
,p_process_sequence=>110
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Approval (FINAL) (rev.)_1_1'
,p_static_id=>'submit-for-approval-final-rev-3'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_risk_id        VARCHAR2(50);',
'  v_risk_issue     VARCHAR2(255);',
'  v_date_submit    VARCHAR2(50);',
'  v_due_date       VARCHAR2(50);',
'  v_placeholders   VARCHAR2(4000);',
'  v_approval_link  VARCHAR2(2000);',
'  v_risk_owner     VARCHAR2(255);',
'  v_division       VARCHAR2(255);',
'  v_directorate    VARCHAR2(255);',
'  v_company        VARCHAR2(255);',
'  v_user_name      VARCHAR2(255);',
'  ',
'  CURSOR c_recipients IS',
'    SELECT EMAIL',
'    FROM XTD_USER_EMP',
'    WHERE JABATAN IN (''SUPERVISOR'', ''UNIT_HEAD'')',
'      AND DEPARTMENT = v_risk_owner',
'      AND DIVISION = v_division',
'      AND DIRECTORATE = v_directorate',
'      AND COMPANY = v_company;',
'  ',
'  v_recipient_list VARCHAR2(4000) := '''';',
'  ',
'BEGIN',
'  SELECT RISK_ID, INHERENT_LOSS_EVENT, RISK_OWNER, DIVISION, DIRECTORATE, COMPANY',
'    INTO v_risk_id, v_risk_issue, v_risk_owner, v_division, v_directorate, v_company',
'    FROM XTD_PRTDV_DEPT_KPI',
'   WHERE ID = :P19_RISK_ID;',
'',
'  v_approval_link := :P19_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P19_RISK_ID',
'                     );',
'',
'  v_date_submit := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'', ''DD-MON-YYYY HH24:MI:SS'');',
'  v_due_date := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'' + 3, ''DD-MON-YYYY HH24:MI:SS'');',
'',
'  -- Mengambil email pertama untuk USER_NAME',
'  FOR rec IN c_recipients LOOP',
'    IF v_recipient_list IS NOT NULL THEN',
'      v_recipient_list := v_recipient_list || '','';',
'    END IF;',
'    v_recipient_list := v_recipient_list || rec.EMAIL;',
'    ',
'    -- Set USER_NAME dengan email pertama yang ditemukan',
'    IF v_user_name IS NULL THEN',
'      v_user_name := rec.EMAIL;',
'    END IF;',
'  END LOOP;',
'  ',
'  -- Jika tidak ada penerima, set default value untuk USER_NAME',
'  IF v_user_name IS NULL THEN',
'    v_user_name := ''User'';',
'  END IF;',
'',
'  v_placeholders := JSON_OBJECT(',
'    ''USER_NAME'' VALUE v_user_name,',
'    ''RISK_ID'' VALUE v_risk_id,',
'    ''RISK_ISSUE'' VALUE v_risk_issue,',
'    ''DATE_SUBMIT'' VALUE v_date_submit,',
'    ''DUE_DATE'' VALUE v_due_date,',
'    ''APPROVAL_LINK'' VALUE v_approval_link',
'  );',
'',
'  IF v_recipient_list IS NOT NULL THEN',
'    apex_mail.send(',
'      p_template_static_id => ''SUBMITTED_FOR_APPROVAL'',',
'      p_placeholders       => v_placeholders,',
'      p_to                 => v_recipient_list,',
'      p_cc                 => ''manuel.nicholas@limamail.net'',',
'      p_from               => ''risk.management@limamail.net''',
'    );',
'    ',
'    APEX_MAIL.PUSH_QUEUE;',
'  END IF;',
'',
'  UPDATE XTD_PRTDV_DEPT_KPI',
'  SET STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'  WHERE ID = :P19_RISK_ID;',
'',
'  COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(109360719709604410393)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>54609721143235807
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(110835997972675498286)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Submit for Review'
,p_static_id=>'submit-for-review'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'BEGIN',
'    UPDATE XTD_PRTDV_DEPT_KPI',
'    SET ',
'        -- APPROVED_RISK_REGISTER = :APP_USER,',
'        STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 3)',
'        -- APPROVED_DATE = SYSDATE',
'    WHERE ID = :P19_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(110835997676034498283)
,p_internal_uid=>97101583750816514117
);
wwv_flow_imp.component_end;
end;
/

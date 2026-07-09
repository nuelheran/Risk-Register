prompt --application/pages/page_00097
begin
--   Manifest
--     PAGE: 00097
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
 p_id=>97
,p_name=>'Risk Details'
,p_alias=>'RISK-DETAILS6'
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
 p_id=>wwv_flow_imp.id(122044816363407338898)
,p_plug_name=>'After Revision'
,p_static_id=>'after-revision'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>130
,p_include_in_reg_disp_sel_yn=>'Y'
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
'  where p.id = :P97_RISK_ID;'))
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
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(122044816481824338899)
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
,p_internal_uid=>108319272619096705430
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044816964870338904)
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
 p_id=>wwv_flow_imp.id(122044816884637338903)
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
 p_id=>wwv_flow_imp.id(122054818938452791890)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>410
,p_column_identifier=>'AO'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054818903934791889)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>400
,p_column_identifier=>'AN'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044817509674338909)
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
 p_id=>wwv_flow_imp.id(122239515870056567901)
,p_db_column_name=>'DEPT_KPI_MASTER_ID'
,p_display_order=>570
,p_column_identifier=>'BE'
,p_column_label=>'Dept Kpi Master Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044817138208338906)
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
 p_id=>wwv_flow_imp.id(122044817047520338905)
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
 p_id=>wwv_flow_imp.id(122044817368412338908)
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
 p_id=>wwv_flow_imp.id(122044817236659338907)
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
 p_id=>wwv_flow_imp.id(122054819468937791895)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>460
,p_column_identifier=>'AT'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054819771744791898)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>490
,p_column_identifier=>'AW'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054818593927791886)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>370
,p_column_identifier=>'AK'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054818707219791887)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>380
,p_column_identifier=>'AL'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054818781467791888)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>390
,p_column_identifier=>'AM'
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
 p_id=>wwv_flow_imp.id(122239515407205567896)
,p_db_column_name=>'EXPECTED_RISK_OVERALL_ID'
,p_display_order=>520
,p_column_identifier=>'AZ'
,p_column_label=>'Expected Risk Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044816656285338901)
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
 p_id=>wwv_flow_imp.id(122054819238425791893)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>440
,p_column_identifier=>'AR'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044818299768338917)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>180
,p_column_identifier=>'R'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054819552146791896)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>470
,p_column_identifier=>'AU'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044818388721338918)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>190
,p_column_identifier=>'S'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054817580583791876)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>270
,p_column_identifier=>'AA'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044818620392338921)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>220
,p_column_identifier=>'V'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122239515493545567897)
,p_db_column_name=>'INHERENT_IMPACT_ID'
,p_display_order=>530
,p_column_identifier=>'BA'
,p_column_label=>'Inherent Impact Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054817377619791874)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>250
,p_column_identifier=>'Y'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044818775400338922)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>230
,p_column_identifier=>'W'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122239515595619567898)
,p_db_column_name=>'INHERENT_LIKELIHOOD_ID'
,p_display_order=>540
,p_column_identifier=>'BB'
,p_column_label=>'Inherent Likelihood Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054817516004791875)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>260
,p_column_identifier=>'Z'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044818188462338916)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044818492481338919)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>200
,p_column_identifier=>'T'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044818856821338923)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>240
,p_column_identifier=>'X'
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
 p_id=>wwv_flow_imp.id(122239515147648567894)
,p_db_column_name=>'INHERENT_OVERALL_ID'
,p_display_order=>500
,p_column_identifier=>'AX'
,p_column_label=>'Inherent Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044818053186338915)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>160
,p_column_identifier=>'P'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044817910833338913)
,p_db_column_name=>'KPI'
,p_display_order=>140
,p_column_identifier=>'N'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044817929986338914)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>150
,p_column_identifier=>'O'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044817754069338912)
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
 p_id=>wwv_flow_imp.id(122044816742163338902)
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
 p_id=>wwv_flow_imp.id(122054819367916791894)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>450
,p_column_identifier=>'AS'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054819690588791897)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>480
,p_column_identifier=>'AV'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054818322219791884)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>350
,p_column_identifier=>'AI'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054817642707791877)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>280
,p_column_identifier=>'AB'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054818080362791881)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>320
,p_column_identifier=>'AF'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054817756144791878)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>290
,p_column_identifier=>'AC'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054818205869791882)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>330
,p_column_identifier=>'AG'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054817822164791879)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>300
,p_column_identifier=>'AD'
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
 p_id=>wwv_flow_imp.id(122239515254531567895)
,p_db_column_name=>'RESIDUAL_OVERALL_ID'
,p_display_order=>510
,p_column_identifier=>'AY'
,p_column_label=>'Residual Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054818506620791885)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>360
,p_column_identifier=>'AJ'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054818231041791883)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>340
,p_column_identifier=>'AH'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054817952178791880)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>310
,p_column_identifier=>'AE'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044818520022338920)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>210
,p_column_identifier=>'U'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044817676041338911)
,p_db_column_name=>'RISK_ID'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122044817582972338910)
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
 p_id=>wwv_flow_imp.id(122239515816952567900)
,p_db_column_name=>'SOURCE'
,p_display_order=>560
,p_column_identifier=>'BD'
,p_column_label=>'Source'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122239515673365567899)
,p_db_column_name=>'STATUS'
,p_display_order=>550
,p_column_identifier=>'BC'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054819156691791892)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>430
,p_column_identifier=>'AQ'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054819066263791891)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>420
,p_column_identifier=>'AP'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(122055357100822793963)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1082633638'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:PERIOD:COMPANY_ID:COMPANY:DIRECTORATE_ID:DIRECTORATE:DIVISION_ID:DIVISION:DEPARTMENT_ID:RISK_OWNER:RISK_ID:KPI_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:RISK_CATEGORY:INHERENT_I'
||'MPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREAT'
||'MENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY:INHERENT_BG_COLOR:RESIDUAL_BG_COLOR:EXPECTED_RISK_BG_COLOR:INHERENT_COLOR:RESIDUAL_'
||'COLOR:EXPECTED_RISK_COLOR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109421189814630084792)
,p_plug_name=>'Before Revision'
,p_static_id=>'before-revision'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>100
,p_include_in_reg_disp_sel_yn=>'Y'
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
'  where p.id = :P97_RISK_ID;'))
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
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109421189904769084793)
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
,p_internal_uid=>95695646042041451324
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054821767168791918)
,p_db_column_name=>'COMPANY'
,p_display_order=>550
,p_column_identifier=>'AZ'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054822291333791923)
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
 p_id=>wwv_flow_imp.id(109421190979253084803)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>450
,p_column_identifier=>'J'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421190821297084802)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>440
,p_column_identifier=>'I'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122239513348432567876)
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
 p_id=>wwv_flow_imp.id(122239514150234567884)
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
 p_id=>wwv_flow_imp.id(122054822146281791922)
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
 p_id=>wwv_flow_imp.id(122239513196969567874)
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
 p_id=>wwv_flow_imp.id(122054821845466791919)
,p_db_column_name=>'DIVISION'
,p_display_order=>560
,p_column_identifier=>'BA'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122239513226266567875)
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
 p_id=>wwv_flow_imp.id(109422514313776128467)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>500
,p_column_identifier=>'AC'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109422514640079128470)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>530
,p_column_identifier=>'AF'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421448188175910585)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>410
,p_column_identifier=>'X'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421448364244910586)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>420
,p_column_identifier=>'Y'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421448457952910587)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>430
,p_column_identifier=>'Z'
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
 p_id=>wwv_flow_imp.id(122239513690523567879)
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
 p_id=>wwv_flow_imp.id(109421190071987084794)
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
 p_id=>wwv_flow_imp.id(109422514134791128465)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>480
,p_column_identifier=>'AA'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432027738374115686)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>220
,p_column_identifier=>'AU'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109422514389386128468)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>510
,p_column_identifier=>'AD'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432027870462115687)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>230
,p_column_identifier=>'AV'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421190764528084801)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>310
,p_column_identifier=>'H'
,p_column_label=>'Existing Control'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421190221909084796)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>260
,p_column_identifier=>'C'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122239513804992567880)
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
 p_id=>wwv_flow_imp.id(109421190555607084799)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>290
,p_column_identifier=>'F'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421190350579084797)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>270
,p_column_identifier=>'D'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122239513841663567881)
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
 p_id=>wwv_flow_imp.id(109421190588754084800)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>300
,p_column_identifier=>'G'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432027620610115685)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>210
,p_column_identifier=>'AT'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432027922681115688)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>240
,p_column_identifier=>'AW'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421190432706084798)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>280
,p_column_identifier=>'E'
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
 p_id=>wwv_flow_imp.id(122239513452593567877)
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
 p_id=>wwv_flow_imp.id(109432027522883115684)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>200
,p_column_identifier=>'AS'
,p_column_label=>'What Could Go Wrong?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432027290077115682)
,p_db_column_name=>'KPI'
,p_display_order=>180
,p_column_identifier=>'AQ'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432027468935115683)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>190
,p_column_identifier=>'AR'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054819919193791900)
,p_db_column_name=>'KPI_ID'
,p_display_order=>540
,p_column_identifier=>'AY'
,p_column_label=>'Kpi Id'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432026458207115673)
,p_db_column_name=>'PERIOD'
,p_display_order=>70
,p_column_identifier=>'AH'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109422514215046128466)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>490
,p_column_identifier=>'AB'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109422514497479128469)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>520
,p_column_identifier=>'AE'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421446342456910566)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>390
,p_column_identifier=>'W'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421191416395084808)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>320
,p_column_identifier=>'O'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421191825360084812)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>360
,p_column_identifier=>'S'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421191482546084809)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>330
,p_column_identifier=>'P'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421191927937084813)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>370
,p_column_identifier=>'T'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421191637560084810)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>340
,p_column_identifier=>'Q'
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
 p_id=>wwv_flow_imp.id(122239513603290567878)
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
 p_id=>wwv_flow_imp.id(109421446217695910565)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>400
,p_column_identifier=>'V'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421192036603084814)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>380
,p_column_identifier=>'U'
,p_column_label=>'Treatment Plan'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421191739048084811)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>350
,p_column_identifier=>'R'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432028077518115689)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>250
,p_column_identifier=>'AX'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421190164474084795)
,p_db_column_name=>'RISK_ID'
,p_display_order=>160
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122054821944241791920)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>570
,p_column_identifier=>'BB'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(122239514055867567883)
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
 p_id=>wwv_flow_imp.id(122239514001460567882)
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
 p_id=>wwv_flow_imp.id(109421191148464084805)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>470
,p_column_identifier=>'L'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421191066300084804)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>460
,p_column_identifier=>'K'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109421444200476860500)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'248734'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PERIOD:RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:RISK_CATEGORY:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_'
||'EXISTING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPEC'
||'TED_RISK_OVERALL'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109450772843671508962)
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
'where p.id = :P97_RISK_ID;'))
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
 p_id=>wwv_flow_imp.id(109450772934248508963)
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
,p_internal_uid=>95725229071520875494
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109420340164645828706)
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
 p_id=>wwv_flow_imp.id(109420340214637828707)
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
 p_id=>wwv_flow_imp.id(109450775944019508993)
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
 p_id=>wwv_flow_imp.id(109450775856691508992)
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
 p_id=>wwv_flow_imp.id(109450775559790508989)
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
 p_id=>wwv_flow_imp.id(109450775716911508990)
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
 p_id=>wwv_flow_imp.id(109450775756816508991)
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
 p_id=>wwv_flow_imp.id(109450773092860508964)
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
 p_id=>wwv_flow_imp.id(109450773194578508965)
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
 p_id=>wwv_flow_imp.id(109450776141325508995)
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
 p_id=>wwv_flow_imp.id(109450776080001508994)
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
 p_id=>wwv_flow_imp.id(109450798795089512802)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'152524'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:RISK_ID:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109450801821378518573)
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
'--   where p.id = :P97_RISK_ID;',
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
'  where p.id = :P97_RISK_ID;'))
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
 p_id=>wwv_flow_imp.id(109450801833883518574)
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
,p_internal_uid=>95725257971155885105
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109421187499060084769)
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
 p_id=>wwv_flow_imp.id(109420339852953828703)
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
 p_id=>wwv_flow_imp.id(109450851249516557754)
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
 p_id=>wwv_flow_imp.id(109450851158928557753)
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
 p_id=>wwv_flow_imp.id(109450802014097518575)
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
 p_id=>wwv_flow_imp.id(109450803477685518590)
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
 p_id=>wwv_flow_imp.id(109450802936329518585)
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
 p_id=>wwv_flow_imp.id(109450803317011518588)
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
 p_id=>wwv_flow_imp.id(109450803095782518586)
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
 p_id=>wwv_flow_imp.id(109450803323826518589)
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
 p_id=>wwv_flow_imp.id(109450803185105518587)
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
 p_id=>wwv_flow_imp.id(109450802030493518576)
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
 p_id=>wwv_flow_imp.id(109450851476510557756)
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
 p_id=>wwv_flow_imp.id(109450851340684557755)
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
 p_id=>wwv_flow_imp.id(109450874740514571404)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'153284'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:RISK_ID:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109459304541710934864)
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
 p_id=>wwv_flow_imp.id(109450758740344506878)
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
'  where p.id = :P97_RISK_ID;'))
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
 p_id=>wwv_flow_imp.id(109450758915375506879)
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
,p_internal_uid=>95725215052647873410
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109420339906338828704)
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
 p_id=>wwv_flow_imp.id(109420340039562828705)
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
 p_id=>wwv_flow_imp.id(109450772576441508959)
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
 p_id=>wwv_flow_imp.id(109450772475231508958)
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
 p_id=>wwv_flow_imp.id(109450758923189506880)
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
 p_id=>wwv_flow_imp.id(109450772011763508953)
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
 p_id=>wwv_flow_imp.id(109450760556172506896)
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
 p_id=>wwv_flow_imp.id(109450761001515506900)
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
 p_id=>wwv_flow_imp.id(109450760646163506897)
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
 p_id=>wwv_flow_imp.id(109450761109304506901)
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
 p_id=>wwv_flow_imp.id(109450760808703506898)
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
 p_id=>wwv_flow_imp.id(109450772069391508954)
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
 p_id=>wwv_flow_imp.id(109450771843851508952)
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
 p_id=>wwv_flow_imp.id(109450760863433506899)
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
 p_id=>wwv_flow_imp.id(109450772754049508961)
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
 p_id=>wwv_flow_imp.id(109450772701294508960)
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
 p_id=>wwv_flow_imp.id(109450798125422512799)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'152518'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109432640161802851494)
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
'  where p.id = :P97_RISK_ID;'))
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
 p_id=>wwv_flow_imp.id(109432640200020851495)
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
,p_internal_uid=>95707096337293218026
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109432640656572851499)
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
 p_id=>wwv_flow_imp.id(109432640533809851498)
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
 p_id=>wwv_flow_imp.id(109433182561002953285)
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
 p_id=>wwv_flow_imp.id(109433182412720953284)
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
 p_id=>wwv_flow_imp.id(109432641153527851504)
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
 p_id=>wwv_flow_imp.id(109432640820499851501)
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
 p_id=>wwv_flow_imp.id(109432640705079851500)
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
 p_id=>wwv_flow_imp.id(109432641058067851503)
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
 p_id=>wwv_flow_imp.id(109432640897749851502)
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
 p_id=>wwv_flow_imp.id(109433182999538953290)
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
 p_id=>wwv_flow_imp.id(109433183312120953293)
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
 p_id=>wwv_flow_imp.id(109433182118040953281)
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
 p_id=>wwv_flow_imp.id(109433182200600953282)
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
 p_id=>wwv_flow_imp.id(109433182320214953283)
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
 p_id=>wwv_flow_imp.id(109432640284190851496)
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
 p_id=>wwv_flow_imp.id(109434694762363932887)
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
 p_id=>wwv_flow_imp.id(109433182833132953288)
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
 p_id=>wwv_flow_imp.id(109432641895472851512)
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
 p_id=>wwv_flow_imp.id(109433183085162953291)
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
 p_id=>wwv_flow_imp.id(109432641994410851513)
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
 p_id=>wwv_flow_imp.id(109433181164132953271)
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
 p_id=>wwv_flow_imp.id(109433180612814953266)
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
 p_id=>wwv_flow_imp.id(109433180901259953269)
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
 p_id=>wwv_flow_imp.id(109433180720787953267)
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
 p_id=>wwv_flow_imp.id(109433181050414953270)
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
 p_id=>wwv_flow_imp.id(109432641846076851511)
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
 p_id=>wwv_flow_imp.id(109432642138888851514)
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
 p_id=>wwv_flow_imp.id(109433180813786953268)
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
 p_id=>wwv_flow_imp.id(109432641767004851510)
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
 p_id=>wwv_flow_imp.id(109432641526131851508)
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
 p_id=>wwv_flow_imp.id(109432641638233851509)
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
 p_id=>wwv_flow_imp.id(122054819835890791899)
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
 p_id=>wwv_flow_imp.id(109432640418143851497)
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
 p_id=>wwv_flow_imp.id(109433182972516953289)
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
 p_id=>wwv_flow_imp.id(109433183211045953292)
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
 p_id=>wwv_flow_imp.id(109433181964251953279)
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
 p_id=>wwv_flow_imp.id(109433181276054953272)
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
 p_id=>wwv_flow_imp.id(109433181593159953276)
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
 p_id=>wwv_flow_imp.id(109433181345277953273)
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
 p_id=>wwv_flow_imp.id(109433181723847953277)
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
 p_id=>wwv_flow_imp.id(109433181390458953274)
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
 p_id=>wwv_flow_imp.id(109433182016343953280)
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
 p_id=>wwv_flow_imp.id(109433181851087953278)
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
 p_id=>wwv_flow_imp.id(109433181557729953275)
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
 p_id=>wwv_flow_imp.id(109433180483356953265)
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
 p_id=>wwv_flow_imp.id(109432641321859851506)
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
 p_id=>wwv_flow_imp.id(109432641242290851505)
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
 p_id=>wwv_flow_imp.id(109433182737614953287)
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
 p_id=>wwv_flow_imp.id(109433182661903953286)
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
 p_id=>wwv_flow_imp.id(109433201687493957464)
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
 p_id=>wwv_flow_imp.id(120533876791383773189)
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
'  where p.ID = :P97_RISK_ID;'))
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
 p_id=>wwv_flow_imp.id(13783214733841304093)
,p_query_column_id=>21
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>360
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783214347173304093)
,p_query_column_id=>20
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>350
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783216744550304095)
,p_query_column_id=>26
,p_column_alias=>'EXPECTED_RISK_BG_COLOR'
,p_column_display_sequence=>410
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783217886390304096)
,p_query_column_id=>29
,p_column_alias=>'EXPECTED_RISK_COLOR'
,p_column_display_sequence=>440
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783213109018304092)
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
 p_id=>wwv_flow_imp.id(13783213495418304092)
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
 p_id=>wwv_flow_imp.id(13783213877777304092)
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
 p_id=>wwv_flow_imp.id(13783206773001304086)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783215879864304094)
,p_query_column_id=>24
,p_column_alias=>'INHERENT_BG_COLOR'
,p_column_display_sequence=>390
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783217077602304095)
,p_query_column_id=>27
,p_column_alias=>'INHERENT_COLOR'
,p_column_display_sequence=>420
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783209230596304088)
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
 p_id=>wwv_flow_imp.id(13783207220981304086)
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
 p_id=>wwv_flow_imp.id(13783208395696304087)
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
 p_id=>wwv_flow_imp.id(13783207571215304087)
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
 p_id=>wwv_flow_imp.id(13783208837277304088)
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
 p_id=>wwv_flow_imp.id(13783208001375304087)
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
 p_id=>wwv_flow_imp.id(13783216270017304094)
,p_query_column_id=>25
,p_column_alias=>'RESIDUAL_BG_COLOR'
,p_column_display_sequence=>400
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783217530601304095)
,p_query_column_id=>28
,p_column_alias=>'RESIDUAL_COLOR'
,p_column_display_sequence=>430
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783212299881304091)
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
 p_id=>wwv_flow_imp.id(13783209510782304089)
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
 p_id=>wwv_flow_imp.id(13783211069542304090)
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
 p_id=>wwv_flow_imp.id(13783209907637304089)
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
 p_id=>wwv_flow_imp.id(13783211492438304090)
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
 p_id=>wwv_flow_imp.id(13783210309894304089)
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
 p_id=>wwv_flow_imp.id(13783212670498304091)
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
 p_id=>wwv_flow_imp.id(13783211918058304091)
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
 p_id=>wwv_flow_imp.id(13783210690388304090)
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
 p_id=>wwv_flow_imp.id(13783215472007304094)
,p_query_column_id=>23
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>380
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783215070030304093)
,p_query_column_id=>22
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>370
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(109428429368333453079)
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
'--   where p.id = :P97_RISK_ID;',
'',
'  select p.ID,',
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
'       '': '' || p.INHERENT_LOSS_EVENT as INHERENT_LOSS_EVENT,',
'       '': '' || p.CREATED_DATE as CREATED_DATE,',
'       '': '' || p.CREATED_BY as CREATED_BY,',
'       '': '' || p.UPDATED_DATE as UPDATED_DATE,',
'       '': '' || p.UPDATED_BY as UPDATED_BY',
'  from XTD_PRTDV_DEPT_KPI p',
'  where p.ID = :P97_RISK_ID;'))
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
 p_id=>wwv_flow_imp.id(13783126570110303997)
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
 p_id=>wwv_flow_imp.id(13783129840855303999)
,p_query_column_id=>17
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783129407515303999)
,p_query_column_id=>16
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>180
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783127019066303997)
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
 p_id=>wwv_flow_imp.id(13783127813326303998)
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
 p_id=>wwv_flow_imp.id(13783123382887303994)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783124262484303996)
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
 p_id=>wwv_flow_imp.id(13783124572556303996)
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
 p_id=>wwv_flow_imp.id(13783129022117303998)
,p_query_column_id=>15
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>130
,p_column_heading=>'Risk/Loss Event/Issue'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783124980679303996)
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
 p_id=>wwv_flow_imp.id(13783123825046303995)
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
 p_id=>wwv_flow_imp.id(13783125432721303996)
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
 p_id=>wwv_flow_imp.id(13783125838247303996)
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
 p_id=>wwv_flow_imp.id(13783127412652303998)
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
 p_id=>wwv_flow_imp.id(13783128568818303998)
,p_query_column_id=>14
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>170
,p_column_heading=>'Risk Category'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783126215876303996)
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
 p_id=>wwv_flow_imp.id(13783128207966303998)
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
 p_id=>wwv_flow_imp.id(13783130567384303999)
,p_query_column_id=>19
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>210
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783130245799303999)
,p_query_column_id=>18
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109450676497536503894)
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
'where p.id = :P97_RISK_ID;'))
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
 p_id=>wwv_flow_imp.id(109450676581270503895)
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
,p_internal_uid=>95725132718542870426
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109450758473742506875)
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
 p_id=>wwv_flow_imp.id(109450758361460506874)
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
 p_id=>wwv_flow_imp.id(109450676628449503896)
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
 p_id=>wwv_flow_imp.id(109450756419447506854)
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
 p_id=>wwv_flow_imp.id(109450756494060506855)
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
 p_id=>wwv_flow_imp.id(109427406005616163084)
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
 p_id=>wwv_flow_imp.id(109450756289932506853)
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
 p_id=>wwv_flow_imp.id(109417899858475822473)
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
 p_id=>wwv_flow_imp.id(109453195809696061892)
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
 p_id=>wwv_flow_imp.id(109450676775648503897)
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
 p_id=>wwv_flow_imp.id(109450758699632506877)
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
 p_id=>wwv_flow_imp.id(109450758539191506876)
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
 p_id=>wwv_flow_imp.id(109450797638186512796)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'152513'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109426133534420685490)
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
'  where p.ID = :P97_RISK_ID;'))
,p_plug_source_type=>'NATIVE_IG'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(109428432265746453108)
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
 p_id=>wwv_flow_imp.id(109428982668472754766)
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
 p_id=>wwv_flow_imp.id(109428982491800754765)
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
 p_id=>wwv_flow_imp.id(109428432344298453109)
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
 p_id=>wwv_flow_imp.id(109428432524669453111)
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
 p_id=>wwv_flow_imp.id(109428431852282453104)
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
 p_id=>wwv_flow_imp.id(109428431976901453105)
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
 p_id=>wwv_flow_imp.id(109428432012311453106)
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
 p_id=>wwv_flow_imp.id(109428432468959453110)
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
 p_id=>wwv_flow_imp.id(109428432744789453113)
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
 p_id=>wwv_flow_imp.id(109428432810082453114)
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
 p_id=>wwv_flow_imp.id(109428432146313453107)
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
 p_id=>wwv_flow_imp.id(109428432589745453112)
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
 p_id=>wwv_flow_imp.id(109428982862667754768)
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
 p_id=>wwv_flow_imp.id(109428982773772754767)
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
 p_id=>wwv_flow_imp.id(109426134997973685505)
,p_internal_uid=>95700591135246052036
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
 p_id=>wwv_flow_imp.id(109426141826872703414)
,p_interactive_grid_id=>wwv_flow_imp.id(109426134997973685505)
,p_static_id=>'295710'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(109426142026120703414)
,p_report_id=>wwv_flow_imp.id(109426141826872703414)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428988490207758132)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(109428431852282453104)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428989429038758136)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>17
,p_column_id=>wwv_flow_imp.id(109428431976901453105)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428990381181758139)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>18
,p_column_id=>wwv_flow_imp.id(109428432012311453106)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428991275090758142)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>19
,p_column_id=>wwv_flow_imp.id(109428432146313453107)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428992138894758145)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>20
,p_column_id=>wwv_flow_imp.id(109428432265746453108)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428993008322758148)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>21
,p_column_id=>wwv_flow_imp.id(109428432344298453109)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428993951757758152)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>22
,p_column_id=>wwv_flow_imp.id(109428432468959453110)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428994869637758156)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>23
,p_column_id=>wwv_flow_imp.id(109428432524669453111)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428995682678758159)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>24
,p_column_id=>wwv_flow_imp.id(109428432589745453112)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428996634513758162)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>25
,p_column_id=>wwv_flow_imp.id(109428432744789453113)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428997527945758165)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>26
,p_column_id=>wwv_flow_imp.id(109428432810082453114)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428998429141758169)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>27
,p_column_id=>wwv_flow_imp.id(109428982491800754765)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109428999298210758171)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>28
,p_column_id=>wwv_flow_imp.id(109428982668472754766)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109429000233415758174)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>29
,p_column_id=>wwv_flow_imp.id(109428982773772754767)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(109429001124673758177)
,p_view_id=>wwv_flow_imp.id(109426142026120703414)
,p_display_seq=>30
,p_column_id=>wwv_flow_imp.id(109428982862667754768)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(109465127326540807965)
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
'--   where p.id = :P97_RISK_ID;',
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
'  where p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783200946530304083)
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
 p_id=>wwv_flow_imp.id(13783204464741304084)
,p_query_column_id=>17
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>180
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783204124997304084)
,p_query_column_id=>16
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>170
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783201343248304083)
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
 p_id=>wwv_flow_imp.id(13783202148784304083)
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
 p_id=>wwv_flow_imp.id(13783198100826304081)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783198906951304082)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_CAUSE'
,p_column_display_sequence=>130
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783199283455304082)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_CONSEQUENCES'
,p_column_display_sequence=>140
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783203694429304084)
,p_query_column_id=>15
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>120
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783199739403304082)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_OPPORTUNITY'
,p_column_display_sequence=>150
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783198507133304082)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_RISK'
,p_column_display_sequence=>110
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783200138023304082)
,p_query_column_id=>6
,p_column_alias=>'KPI'
,p_column_display_sequence=>80
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783200493526304082)
,p_query_column_id=>7
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>90
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783202950772304083)
,p_query_column_id=>13
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>70
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783203316924304084)
,p_query_column_id=>14
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>160
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783202497956304083)
,p_query_column_id=>12
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>100
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783201678753304083)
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
 p_id=>wwv_flow_imp.id(13783205670362304085)
,p_query_column_id=>20
,p_column_alias=>'STATUS'
,p_column_display_sequence=>60
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783205349688304084)
,p_query_column_id=>19
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783204961271304084)
,p_query_column_id=>18
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109433659341730835881)
,p_plug_name=>'Risk Review by RM'
,p_static_id=>'risk-review-by-rm'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>120
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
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
'  where p.id = :P97_RISK_ID;'))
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
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109433659436642835882)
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
,p_internal_uid=>95708115573915202413
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109433659810843835886)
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
 p_id=>wwv_flow_imp.id(109433659776537835885)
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
 p_id=>wwv_flow_imp.id(109433693468114083772)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>410
,p_column_identifier=>'AN'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109433693313411083771)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>400
,p_column_identifier=>'AM'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109433660322207835891)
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
 p_id=>wwv_flow_imp.id(109433660079587835888)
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
 p_id=>wwv_flow_imp.id(109433659941417835887)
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
 p_id=>wwv_flow_imp.id(109433660244296835890)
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
 p_id=>wwv_flow_imp.id(109433660082152835889)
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
 p_id=>wwv_flow_imp.id(109433693966182083777)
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
 p_id=>wwv_flow_imp.id(109433694189170083780)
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
 p_id=>wwv_flow_imp.id(109433693078921083768)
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
 p_id=>wwv_flow_imp.id(109433693178920083769)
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
 p_id=>wwv_flow_imp.id(109433693214297083770)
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
 p_id=>wwv_flow_imp.id(109433659560809835883)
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
 p_id=>wwv_flow_imp.id(109433693713682083775)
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
 p_id=>wwv_flow_imp.id(109433661093004835899)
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
 p_id=>wwv_flow_imp.id(109433694051529083778)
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
 p_id=>wwv_flow_imp.id(109433661184200835900)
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
 p_id=>wwv_flow_imp.id(109433662018370835908)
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
 p_id=>wwv_flow_imp.id(109433661527972835903)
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
 p_id=>wwv_flow_imp.id(109433661823194835906)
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
 p_id=>wwv_flow_imp.id(109433661616597835904)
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
 p_id=>wwv_flow_imp.id(109433661911754835907)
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
 p_id=>wwv_flow_imp.id(109433661054010835898)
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
 p_id=>wwv_flow_imp.id(109433661366438835901)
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
 p_id=>wwv_flow_imp.id(109433661685257835905)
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
 p_id=>wwv_flow_imp.id(109433660931115835897)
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
 p_id=>wwv_flow_imp.id(109433660759475835895)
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
 p_id=>wwv_flow_imp.id(109433660831735835896)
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
 p_id=>wwv_flow_imp.id(109434693931552932879)
,p_db_column_name=>'KPI_ID'
,p_display_order=>130
,p_column_identifier=>'AW'
,p_column_label=>'KPI ID'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109433659659859835884)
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
 p_id=>wwv_flow_imp.id(109433693787821083776)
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
 p_id=>wwv_flow_imp.id(109433694106694083779)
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
 p_id=>wwv_flow_imp.id(13791120646890173290)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>350
,p_column_identifier=>'AX'
,p_column_label=>'Residual Due Date'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109433662093725835909)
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
 p_id=>wwv_flow_imp.id(109433662554774835913)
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
 p_id=>wwv_flow_imp.id(109433662237962835910)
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
 p_id=>wwv_flow_imp.id(109433662655880835914)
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
 p_id=>wwv_flow_imp.id(109433662314626835911)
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
 p_id=>wwv_flow_imp.id(109433692937126083767)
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
 p_id=>wwv_flow_imp.id(109433692770422083765)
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
 p_id=>wwv_flow_imp.id(109433662429653835912)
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
 p_id=>wwv_flow_imp.id(109433661452284835902)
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
 p_id=>wwv_flow_imp.id(109433660550127835893)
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
 p_id=>wwv_flow_imp.id(109433660471991835892)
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
 p_id=>wwv_flow_imp.id(109433693679205083774)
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
 p_id=>wwv_flow_imp.id(13791121124828173295)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>500
,p_column_identifier=>'BA'
,p_column_label=>'Updated Date'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109433713644674095987)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'371428'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'RISK_ID:KPI:KPI_ACTIVITY:INHERENT_RISK:INHERENT_LOSS_EVENT:INHERENT_CAUSE:INHERENT_CONSEQUENCES:INHERENT_OPPORTUNITY:RISK_CATEGORY:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_REASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTIN'
||'G_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_RISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RIS'
||'K_OVERALL'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(109436501899798199496)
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
'  where p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783165070337304051)
,p_query_column_id=>8
,p_column_alias=>'COMPANY'
,p_column_display_sequence=>20
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783169097854304054)
,p_query_column_id=>18
,p_column_alias=>'CREATED_BY'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783168724088304054)
,p_query_column_id=>17
,p_column_alias=>'CREATED_DATE'
,p_column_display_sequence=>180
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783165496772304051)
,p_query_column_id=>9
,p_column_alias=>'DIRECTORATE'
,p_column_display_sequence=>30
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783166330130304052)
,p_query_column_id=>11
,p_column_alias=>'DIVISION'
,p_column_display_sequence=>40
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783162322258304049)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783163142118304049)
,p_query_column_id=>3
,p_column_alias=>'INHERENT_CAUSE'
,p_column_display_sequence=>140
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783163540703304050)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_CONSEQUENCES'
,p_column_display_sequence=>150
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783168310288304053)
,p_query_column_id=>16
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>130
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783163935236304050)
,p_query_column_id=>5
,p_column_alias=>'INHERENT_OPPORTUNITY'
,p_column_display_sequence=>160
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783162723455304049)
,p_query_column_id=>2
,p_column_alias=>'INHERENT_RISK'
,p_column_display_sequence=>120
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783164330527304050)
,p_query_column_id=>6
,p_column_alias=>'KPI'
,p_column_display_sequence=>90
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783164717944304051)
,p_query_column_id=>7
,p_column_alias=>'KPI_ACTIVITY'
,p_column_display_sequence=>100
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783167500698304053)
,p_query_column_id=>14
,p_column_alias=>'PERIOD'
,p_column_display_sequence=>80
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783167927069304053)
,p_query_column_id=>15
,p_column_alias=>'RISK_CATEGORY'
,p_column_display_sequence=>170
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783167095008304053)
,p_query_column_id=>13
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>110
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783165927413304051)
,p_query_column_id=>10
,p_column_alias=>'RISK_OWNER'
,p_column_display_sequence=>50
,p_hidden_column=>'Y'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783166668243304052)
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
 p_id=>wwv_flow_imp.id(13783170272378304055)
,p_query_column_id=>21
,p_column_alias=>'STATUS_BG_COLOR'
,p_column_display_sequence=>220
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783161923351304049)
,p_query_column_id=>22
,p_column_alias=>'STATUS_TEXT_COLOR'
,p_column_display_sequence=>230
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783169951305304055)
,p_query_column_id=>20
,p_column_alias=>'UPDATED_BY'
,p_column_display_sequence=>210
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783169561378304054)
,p_query_column_id=>19
,p_column_alias=>'UPDATED_DATE'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(120533879641751773218)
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
'  where p.ID = :P97_RISK_ID;'))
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
 p_id=>wwv_flow_imp.id(13783219476399304097)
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
 p_id=>wwv_flow_imp.id(13783219156292304097)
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
 p_id=>wwv_flow_imp.id(13783218686674304097)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(13783220304447304098)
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
 p_id=>wwv_flow_imp.id(13783219898200304097)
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
 p_id=>wwv_flow_imp.id(13783171154443304057)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783171529464304058)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783173501656304059)
,p_button_sequence=>90
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783170755146304055)
,p_button_sequence=>100
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783173879420304060)
,p_button_sequence=>110
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783187257572304072)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109450758740344506878)
,p_button_name=>'Create_2'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Create'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::P97_ID:&P97_ID.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13783191565222304076)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109450772843671508962)
,p_button_name=>'Create_3'
,p_static_id=>'create-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Create'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P8_ID:&P8_ID.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13783196878763304080)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109450801821378518573)
,p_button_name=>'Create_1'
,p_static_id=>'create-3'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_image_alt=>'Create'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:97:&SESSION.::&DEBUG.::P6_ID:&P6_ID.'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13783181287144304068)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109450676497536503894)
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
 p_id=>wwv_flow_imp.id(13783262820455304151)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109426133534420685490)
,p_button_name=>'Edit_1'
,p_static_id=>'edit'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P9_ID:&P97_RISK_ID.#ID#'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13783174273708304060)
,p_button_sequence=>120
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
,p_button_name=>'Edit'
,p_static_id=>'edit-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::P9_ID:&P97_RISK_ID.#ID#'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783175105758304060)
,p_button_sequence=>140
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
,p_button_name=>'Edit_Admin'
,p_static_id=>'edit-admin'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:45:&SESSION.::&DEBUG.::P45_ID:&P97_RISK_ID.'
,p_confirm_message=>'Apakah Anda yakin ingin melakukan aksi ini?'
,p_confirm_style=>'information'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(255);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783174701656304060)
,p_button_sequence=>130
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
,p_button_name=>'Edit_Revision'
,p_static_id=>'edit-revision'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Edit'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:46:&SESSION.::&DEBUG.::P46_ID:&P97_RISK_ID.'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO v_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783175951987304061)
,p_button_sequence=>60
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
'',
'    SELECT COUNT(*)',
'    INTO l_need_revision_count',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW',
'    WHERE ID = :P97_RISK_ID',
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
 p_id=>wwv_flow_imp.id(13783173129297304059)
,p_button_sequence=>80
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
,p_button_name=>'Review'
,p_static_id=>'review'
,p_button_static_id=>'Review_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Review'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:42:&SESSION.::&DEBUG.::P42_ID:&P97_RISK_ID.'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_status VARCHAR2(100);',
'BEGIN',
'    SELECT p.STATUS',
'    INTO l_status',
'    FROM XTD_PRTDV_DEPT_KPI p',
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783263189339304151)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109426133534420685490)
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
,p_button_condition=>'P97_RISK_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13783172718127304058)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783175504582304060)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
'',
'    SELECT COUNT(*)',
'    INTO l_approve_count',
'    FROM XTD_PRTDV_DEPT_KPI_REVIEW',
'    WHERE ID = :P97_RISK_ID',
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
 p_id=>wwv_flow_imp.id(13783172273323304058)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(13783171888832304058)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(109436501899798199496)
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
'    WHERE p.ID = :P97_RISK_ID;',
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
 p_id=>wwv_flow_imp.id(109415054514017513823)
,p_name=>'P97_RISK_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109465127326540807965)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13793397458652652264)
,p_name=>'P97_STATUS_LINK'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(109436501899798199496)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13819228947280222891)
,p_name=>'P97_URL_APP'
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
 p_id=>wwv_flow_imp.id(13783278798236304181)
,p_name=>'Background Color Change'
,p_static_id=>'background-color-change'
,p_event_sequence=>70
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109450801821378518573)
,p_bind_type=>'live'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterrefresh'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783279310055304182)
,p_event_id=>wwv_flow_imp.id(13783278798236304181)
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
 p_id=>wwv_flow_imp.id(13783273375444304179)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109450801821378518573)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783273864246304180)
,p_event_id=>wwv_flow_imp.id(13783273375444304179)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109450801821378518573)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783282437050304183)
,p_name=>'Refresh_1_1_1'
,p_static_id=>'refresh-10'
,p_event_sequence=>110
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109428429368333453079)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783282930333304183)
,p_event_id=>wwv_flow_imp.id(13783282437050304183)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109428429368333453079)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783283315038304183)
,p_name=>'Refresh_1_1_1_1'
,p_static_id=>'refresh-11'
,p_event_sequence=>120
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109428429368333453079)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783283827181304183)
,p_event_id=>wwv_flow_imp.id(13783283315038304183)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109432640161802851494)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783284186545304183)
,p_name=>'Refresh_1_1_1_1_1'
,p_static_id=>'refresh-12'
,p_event_sequence=>130
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109428429368333453079)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783284693344304183)
,p_event_id=>wwv_flow_imp.id(13783284186545304183)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109436501899798199496)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783274294692304180)
,p_name=>'Refresh_5'
,p_static_id=>'refresh-2'
,p_event_sequence=>20
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109421189814630084792)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783274812930304180)
,p_event_id=>wwv_flow_imp.id(13783274294692304180)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109421189814630084792)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783275229440304180)
,p_name=>'Refresh_5_2'
,p_static_id=>'refresh-3'
,p_event_sequence=>30
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109421189814630084792)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783275682623304180)
,p_event_id=>wwv_flow_imp.id(13783275229440304180)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109433659341730835881)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783276067226304181)
,p_name=>'Refresh_5_1'
,p_static_id=>'refresh-4'
,p_event_sequence=>40
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109432640161802851494)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783276643353304181)
,p_event_id=>wwv_flow_imp.id(13783276067226304181)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109432640161802851494)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783276964597304181)
,p_name=>'Refresh_5_1_1'
,p_static_id=>'refresh-5'
,p_event_sequence=>50
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109433659341730835881)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783277516243304181)
,p_event_id=>wwv_flow_imp.id(13783276964597304181)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109433659341730835881)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783277906896304181)
,p_name=>'Refresh_4'
,p_static_id=>'refresh-6'
,p_event_sequence=>60
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109450772843671508962)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783278431991304181)
,p_event_id=>wwv_flow_imp.id(13783277906896304181)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109450772843671508962)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783279690885304182)
,p_name=>'Refresh_2'
,p_static_id=>'refresh-7'
,p_event_sequence=>80
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109450676497536503894)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783280213068304182)
,p_event_id=>wwv_flow_imp.id(13783279690885304182)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109450676497536503894)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783280590459304182)
,p_name=>'Refresh_1'
,p_static_id=>'refresh-8'
,p_event_sequence=>90
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109450758740344506878)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783281146004304182)
,p_event_id=>wwv_flow_imp.id(13783280590459304182)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109450758740344506878)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783281466528304182)
,p_name=>'Refresh_1_1'
,p_static_id=>'refresh-9'
,p_event_sequence=>100
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109465127326540807965)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783282028825304183)
,p_event_id=>wwv_flow_imp.id(13783281466528304182)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109465127326540807965)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783285073932304184)
,p_name=>'Reload Page'
,p_static_id=>'reload-page'
,p_event_sequence=>140
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109436501899798199496)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783285578138304184)
,p_event_id=>wwv_flow_imp.id(13783285073932304184)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'location.reload();')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783271653710304176)
,p_name=>'Set STATUS_LINK Value'
,p_static_id=>'set-status-link-value'
,p_event_sequence=>160
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783272086392304178)
,p_event_id=>wwv_flow_imp.id(13783271653710304176)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_submit', 'P97_RISK_ID,P97_STATUS_LINK',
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
    '  where ID = :P97_RISK_ID;',
    '  ',
    '  :P97_STATUS_LINK := v_status_link;',
    'end;',
    '')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13783272484447304179)
,p_name=>'Set STATUS_LINK Value on Change'
,p_static_id=>'set-status-link-value-on-change'
,p_event_sequence=>170
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P97_STATUS_LINK'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13783273000921304179)
,p_event_id=>wwv_flow_imp.id(13783272484447304179)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'items_to_submit', 'P97_RISK_ID,P97_STATUS_LINK',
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
    '  where ID = :P97_RISK_ID;',
    '  ',
    '  :P97_STATUS_LINK := v_status_link;',
    'end;',
    '')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783269650015304174)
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
'    WHERE ID = :P97_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783171154443304057)
,p_internal_uid=>57725787287670705
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783269177094304174)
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
'    WHERE ID = :P97_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783173501656304059)
,p_internal_uid=>57725314366670705
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783265228802304171)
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
'    WHERE ID = :P97_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783170755146304055)
,p_internal_uid=>57721366074670702
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783271183893304176)
,p_process_sequence=>190
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Clear Button'
,p_static_id=>'clear-button'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DELETE FROM  XTD_PRTDV_DEPT_KPI_AFTER',
'WHERE DEPT_KPI_MASTER_ID = :P97_RISK_ID;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783175951987304061)
,p_internal_uid=>57727321165670707
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783270849718304175)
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
'            WHERE p.ID = :P97_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(13783172273323304058)
,p_internal_uid=>57726986990670706
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783270436838304175)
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
'            WHERE p.ID = :P97_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(13783173501656304059)
,p_internal_uid=>57726574110670706
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783264788212304170)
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
'            WHERE p.ID = :P97_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(13783170755146304055)
,p_internal_uid=>57720925484670701
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783264461746304169)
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
'            WHERE p.ID = :P97_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(13783170755146304055)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57720599018670700
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783269976166304174)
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
'    WHERE ID = :P97_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783175951987304061)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57726113438670705
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783265565841304171)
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
'--     WHERE ID = :P97_RISK_ID;',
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
'  WHERE ID = :P97_RISK_ID;',
'',
'  COMMIT;',
'',
'  SELECT RISK_ID, INHERENT_LOSS_EVENT',
'    INTO v_risk_id, v_risk_issue',
'    FROM XTD_PRTDV_DEPT_KPI',
'   WHERE ID = :P97_RISK_ID;',
'',
'  SELECT UPDATED_BY',
'    INTO v_user_name',
'    FROM XTD_PRTDV_DEPT_KPI',
'  WHERE ID = :P97_RISK_ID;',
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
'  v_revision_link := :P97_URL_APP || apex_util.prepare_url(p_url => ''f?p=''',
'				|| :APP_ID',
'				|| '':51:''',
'				|| ''0::NO::P51_RISK_ID:''',
'				|| :P97_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(13783175951987304061)
,p_internal_uid=>57721703113670702
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783268395244304174)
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
'    WHERE ID = :P97_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783175504582304060)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57724532516670705
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783265988350304172)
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
'--     WHERE ID = :P97_RISK_ID;',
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
'  WHERE ID = :P97_RISK_ID;',
'',
'  COMMIT;',
'',
'  SELECT RISK_ID, INHERENT_LOSS_EVENT',
'    INTO v_risk_id, v_risk_issue',
'    FROM XTD_PRTDV_DEPT_KPI',
'   WHERE ID = :P97_RISK_ID;',
'',
'--    SELECT USERNAME',
'--     INTO v_user_name',
'--     FROM XTD_USER_EMP',
'--   WHERE JABATAN = ''UNIT_HEAD''',
'--   AND DIVISION = (SELECT DIVISION FROM XTD_PRTDV_DEPT_KPI WHERE ID = :P97_RISK_ID);',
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
'  v_approval_link := :P97_URL_APP || apex_util.prepare_url(p_url => ''f?p=''',
'				|| :APP_ID',
'				|| '':51:''',
'				|| ''0::NO::P51_RISK_ID:''',
'				|| :P97_RISK_ID',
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
,p_process_when_button_id=>wwv_flow_imp.id(13783175504582304060)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57722125622670703
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783266462276304172)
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
'   WHERE ID = :P97_RISK_ID;',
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
'  v_approval_link := :P97_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P97_RISK_ID',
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
'  WHERE ID = :P97_RISK_ID;',
'',
'  COMMIT;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783175504582304060)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57722599548670703
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783266848523304172)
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
'   WHERE ID = :P97_RISK_ID;',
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
'  v_approval_link := :P97_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P97_RISK_ID',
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
'   WHERE ID = :P97_RISK_ID;',
'',
'  COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783175504582304060)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57722985795670703
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783267256027304173)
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
'     WHERE ID = :P97_RISK_ID;',
'  EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
'      RAISE_APPLICATION_ERROR(-20002, ''Risk Register dengan ID '' || :P97_RISK_ID || '' tidak ditemukan.'');',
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
'  v_approval_link := :P97_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P97_RISK_ID,',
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
'     WHERE ID = :P97_RISK_ID;',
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
,p_process_when_button_id=>wwv_flow_imp.id(13783175504582304060)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57723393299670704
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783267636124304173)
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
'   WHERE ID = :P97_RISK_ID;',
'',
'  v_approval_link := :P97_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P97_RISK_ID',
'                     );',
'',
'  v_date_submit := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'', ''DD-MON-YYYY HH24:MI:SS'');',
'  v_due_date := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'' + 3, ''DD-MON-YYYY HH24:MI:SS'');',
'',
'  v_placeholders := JSON_OBJECT(',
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
'      p_cc                 => ''manuel.nicholas@limamail.net'',',
'      p_from               => ''risk.management@limamail.net''',
'    );',
'    ',
'    APEX_MAIL.PUSH_QUEUE;',
'  END IF;',
'',
'  UPDATE XTD_PRTDV_DEPT_KPI',
'  SET STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'  WHERE ID = :P97_RISK_ID;',
'',
'  COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783175504582304060)
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_internal_uid=>57723773396670704
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783268035774304173)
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
'   WHERE ID = :P97_RISK_ID;',
'',
'  v_approval_link := :P97_URL_APP || apex_util.prepare_url(',
'                       p_url => ''f?p='' || :APP_ID || '':51:0::NO::P51_RISK_ID:'' || :P97_RISK_ID',
'                     );',
'',
'  v_date_submit := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'', ''DD-MON-YYYY HH24:MI:SS'');',
'  v_due_date := TO_CHAR(SYSTIMESTAMP AT TIME ZONE ''Asia/Jakarta'' + 3, ''DD-MON-YYYY HH24:MI:SS'');',
'',
'  v_placeholders := JSON_OBJECT(',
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
'      p_cc                 => ''manuel.nicholas@limamail.net'',',
'      p_from               => ''risk.management@limamail.net''',
'    );',
'    ',
'    APEX_MAIL.PUSH_QUEUE;',
'  END IF;',
'',
'  UPDATE XTD_PRTDV_DEPT_KPI',
'  SET STATUS = (SELECT STATUS FROM XTD_PRTDV_STATUS WHERE ID = 5)',
'  WHERE ID = :P97_RISK_ID;',
'',
'  COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783175504582304060)
,p_internal_uid=>57724173046670704
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(13783268812094304174)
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
'    WHERE ID = :P97_RISK_ID;',
'    COMMIT;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(13783172273323304058)
,p_internal_uid=>57724949366670705
);
wwv_flow_imp.component_end;
end;
/

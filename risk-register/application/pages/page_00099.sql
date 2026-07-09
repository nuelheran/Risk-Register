prompt --application/pages/page_00099
begin
--   Manifest
--     PAGE: 00099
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
 p_id=>99
,p_name=>'Download Risk Register'
,p_alias=>'DOWNLOAD-RISK-REGISTER'
,p_step_title=>'Download Risk Register'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13812166056977731773)
,p_plug_name=>'Download'
,p_static_id=>'download'
,p_region_name=>'risk_register'
,p_region_template_options=>'#DEFAULT#:margin-bottom-lg'
,p_plug_template=>wwv_flow_imp.id(109357839698895419778)
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PERIOD,',
'       STATUS,',
'       COMPANY,',
'       DIRECTORATE,',
'       DIVISION,',
'       RISK_OWNER,',
'       RISK_DESCRIPTION,',
'       RISK_ID,',
'       KPI,',
'       KPI_ACTIVITY AS ACTIVITY,',
'       INHERENT_RISK AS WHAT_COULD_GO_WRONG,',
'       INHERENT_LOSS_EVENT AS RISK_LOSS_EVENT_ISSUE,',
'       INHERENT_CAUSE AS CAUSE,',
'       INHERENT_CONSEQUENCES AS CONSEQUENCES,',
'       INHERENT_OPPORTUNITY AS OPPORTUNITY,',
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
'       EXPECTED_RISK_OVERALL',
'FROM XTD_PRTDV_DEPT_KPI',
'WHERE ID = :P99_HEADER_ID',
'AND PERIOD = :P99_PERIOD;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Download'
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
 p_id=>wwv_flow_imp.id(13812166087562731774)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_download_filename=>'Risk Register Downloaded - &P99_RISK_OWNER. - &P99_PERIOD.'
,p_enable_mail_download=>'Y'
,p_internal_uid=>86622224835098305
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167094486731784)
,p_db_column_name=>'ACTIVITY'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167392311731787)
,p_db_column_name=>'CAUSE'
,p_display_order=>130
,p_column_identifier=>'M'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812166453949731777)
,p_db_column_name=>'COMPANY'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167482886731788)
,p_db_column_name=>'CONSEQUENCES'
,p_display_order=>140
,p_column_identifier=>'N'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812166474025731778)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812166589311731779)
,p_db_column_name=>'DIVISION'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812169334291731806)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>320
,p_column_identifier=>'AF'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812169406196731807)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>330
,p_column_identifier=>'AG'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812169481175731808)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>340
,p_column_identifier=>'AH'
,p_column_label=>'Expected Risk Overall'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168344227731796)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>220
,p_column_identifier=>'V'
,p_column_label=>'Inherent Existing Control'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167808150731791)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168161336731794)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>200
,p_column_identifier=>'T'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167925891731792)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>180
,p_column_identifier=>'R'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168233712731795)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>210
,p_column_identifier=>'U'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168058897731793)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>190
,p_column_identifier=>'S'
,p_column_label=>'Inherent Overall'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167028216731783)
,p_db_column_name=>'KPI'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167646177731789)
,p_db_column_name=>'OPPORTUNITY'
,p_display_order=>150
,p_column_identifier=>'O'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812166181160731775)
,p_db_column_name=>'PERIOD'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812169122119731804)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>300
,p_column_identifier=>'AD'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_format_mask=>'DD-MON-YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168421997731797)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>230
,p_column_identifier=>'W'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168783300731801)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>270
,p_column_identifier=>'AA'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168508621731798)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>240
,p_column_identifier=>'X'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168870222731802)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>280
,p_column_identifier=>'AB'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168574997731799)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>250
,p_column_identifier=>'Y'
,p_column_label=>'Residual Overall'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812169225611731805)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>310
,p_column_identifier=>'AE'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168991191731803)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>290
,p_column_identifier=>'AC'
,p_column_label=>'Residual Treatment Plan'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812168709168731800)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>260
,p_column_identifier=>'Z'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167718180731790)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>160
,p_column_identifier=>'P'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812166838667731781)
,p_db_column_name=>'RISK_DESCRIPTION'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Risk Description'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812166921432731782)
,p_db_column_name=>'RISK_ID'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167271790731786)
,p_db_column_name=>'RISK_LOSS_EVENT_ISSUE'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812166667136731780)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812166339268731776)
,p_db_column_name=>'STATUS'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812167260781731785)
,p_db_column_name=>'WHAT_COULD_GO_WRONG'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'What Could go Wrong?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13812703657348162872)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'871598'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PERIOD:STATUS:COMPANY:DIRECTORATE:DIVISION:RISK_OWNER:RISK_DESCRIPTION:RISK_ID:KPI:ACTIVITY:WHAT_COULD_GO_WRONG:RISK_LOSS_EVENT_ISSUE:CAUSE:CONSEQUENCES:OPPORTUNITY:RISK_CATEGORY:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_RE'
||'ASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_R'
||'ISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812712805204376415)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'Medium'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffff00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812716289241376417)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-10'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'High'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ff0000'
,p_column_font_color=>'#ffffff'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812716715472376417)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-11'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'Low'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#7cfc00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812717135434376420)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-12'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'Low'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#7cfc00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812717515274376420)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-13'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'Low'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#7cfc00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812717891983376420)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-14'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'Low to Medium'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low to Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#4cbb17'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812718276878376420)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-15'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'Low to Medium'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low to Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#4cbb17'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812713260856376415)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-2'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'Low to Medium'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low to Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#4cbb17'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812713657387376415)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-3'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'Medium'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffff00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812714060840376415)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-4'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'Medium'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffff00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812714413664376416)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-5'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'Medium to High'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium to High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffaa1d'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812714669707376416)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-6'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'Medium to High'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium to High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffaa1d'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812715067166376416)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-7'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'Medium to High'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium to High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffaa1d'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812715543707376416)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-8'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'High'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ff0000'
,p_column_font_color=>'#ffffff'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812715906720376416)
,p_report_id=>wwv_flow_imp.id(13812703657348162872)
,p_static_id=>'ir-condition-9'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'High'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ff0000'
,p_column_font_color=>'#ffffff'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13812170375261731817)
,p_plug_name=>'Download'
,p_static_id=>'download-2'
,p_region_name=>'risk_register_all'
,p_region_template_options=>'#DEFAULT#:margin-top-lg'
,p_plug_template=>wwv_flow_imp.id(109357839698895419778)
,p_plug_display_sequence=>90
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT PERIOD,',
'       STATUS,',
'       COMPANY,',
'       DIRECTORATE,',
'       DIVISION,',
'       RISK_OWNER,',
'       RISK_DESCRIPTION,',
'       RISK_ID,',
'       KPI,',
'       KPI_ACTIVITY AS ACTIVITY,',
'       INHERENT_RISK AS WHAT_COULD_GO_WRONG,',
'       INHERENT_LOSS_EVENT AS RISK_LOSS_EVENT_ISSUE,',
'       INHERENT_CAUSE AS CAUSE,',
'       INHERENT_CONSEQUENCES AS CONSEQUENCES,',
'       INHERENT_OPPORTUNITY AS OPPORTUNITY,',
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
'       EXPECTED_RISK_OVERALL',
'FROM XTD_PRTDV_DEPT_KPI',
'WHERE RISK_OWNER = :P99_RISK_OWNER',
'AND (:P99_PERIOD IS NULL OR PERIOD = :P99_PERIOD);'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Download'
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
 p_id=>wwv_flow_imp.id(13812170489474731818)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_download_filename=>'Risk Register Downloaded - &P99_RISK_OWNER. - &P99_PERIOD. (All)'
,p_enable_mail_download=>'Y'
,p_internal_uid=>86626626747098349
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812721912002450078)
,p_db_column_name=>'ACTIVITY'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722210608450081)
,p_db_column_name=>'CAUSE'
,p_display_order=>130
,p_column_identifier=>'M'
,p_column_label=>'Cause'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812721184306450071)
,p_db_column_name=>'COMPANY'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722312095450082)
,p_db_column_name=>'CONSEQUENCES'
,p_display_order=>140
,p_column_identifier=>'N'
,p_column_label=>'Consequences'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812721335160450072)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812721412723450073)
,p_db_column_name=>'DIVISION'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812724116931450100)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>320
,p_column_identifier=>'AF'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812724224888450101)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>330
,p_column_identifier=>'AG'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812724336891450102)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>340
,p_column_identifier=>'AH'
,p_column_label=>'Expected Risk Overall'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812723100427450090)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>220
,p_column_identifier=>'V'
,p_column_label=>'Inherent Existing Control'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722637038450085)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>170
,p_column_identifier=>'Q'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722902049450088)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>200
,p_column_identifier=>'T'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722737583450086)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>180
,p_column_identifier=>'R'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722990298450089)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>210
,p_column_identifier=>'U'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722834965450087)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>190
,p_column_identifier=>'S'
,p_column_label=>'Inherent Overall'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812721765453450077)
,p_db_column_name=>'KPI'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722387989450083)
,p_db_column_name=>'OPPORTUNITY'
,p_display_order=>150
,p_column_identifier=>'O'
,p_column_label=>'Opportunity'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812170619173731819)
,p_db_column_name=>'PERIOD'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812723865360450098)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>300
,p_column_identifier=>'AD'
,p_column_label=>'Due Date'
,p_column_type=>'DATE'
,p_format_mask=>'DD-MON-YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812723209179450091)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>230
,p_column_identifier=>'W'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812723638165450095)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>270
,p_column_identifier=>'AA'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812723341851450092)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>240
,p_column_identifier=>'X'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812723714325450096)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>280
,p_column_identifier=>'AB'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812723444211450093)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>250
,p_column_identifier=>'Y'
,p_column_label=>'Residual Overall'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812724031350450099)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>310
,p_column_identifier=>'AE'
,p_column_label=>'PIC'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812723844514450097)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>290
,p_column_identifier=>'AC'
,p_column_label=>'Residual Treatment Plan'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812723527699450094)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>260
,p_column_identifier=>'Z'
,p_column_label=>'Risk Accepted?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722562473450084)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>160
,p_column_identifier=>'P'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812721629918450075)
,p_db_column_name=>'RISK_DESCRIPTION'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Risk Description'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812721693483450076)
,p_db_column_name=>'RISK_ID'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722139931450080)
,p_db_column_name=>'RISK_LOSS_EVENT_ISSUE'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812721537049450074)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Risk Owner'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812721150728450070)
,p_db_column_name=>'STATUS'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812722061196450079)
,p_db_column_name=>'WHAT_COULD_GO_WRONG'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'What Could go Wrong?'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(13812736740576459564)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'871929'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PERIOD:STATUS:COMPANY:DIRECTORATE:DIVISION:RISK_OWNER:RISK_DESCRIPTION:RISK_ID:KPI:ACTIVITY:WHAT_COULD_GO_WRONG:RISK_LOSS_EVENT_ISSUE:CAUSE:CONSEQUENCES:OPPORTUNITY:RISK_CATEGORY:INHERENT_IMPACT:INHERENT_LIKELIHOOD:INHERENT_OVERALL:INHERENT_IMPACT_RE'
||'ASON:INHERENT_LIKELIHOOD_REASON:INHERENT_EXISTING_CONTROL:RESIDUAL_IMPACT:RESIDUAL_LIKELIHOOD:RESIDUAL_OVERALL:RISK_ACCEPTED:RESIDUAL_IMPACT_REASON:RESIDUAL_LIKELIHOOD_REASON:RESIDUAL_TREATMENT_PLAN:RESIDUAL_DUE_DATE:RESIDUAL_TREATMENT_PIC:EXPECTED_R'
||'ISK_IMPACT:EXPECTED_RISK_LIKELIHOOD:EXPECTED_RISK_OVERALL'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812739923081516882)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'Low'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#7cfc00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812743524340516883)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-10'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'Medium to High'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium to High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffaa1d'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812743930982516883)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-11'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'Medium to High'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium to High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffaa1d'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812744314458516884)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-12'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'Medium to High'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium to High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffaa1d'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812744694134516884)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-13'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'High'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ff0000'
,p_column_font_color=>'#ffffff'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812745113763516884)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-14'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'High'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ff0000'
,p_column_font_color=>'#ffffff'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812745546136516884)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-15'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'High'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''High''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ff0000'
,p_column_font_color=>'#ffffff'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812740350821516882)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-2'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'Low'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#7cfc00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812740714301516882)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-3'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'Low'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#7cfc00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812741111095516882)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-4'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'Low to Medium'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low to Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#00af50'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812741495286516882)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-5'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'Low to Medium'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low to Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#00af50'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812741953449516883)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-6'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'Low to Medium'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Low to Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#00af50'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812742350442516883)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-7'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'INHERENT_OVERALL'
,p_operator=>'='
,p_expr=>'Medium'
,p_condition_sql=>' (case when ("INHERENT_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffff00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812742759233516883)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-8'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'RESIDUAL_OVERALL'
,p_operator=>'='
,p_expr=>'Medium'
,p_condition_sql=>' (case when ("RESIDUAL_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffff00'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(13812743151315516883)
,p_report_id=>wwv_flow_imp.id(13812736740576459564)
,p_static_id=>'ir-condition-9'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'EXPECTED_RISK_OVERALL'
,p_operator=>'='
,p_expr=>'Medium'
,p_condition_sql=>' (case when ("EXPECTED_RISK_OVERALL" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''Medium''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_column_bg_color=>'#ffff00'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(13812169676707731810)
,p_name=>'P99_HEADER_ID'
,p_item_sequence=>50
,p_prompt=>'P99_HEADER_ID'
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
 p_id=>wwv_flow_imp.id(13812169661772731809)
,p_name=>'P99_PERIOD'
,p_item_sequence=>60
,p_prompt=>'P99_PERIOD'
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
 p_id=>wwv_flow_imp.id(13812170309058731816)
,p_name=>'P99_RISK_OWNER'
,p_item_sequence=>70
,p_prompt=>'P99_PERIOD'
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
wwv_flow_imp.component_end;
end;
/

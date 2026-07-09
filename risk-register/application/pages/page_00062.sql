prompt --application/pages/page_00062
begin
--   Manifest
--     PAGE: 00062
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
 p_id=>62
,p_name=>'Residual Risk Register by Heatmap Matrix (Unit Head)'
,p_alias=>'RESIDUAL-RISK-REGISTER-BY-HEATMAP-MATRIX-UNIT-HEAD1'
,p_step_title=>'Residual Risk Register by Heatmap Matrix (Unit Head)'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.<p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(422639777430391225172)
,p_plug_name=>'&APP_USER'
,p_static_id=>'app-user'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_application_auth ',
' where application_id            = :APP_ID ',
'   and is_current_authentication = ''Y'' ',
'   and scheme_type_code          = ''NATIVE_APEX_ACCOUNTS'''))
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(422652339800463467155)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357861984244419791)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(109357746248383419721)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>wwv_flow_imp.id(109357924295601419830)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(422652333994585467147)
,p_plug_name=>'Risk Profile Admin'
,p_static_id=>'risk-profile-admin'
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    ID,',
'    RISK_ID,',
'    COMPANY,',
'    PERIOD,',
'    DIRECTORATE,',
'    DIVISION,',
'    RISK_OWNER,',
'    KPI,',
'    KPI_ACTIVITY,',
'    INHERENT_RISK,',
'    INHERENT_CAUSE,',
'    INHERENT_CONSEQUENCES,',
'    INHERENT_OPPORTUNITY,',
'    RISK_CATEGORY,',
'    INHERENT_LOSS_EVENT,',
'    INHERENT_IMPACT,',
'    INHERENT_LIKELIHOOD,',
'    INHERENT_OVERALL,',
'    INHERENT_IMPACT_REASON,',
'    INHERENT_LIKELIHOOD_REASON,',
'    INHERENT_EXISTING_CONTROL,',
'    RESIDUAL_IMPACT,',
'    RESIDUAL_LIKELIHOOD,',
'    RESIDUAL_OVERALL,',
'    RISK_ACCEPTED,',
'    RESIDUAL_IMPACT_REASON,',
'    RESIDUAL_LIKELIHOOD_REASON,',
'    RESIDUAL_TREATMENT_PLAN,',
'    RESIDUAL_DUE_DATE,',
'    RESIDUAL_TREATMENT_PIC,',
'    EXPECTED_RISK_IMPACT,',
'    EXPECTED_RISK_LIKELIHOOD,',
'    EXPECTED_RISK_OVERALL,',
'    DEPARTMENT_ID,',
'    INHERENT_OVERALL_ID,',
'    RESIDUAL_OVERALL_ID,',
'    EXPECTED_RISK_OVERALL_ID,',
'    INHERENT_IMPACT_ID,',
'    INHERENT_LIKELIHOOD_ID,',
'    CREATED_DATE,',
'    CREATED_BY,',
'    UPDATED_DATE,',
'    UPDATED_BY, ',
'    STATUS,',
'    SOURCE,',
'    CASE ',
'        WHEN INHERENT_OVERALL = ''Low'' THEN ''#7CFC00'' ',
'        WHEN INHERENT_OVERALL = ''Low to Medium'' THEN ''#00AF50''',
'        WHEN INHERENT_OVERALL = ''Medium'' THEN ''#FFFF00''',
'        WHEN INHERENT_OVERALL = ''Medium to High'' THEN ''#FFAA1D''',
'        WHEN INHERENT_OVERALL = ''High'' THEN ''#FF0000''',
'    END AS INHERENT_bg_color,',
'    CASE ',
'        WHEN RESIDUAL_OVERALL = ''Low'' THEN ''#7CFC00'' ',
'        WHEN RESIDUAL_OVERALL = ''Low to Medium'' THEN ''#00AF50''',
'        WHEN RESIDUAL_OVERALL = ''Medium'' THEN ''#FFFF00''',
'        WHEN RESIDUAL_OVERALL = ''Medium to High'' THEN ''#FFAA1D''',
'        WHEN RESIDUAL_OVERALL = ''High'' THEN ''#FF0000''',
'    END AS RESIDUAL_bg_color,',
'    CASE ',
'        WHEN EXPECTED_RISK_OVERALL = ''Low'' THEN ''#7CFC00'' ',
'        WHEN EXPECTED_RISK_OVERALL = ''Low to Medium'' THEN ''#00AF50''',
'        WHEN EXPECTED_RISK_OVERALL = ''Medium'' THEN ''#FFFF00''',
'        WHEN EXPECTED_RISK_OVERALL = ''Medium to High'' THEN ''#FFAA1D''',
'        WHEN EXPECTED_RISK_OVERALL = ''High'' THEN ''#FF0000''',
'    END AS EXPECTED_RISK_bg_color,',
'    case',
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
'       end as EXPECTED_RISK_color,',
'    CASE ',
'        WHEN STATUS = ''OPEN'' THEN ''#A9A9A9'' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''#4CBB17''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''#FFFF00''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''#FFFF00''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''#4CBB17''',
'        WHEN STATUS = ''APPROVED'' THEN ''#7CFC00''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''#FFAA1D''',
'        WHEN STATUS = ''ON REVISION'' THEN ''#ffcc99''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''#FFFF00''',
'    END AS STATUS_bg_color,',
'    CASE ',
'        WHEN STATUS = ''OPEN'' THEN ''#000000'' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''#000000''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''#000000''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''#000000''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''#000000''',
'        WHEN STATUS = ''APPROVED'' THEN ''#000000''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''#000000''',
'        WHEN STATUS = ''ON REVISION'' THEN ''#000000''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''#000000''',
'    END AS STATUS_text_color,',
'    CASE ',
'        WHEN STATUS = ''OPEN'' THEN '''' ',
'        WHEN STATUS = ''ON PROGRESS'' THEN ''''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW'' THEN ''''',
'        WHEN STATUS = ''ON REVIEW'' THEN ''''',
'        WHEN STATUS = ''SUBMITTED FOR APPROVAL'' THEN ''''',
'        WHEN STATUS = ''APPROVED'' THEN ''''',
'        WHEN STATUS = ''NEED REVISION'' THEN ''''',
'        WHEN STATUS = ''ON REVISION'' THEN ''''',
'        WHEN STATUS = ''SUBMITTED FOR REVIEW (REVISION)'' THEN ''''',
'    END AS DETAILS',
'FROM XTD_PRTDV_DEPT_KPI ',
'WHERE RESIDUAL_OVERALL_ID = :P62_DEPT_ID',
'AND risk_owner = NVL(:P62_DEPT_VALUE, risk_owner)',
''))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P62_DEPT_ID,P62_DEPT_VALUE'
,p_plug_display_condition_type=>'EXPRESSION'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''SUPERVISOR'' )'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Risk Profile Admin'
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
 p_id=>wwv_flow_imp.id(422652334123521467147)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_show_reset=>'N'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>408917919901662482978
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422652335256039467150)
,p_db_column_name=>'COMPANY'
,p_display_order=>50
,p_column_identifier=>'C'
,p_column_label=>'Company'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422652337316063467152)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>170
,p_column_identifier=>'H'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422652336855206467152)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>160
,p_column_identifier=>'G'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422649355922703967254)
,p_db_column_name=>'DEPARTMENT_ID'
,p_display_order=>200
,p_column_identifier=>'AP'
,p_column_label=>'Department ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220538589284401492861)
,p_db_column_name=>'DETAILS'
,p_display_order=>10
,p_column_identifier=>'BD'
,p_column_label=>'Details'
,p_column_link=>'f?p=&APP_ID.:56:&SESSION.::&DEBUG.::P56_RISK_ID:#ID#'
,p_column_linktext=>'<img src="#APEX_FILES#app_ui/img/icons/apex-edit-view.png" class="apex-edit-view" alt="Details">'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422642115634318598959)
,p_db_column_name=>'DIRECTORATE'
,p_display_order=>60
,p_column_identifier=>'AN'
,p_column_label=>'Directorate'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422652336059400467151)
,p_db_column_name=>'DIVISION'
,p_display_order=>80
,p_column_identifier=>'E'
,p_column_label=>'Division'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422583991617017083145)
,p_db_column_name=>'EXPECTED_RISK_BG_COLOR'
,p_display_order=>230
,p_column_identifier=>'AU'
,p_column_label=>'Expected Risk Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422583991941340083148)
,p_db_column_name=>'EXPECTED_RISK_COLOR'
,p_display_order=>260
,p_column_identifier=>'AX'
,p_column_label=>'Expected Risk Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735281462984879273)
,p_db_column_name=>'EXPECTED_RISK_IMPACT'
,p_display_order=>480
,p_column_identifier=>'BZ'
,p_column_label=>'Expected Risk Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735281619037879274)
,p_db_column_name=>'EXPECTED_RISK_LIKELIHOOD'
,p_display_order=>490
,p_column_identifier=>'CA'
,p_column_label=>'Expected Risk Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735281752123879275)
,p_db_column_name=>'EXPECTED_RISK_OVERALL'
,p_display_order=>500
,p_column_identifier=>'CB'
,p_column_label=>'Expected Risk Overall'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735281925072879277)
,p_db_column_name=>'EXPECTED_RISK_OVERALL_ID'
,p_display_order=>520
,p_column_identifier=>'CD'
,p_column_label=>'Expected Risk Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422652334449228467148)
,p_db_column_name=>'ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422583991444748083143)
,p_db_column_name=>'INHERENT_BG_COLOR'
,p_display_order=>210
,p_column_identifier=>'AS'
,p_column_label=>'Inherent Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735238579596416906)
,p_db_column_name=>'INHERENT_CAUSE'
,p_display_order=>310
,p_column_identifier=>'BI'
,p_column_label=>'Inherent Cause'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422583991715395083146)
,p_db_column_name=>'INHERENT_COLOR'
,p_display_order=>240
,p_column_identifier=>'AV'
,p_column_label=>'Inherent Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735238670608416907)
,p_db_column_name=>'INHERENT_CONSEQUENCES'
,p_display_order=>320
,p_column_identifier=>'BJ'
,p_column_label=>'Inherent Consequences'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239440732416914)
,p_db_column_name=>'INHERENT_EXISTING_CONTROL'
,p_display_order=>390
,p_column_identifier=>'BQ'
,p_column_label=>'Inherent Existing Control'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735238950949416909)
,p_db_column_name=>'INHERENT_IMPACT'
,p_display_order=>340
,p_column_identifier=>'BL'
,p_column_label=>'Inherent Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735282025960879278)
,p_db_column_name=>'INHERENT_IMPACT_ID'
,p_display_order=>530
,p_column_identifier=>'CE'
,p_column_label=>'Inherent Impact Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239197668416912)
,p_db_column_name=>'INHERENT_IMPACT_REASON'
,p_display_order=>370
,p_column_identifier=>'BO'
,p_column_label=>'Inherent Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239039032416910)
,p_db_column_name=>'INHERENT_LIKELIHOOD'
,p_display_order=>350
,p_column_identifier=>'BM'
,p_column_label=>'Inherent Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735282118223879279)
,p_db_column_name=>'INHERENT_LIKELIHOOD_ID'
,p_display_order=>540
,p_column_identifier=>'CF'
,p_column_label=>'Inherent Likelihood Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239272459416913)
,p_db_column_name=>'INHERENT_LIKELIHOOD_REASON'
,p_display_order=>380
,p_column_identifier=>'BP'
,p_column_label=>'Inherent Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422647740407795833876)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>140
,p_column_identifier=>'AO'
,p_column_label=>'Risk/Loss Event/Issue'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735238783598416908)
,p_db_column_name=>'INHERENT_OPPORTUNITY'
,p_display_order=>330
,p_column_identifier=>'BK'
,p_column_label=>'Inherent Opportunity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239090420416911)
,p_db_column_name=>'INHERENT_OVERALL'
,p_display_order=>360
,p_column_identifier=>'BN'
,p_column_label=>'Inherent Overall'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735281840913879276)
,p_db_column_name=>'INHERENT_OVERALL_ID'
,p_display_order=>510
,p_column_identifier=>'CC'
,p_column_label=>'Inherent Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735238488197416905)
,p_db_column_name=>'INHERENT_RISK'
,p_display_order=>300
,p_column_identifier=>'BH'
,p_column_label=>'Inherent Risk'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735238290055416903)
,p_db_column_name=>'KPI'
,p_display_order=>110
,p_column_identifier=>'BF'
,p_column_label=>'KPI'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735238411971416904)
,p_db_column_name=>'KPI_ACTIVITY'
,p_display_order=>120
,p_column_identifier=>'BG'
,p_column_label=>'Activity'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422652335652237467150)
,p_db_column_name=>'PERIOD'
,p_display_order=>70
,p_column_identifier=>'D'
,p_column_label=>'Periode'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422583991590981083144)
,p_db_column_name=>'RESIDUAL_BG_COLOR'
,p_display_order=>220
,p_column_identifier=>'AT'
,p_column_label=>'Residual Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422583991831938083147)
,p_db_column_name=>'RESIDUAL_COLOR'
,p_display_order=>250
,p_column_identifier=>'AW'
,p_column_label=>'Residual Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735281286249879271)
,p_db_column_name=>'RESIDUAL_DUE_DATE'
,p_display_order=>460
,p_column_identifier=>'BX'
,p_column_label=>'Residual Due Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239516778416915)
,p_db_column_name=>'RESIDUAL_IMPACT'
,p_display_order=>400
,p_column_identifier=>'BR'
,p_column_label=>'Residual Impact'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239839913416918)
,p_db_column_name=>'RESIDUAL_IMPACT_REASON'
,p_display_order=>430
,p_column_identifier=>'BU'
,p_column_label=>'Residual Impact Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239563194416916)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD'
,p_display_order=>410
,p_column_identifier=>'BS'
,p_column_label=>'Residual Likelihood'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239914492416919)
,p_db_column_name=>'RESIDUAL_LIKELIHOOD_REASON'
,p_display_order=>440
,p_column_identifier=>'BV'
,p_column_label=>'Residual Likelihood Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422583992093715083149)
,p_db_column_name=>'RESIDUAL_OVERALL'
,p_display_order=>150
,p_column_identifier=>'AY'
,p_column_label=>'Residual Overall'
,p_column_html_expression=>'<div style="background-color: #RESIDUAL_BG_COLOR#; text-align: center; color: #RESIDUAL_COLOR#;">#RESIDUAL_OVERALL#</div>'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422551569371529280251)
,p_db_column_name=>'RESIDUAL_OVERALL_ID'
,p_display_order=>270
,p_column_identifier=>'BA'
,p_column_label=>'Residual Overall Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735281383901879272)
,p_db_column_name=>'RESIDUAL_TREATMENT_PIC'
,p_display_order=>470
,p_column_identifier=>'BY'
,p_column_label=>'Residual Treatment Pic'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735281240831879270)
,p_db_column_name=>'RESIDUAL_TREATMENT_PLAN'
,p_display_order=>450
,p_column_identifier=>'BW'
,p_column_label=>'Residual Treatment Plan'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735239689977416917)
,p_db_column_name=>'RISK_ACCEPTED'
,p_display_order=>420
,p_column_identifier=>'BT'
,p_column_label=>'Risk Accepted'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422635899177004027898)
,p_db_column_name=>'RISK_CATEGORY'
,p_display_order=>130
,p_column_identifier=>'AL'
,p_column_label=>'Risk Category'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422654277401635162218)
,p_db_column_name=>'RISK_ID'
,p_display_order=>40
,p_column_identifier=>'AK'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422652336483757467151)
,p_db_column_name=>'RISK_OWNER'
,p_display_order=>90
,p_column_identifier=>'F'
,p_column_label=>'Risk Owner'
,p_column_html_expression=>'<div style="font-weight: bold;">#RISK_OWNER#</div>'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735282164677879280)
,p_db_column_name=>'SOURCE'
,p_display_order=>550
,p_column_identifier=>'CG'
,p_column_label=>'Source'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220538589144907492859)
,p_db_column_name=>'STATUS'
,p_display_order=>20
,p_column_identifier=>'BB'
,p_column_label=>'Status'
,p_column_html_expression=>'<div style="background-color:#STATUS_BG_COLOR#; color: #STATUS_TEXT_COLOR#; text-align: center; min-width: fit-content; font-weight: bold;">#STATUS#</div> '
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(220538589242338492860)
,p_db_column_name=>'STATUS_BG_COLOR'
,p_display_order=>280
,p_column_identifier=>'BC'
,p_column_label=>'Status Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13735238237970416902)
,p_db_column_name=>'STATUS_TEXT_COLOR'
,p_display_order=>290
,p_column_identifier=>'BE'
,p_column_label=>'Status Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422652338054083467153)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>190
,p_column_identifier=>'J'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(422652337663383467152)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>180
,p_column_identifier=>'I'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(422652386043153468351)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'137468'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'DETAILS:STATUS:RISK_ID:PERIOD:COMPANY:DIRECTORATE:DIVISION:RISK_OWNER:KPI:KPI_ACTIVITY:INHERENT_LOSS_EVENT:RISK_CATEGORY:RESIDUAL_OVERALL:CREATED_DATE:CREATED_BY:UPDATED_DATE:UPDATED_BY'
,p_sort_column_1=>'UPDATED_DATE'
,p_sort_direction_1=>'DESC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(119582959970004626040)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(422652333994585467147)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:25:&SESSION.::&DEBUG.:25::'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(422649405273532967373)
,p_name=>'P62_DEPT_ID'
,p_item_sequence=>10
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(422518895324337080043)
,p_name=>'P62_DEPT_VALUE'
,p_item_sequence=>20
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(119582961881429626043)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(422652333994585467147)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(119582962339063626044)
,p_event_id=>wwv_flow_imp.id(119582961881429626043)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(422652333994585467147)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(119582962779695626044)
,p_name=>'Filter Dept Data'
,p_static_id=>'filter-dept-data'
,p_event_sequence=>20
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'ready'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(119582963320755626044)
,p_event_id=>wwv_flow_imp.id(119582962779695626044)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_static_id=>'native-execute-plsql-code'
,p_action=>'NATIVE_EXECUTE_PLSQL_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'language', 'PLSQL',
  'plsql_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT DEPARTMENT_ID',
    'INTO :l_user_department',
    'FROM XTD_USER_EMP',
    'WHERE ID = :APP_USER;')),
  'show_processing', 'N')).to_clob
,p_wait_for_result=>'Y'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(119582963630628626045)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>40
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(422652333994585467147)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(119582964158410626045)
,p_event_id=>wwv_flow_imp.id(119582963630628626045)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(422652333994585467147)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/

prompt --application/pages/page_00022
begin
--   Manifest
--     PAGE: 00022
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
 p_id=>22
,p_name=>'Incident Report'
,p_alias=>'INCIDENT-REPORT'
,p_step_title=>'Incident Report'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#INC_REPORT_NUM_COL {',
'    white-space: nowrap;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'}',
'',
'#EMP_NAME_COL{',
'    white-space: nowrap;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'}',
'',
'#EMP_BIRTH_DATE_COL{',
'    white-space: nowrap;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'}',
'',
'#EMP_JOB_COL{',
'    white-space: nowrap;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'}',
'',
'#EMP_KPJ_NUM_COL{',
'    white-space: nowrap;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'}',
'',
'#EMP_CITIZEN_ID_COL{',
'    white-space: nowrap;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'}',
'',
'#INC_DATE_COL{',
'    white-space: nowrap;',
'    overflow: hidden;',
'    text-overflow: ellipsis;',
'}'))
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109365759812231981621)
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
 p_id=>wwv_flow_imp.id(109369235362536649204)
,p_plug_name=>'Incident Report'
,p_static_id=>'incident-report'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<h2 style="text-align: left;color: rgb(85, 85, 85);font-size: 23px;">Incident Report</h2>',
'<p style="text-align: left;color: rgb(85, 85, 85);font-size: 15.6px;">We will further process complaints that meet the terms and criteria if the complainant provides personal identity information in the form of a name (anonymous is permitted) and a t'
||'elephone number/e-mail where he can be contacted. We guarantee the confidentiality of the reporter''s data.</p>'))
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109369235421696649205)
,p_plug_name=>'Incident Report'
,p_static_id=>'incident-report-2'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357839698895419778)
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       INC_REPORT_NUM,',
'       EMP_ID,',
'       EMP_NAME,',
'       EMP_ADDRESS,',
'       EMP_BIRTH_DATE,',
'       EMP_DEPT,',
'       EMP_JOB,',
'       EMP_KPJ_NUM,',
'       EMP_CITIZEN_ID,',
'       TO_CHAR(INC_DATE, ''DD-MON-YYYY HH24:MI'') || '' WIB'' AS INC_DATE,',
'       INC_LOCATION,',
'       EMP_HOSPITAL_LOCATION,',
'       INC_TYPE,',
'       INC_CHRONOLOGY,',
'       INC_CAUSE,',
'       INC_IMPACT,',
'       INC_TREATMENT_PLAN,',
'       EMP_SUPERIOR,',
'       CREATED_DATE,',
'       CREATED_BY,',
'       UPDATED_DATE,',
'       UPDATED_BY,',
'       STATUS,',
'       CASE ',
'        WHEN STATUS = ''NEW'' THEN ''#A9A9A9'' ',
'        -- WHEN STATUS = ''DRAFT'' THEN ''#4CBB17''',
'        -- WHEN STATUS = ''IN PROCESS'' THEN ''#4CBB17''',
'        -- WHEN STATUS = ''ACTIVE'' THEN ''#98FB98''',
'        -- WHEN STATUS = ''INACTIVE'' THEN ''#FAA0A0''',
'        WHEN STATUS = ''SUBMITTED'' THEN ''#3FEB50''',
'        -- WHEN STATUS = ''INTERFACED'' THEN ''#1AE7C2''',
'        -- WHEN STATUS = ''REJECTED'' THEN ''#FF6D4D''',
'        -- WHEN STATUS = ''REJECTED'' THEN ''#FF8266'' ',
'       END AS STATUS_bg_color,',
'       CASE ',
'        WHEN STATUS = ''NEW'' THEN ''#000000''',
'        -- WHEN STATUS = ''DRAFT'' THEN ''#000000''',
'        -- WHEN STATUS = ''IN PROCESS'' THEN ''#000000''',
'        -- WHEN STATUS = ''ACTIVE'' THEN ''#085C23'' ',
'        -- WHEN STATUS = ''INACTIVE'' THEN ''#610106''',
'        WHEN STATUS = ''SUBMITTED'' THEN ''#085C23''',
'        -- WHEN STATUS = ''INTERFACED'' THEN ''#002BFF''',
'        -- WHEN STATUS = ''REJECTED'' THEN ''#BB0000'' ',
'       END AS STATUS_text_color,',
'       CASE ',
'        WHEN STATUS = ''NEW'' THEN '''' ',
'        WHEN STATUS = ''SUBMITTED'' THEN '''' ',
'       END AS DETAILS',
'  from XTD_PRTDV_INCIDENT_REPORT',
'ORDER BY ',
'    UPDATED_DATE DESC,',
'    CASE ',
'        WHEN UPDATED_DATE IS NULL THEN CREATED_DATE ',
'        ELSE UPDATED_DATE ',
'    END DESC;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Incident Report'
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
 p_id=>wwv_flow_imp.id(109373573072960769178)
,p_max_row_count=>'1000000'
,p_no_data_found_message=>'No Data Found'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:33:&SESSION.::&DEBUG.::P33_ID:#ID#'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_attr=>'Edit'
,p_detail_link_condition_type=>'FUNCTION_BODY'
,p_detail_link_cond=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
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
'        RETURN TRUE;',
'    ELSE',
'        RETURN FALSE;',
'    END IF;',
'END;'))
,p_detail_link_cond2=>'PLSQL'
,p_internal_uid=>34581286385431818
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373574226539769190)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>230
,p_column_identifier=>'L'
,p_column_label=>'Created By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373574141722769189)
,p_db_column_name=>'CREATED_DATE'
,p_display_order=>220
,p_column_identifier=>'K'
,p_column_label=>'Created Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764043025807387287)
,p_db_column_name=>'DETAILS'
,p_display_order=>20
,p_column_identifier=>'AK'
,p_column_label=>'Details'
,p_column_link=>'f?p=&APP_ID.:90:&SESSION.::&DEBUG.::P90_HEADER_ID:#ID#'
,p_column_linktext=>'<img src="#APEX_FILES#app_ui/img/icons/apex-edit-view.png" class="apex-edit-view" alt="Details">'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761509104780552196)
,p_db_column_name=>'EMP_ADDRESS'
,p_display_order=>80
,p_column_identifier=>'R'
,p_column_label=>'Alamat'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761509174713552197)
,p_db_column_name=>'EMP_BIRTH_DATE'
,p_display_order=>90
,p_column_identifier=>'S'
,p_column_label=>'Tanggal Lahir'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_format_mask=>'DD-MON-YYYY'
,p_tz_dependent=>'N'
,p_static_id=>'EMP_BIRTH_DATE_COL'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761509365721552199)
,p_db_column_name=>'EMP_CITIZEN_ID'
,p_display_order=>120
,p_column_identifier=>'U'
,p_column_label=>'NIK KTP '
,p_column_type=>'NUMBER'
,p_column_alignment=>'CENTER'
,p_static_id=>'EMP_CITIZEN_ID_COL'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373573405945769182)
,p_db_column_name=>'EMP_DEPT'
,p_display_order=>70
,p_column_identifier=>'D'
,p_column_label=>'Departemen/Unit'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761509696283552202)
,p_db_column_name=>'EMP_HOSPITAL_LOCATION'
,p_display_order=>150
,p_column_identifier=>'X'
,p_column_label=>'Rawat Jalan/Inap di'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13763710440532407805)
,p_db_column_name=>'EMP_ID'
,p_display_order=>60
,p_column_identifier=>'AE'
,p_column_label=>'NIK Karyawan'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761509280900552198)
,p_db_column_name=>'EMP_JOB'
,p_display_order=>100
,p_column_identifier=>'T'
,p_column_label=>'Jabatan & Masa Kerja'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_static_id=>'EMP_JOB_COL'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764455327127427988)
,p_db_column_name=>'EMP_KPJ_NUM'
,p_display_order=>280
,p_column_identifier=>'AO'
,p_column_label=>'Emp Kpj Num'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373573321509769181)
,p_db_column_name=>'EMP_NAME'
,p_display_order=>50
,p_column_identifier=>'C'
,p_column_label=>'Nama Karyawan'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_static_id=>'EMP_NAME_COL'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761510277916552208)
,p_db_column_name=>'EMP_SUPERIOR'
,p_display_order=>210
,p_column_identifier=>'AD'
,p_column_label=>'Atasan Ybs/PIC'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373573140753769179)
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
 p_id=>wwv_flow_imp.id(13761510061847552205)
,p_db_column_name=>'INC_CAUSE'
,p_display_order=>180
,p_column_identifier=>'AA'
,p_column_label=>'Analisa Penyebab Kejadian'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761509871514552204)
,p_db_column_name=>'INC_CHRONOLOGY'
,p_display_order=>170
,p_column_identifier=>'Z'
,p_column_label=>'Kronologi Kejadian'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13763710781102407809)
,p_db_column_name=>'INC_DATE'
,p_display_order=>130
,p_column_identifier=>'AI'
,p_column_label=>'Tanggal & Waktu Kejadian'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_format_mask=>'DD-MON-YYYY HH24:MI'
,p_static_id=>'INC_DATE_COL'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761510142520552206)
,p_db_column_name=>'INC_IMPACT'
,p_display_order=>190
,p_column_identifier=>'AB'
,p_column_label=>'Dampak Kejadian'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761509581420552201)
,p_db_column_name=>'INC_LOCATION'
,p_display_order=>140
,p_column_identifier=>'W'
,p_column_label=>'Lokasi Kejadian'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761508940842552194)
,p_db_column_name=>'INC_REPORT_NUM'
,p_display_order=>40
,p_column_identifier=>'P'
,p_column_label=>'Nomor Laporan'
,p_column_html_expression=>'<span style="display: flex; text-align: center; justify-content: center; justify-items: center; align-items: center; min-width: fit-content; font-weight: bold; border-radius: 3px; padding-left: 10px; padding-right: 10px; padding-top: 1px; padding-bot'
||'tom: 1px">#INC_REPORT_NUM#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_static_id=>'INC_REPORT_NUM_COL'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761510212295552207)
,p_db_column_name=>'INC_TREATMENT_PLAN'
,p_display_order=>200
,p_column_identifier=>'AC'
,p_column_label=>'Tindakan Perbaikan atau Pencegahan'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13761509823376552203)
,p_db_column_name=>'INC_TYPE'
,p_display_order=>160
,p_column_identifier=>'Y'
,p_column_label=>'Jenis Kejadian'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764043142298387288)
,p_db_column_name=>'STATUS'
,p_display_order=>30
,p_column_identifier=>'AL'
,p_column_label=>'Status'
,p_column_html_expression=>'<span style="background-color: #STATUS_BG_COLOR#; color: #STATUS_TEXT_COLOR#; display: flex; text-align: center; justify-content: center; justify-items: center; align-items: center; min-width: fit-content; font-weight: bold; border-radius: 3px; paddi'
||'ng-left: 10px; padding-right: 10px; padding-top: 1px; padding-bottom: 1px">#STATUS#</span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764043248890387289)
,p_db_column_name=>'STATUS_BG_COLOR'
,p_display_order=>260
,p_column_identifier=>'AM'
,p_column_label=>'Status Bg Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13764043328383387290)
,p_db_column_name=>'STATUS_TEXT_COLOR'
,p_display_order=>270
,p_column_identifier=>'AN'
,p_column_label=>'Status Text Color'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373574454121769192)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>250
,p_column_identifier=>'N'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109373574350353769191)
,p_db_column_name=>'UPDATED_DATE'
,p_display_order=>240
,p_column_identifier=>'M'
,p_column_label=>'Updated Date'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109373805854039300822)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'348141'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'DETAILS:STATUS:INC_REPORT_NUM:EMP_NAME:EMP_ID:EMP_ADDRESS:EMP_BIRTH_DATE:EMP_DEPT:EMP_JOB:EMP_CITIZEN_ID:INC_DATE:INC_LOCATION:EMP_HOSPITAL_LOCATION'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109373574650895769194)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109369235421696649205)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:33:&SESSION.::&DEBUG.:::'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'')',
'OR',
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'')',
'OR',
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''CONTRIBUTOR'')'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13763707442953407775)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109369235421696649205)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13763707544054407776)
,p_event_id=>wwv_flow_imp.id(13763707442953407775)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109369235421696649205)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/

prompt --application/pages/page_00016
begin
--   Manifest
--     PAGE: 00016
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
 p_id=>16
,p_name=>'Risk Library'
,p_alias=>'RISK-MASTER-DATA'
,p_step_title=>'Risk Library'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#risk_library_ir .t-ButtonRegion{',
'    background: transparent !important;',
'    border: none !important;',
'    padding: 0 !important;',
'    gap: 12px;',
'}',
'',
'#risk_library_ir .t-Button {',
'    border-radius: 16px !important;',
'    border: 1px solid rgba(255, 255, 255, 0.8) !important;',
'    background: rgba(255, 255, 255, 0.85) !important;',
'    backdrop-filter: blur(15px) !important;',
'    color: #1a1a1a !important;',
'    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1) !important;',
'    font-weight: 600 !important;',
'    box-shadow: ',
'        0 4px 12px rgba(0, 0, 0, 0.05),',
'        inset 0 1px 0 rgba(255, 255, 255, 0.9) !important;',
'    padding: 12px 20px !important;',
'    position: relative;',
'    overflow: hidden;',
'}',
'',
'#risk_library_ir .t-Button::before {',
'    content: '''';',
'    position: absolute;',
'    top: 0;',
'    left: -100%;',
'    width: 100%;',
'    height: 100%;',
'    background: linear-gradient(90deg, ',
'        transparent, ',
'        rgba(255, 255, 255, 0.4), ',
'        transparent);',
'    transition: left 0.6s ease;',
'    border-radius: 16px;',
'}',
'',
'#risk_library_ir .t-Button:hover::before {',
'    left: 100%;',
'}',
'',
'#risk_library_ir .t-Button:hover {',
'    background: rgba(255, 255, 255, 0.95) !important;',
'    border-color: rgba(145, 94, 255, 0.5) !important;',
'    transform: translateY(-2px) scale(1.02);',
'    box-shadow: ',
'        0 8px 25px rgba(145, 94, 255, 0.15),',
'        0 4px 15px rgba(0, 219, 222, 0.1),',
'        inset 0 1px 0 rgba(255, 255, 255, 0.95) !important;',
'}',
'',
'#risk_library_ir .t-Button--hot {',
'    background: linear-gradient(135deg, #915EFF, #00dbde) !important;',
'    border: none !important;',
'    color: white !important;',
'    box-shadow: ',
'        0 6px 20px rgba(145, 94, 255, 0.3),',
'        inset 0 1px 0 rgba(255, 255, 255, 0.2) !important;',
'    text-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);',
'}',
'',
'#risk_library_ir .t-Button--hot:hover {',
'    background: linear-gradient(135deg, #9d6eff, #00e6eb) !important;',
'    box-shadow: ',
'        0 10px 30px rgba(145, 94, 255, 0.4),',
'        0 6px 20px rgba(0, 219, 222, 0.3),',
'        inset 0 1px 0 rgba(255, 255, 255, 0.3) !important;',
'    transform: translateY(-3px) scale(1.03);',
'}',
'',
'#risk_library_ir .t-Button:hover .t-Icon {',
'    filter: drop-shadow(0 2px 4px rgba(145, 94, 255, 0.3));',
'}',
'',
'/* ----------------------------------------------------------------------- */',
'',
'#rows_counter {',
'    font-weight: bold;',
'    font-size: 16px;',
'    background: #1a6fa34d;',
'    border: none;',
'    box-shadow: 0 10px 20px rgba(26, 111, 163, 0.3);',
'}',
'',
'/* ----------------------------------------------------------------------- */',
'',
'#create_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'}',
'',
'#create_button .t-Icon {',
'    opacity: 0;',
'    transform: translateY(8px);',
'    transition: opacity 0.3s ease, transform 0.3s ease;',
'}',
'',
'#create_button:hover {',
'    background-color: #3A3632;',
'    color: #ffffff;',
'}',
'',
'#create_button:hover .t-Icon {',
'    opacity: 1;',
'    transform: translateY(0);',
'}',
'',
'#create_button .t-Button-label {',
'    margin-left: -20px;',
'    transition: margin-left 0.3s ease, opacity 0.3s ease;',
'}',
'',
'#create_button:hover .t-Button-label {',
'    margin-left: 0px;',
'}',
'',
'/* ----------------------------------------------------------------------- */',
'',
'#upload_button {',
'    display: flex;',
'    align-items: center;',
'    justify-content: center;',
'}',
'',
'#upload_button .t-Icon {',
'    opacity: 0;',
'    transform: translateY(8px);',
'    transition: opacity 0.3s ease, transform 0.3s ease;',
'}',
'',
'#upload_button:hover {',
'    background-color: #3A3632;',
'    color: #ffffff;',
'}',
'',
'#upload_button:hover .t-Icon {',
'    opacity: 1;',
'    transform: translateY(0);',
'}',
'',
'#upload_button .t-Button-label {',
'    margin-left: -20px;',
'    transition: margin-left 0.3s ease, opacity 0.3s ease;',
'}',
'',
'#upload_button:hover .t-Button-label {',
'    margin-left: 0px;',
'}',
'',
'/* ----------------------------------------------------------------------- */'))
,p_step_template=>wwv_flow_imp.id(119609025999713557955)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109363171321657023616)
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
 p_id=>wwv_flow_imp.id(109363173378649023618)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noPadding:t-ButtonRegion--noUI'
,p_plug_template=>wwv_flow_imp.id(109357785782160419748)
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'<div id="active_facets"></div>'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(109375982520678532663)
,p_plug_name=>'Risk Library '
,p_static_id=>'risk-library'
,p_region_name=>'risk_library_ir'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_imp.id(109357839698895419778)
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH ranked_data AS (',
'    SELECT ID,',
'           RISK_ID,',
'           CATEGORY,',
'           INHERENT_LOSS_EVENT,',
'           PERIOD,',
'           CASE ',
'               WHEN FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'            ',
'               WHEN FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'               ELSE NULL',
'           END AS FRAUD_FLAG,',
'           ROW_NUMBER() OVER (',
'               PARTITION BY RISK_ID, CATEGORY, INHERENT_LOSS_EVENT ',
'               ORDER BY PERIOD DESC',
'           ) AS rn',
'    FROM XTD_PRTDV_CATEGORIES',
'    WHERE PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
')',
'SELECT ID, RISK_ID, CATEGORY, INHERENT_LOSS_EVENT, PERIOD, FRAUD_FLAG',
'FROM ranked_data',
'WHERE rn = 1',
'ORDER BY ID;'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Risk Library '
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
'-- backup',
'',
'SELECT ID,',
'       RISK_ID,',
'       CATEGORY,',
'       INHERENT_LOSS_EVENT,',
'       CASE ',
'           WHEN FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'           WHEN FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'           ELSE NULL',
'       END AS FRAUD_FLAG',
'FROM XTD_PRTDV_CATEGORIES',
'WHERE PERIOD = NVL(',
'                (SELECT MAX(PERIOD) ',
'                 FROM XTD_PRTDV_CATEGORIES ',
'                 WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'                EXTRACT(YEAR FROM SYSDATE) - 1',
'            )',
'ORDER BY ID;'))
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(109375982674144532664)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:40:&SESSION.::&DEBUG.::P40_ID,P40_RISK_LIBRARY_ID:#ID#,#ID#'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_detail_link_auth_scheme=>wwv_flow_imp.id(109371549256562547179)
,p_internal_uid=>36990887569195304
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375982932230532667)
,p_db_column_name=>'CATEGORY'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Category'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13812725646569450115)
,p_db_column_name=>'FRAUD_FLAG'
,p_display_order=>60
,p_column_identifier=>'E'
,p_column_label=>'Fraud Risk'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375982761560532665)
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
 p_id=>wwv_flow_imp.id(109375983083499532668)
,p_db_column_name=>'INHERENT_LOSS_EVENT'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Inherent Loss Event'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(13813699092377197976)
,p_db_column_name=>'PERIOD'
,p_display_order=>50
,p_column_identifier=>'F'
,p_column_label=>'Period'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(109375982884061532666)
,p_db_column_name=>'RISK_ID'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Risk ID'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(109376029227939648998)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'370375'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'RISK_ID:CATEGORY:INHERENT_LOSS_EVENT:PERIOD:FRAUD_FLAG'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(13812725491949450114)
,p_plug_name=>'Row(s) Counter'
,p_static_id=>'row-s-counter'
,p_region_name=>'rows_counter'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_imp.id(109357849561490419783)
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    l_count NUMBER;',
'    ',
'BEGIN',
'    WITH ranked_data AS (',
'        SELECT ID,',
'               RISK_ID,',
'               CATEGORY,',
'               INHERENT_LOSS_EVENT,',
'               PERIOD,',
'               CASE ',
'                   WHEN FRAUD_FLAG = ''Y'' THEN ''Fraud''',
'                   WHEN FRAUD_FLAG = ''N'' THEN ''Non Fraud''',
'                   ELSE NULL',
'               END AS FRAUD_FLAG,',
'               ROW_NUMBER() OVER (',
'                   PARTITION BY RISK_ID, CATEGORY, INHERENT_LOSS_EVENT ',
'                   ORDER BY PERIOD DESC',
'               ) AS rn',
'        FROM XTD_PRTDV_CATEGORIES',
'        WHERE PERIOD IN (EXTRACT(YEAR FROM SYSDATE), EXTRACT(YEAR FROM SYSDATE) - 1)',
'    )',
'    SELECT COUNT(*)',
'    INTO l_count',
'    FROM ranked_data',
'    WHERE rn = 1',
'    ORDER BY ID;',
'',
'    HTP.PRINT(''Row(s) Count: '' || l_count);',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_comment=>wwv_flow_string.join(wwv_flow_t_varchar2(
'-- BACKUP (260402)',
'',
'DECLARE',
'    l_count NUMBER;',
'BEGIN',
'    SELECT COUNT(*)',
'    INTO l_count',
'    FROM XTD_PRTDV_CATEGORIES',
'    where PERIOD = NVL(',
'                (SELECT MAX(PERIOD) ',
'                 FROM XTD_PRTDV_CATEGORIES ',
'                 WHERE PERIOD = EXTRACT(YEAR FROM SYSDATE)),',
'                EXTRACT(YEAR FROM SYSDATE) - 1',
'            );',
'',
'    HTP.PRINT(''Row(s) Count: '' || l_count);',
'END;'))
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(109363171988745023617)
,p_name=>'Search Results'
,p_static_id=>'search-results'
,p_template=>wwv_flow_imp.id(109357849561490419783)
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlight:t-Report--inline:t-Report--hideNoPagination'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID,',
'       RISK_ID,',
'       CATEGORY,',
'       INHERENT_LOSS_EVENT',
'  from XTD_PRTDV_CATEGORIES'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>wwv_flow_imp.id(109357887728545419807)
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'no data found'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>100000
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_required_patch=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109363175136298023879)
,p_query_column_id=>3
,p_column_alias=>'CATEGORY'
,p_column_display_sequence=>3
,p_column_heading=>'Category'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109363174361882023878)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>0
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109369828931004492600)
,p_query_column_id=>4
,p_column_alias=>'INHERENT_LOSS_EVENT'
,p_column_display_sequence=>13
,p_column_heading=>'Inherent Loss Event'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(109363174770578023879)
,p_query_column_id=>2
,p_column_alias=>'RISK_ID'
,p_column_display_sequence=>2
,p_column_heading=>'Risk ID'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13737147317969501748)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(109375982520678532663)
,p_button_name=>'Create'
,p_static_id=>'create'
,p_button_static_id=>'create_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--padLeft:t-Button--gapRight:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:83:&SESSION.::&DEBUG.:::'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'') ',
'OR',
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => :APP_ID,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''ADMINISTRATOR'')'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
,p_icon_css_classes=>'fa-folder-new'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109375983845349532676)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(109363173378649023618)
,p_button_name=>'Create_New'
,p_static_id=>'create-new'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--simple'
,p_button_template_id=>wwv_flow_imp.id(109357922759053419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create New'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:40:&SESSION.::&DEBUG.:::'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'APEX_ACL.HAS_USER_ROLE (',
'                    p_application_id  => 101,',
'                    p_user_name       => :APP_USER,',
'                    p_role_static_id  => ''RISK_MANAGEMENT'' )'))
,p_button_condition2=>'PLSQL'
,p_button_condition_type=>'EXPRESSION'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(109363173833759023619)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(109363173378649023618)
,p_button_name=>'RESET'
,p_static_id=>'reset'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_image_alt=>'Reset'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:16:&APP_SESSION.::&DEBUG.:RR,16::'
,p_icon_css_classes=>'fa-undo'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(13812899640370147582)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(109375982520678532663)
,p_button_name=>'UPLOAD'
,p_static_id=>'upload'
,p_button_static_id=>'upload_button'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft:t-Button--gapTop:t-Button--gapBottom'
,p_button_template_id=>wwv_flow_imp.id(109357922824505419829)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Upload New'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:100:&SESSION.::&DEBUG.:RP,100:P100_FILE,P100_LOADED_ROW_COUNT,P100_PERIOD,P100_STATUS:,,,'
,p_icon_css_classes=>'fa-arrow-circle-o-up'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(13736506878249027368)
,p_name=>'Refresh'
,p_static_id=>'refresh'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(109375982520678532663)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13812898936450147575)
,p_event_id=>wwv_flow_imp.id(13736506878249027368)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'window.location.reload();')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(13736506986636027369)
,p_event_id=>wwv_flow_imp.id(13736506878249027368)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(109375982520678532663)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_build_option_id=>wwv_flow_imp.id(109357745617175419721)
);
wwv_flow_imp.component_end;
end;
/

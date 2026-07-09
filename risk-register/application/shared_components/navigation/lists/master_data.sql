prompt --application/shared_components/navigation/lists/master_data
begin
--   Manifest
--     LIST: Master Data
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(109364273507600147683)
,p_name=>'Master Data'
,p_static_id=>'master-data'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(109364274113877147686)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Risk Library'
,p_static_id=>'risk-library'
,p_list_item_link_target=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.:RP,16:::'
,p_list_item_icon=>'fa-archive'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(109364273746380147685)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Risk Owner List'
,p_static_id=>'risk-owner-list'
,p_list_item_link_target=>'f?p=&APP_ID.:15:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-archive'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp.component_end;
end;
/

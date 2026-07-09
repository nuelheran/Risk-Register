prompt --application/shared_components/user_interface/lovs/xtd_prtdv_directorate_directorate
begin
--   Manifest
--     XTD_PRTDV_DIRECTORATE.DIRECTORATE
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(109363121343445922038)
,p_lov_name=>'XTD_PRTDV_DIRECTORATE.DIRECTORATE'
,p_static_id=>'xtd-prtdv-directorate-directorate'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XTD_PRTDV_DIRECTORATE'
,p_return_column_name=>'ID'
,p_display_column_name=>'DIRECTORATE'
,p_default_sort_column_name=>'DIRECTORATE'
,p_default_sort_direction=>'ASC'
);
wwv_flow_imp.component_end;
end;
/

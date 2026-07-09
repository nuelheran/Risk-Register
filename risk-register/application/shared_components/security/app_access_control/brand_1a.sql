prompt --application/shared_components/security/app_access_control/brand_1a
begin
--   Manifest
--     ACL ROLE: Brand 1A
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(109361576575310236475)
,p_static_id=>'EMP_BRAND_1A'
,p_name=>'Brand 1A'
,p_description=>'Role assigned to application Brand 1A Department, Brand Division, Marketing Directorate, DNN Employees.'
,p_version_scn=>'41046566848914'
);
wwv_flow_imp.component_end;
end;
/

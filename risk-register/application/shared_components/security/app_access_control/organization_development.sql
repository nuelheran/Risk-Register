prompt --application/shared_components/security/app_access_control/organization_development
begin
--   Manifest
--     ACL ROLE: Organization Development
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
 p_id=>wwv_flow_imp.id(109361582154979616753)
,p_static_id=>'EMP_ORGANIZATION_DEVELOPMENT'
,p_name=>'Organization Development'
,p_description=>'Role assigned to application Organization Development Department, HR Center of Excellence Division, Human Resources Directorate, DNN Company Employees.'
,p_version_scn=>'41046573632574'
);
wwv_flow_imp.component_end;
end;
/

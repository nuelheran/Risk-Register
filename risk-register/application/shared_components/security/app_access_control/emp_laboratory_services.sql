prompt --application/shared_components/security/app_access_control/emp_laboratory_services
begin
--   Manifest
--     ACL ROLE: Emp. Laboratory Services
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
 p_id=>wwv_flow_imp.id(109361625057869763568)
,p_static_id=>'EMP_LABORATORY_SERVICES'
,p_name=>'Emp. Laboratory Services'
,p_description=>'Role assigned to application Laboratory Services Department, Quality Assurance & Laboratory Services Division, Research & Product Development Directorate, DNN Company Employees.'
,p_version_scn=>'41048316880946'
);
wwv_flow_imp.component_end;
end;
/

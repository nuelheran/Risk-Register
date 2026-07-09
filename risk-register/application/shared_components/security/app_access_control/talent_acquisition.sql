prompt --application/shared_components/security/app_access_control/talent_acquisition
begin
--   Manifest
--     ACL ROLE: Talent Acquisition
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
 p_id=>wwv_flow_imp.id(109361582538592639261)
,p_static_id=>'EMP_TALENT_ACQUISITION'
,p_name=>'Talent Acquisition'
,p_description=>'Role assigned to application Talent Acquisition Department, HR Center of Excellence Division, Human Resources Directorate, DNN Company Employees.'
,p_version_scn=>'41046573803461'
);
wwv_flow_imp.component_end;
end;
/

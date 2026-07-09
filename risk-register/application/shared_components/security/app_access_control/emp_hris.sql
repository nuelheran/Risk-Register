prompt --application/shared_components/security/app_access_control/emp_hris
begin
--   Manifest
--     ACL ROLE: Emp. HRIS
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
 p_id=>wwv_flow_imp.id(109361622351572554260)
,p_static_id=>'EMP_HRIS'
,p_name=>'Emp. HRIS'
,p_description=>'Role assigned to application HRIS Department, HR Shared Services Center Division, Human Resources Directorate, DNN Company Employees.'
,p_version_scn=>'41048269838243'
);
wwv_flow_imp.component_end;
end;
/

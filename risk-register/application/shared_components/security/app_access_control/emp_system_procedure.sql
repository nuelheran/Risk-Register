prompt --application/shared_components/security/app_access_control/emp_system_procedure
begin
--   Manifest
--     ACL ROLE: Emp. System & Procedure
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
 p_id=>wwv_flow_imp.id(109361626868195924213)
,p_static_id=>'EMP_SYSTEM_PROCEDURE'
,p_name=>'Emp. System & Procedure'
,p_description=>'Role assigned to application System & Procedure Department, Finance & Accounting Directorate, DNN Company Employees.'
,p_version_scn=>'41048373612773'
);
wwv_flow_imp.component_end;
end;
/

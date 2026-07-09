prompt --application/shared_components/security/app_access_control/emp_glt
begin
--   Manifest
--     ACL ROLE: Emp. GLT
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
 p_id=>wwv_flow_imp.id(109361628682026990829)
,p_static_id=>'EMP_GLT'
,p_name=>'Emp. GLT'
,p_description=>'Role assigned to application GLT Department, Leaf & Clove Operations Division, Leaf & Clove Directorate, GLT Company Employees.'
,p_version_scn=>'41048387441311'
);
wwv_flow_imp.component_end;
end;
/

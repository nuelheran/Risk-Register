prompt --application/shared_components/security/app_access_control/emp_hrbp_downstream
begin
--   Manifest
--     ACL ROLE: Emp. HRBP (Downstream)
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
 p_id=>wwv_flow_imp.id(109361622558800572983)
,p_static_id=>'EMP_HRBP_DOWNSTREAM'
,p_name=>'Emp. HRBP (Downstream)'
,p_description=>'Role assigned to application HRBP (Downstream) Department, HR Business Partner Division, Human Resources Directorate, DNN Company Employees.'
,p_version_scn=>'41048271750280'
);
wwv_flow_imp.component_end;
end;
/

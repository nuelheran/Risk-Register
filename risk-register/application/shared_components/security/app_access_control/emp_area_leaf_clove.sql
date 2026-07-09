prompt --application/shared_components/security/app_access_control/emp_area_leaf_clove
begin
--   Manifest
--     ACL ROLE: Emp. Area Leaf & Clove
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
 p_id=>wwv_flow_imp.id(109361625186006771970)
,p_static_id=>'EMP_AREA_LEAF_CLOVE'
,p_name=>'Emp. Area Leaf & Clove'
,p_description=>'Role assigned to application Area Leaf & Clove Department, Leaf & Clove Strategic Division, Leaf & Clove Directorate, CLA Company Employees.'
,p_version_scn=>'41048317339243'
);
wwv_flow_imp.component_end;
end;
/

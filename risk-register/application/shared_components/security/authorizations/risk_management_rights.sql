prompt --application/shared_components/security/authorizations/risk_management_rights
begin
--   Manifest
--     SECURITY SCHEME: Risk Management Rights
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(109371549256562547179)
,p_name=>'Risk Management Rights'
,p_static_id=>'risk-management-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Risk Management',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Risk Management Administrator'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
);
wwv_flow_imp.component_end;
end;
/

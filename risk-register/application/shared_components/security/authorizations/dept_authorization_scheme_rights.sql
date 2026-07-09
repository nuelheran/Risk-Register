prompt --application/shared_components/security/authorizations/dept_authorization_scheme_rights
begin
--   Manifest
--     SECURITY SCHEME: Dept Authorization Scheme Rights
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
 p_id=>wwv_flow_imp.id(109361661501819047988)
,p_name=>'Dept Authorization Scheme Rights'
,p_static_id=>'dept-authorization-scheme-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'DECLARE',
    '  l_user_department NUMBER;',
    'BEGIN',
    '  SELECT department_id',
    '  INTO l_user_department',
    '  FROM xtd_user_emp',
    '  WHERE id = :APP_USER;',
    '  IF :DEPARTMENT_ID = l_user_department THEN',
    '    RETURN TRUE; ',
    '  ELSE',
    '    RETURN FALSE; ',
    '  END IF;',
    'END;')))).to_clob
,p_error_message=>'Insufficient privileges, user is not an Employee of this Department.'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
);
wwv_flow_imp.component_end;
end;
/

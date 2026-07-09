prompt --application/shared_components/email/templates/reset_password_employee
begin
--   Manifest
--     EMAIL TEMPLATE: Reset Password Employee
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_email_template(
 p_id=>wwv_flow_imp.id(13735425224222055434)
,p_name=>'Reset Password Employee'
,p_static_id=>'RESET_PASSWORD_EMPLOYEE'
,p_version_number=>2
,p_subject=>'Reset Password Employee'
,p_html_body=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<pre><code>',
'<b>Bapak/Ibu #EMAIL# yang terhormat,</b>',
'<!-- <br> -->',
'Anda mengajukan untuk reset password melalui fitur ''Forgot Password'' melalui aplikasi PRITHADEVI: ',
'<br>',
'<!-- <br> -->',
'<table width="100%">',
'  <tr>',
'    <th align="left" style="white-space: nowrap">Username</th>',
'        <td style="vertical-align: top; padding-left: 1px;"><b>:</b></td>',
'        <td style="padding-left: 1px">#EMAIL#</td>',
'  </tr>',
'    <tr>',
'    <th align="left" style="white-space: nowrap">Tanggal Pengajuan</th>',
'        <td style="vertical-align: top; padding-left: 1px;"><b>:</b></td>',
'        <td style="padding-left: 1px">#DATE_SUBMIT#</td>',
'  </tr>',
'  </tr>',
'    <tr>',
'    <th align="left" style="white-space: nowrap">Reset Link</th>',
'        <td style="vertical-align: top; padding-left: 1px;"><b>:</b></td>',
'        <td style="padding-left: 1px"><a href="#RESET_LINK#"> Click here to Reset Password</a></td>',
'  </tr>',
'</table>',
'',
'Hormat kami,<br>',
'PRITHADEVI Admin',
'</code></pre>'))
,p_html_header=>'<b style="font-size: 24px;">Reset Password</b> '
,p_html_footer=>'If you have any question, please inform us in risk.management@limamail.net.'
,p_version_scn=>'SH256:rPK0AJBm4OYwDqxPkwtNu9wbPh1-eZLpySo3G4P2jU0'
);
wwv_flow_imp.component_end;
end;
/

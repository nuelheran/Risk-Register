prompt --application/shared_components/email/templates/user_reset_password
begin
--   Manifest
--     EMAIL TEMPLATE: User Reset Password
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
 p_id=>wwv_flow_imp.id(13762193057051967703)
,p_name=>'User Reset Password'
,p_static_id=>'USER_RESET_PASSWORD'
,p_version_number=>2
,p_subject=>'Risk Register: Reset Password - #USER_NAME#'
,p_html_body=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<body style="margin: 0; padding: 0; font-family: Arial, sans-serif; background-color: #f4f6f9;">',
'  <table width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color: #f4f6f9; padding: 20px;">',
'    <tr>',
'      <td>',
'        <table width="600" cellpadding="0" cellspacing="0" border="0" align="center" style="background-color: #ffffff; border-radius: 5px; overflow: hidden;">',
'          <!-- Header -->',
'          <tr>',
'            <td style="background-color: #346464; padding: 20px; text-align: center; color: #ffffff;">',
'              <h2 style="margin: 0; font-size: 24px;">Reset Password Request</h2>',
'            </td>',
'          </tr>',
'          <!-- Body Content -->',
'          <tr>',
'            <td style="padding: 30px; padding-bottom: 15px; color: #333333;">',
'              <p>Dear <strong style="color: #346464;">#USER_NAME#</strong>,</p>',
'',
'              <p>We would like to confirm that we have received a request to reset the password associated with the "<strong style="color: #333;">#USER_NAME#</strong>" account on #DATE_SUBMIT#.</p>',
'',
'              <p>Please click the button below to complete the password reset process:</p>',
'',
'              <a href="#RESET_LINK#" style="display: inline-block; padding: 10px 20px; background-color: #346464; color: #ffffff; text-decoration: none; border-radius: 5px; margin-top: 20px; font-weight: bold;">Reset Password Here</a>',
'              <p><br></p>',
'              <p> If you did not make this request, please contact our support team for assistance immediately. Thank you.</p>',
'',
'              <p style="margin-top: 20px;">Best regards,<br><strong style="color: #346464;">PRITHADEVI Admin</strong></p> ',
'            </td>',
'          </tr>',
'          <tr> ',
'            <td style="padding-left: 30px; padding-bottom: 30px; color: #333333;">',
'                <small style="font-style: italic; color: #888888;">* Please ensure that your connection is properly associated with the company network.</small>',
'            </td>',
'	    </tr>',
'          <!-- Footer -->',
'          <tr>',
'            <td style="background-color: #f9f9f9; padding: 20px; text-align: center; font-size: 12px; color: #888888; border-top: 1px solid #eeeeee;">',
'              <p>This is an automated message. Please do not reply to this email.</p>',
'            </td>',
'          </tr>',
'        </table>',
'      </td>',
'    </tr>',
'  </table>',
'</body>'))
,p_version_scn=>'SH256:aEi4B9jVPQqkOkQdgwcyeglQzXsEdVJzESv8b5vJ84E'
);
wwv_flow_imp.component_end;
end;
/

prompt --application/shared_components/email/templates/submitted_for_review_revision
begin
--   Manifest
--     EMAIL TEMPLATE: SUBMITTED FOR REVIEW REVISION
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
 p_id=>wwv_flow_imp.id(13762403672907749996)
,p_name=>'SUBMITTED FOR REVIEW REVISION'
,p_static_id=>'SUBMITTED_FOR_REVIEW_REVISION'
,p_version_number=>2
,p_subject=>'Risk Register: Risk Submitted for Review'
,p_html_body=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<body style="margin: 0; padding: 0; font-family: Arial, sans-serif; background-color: #f4f6f9;">',
'  <table width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color: #f4f6f9; padding: 20px;">',
'    <tr>',
'      <td>',
'        <table width="600" cellpadding="0" cellspacing="0" border="0" align="center" style="background-color: #ffffff; border-radius: 5px; overflow: hidden;">',
'          <!-- Header -->',
'          <tr>',
'            <td style="background-color: #346464; padding: 20px; text-align: center; color: #ffffff;">',
'              <h2 style="margin: 0; font-size: 24px;">Risk Submitted for Review</h2>',
'            </td>',
'          </tr>',
'          <!-- Body Content -->',
'          <tr> ',
'            <td style="padding: 30px; padding-bottom: 15px; color: #333333;">',
'              <p>Dear <strong style="color: #346464;">Tim Risk Management</strong>,</p>',
'',
'              <p>Kami informasikan bahwa Risk Register dengan rincian "<strong style="color: #333;">#RISK_ID#</strong>" - "<strong style="color: #333;">#RISK_ISSUE#</strong>" ',
'              telah selesai direvisi oleh Risk Champion pada tanggal <strong style="color: #333;">#DATE_SUBMIT#</strong>. Mohon kesediaan Anda untuk melakukan review kembali melalui aplikasi PRITHADEVI paling lambat <strong style="color: #333;">#DUE_'
||'DATE#</strong>.',
'              </p>',
'',
'              <p>Terima kasih atas perhatian dan kerja samanya.</p>',
'',
'              <p style="margin-top: 20px;">Best Regards, ',
'                  <br> ',
'                  <br>',
'              <strong style="color: #346464;">Admin PRITHADEVI</strong>',
'              </p> ',
'            </td>',
'          </tr>',
'          <tr>',
'            <td style="padding-left: 30px; padding-bottom: 30px; color: #333333;">',
'                <small style="font-style: italic; color: #888888;">* Tolong pastikan koneksi internet Anda terhubung dengan jaringan kantor. Jika tidak, pastikan Anda terhubung dengan VPN GlobalProtect.</small>',
'            </td>',
'	    </tr>',
'          <!-- Footer -->',
'          <tr>',
'            <td style="background-color: #f9f9f9; padding: 20px; text-align: center; font-size: 12px; color: #888888; border-top: 1px solid #eeeeee;">',
'              <p>Ini adalah pesan otomatis. Mohon untuk tidak membalas ke email ini.</p>',
'            </td>',
'          </tr>',
'        </table>',
'      </td>',
'    </tr>',
'  </table>',
'</body>'))
,p_version_scn=>'SH256:imjG89ipXu4_80VgzDN5S4in7XJhjecs_UYTcVN-JJI'
);
wwv_flow_imp.component_end;
end;
/

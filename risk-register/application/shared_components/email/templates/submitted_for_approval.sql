prompt --application/shared_components/email/templates/submitted_for_approval
begin
--   Manifest
--     EMAIL TEMPLATE: SUBMITTED FOR APPROVAL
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
 p_id=>wwv_flow_imp.id(13762404147482786981)
,p_name=>'SUBMITTED FOR APPROVAL'
,p_static_id=>'SUBMITTED_FOR_APPROVAL'
,p_version_number=>2
,p_subject=>'Risk Register: Risk Submitted for Approval'
,p_html_body=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<body style="margin: 0; padding: 0; font-family: Arial, sans-serif; background-color: #f4f6f9;">',
'  <table width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color: #f4f6f9; padding: 20px;">',
'    <tr>',
'      <td>',
'        <table width="600" cellpadding="0" cellspacing="0" border="0" align="center" style="background-color: #ffffff; border-radius: 5px; overflow: hidden;">',
'          <!-- Header -->',
'          <tr> ',
'            <td style="background-color: #346464; padding: 20px; text-align: center; color: #ffffff;">',
'              <h2 style="margin: 0; font-size: 24px;">Risk Submitted for Approval</h2>',
'            </td>',
'          </tr>',
'          <!-- Body Content -->',
'          <tr>',
'            <td style="padding: 30px; padding-bottom: 15px; color: #333333;">',
'              <p>Bapak/Ibu <strong style="color: #346464;">#USER_NAME#</strong> yang terhormat,</p>',
'',
'              <p>Kami informasikan bahwa Risk Register dengan rincian sebagai berikut telah diajukan untuk proses review dan approval Anda:',
'              <br>',
'              <br>Risk ID: <strong style="color: #333;">#RISK_ID#</strong>',
'              <br>Nama Risiko: <strong style="color: #333;">#RISK_ISSUE#</strong>',
'              <br>Waktu Submit: <strong style="color: #333;">#DATE_SUBMIT#</strong>',
'              ',
'              <br>',
'              <br>Mohon kesediaan Anda untuk melakukan review dan approval melalui aplikasi PRITHADEVI paling lambat tanggal <strong style="color: #333;">#DUE_DATE#</strong>.</p>',
'',
'              <p>Untuk melakukan review dan approval, silakan klik tombol berikut:</p>',
'',
'              <a href="#APPROVAL_LINK#" style="display: inline-block; padding: 10px 20px; background-color: #346464; color: #ffffff; text-decoration: none; border-radius: 5px; margin-top: 20px; font-weight: bold;">Lanjutkan di sini</a>',
'              <p><br></p>',
'              <p>',
'              Petunjuk:<br>',
'              Langkah 1: Login ke Akun Anda<br>',
'              1. Buka halaman login sesuai link di atas.<br>',
'              2. Masukkan detail login Anda: username dan password.<br>',
'              3. Klik pada tombol <strong style="color: #333;">Sign In</strong> yang terletak di form login. ',
'              </p>',
'              ',
'              <p>',
'              Langkah 2: Review & Approval <br>',
'              1. Klik menu <strong style="color: #333;">Risk Register</strong>.<br>',
'              2. Pilih risk register dengan status <strong style="color: #333;">SUBMITTED FOR APPROVAL</strong>.<br>',
'              3. Klik logo dokumen pada kolom <strong style="color: #333;">Details</strong>.<br>',
'              4. Lakukan review pada risk register, jika sudah sesuai klik tombol <strong style="color: #333;">Approve</strong> di sebelah kanan atas.<br>',
'              </p>',
'              ',
'              <p>Jika terdapat pertanyaan lebih lanjut, jangan ragu untuk menghubungi tim kami.</p>',
'              <p>Terima kasih atas perhatian dan kerjasamanya.</p>',
'              ',
'',
'              <p style="margin-top: 20px;">Best Regards,<br>',
'              <br>',
'              <strong style="color: #346464;">Risk Management</strong>',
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
,p_version_scn=>'SH256:aB5O16l67DRbfQCF4mmiiD0XUGFx0JisBHWM5kauvIA'
);
wwv_flow_imp.component_end;
end;
/

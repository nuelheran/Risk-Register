prompt --application/shared_components/workflow/task_definitions/approval_risk_register
begin
--   Manifest
--     TASK_DEF: Approval Risk Register
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.1'
,p_default_workspace_id=>13144316281138660209
,p_default_application_id=>217526
,p_default_id_offset=>13725543862727633469
,p_default_owner=>'WKSP_MANUELPORTOFOLIO'
);
wwv_flow_imp_shared.create_task_def(
 p_id=>wwv_flow_imp.id(109378996927081070506)
,p_name=>'Approval Risk Register'
,p_static_id=>'APPROVAL_RISK_REGISTER'
,p_subject=>'&APPROVAL_TYPE. Reimbursement request for &RISK_ID.'
,p_task_type=>'APPROVAL'
,p_priority=>2
,p_initiator_can_complete=>false
);
wwv_flow_imp_shared.create_task_def_participant(
 p_id=>wwv_flow_imp.id(109378997737938161810)
,p_task_def_id=>wwv_flow_imp.id(109378996927081070506)
,p_participant_type=>'POTENTIAL_OWNER'
,p_identity_type=>'USER'
,p_value_type=>'SQL_QUERY'
,p_value=>'select USERNAME from XTD_USER_EMP where JABATAN = ''ADMINISTRATOR'' AND DEPARTMENT = ''RISK MANAGEMENT'''
);
wwv_flow_imp.component_end;
end;
/

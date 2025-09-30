public without sharing class ApprovalInit {
	public String submitForApproval(Id targetId) {
        List<ProcessInstance> insts =  [SELECT Id, ProcessDefinition.DeveloperName FROM ProcessInstance WHERE TargetObjectId=:targetId LIMIT 1];
        
        if (insts == null || insts.isEmpty()){
            return '' + 1;
        }
       System.debug(insts[0].ProcessDefinition.DeveloperName);
         
        try {
            List<Approval.ProcessSubmitRequest> requests = new List<Approval.ProcessSubmitRequest>();

            String approvalProcessName = insts[0].ProcessDefinition.DeveloperName;
            System.debug(approvalProcessName);
        
            requests.add(createProcessSubmitRequest('Test comment', targetId, approvalProcessName, UserInfo.getUserId()));
 
            Approval.process(requests);
        } catch (Exception e) {
            return '' + 3 + e.getMessage();
        }

        return '' + 2;
    }
    
    private Approval.ProcessSubmitRequest createProcessSubmitRequest(
        String comment,
        Id recordId,
        String approvalProcessName,
        Id submitterId
    ) {
        Approval.ProcessSubmitRequest req = new Approval.ProcessSubmitRequest();
        req.setComments(comment);
        req.setObjectId(recordId);
        req.setProcessDefinitionNameOrId(approvalProcessName);
        req.submitterId = submitterId;

        return req;
    }
}
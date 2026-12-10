@IsTest
private class HeavyDeployService_033_Test {
    @IsTest
    static void testCreateAndProcess() {
        Test.startTest();
        List<Heavy_Test_Obj_03__c> res = HeavyDeployService_033.createAndProcess(15);
        Test.stopTest();
        System.assertEquals(15, res.size(), 'Expected 15 records created');
        List<Heavy_Test_Obj_03__c> queried = [SELECT Id, Name, Test_Field_03__c FROM Heavy_Test_Obj_03__c];
        System.assertEquals(15, queried.size(), 'Expected 15 records persisted');
    }
}
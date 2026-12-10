@IsTest
private class HeavyDeployService_031_Test {
    @IsTest
    static void testCreateAndProcess() {
        Test.startTest();
        List<Heavy_Test_Obj_01__c> res = HeavyDeployService_031.createAndProcess(15);
        Test.stopTest();
        System.assertEquals(15, res.size(), 'Expected 15 records created');
        List<Heavy_Test_Obj_01__c> queried = [SELECT Id, Name, Test_Field_03__c FROM Heavy_Test_Obj_01__c];
        System.assertEquals(15, queried.size(), 'Expected 15 records persisted');
    }
}
@IsTest
private class HeavyDeployService_014_Test {
    @IsTest
    static void testCreateAndProcess() {
        Test.startTest();
        List<Heavy_Test_Obj_04__c> res = HeavyDeployService_014.createAndProcess(15);
        Test.stopTest();
        System.assertEquals(15, res.size(), 'Expected 15 records created');
        List<Heavy_Test_Obj_04__c> queried = [SELECT Id, Name, Test_Field_03__c FROM Heavy_Test_Obj_04__c];
        System.assertEquals(15, queried.size(), 'Expected 15 records persisted');
    }
}
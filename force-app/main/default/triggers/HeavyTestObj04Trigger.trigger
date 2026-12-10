trigger HeavyTestObj04Trigger on Heavy_Test_Obj_04__c (before insert, before update) {
    for (Heavy_Test_Obj_04__c rec : Trigger.new) {
        if (String.isBlank(rec.Test_Field_04__c)) {
            rec.Test_Field_04__c = 'AUTO-STAMPED-' + Datetime.now().getTime();
        }
        if (rec.Test_Field_03__c == null) {
            rec.Test_Field_03__c = 0;
        }
    }
}
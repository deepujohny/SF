
@isTest
public class AccountTest {

   @isTest
   static void myUnitTest() {
        Account acc = AccountDatafactoryTestClass.createAccount();
        insert acc;
        Contact con = AccountDatafactoryTestClass.createContact();
        con.AccountId = acc.Id; // Associate contact with the created account
        insert con;
        System.assertNotEquals(null, acc, 'Account should not be null');
        System.assertEquals('Test Account', acc.Name, 'Account name should match');
        System.assertEquals('Test',con.FirstName, 'Contact nane should match');
    }
}
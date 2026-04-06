public class duplicates_check{ // its called class name
    public static void process(){ // its says method name 
        String input = 'Ram,Raja,Shela,Rahul,Ram,Sharma,Ravi,Balaji,Rahul,Raju,Shela,Cheenu,Sasi,Sai,Sai';
        List<String> value = new List<String>(input.split(','));
        system.debug(value);
        list<String> unique = new list<string>();
        list<String> duplicates = new list<string>();
        for(string name : value){
            if(!unique.contains(name)){
                unique.add(name);
            }
            else{
                duplicates.add(name);
            }
        }
        system.debug('final Unique value added :'+unique);
        system.debug('dup values : '+duplicates);
    }
}
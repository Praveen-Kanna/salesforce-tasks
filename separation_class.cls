public class separation_class {
    public static void process(){
        string values = 'Ram,Raja,Shela,Rahul,Ram,Sharma,Ravi,Balaji,Rahul,Raju,ramu,samurai,Shela,Cheenu,Sasi,Sai';
        list<string> input = new list<string>(values.split(','));
        system.debug(input);
        
        //Seperation based  on letters 
        list<string> only_r =new list<string>();
        list<string> ends_i = new list<string>();
        for(string letter : input){
            if(letter.startswithignorecase('r')){
                only_r.add(letter);
            }
            if(letter.endswithignorecase('i')){
                ends_i.add(letter);
            }
        }
        
        //printing the values 
        integer count_r = only_r.size();
        integer count_i = ends_i.size();
        system.debug('List Starts With "R" : '+ only_r);
        System.debug('Count of Starts with "R" : '+ count_r);
        system.debug('List Ends With "I" : ' + ends_i);
        System.debug('Count of Ends with "I" : '+ count_i);
    }
}
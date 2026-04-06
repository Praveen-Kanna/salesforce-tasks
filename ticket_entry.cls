public class ticket_entry {
    public static void process(){
        String input = 'Team Name1:ZZZZZ;TeamName2:CCCCCC;StadiumName:xxxxxxxx;StadiumCpacity:1000;TicketsSold:275;MatchDate:05-20-2024';
        
        Map<String, String> inputMap = new Map<String, String>();
        for(String pair : input.split(';')){
            List<String> parts = pair.split(':');
            if(parts.size() == 2) {
                inputMap.put(parts[0].trim(), parts[1].trim());
            }
        }
        //system.debug(inputMap);
        string team1 = inputMap.get('Team Name1');
        //system.debug(team1);
        string team2 = inputMap.get('TeamName2');
        //system.debug(team2);
        string stadium_name = inputMap.get('StadiumName');
        //system.debug(stadium_name);
        integer stadiumCapacity = integer.valueof(inputMap.get('StadiumCpacity'));
        //system.debug(stadiumCapacity);
        integer tickets_sold = integer.valueof(inputMap.get('TicketsSold'));
        //system.debug(tickets_sold);
        string match_date = inputMap.get('MatchDate');
        //system.debug(match_date);
        
        //Available
        integer available = stadiumCapacity - tickets_sold;
        //system.debug(available);
        
        //days to go
        string datestr = inputMap.get('MatchDate');
        list<string> date1 =datestr.split('-');
       /*integer year = integer.valueof(date1[2]);
        integer month = integer.valueof(date1[0]);
        integer day = integer.valueof(date1[1]);*/
        Date date2 = Date.newInstance( 
            integer.valueof(date1[2]),//year
            integer.valueof(date1[0]),//month
            integer.valueof(date1[1]));//day
        date date3 = date.today();
        integer daystogo = date3.daysBetween(date2);
        string daysdiff = '';
        if(daystogo > 0 ){
            daysdiff = (daystogo +' Days to go');
        }else{
            daysdiff = 'Match Over';
        }     
        
        //Display
        if(daystogo > 0){
            System.debug(team1+' Vs '+team2);
        	system.debug(stadium_name);
        	system.debug(daysdiff);
        	system.debug('No of Tickets Available: '+available);
        }else{
            System.debug(team1+' Vs '+team2);
        	system.debug(stadium_name);
        	system.debug(daysdiff);
        }
    }
}
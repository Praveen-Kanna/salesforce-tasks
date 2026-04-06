public class string_manipulate {
    public static void process() {
        String data = 'Topup date time = 01.01.2024 10:20 AM , Is Amount Paid = true,Topup Amount = 299, Plan Validity = 28 days, Tax = 2.5 %, Email = ssssss@gmail.com ,Address = 20/150/ 200;xxxst;yyyRoad, Customer = Mr.Sai';
        
        Map<String, String> dataMap = new Map<String, String>();
        for(String pair : data.split(',')) {
            List<String> parts = pair.split('=');
            if(parts.size() == 2) {
                dataMap.put(parts[0].trim(), parts[1].trim());
            }
        }
        // 1. Basic Fields	
        String custname = dataMap.get('Customer');
        String email = dataMap.get('Email');
        // 2. Gender
        String gender = custname.startsWith('Mr.') ? 'Male' : 'Female';
        //Address
        String address = dataMap.get('Address');
        
        // 3. Tax & Amount Calculation
        Decimal amt = Decimal.valueOf(dataMap.get('Topup Amount'));
        Decimal tax = Decimal.valueOf(dataMap.get('Tax').replace('%','').trim());
        Decimal total = amt + (amt * (tax/100));
        //system.debug(total);
        
        // 4. Topup Date & Time 
        String dtStr = dataMap.get('Topup date time');
        list<string> exp_date = dtstr.split(' ');
        
        //5. Date splitting
        string datesplit = exp_date[0].replace('.','-');
        list<string> date1 = datesplit.split('-');
        integer d = integer.valueof(date1[0]);
        integer m = integer.valueof(date1[1]);
        integer y = integer.valueof(date1[2]);
        
        //6. Time Splitting
        list<string> time1 = exp_date[1].split(':');
        integer h = integer.valueof(time1[0]);
        integer mi = integer.valueof(time1[1]);
        string ampm; //= exp_date[2].toUppercase().trim();
        if(ampm == 'PM' && h < 12){
         h = h + 12 ;	   
        }else if(ampm == 'AM' && h == 12){
            h = 0;
        }        
        
        //7. Topup date & time
        DateTime topupDT = DateTime.newInstance(y, m, d, h, mi, 0);
        string format_topupDT = topupDT.format('dd.MM.yyyy hh:mm a');

        //8. Date Validate checking
        Integer validity = Integer.valueOf(dataMap.get('Plan Validity').replace('days','').trim());
        DateTime expiryDT = topupDT.addDays(validity);
        String isExpired = (expiryDT < DateTime.now()) ? 'Yes' : 'No';
		        
        //Total Output
        system.debug('~~~~~~~~');
        system.debug('Customer Name: '+ custname);
        system.debug('Email: '+ email);
        system.debug('Gender: '+ gender);
        system.debug('Topup Date & time: '+ format_topupDT);
        system.debug('Topup Amount: '+ amt);
        system.debug('Total Amount Paid: '+amt+' + '+tax+'%'+' = '+ total);
        system.debug('Is Plan Expired: '+ isExpired);
        system.debug('Plan Expire Datetime: '+ expiryDT.format('dd.MM.yyyy hh:mm a'));
        System.debug('Location:\n\t' + address.replace(';', ',\n\t') + '.');    
        system.debug('~~~~~~~~');
    }
}s
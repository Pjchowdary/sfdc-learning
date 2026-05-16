public with sharing class OpenCageIntegration {

    public static void reverseCoding(String accountId){

        Account acc =[Select Id, GeoLocation__Latitude__s,GeoLocation__Longitude__s
                        From
                         Account 
                        Where 
                         Id=:accountId  AND GeoLocation__Latitude__s !=null AND GeoLocation__Longitude__s !=null
                        limit 1
                    ];
        String latLong= acc.GeoLocation__Latitude__s +','+acc.GeoLocation__Longitude__s;
        HttpRequest httpReq = new HttpRequest();
        String endpoint =System.label.OpenCaggeAPI +'?access_key='+System.label.OpenCageKey+'&query='+latLong +'&pretty=1';
        httpReq.setEndpoint(endpoint);
        httpReq.setMethod('GET');
        httpReq.setHeader('Content-Type', 'application/json');
        httpReq.setHeader('Accept', 'application/json');
        Http htt= new Http();
        try {
            HTTPResponse res = htt.send(httpReq);
             String resBody= res.getBody();
             Integer StatusCode= res.getStatusCode();
             if(StatusCode==200){
               OpenCodeReverseResWrapper resWrap = (OpenCodeReverseResWrapper)JSON.deserialize(resBody, OpenCodeReverseResWrapper.class);
             }else{
                System.debug('Error in OpenCage API call: ' + StatusCode + ' - ' + resBody);
             }
         
        }catch(System.CalloutException calloutEx){
            System.debug('System.CalloutException .... '+ calloutEx.getStackTraceString());
            if(String.valueOf(calloutEx).startsWith('System.CalloutException: Unauthorized endpoint')){
                // Remote Site missing Error - 
                System.debug(' CalloutException ');
            }
        }catch(System.Exception ex){
            System.debug('Exception Executed ... '+ ex.getStackTraceString());
            if(String.valueOf(ex).startsWith('System.CalloutException: Unauthorized endpoint')){
                // Remote Site missing Error - 
                System.debug(' Executed ');
            }
        }
    }
}
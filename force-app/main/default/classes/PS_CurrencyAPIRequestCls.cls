public with sharing class PS_CurrencyAPIRequestCls {
   public static void getCurrency(){
    HttpRequest httpReq = new HttpRequest();
    httpReq.setEndpoint('https://open.er-api.com/v6/latest/USD');
    httpReq.setMethod('GET');
    httpReq.setHeader('Content-Type', 'application/json');
    httpReq.setHeader('Accept', 'application/json');
    /* 
     HTTP send method in try - catch  as well
    */
    Http http = new Http();
     try {
          HTTPResponse res = http.send(httpReq);

     }catch(System.CalloutException callExc){
      System.debug('In CalloutExpection'+ callExc.getStackTraceString());
       if (String.valueOf(callExc).startsWith('CalloutExpectopm/: something')){
         System.debug('Specific callout exception occurred');
       }

     }catch(Exception ex){
      
          System.debug('In CalloutExpection'+ ex.getStackTraceString());
       if (String.valueOf(ex).startsWith('CalloutExpectopm/: something')){
         System.debug('Specific callout exception occurred');
       }
     }
     

}
}
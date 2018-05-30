It is ideal for anybody in a community to subscribe to something important - be it a message, board, category...etc. This document helps to integrate subscription operations into an Android application through Community SDK APIs.

A message, a board or in general a post is considered as a 'target', to which one subscribes or unsubscribes.
Each 'target' is represented by an unique identifier - 'id'.

By the way, all the calls made to subscriptions are authenticated, Anonymous calls are not honoured. Make sure user is logged in through LiSDKManager. i.e,

        
        LiSDKManager.getInstance().isUserLoggedIn() == true
        
Once that is set. Subscription API calls also work similar to any other API calls made through SDK APIs.
* Create a respective API-method client parameter,
* Create a respective API-method client,
* process the client request it synchronously or asynchronously as needed, and finally
* process the response.

#Subscribing to a post
###Create a target - 
For ex: a MessageTarget is created to subscribe for a Message post.


        String messageId = "message:test";
        LiSubscriptionPostModel.Target target = new LiSubscriptionPostModel.MessageTarget(messageId);



###Create a subscription POST model -


        LiSubscriptionPostModel postModel = new LiSubscriptionPostModel(target);


###Create a subscription parameter - 



        LiClientRequestParams.LiPostSubscriptionParams params = new LiClientRequestParams.LiPostSubscriptionParams(mContext, target);


###Create a post client and make a request - 


        liClient = LiClientManager.getSubscriptionPostClient(params);
        liClient.processAsync(callback);

###Processing the response -

LiPostClientResponse instance is returned on success which contains a json body - 
example : 

`        
{
"status": "success",
"message": "",
"http_code": 200,
"data": {
"type": "subscription",
"id": "0",
"href": "/subscriptions/0",
"target": {
"type": "message",
"id": "571",
"href": "/messages/571",
"view_href": "https://triumph.qa.lithium.com/t5/Cross-Device-Demo/A-new-question/m-p/571#M44"
},
"subscriber": {
"type": "user",
"id": "583464189",
"href": "/users/583464189",
"view_href": "https://triumph.qa.lithium.com/t5/user/viewprofilepage/user-id/583464189",
"login": "Naren"
}
},
"metadata": {}
}
 `       
It necessarily should return a target(Message or board or any post) and a subscriber(a user), an most importantly and 'id' which is considered as subscription-id for any further subscription references, as in while unsubscribing the calls would need this 'id'.

#Getting all subscriptions

To get all the subscriptions a user is subscribed to

###Create a subscription parameter -

            LiClientRequestParams liClientRequestParams = new LiClientRequestParams.LiUserSubscriptionsClientRequestParams(mContext);


###Create a get client and make a request - 

            
            LiClient subscriptionsClient = LiClientManager.getUserSubscriptionsClient(liClientRequestParams);
            subscriptionsClient.processAsync(callback...);
            
###Processing the response - 

On success the response json would look like - 
`{
  "status" : "success",
  "message" : "",
  "http_code" : 200,
  "data" : {
    "type" : "subscriptions",
    "list_item_type" : "subscription",
    "size" : 2,
    "items" : [ {
      "type" : "subscription",
      "id" : "32",
      "href" : "/subscriptions/32",
      "target" : {
        "type" : "message",
        "id" : "568",
        "href" : "/messages/568",
        "view_href" : "/t5/abc/A-new-question/m-p/568#M271"
      },
      "subscriber" : {
        "type" : "user",
        "id" : "583464189",
        "href" : "/users/583464189",
        "view_href" : "/t5/user/viewprofilepage/user-id/583464189",
        "login" : "Naren"
      }
    }, {
      "type" : "subscription",
      "id" : "30",
      "href" : "/subscriptions/30",
      "target" : {
        "type" : "message",
        "id" : "571",
        "href" : "/messages/571",
        "view_href" : "/t5/Cross-Device-Demo/A-new-question/m-p/571#M44"
      },
      "subscriber" : {
        "type" : "user",
        "id" : "583464189",
        "href" : "/users/583464189",
        "view_href" : "/t5/user/viewprofilepage/user-id/583464189",
        "login" : "Naren"
      }
    } ]
  },
  "metadata" : { }
}`
         
Which is a list of the items similar to the ones got when subscribed.
   
#Un-subscribing from a post

To unsubscribe from an already subscribed post necessarily needs a subscription-id which is obtained from the subscription. Subscriptions can be synced through [Getting all subscriptions](Guide-to-Subscriptions#getting-all-subscriptions) or a single subscription obtained as a response to [subscribe](Guide-to-Subscriptions#subscribing-to-a-post) call.

###Create a subscription delete client parameter - 

            
             String subscriptionId = "";
             LiClientRequestParams params = new LiClientRequestParams.LiDeleteSubscriptionParams(getContext(), subscriptionId);
             

###Create a delete subscription client and process - 

             
             LiClient client = new LiClientManager.getSubscriptionDeleteClient(params);
             client.processAsync(callback);
            

### Process the response - 
On success, the response would necessarily look like

`{"status":"success","message":"","http_code":200,"data":{},"metadata":{}}`
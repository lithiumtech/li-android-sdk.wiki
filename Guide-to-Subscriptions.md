It is ideal for anybody in a community to subscribe to something important - be it a message, board, category...etc. This document helps to integrate subscription operations into an Android application through Community SDK APIs.

A message, a board or a post is considered as a 'target' to which one subscribes or unsubscribes.
Each 'target' is represented by an unique identifier - 'id'.

#Subscribing to a post
### Create a target - 
For ex: a MessageTarget is created to subscribe for a Message post.


        String messageId = "message:test";
        LiSubscriptionPostModel.Target target = new LiSubscriptionPostModel.MessageTarget(messageId);



### Create a subscription POST model -


        LiSubscriptionPostModel postModel = new LiSubscriptionPostModel(target);


### Create a subscription parameter - 



        LiClientRequestParams.LiPostSubscriptionParams params = new LiClientRequestParams.LiPostSubscriptionParams(mContext, target);


### Create a post client and make a request - 


        liClient = LiClientManager.getSubscriptionPostClient(params);
        liClient.processAsync(callback);



#Getting all subscriptions

To get all the subscriptions a user is subscribed to

### Create a subscription parameter -

            LiClientRequestParams liClientRequestParams = new LiClientRequestParams.LiUserSubscriptionsClientRequestParams(getActivity());


### Create a get client and make a request - 

            LiClient subscriptionsClient = LiClientManager.getUserSubscriptionsClient(liClientRequestParams);


#Un-subscribing from a post
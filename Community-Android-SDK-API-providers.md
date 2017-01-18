This guide provides reference information for the Lithium Community Android SDK API providers, as well as example for using the providers, customizing the providers, and building your own.

See our reference application for working examples

Topics include:
* [About the providers](#aboutProviders)
* [API provider index](#providerIndex)
* [About the data models](#aboutDataModels)
* [Using the API providers](#usingProviders)
* [Creating custom API providers](#creatingCustomProviders)
* [Building custom query request parameters](#buildingCustomQueryRequestParams)

## About the providers<a id="aboutProviders"></a>

When using the Community Android SDK, you can use our out-of-the-box user experience, or you can build your own Community integration.

To help you build your own Community experience, we supply a set of API providers. These providers bundle lower-level APIs along with additional logic to get and set data in Community. The providers themselves do not supply user interface devices; they are convenience methods to support your app development.

The providers fall into the following general categories:
* [Category and Board providers](#catBoardProviders)
* [Search providers](#searchProviders)
* [User providers](#userProviders)
* [Message providers](#messageProviders)
* [Message Action providers](#messageActionProviders)
* [Utility providers](#utilityProviders)

Each provider returns a data model. The models provide GET and POST calls to use the data returned from the provider.

Our API providers are designed to meet the general needs of a Community integration. If our API providers don't meet your needs, you can create your own using our custom API providers, which provide the flexibility of using custom LiQL queries and request bodies. Our API providers support the blog and forum conversation styles.

**Note:** All providers respect the permissions assigned to the user in context based on their role(s) in Community.

## API provider index<a id="providerIndex"></a>

Below is the list of API general providers included with the Community Android SDK `core-sdk` package, including descriptions of the providers and the data model each returns. See Javadoc for details about each model. See Creating custom API providers for details about our custom providers.

* Category and Board providers
    * [getCategoryBoardsClient(final String categoryId)](#getCategoryBoards)
    * [getCategoryClient()](#getCategory)
* Search providers
  * [getSearchClient(final String query)](#getSearch)
* User providers
  * [getUserDetailsClient(final String userId)](#getUserDetails)
  * [getUserMessagesClient(final Long authorId, final String depth)](#getUserMessages)
  * [getUserSubscriptionsClient()](#getUserSubscriptions)
* Message providers
  * [getMessagesClient()](#getMessages)
  * [getMessagesClient(final String boardId)](#getMessagesBoard)
  * [getFloatedMessagesClient(final String boardId, final String scope)](#getFloatedMesages)
  * [getMessageClient(final Long messageId)](#getMessagesMessageId)
  * [getRepliesClient(final Long parentId)](#getReplies)
  * [getMessagesByIdsClient(Set<String> messageIds)](#getMessagesByIds)
* Message Action providers
  * [getKudoClient(String messageId)](#getKudos)
  * [getAcceptSolutionClient(Long messageId)](#getAcceptSolutions)
  * [getCreateMessageClient(String subject, String body, String boardId)](#getCreateMessage)
  * [getCreateReplyClient(String body, Long messageId)](#getCreateReplyClient)
  * [uploadImage(String title, String description, String imageName, String path)](#uploadImage)
* Utility providers
  * [getSdkSettingsClient(final String clientId)](#getSdkSettings)
  * [createGenericPostClient(String path, JsonObject responseBody)](#createGenericPost)
  * [createGenericGetClient(String liQuery)](#createGenericGet)
  * [getClient(QueryRequestParams param)](#getClientQuery)

## Category and Board providers
### getCategoryBoardsClient(final String categoryId)<a id="getCategoryBoards"></a>
Fetches a list of boards for a given category, along with board and category details. Takes `categoryId` as a parameter.

Returns `LiBrowse`

### getCategoryClient()<a id="getCategory"></a>
Fetches category details available to the current user. It selects from nodes where `node_type` is equal to a category. This method respects the **Hide from Lists and Menus** settings in Community Admin.

Returns `LiBrowse`

## Search providers
### getSearchClient(final String query)<a id="getSearch"></a>
Performs a keyword search in Community. The search text is passed as query parameter, where query is compared against the body and subject of the message.

Returns `LiMessage`

## User providers
### getUserDetailsClient(final String userId)<a id="getUserDetails"></a>
Fetches details about the specified user. Takes `userId` as a parameter.

Returns `LiUser`

### getUserMessagesClient(final Long authorId, final String depth)<a id="getUserMessages"></a>
Fetches blog and forum messages posted by the specified author up to a specified depth. Takes `authorId` and `depth` as parameters.

Depth is the location of the message in the thread where 0 equals the topic message, 1 is a first-level reply, and so on.

Both blog and forum messages are returned by default, unless you have limited the discussion styles supported in your Community Android SDK instance to a single discussion style in **Community Style > System > API Apps**.

Returns `LiMessage`

### getUserSubscriptionsClient()<a id="getUserSubscriptions"></a>
Fetches a list of all Community subscriptions set by the current user.

Returns `LiSubscriptions`

## Message providers

### getMessagesCilent()<a id="getMessages"></a>
Fetches all the messages available to the current user. This call performs is a basic search for topic messages ordered by PostTime or Kudos count.

Returns `LiMessage`

### getMessagesCilent(final String boardId)<a id="getMessagesBoard"></a>
Fetches all messages on to the specified board. It takes `boardId` as parameter.

Returns `LiMessage`

### getFloatedMessagesClient(final String boardId, final String scope)<a id="getFloatedMesages"></a>
Fetches all messages floated (or "pinned") to the top of the specified board. It takes boardId and scope as parameters.

Support value for scope is local, which retrieves messages the current user has floated to the top of the specified board.

Returns `LiFloatedMessageModel`

### getMessageClient(final Long messageId)<a id="getMessagesMessageId"></a>
Fetches details of the specified message. It takes `messageId` as a parameter.

Returns `LiMessage`

### getRepliesClient(final Long parentId)<a id="getReplies"></a>
Fetches details of child messages (replies or comments, and nested replies and comments) of the specified parent message. It takes `parentId` as a parameter.

Returns `LiMessage`

### getMessagesByIdsClient(Set<String> messageIds)<a id="getMessagesByIds"></a>
Fetches details for the specified set of messages. Pass the message IDs as a set.

Returns `LiMessage`

## Message Action providers
### getKudoClient(String messageId)<a id="getKudos"></a>
Kudos the specified message on behalf of the current user. Pass the ID of the message to kudo.

Uses `LiPostKudoModel` build the request body. The model is converted to a `JsonObject`, which is then used in the POST call.

### getAcceptSolutionClient(Long messageId)<a id="getAcceptSolutions"></a>
Marks the specified message as an accepted solution on behalf of the current user. Pass the ID of the message to accept as a solution.

Uses `LiAcceptSolution` to build the request body. The model is converted to a `JsonObject`, which is then used in the POST call.

### getCreateMessageClient(String subject, String body, String boardId)<a id="getCreateMessage"></a>
Creates a new message. Pass the subject and body of the message, and the ID of the board in which to post the message.

Uses `LiPostMessageModel` to build the request body. The model is converted to a `JsonObject`, which is then used in the POST call.

### getCreateReplyClient(String body, Long messageId)<a id="getCreateReplyClient"></a>
Creates a reply to a message. Takes the body (the reply text) and the ID of the parent message.

Uses `LiReplyMessageModel` to build request body. The model is converted to a `JsonObject`, which is then used in the POST call.

### uploadImage(String title, String description, String imageName, String path)<a id="uploadImage"></a>
Uploads an image to Community on behalf of the current user into the user's public album. Takes the image title, description, image filename, and the path to the image.

Uses `LiUploadImageModel` to build request body. The model is converted to a `JsonObject`, which is then used in the POST call.

## Utility providers
### getSdkSettingsClient(final String clientId)<a id="getSdkSettings"></a>
Fetches all the settings of the SDK from Community for the app. It takes `clientId` as a parameter. This is the API App Key assigned to the app generated in **Community Admin > System > API Apps**.

Returns `LiAppSdkSettings`

## About the data models

For GET and POST requests provided with the general API providers, there are pre-defined data models for getting the data or creating the required request body. Below are the details of different models:

### GET Models

| Model                 | Description                                |
| --------------------- | ------------------------------------------ |
| LiAppSdkSettings      | This model is maps to the Community API v2 app_sdk_settings resource in Community. This is used to store SDK settings Community Admin whenever the SDK is initialized. |
| LiBrowse              | This maps to the Community node in the community. It is used to store details of categories or boards in the community. `getBrowseClient` and `getCategoryClient` both use this model.
| LiFloatedMessageModel | This model maps to the Community API v2 [floated_messages](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=commv2&collection=floated_messages) resource. It is used to store information of pinned messages. |
| LiMessage             | This model maps to the Community API v2 [messages](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=commv2&collection=messages) resource. This model is used for storing message details, posting messages, retrieving messages, and search. `getSearchClient`, `getUserMessagesClient`, `getMessagesClient()`, `getMessageClient`, `getRepliesClient`, and `getMessagesByIdsClient` use this model. |
| LiSearch              | This model provides a one-to-one mapping with the LiMessage model within search results. |
| LiSubscriptions       | This model maps to the Community API v2 subscriptions resource. This is used to store details of all the messages a user is subscribed to.
| LiUser                | This model maps to the Community API v2 users resource. It is used to store all details of a user. |
| LiUserContext         | This models stores information regarding user permissions, such as whether a user can read messages, reply to messages, kudo messages, and accept a message as a solution. |


### POST Models

| Model                 | Description                                |
| --------------------- | ------------------------------------------ |
| LiAcceptSolution | This model is used as the request body for accepting a message as solution. |
| LiPostKudoModel | This model is used as the request body for kudoing a message. |
| LiPostMessageModel | This model is used as the request body for posting a message. |
| LiReplyMessageModel | This model is used as the request body for replying to a message. |
| LiUploadImageModel |This model is used as the request body for uploading an image to the community.  |

### Example: Mapping a GET response to a model
This example shows how to map a GET response to a model. It maps the response to the `LiMessage` model.

```
LiClientManager clientManager = LiClientManager.getInstance();
LiClient articlesClient = clientManager.getArticlesClient();
articlesClient.processAsync(new AsyncRequestCallback<LiGetClientResponse>() {

    @Override
    public void onSuccess(LiBaseRestRequest request, final LiGetClientResponse articlesResponse)
            throws LiRestResponseException {

     // Considering list of response to have single element only
     // Getting the response as a list
     List<LiBaseModel> response = articlesResponse.getResponse();
     // Getting an element from the list
     LiBaseModel clientResponseModel = response.get(0);
     final LiMessage item = ((LiBaseMessageModel)
     // Casting to LiMessage model
     clientResponseModel).getLiMessage();

    }
    @Override
    public void onError(Exception exception) {

    //Do something if request fails

    }
};
```

## Using the API providers
The providers are initialized using `LiClientManager`. You'll initialize them differently depending on whether you're making a synchronous or asynchronous request.

### Example: Making a synchronous request with an API provider

This example calls the `getMessagesCilent()` provider. The call makes a synchronous request (a request that must be done on the same thread).

```
LiClientManager clientManager = LiClientManager.getInstance();
LiClient articlesClient = clientManager.getMessagesCilent();
LiBaseResponse response = articlesClient.processSync();
```

### Example: Making an asynchronous request with an API provider
This example calls the `getMessagesCilent()` provider. The call makes an asynchronous request (a request that must be done on a separate thread).

```
LiClientManager clientManager = LiClientManager.getInstance();
LiClient articlesClient = clientManager.getMessagesCilent();
articlesClient.processAsync(new AsyncRequestCallback<LiGetClientResponse>() {

    @Override
    public void onSuccess(LiBaseRestRequest request, final LiGetClientResponse articlesResponse)
            throws LiRestResponseException {
     //Do something on success
        List<LiBaseModel> response = articlesResponse.getResponse();

     // If we want it to show on UI as a Toast we can do this
     getActivity().runOnUiThread(new Runnable() {
               @Override
               public void run() {
Toast.makeText(getActivity(), String.valueOf(response.size()), Toast.LENGTH_SHORT).show();
});

    }
    @Override
    public void onError(Exception exception) {

    //Do something if request fails

    }
};
```

## Creating custom API providers
Our custom GET and POST providers enable you to use make custom LIQL queries (when using GET) and send custom request bodies (when using POST).

**Note:** In the API and this document, the terms *custom* and *generic* are synonymous.

Unlike the API providers described earlier in this guide, the custom API providers are not dependent on specific models.

### createGenericPostClient(String path, JsonObject responseBody)<a id="createGenericPost"></a>

`createGenericPostClient` is a generic POST client which takes the path as `'String'` and the request body in the form of `JsonObject`.

Begin the path after the `/community/2.0/<tenant_ID>/` portion of the URL. This first portion of the URL is generated automatically for you. For example, for the endpoint `/community/2.0/<tenant_id>/messages`, pass `"messages"`.

The following example posts a new message using the `/messages` endpoint.

```
JsonObject requestBody = new JsonObject();
requestBody.addProperty("body", "this is test reply");
requestBody.addProperty("type", "message");
requestBody.addProperty("Id", "820");

// Posting with the /messages endpoint
LiClient genericPostClient =
                LiClientManager.getInstance().createGenericPostClient("messages", requestBody);
        genericClient.processAsync(new AsyncRequestCallback<LiGetClientResponse>() {
            @Override
            public void onSuccess(LiBaseRestRequest liBaseRestRequest,
                                  LiPostClientResponse liPostClientResponse)
                    throws LiRestResponseException {

                // If the post returns a Successful successful (i.e. 200)
                 if(liPostClientResponse.getStatus == 200)

            }
            @Override
            public void onError(Exception e) {

            // Handle error
            }
        });
```

### createGenericGetClient(String liQuery)<a id="createGenericGet"</a>
`createGenericGetClient` is generic GET client which takes a LiQL query as a `String` (e.g. "SELECT subject, body FROM messages LIMIT 1") and returns the data in the form of `JsonObject`.

This example fetches messages by topic IDs using an asynchronous request with a generic GET provider.

```
String newReplyQuery = buildNewReplyQuery(response);
       String newReplyQuery = "SELECT id, user_context.read, parent.id FROM messages WHERE parent.id in ('830', '805')";
       LiClient genericClient =
               LiClientManager.getInstance().createGenericGetClient(newReplyQuery);
       genericClient.processAsync(new AsyncRequestCallback<LiGetClientResponse>() {
           @Override
           public void onSuccess(LiBaseRestRequest liBaseRestRequest,
                                 LiGetClientResponse liGetClientResponse)
                   throws LiRestResponseException {

              // Example of getting data from generic get client
              JsonArray messageElements = liGetClientResponse.getJsonObject()
                       .get("data").getAsJsonObject().get("items").getAsJsonArray();
           }
           @Override
           public void onError(Exception e) {

           //Handle error
           }
       });
```

## Building custom query request parameters

### getClient(QueryRequestParams param)<a id="getClientQuery"></a>

In GET clients, you can add a custom WHERE clause, ORDER BY, and LIMIT parameters to LIQL queries used in our API providers.

The following example makes a synchronous GET call, setting custom filtering, ordering, and response limits to the default `LI_ARTICLES_CLIENT`.

```
// QueryRequestParams is the class where we specify the WHERE clause , ORDER BY, and LIMIT parameters
QueryRequestParams.Builder builder = QueryRequestParams.getBuilder();

        //This specifies which client to use.
        builder.setClient(LiClientManager.Client.LI_ARTICLES_CLIENT);

        //This sets the limit
        builder.setLimit(10);

        // This orders by POST_TIME in ascending order
        Ordering ordering = new Ordering(Ordering.Articles.POST_TIME, Ordering.Order.ASC);

        // This sets "where DEPTH = 1" as the WHERE clause
        Clause clause = new Clause(QuerySetting.LiWhereClause.EQUALS, WhereClause.Articles.DEPTH, "1", "AND");
        WhereClause whereClause = new WhereClause();
        whereClause.addClause(clause);
        builder.setOrdering(ordering);
        builder.setWhereClause(whereClause);
        QueryRequestParams queryRequestParams = builder.build();

// We pass QueryRequestParams
LiClient genericClient =
                LiClientManager.getInstance().getClient(queryRequestParams);  object to getClient() method.

// This makes the synchronous call
 genericClient.processSync();
```

Notice in the example where we specify for which client we are specifying the custom query request parameters.

```
builder.setClient(LiClientManager.Client.LI_ARTICLES_CLIENT);
```

The following list includes the available client names:
* LI_ARTICLES_CLIENT,
* LI_SUBSCRIPTION_CLIENT,
* LI_BROWSE_CLIENT,
* LI_SEARCH_CLIENT,
* LI_MESSAGE_CHILDREN_CLIENT,
* LI_QUESTIONS_CLIENT,
* LI_CATEGORY_CLIENT,
* LI_ARTICLES_BROWSE_CLIENT,
* LI_USER_DETAILS_CLIENT,
* LI_MESSAGE_CLIENT,
* LI_FLOATED_MESSAGE_CLIENT,
* LI_SDK_SETTINGS_CLIENT

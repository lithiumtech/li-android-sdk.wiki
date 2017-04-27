The Lithium Community Android SDK supports Lithium Registration and LithiumSSO authentication options. After you authenticate, you can make calls to the Community REST APIs (v1 and v2) on behalf of the logged-in member or anonymous visitor. You must call the authentication flow explicitly in your code. An anonymous user will receive a 401 error (Unauthorized) if the user attempts to perform an action that he or she does not have permission to do. We show an example of how to check for a 401 error and how to start the login flow when attempting to perform an unauthorized action later in this guide. 

This guide includes:
* [Lithium registration](#lithium-registration)
* [LithiumSSO token authentication](#lithiumsso-token-authentication)
* [How to authenticate](#how-to-authenticate)
* [Handling 401 errors](#handling-401-errors)
* [The default login UI](#the-default-login-ui)
* [Starting the login flow without the Support UI](#starting-the-login-flow-without-the-support-ui)

## Lithium Registration
Lithium Registration is the most basic authentication method. It is configured in Community Admin.

A community user creates an account by providing an email, username and password. All account information is stored by Lithium. Password management actions such as Forgot Password or Password Reset are done through the platform.

User name, email and password are required fields in order to create an account, although Lithium Services might have added registration fields requested by your Community team during launch. You can learn more about Lithium Registration in [Authentication Overview﻿](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) on the Lithium Developer Documentation Portal.

## LithiumSSO token authentication
LithiumSSO uses a token created using the Community API `LithiumSSOClient` class. (See [LithiumSSO token authentication](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=sso) for sample token-generation code.) After creating the token, store the token in a variable. 

To learn more about Lithium SSO, see our [Administrator's Guide](https://community.lithium.com/t5/Single-Sign-On-SSO/About-Single-Sign-On-SSO/ta-p/108917) and our [article about configuration options](https://community.lithium.com/t5/Single-Sign-On-SSO/Configure-SSO-options/ta-p/108915) in Community Admin.

## How to authenticate
As we describe in [Getting Started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK), authentication must be launched explicity in your code. You might include it with your initialization code, or trigger the flow when the user attempts to performa an action, such as replying to a message or giving a kudo. Authentication uses your client ID, secret, community URL, tenant ID, and API proxy host name as defined in `res/values/strings.xml`. You'll find the values for these strings in **Community Admin > System > API Apps** after you have registered your Android app in Community Admin.

```xml
<string name="clientId">API App Key Goes Here</string>
<string name="clientSecret">App Secret Goes Here</string>
<string name="communityURL">URL to your Community Goes Here</string>
<string name="communityTenantId">PLACE COMMUNITY TENANT ID HERE</string>
<string name="apiProxyHostname">PLACE API PROXY HOSTNAME HERE</string>
```

Here is an example of app initialization. Set the client ID, secret, Community URL, tenant ID, and API proxy host on the LiAppCredentials builder: 

```java
// Create your initialization credentials
try {
  LiAppCredentials liAppCredentials = new LiAppCredentials.Builder()
          .setClientKey(getString(R.string.clientId))
          .setClientSecret(getString(R.string.clientSecret))
          .setCommunityUri(getString(R.string.communityURL))
          .setTenantId(getString(R.string.communityTenantId))
          .setApiProxyHost(getString(R.string.apiProxyHostname)).build();
  LiSDKManager.init(this, liAppCredentials);
} catch (MalformedURLException | URISyntaxException | IllegalArgumentException e) {
  Log.e(LOG_TAG, "Couldn't initialize Lithium SDK");
}
```
## Handling 401 errors
If an anonymous user does not have permission to perform a certain action, such as replying to a message or giving kudos, the SDK returns a 401 (Unauthorized) error. The following example shows how to check for the 401 error and display the error in the UI.

```java
LiClientRequestParams liClientRequestParams = new LiClientRequestParams.LiMessagesByBoardIdClientRequestParams(getContext(), selectedBoardId);
 LiClient client = LiClientManager.getMessagesByBoardIdClient(liClientRequestParams);
 client.processAsync(new LiAsyncRequestCallback<LiGetClientResponse>() {
 @Override
 public void onSuccess(LiBaseRestRequest liBaseRestRequest,
 final LiGetClientResponse liClientResponse) {
 if (!isAdded() || getActivity() == null) {
 return;
 }
             
 // check for a 401 Unauthorized error
 if (null != liClientResponse) {
 if (liClientResponse.getHttpCode() == HTTP_CODE_UNAUTHORIZED) {
 getActivity().runOnUiThread(new Runnable() {
 @Override
 public void run() {
 showUserNotLoggedIn();
 }
 });
 return;
 } else if (liClientResponse.getHttpCode() == HTTP_CODE_SERVER_ERROR) {
 getActivity().runOnUiThread(new Runnable() {
 @Override
 public void run() {
 //Show server error
 }
 });
 return;
 }
  
 response = liClientResponse.getResponse();
 // show the UI based upon response in case of successful execution
 }
 }
  
 @Override
 public void onError(Exception e) {
 if (!isAdded() || getActivity() == null) {
 return;
 }
 //Show server error
 }
 });
} catch (LiRestResponseException exception) {
 if (!isAdded() || getActivity() == null) {
 return;
 }
 //Show server error
}
```
Then you can use the following to begin the login flow for the anonymous user:

```java
try {
 LiSDKManager.getInstance().initLoginFlow(getActivity(), ssoToken);
} catch (URISyntaxException e) {
 Log.d(LiSDKConstants.GENERIC_LOG_TAG, "Could not initiate login flow");
 LiUIUtils.showInAppNotification(getActivity(), R.string.li_login_failure);
}
```

## The default login UI
The Lithium Registration login flow uses `LiLoginActivity`. 
Layout file: `li_login_activity.xml`

## Starting the login flow without the Support UI
To start the login flow without the Support UI, use one of the following:

For Lithium Registration:

```
LiClientManager.getInstance().getLiAuthManager().initLoginFlow(this); 
```

For LithiumSSO (or other SSO flows), pass the SSO token generated using the instructions in [Authentication Overview﻿](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) like this: 
```
LiClientManager.getInstance().getLiAuthManager().initLoginFlow(this, "<SSO token>");
```



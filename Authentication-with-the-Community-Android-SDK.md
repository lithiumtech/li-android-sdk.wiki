The Lithium Community Android SDK supports Lithium Registration and LithiumSSO authentication options. After you authenticate, you can make calls to the Community REST APIs (v1 and v2) on behalf of the logged-in member or anonymous visitor. You must call the authentication flow explicitly in your code. An anonymous user will receive a 401 error (Unauthorized) if the user attempts to perform an action that he or she does not have permission to do. We show an example of how to check for a 401 error and how to start the login flow when attempting to perform an unauthorized action in in our [Tutorial](https://github.com/lithiumtech/li-android-sdk-core/wiki/Tutorials) guide. 

This guide includes:
* [Lithium registration](#lithium-registration)
* [LithiumSSO token authentication](#lithiumsso-token-authentication)
* [How to authenticate](#how-to-authenticate)
* [The default login UI](#the-default-login-ui)

## Lithium Registration
Lithium Registration is the most basic authentication method. It is configured in Community Admin.

A community user creates an account by providing an email, username and password. All account information is stored by Lithium. Password management actions such as Forgot Password or Password Reset are done through the platform.

User name, email and password are required fields in order to create an account, although Lithium Services might have added registration fields requested by your Community team during launch. You can learn more about Lithium Registration in [Authentication Overview﻿](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) on the Lithium Developer Documentation Portal.

## LithiumSSO token authentication
LithiumSSO uses a token created using the Community API `LithiumSSOClient` class. (See [LithiumSSO token authentication](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=sso) for sample token-generation code.) After creating the token, store the token in a variable. 

To learn more about Lithium SSO, see our [Administrator's Guide](https://community.lithium.com/t5/Single-Sign-On-SSO/About-Single-Sign-On-SSO/ta-p/108917) and our [article about configuration options](https://community.lithium.com/t5/Single-Sign-On-SSO/Configure-SSO-options/ta-p/108915) in Community Admin.

## How to authenticate
As we describe in [Getting Started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK), authentication must be launched explicitly in your code. You might include it with your initialization code, or trigger the flow when the user attempts to perform an action, such as replying to a message or giving a kudo. 

### Setting auth credentials
Authentication uses your client ID, secret, community URL, tenant ID, and API proxy host name as defined in `res/values/strings.xml`. You'll find the values for these strings in **Community Admin > System > API Apps** after you have registered your Android app in Community Admin.

```xml
<string name="clientId">API App Key Goes Here</string>
<string name="clientSecret">App Secret Goes Here</string>
<string name="communityURL">URL to your Community Goes Here</string>
<string name="communityTenantId">PLACE COMMUNITY TENANT ID HERE</string>
<string name="apiProxyHostname">PLACE API PROXY HOSTNAME HERE</string>
```
### Initizing the SDK and authenticating the user
The SDK includes the following utility methods on LiSDKManager for authentication and initailziation:
* `LiSDKManager.getInstance().isUserLoggedIn()` - Check whether the user is logged in
* `LiSDKManager.isEnvironmentInitialized()` - Check whether the SDK has been initialized

Here is an example of app initialization. Set the client ID, secret, Community URL, tenant ID, and API proxy host on the LiAppCredentials builder: 

```java
// Create your initialization credentials
  LiAppCredentials liAppCredentials = new LiAppCredentials.Builder()
          .setClientKey(getString(R.string.clientId))
          .setClientSecret(getString(R.string.clientSecret))
          .setCommunityUri(getString(R.string.communityURL))
          .setTenantId(getString(R.string.communityTenantId))
          .setApiProxyHost(getString(R.string.apiProxyHostname)).build();
  LiSDKManager.init(this, liAppCredentials);
```
After initialization, you may authenticate a user at any time.

#### Authenticate with the Support UI
To authenticate the user and launch the SDK Support UI login flow, call use the `initLoginFlow` method on `LiSDKMaager`, passing the Android context, and SSO token, if you're using SSO.

```
LiSDKManager.getInstance().initLoginFlow(context, ssoToken);
```

#### Authentication without the Support UI
To authenticate and start a login flow without using the SDK Support UI, use one of the following options: 

For Lithium Registration, use this: 

```
LiClientManager.getInstance().getLiAuthManager().initLoginFlow(this); 
```

For LithiumSSO (or other SSO flows), pass the SSO token generated using the instructions in [Authentication Overview﻿](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) like this: 
```
LiClientManager.getInstance().getLiAuthManager().initLoginFlow(this, "<SSO token>");
```
## The default login UI
The Lithium Registration login flow uses `LiLoginActivity`. 
Layout file: `li_login_activity.xml`


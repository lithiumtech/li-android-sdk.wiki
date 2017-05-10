The Lithium Community Android SDK supports Lithium Registration and LithiumSSO authentication options. After you authenticate, you can make calls to the Community REST APIs (v1 and v2) on behalf of the logged-in member or anonymous visitor. You must call the authentication flow explicitly in your code. An anonymous user will receive a 401 error (Unauthorized) if the user attempts to perform an action that he or she does not have permission to do. We show an example of how to check for a 401 error and how to start the login flow when attempting to perform an unauthorized action in in our [Tutorial](https://github.com/lithiumtech/li-android-sdk-core/wiki/Tutorials) guide. 

As we describe in [Getting Started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK), authentication must be launched explicitly in your code. You might include it with your initialization code, or trigger the flow at some point after you have initialized the SDK, such as when the user attempts to perform an action like replying to a message or giving a kudo. See [Initializing the SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Initializing-the-SDK) for initialization instructions.

This guide includes:
* [Lithium registration](#lithium-registration)
* [About authentication options](#about-authentication-options)
* [Authentication utility methods](#authentication-utility-methods)
* [Authenticate with SDK Support UI](#authenticate-with-the-support-ui)
* [Authenticate with SDK Core](#authenticate-with-sdk-core)

## About authentication options
The Community Android SDK supports the following user authentication options:
* [Lithium Registration](#lithium-registration)
* [LithiumSSO token authentication](#lithiumsso-token-authentication)

### Lithium Registration 
Lithium Registration is the most basic authentication method. It is configured in Community Admin.
A community user creates an account by providing an email, user name and password. All account information is stored by Lithium. Password management actions such as Forgot Password or Password Reset are done through the platform.

a user name, email, and password are required in order to create an account, although Lithium Services might have added additional, required registration fields requested by your Community team during launch. You can learn more about Lithium Registration in [Authentication Overview﻿](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) on the Lithium Developer Documentation Portal.

### LithiumSSO token authentication
LithiumSSO uses a token created using the Community API `LithiumSSOClient` class. (See [LithiumSSO token authentication](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=sso) for sample token-generation code.) After creating the token, store the token as a String in a variable. 

In addition to our SSO developer documentation mentioned above, also see our [Administrator's Guide](https://community.lithium.com/t5/Single-Sign-On-SSO/About-Single-Sign-On-SSO/ta-p/108917) and our [article about configuration options](https://community.lithium.com/t5/Single-Sign-On-SSO/Configure-SSO-options/ta-p/108915) in Community Admin.

## Authentication utility methods
The SDK includes the following utility method on [`LiSDKManager`](https://lithiumtech.github.io/li-android-sdk-core/lithium/community/android/sdk/manager/LiSDKManager.html) for user authentication:
* `LiSDKManager.getInstance().isUserLoggedIn()` - Check whether the user is logged in

## Authenticate with the Support UI
When using Support UI with the Lithium Registration login flow, a user is taken to the `LiLoginActivity` (`li_login_activity.xml)` where he or she enters a user name and password. Initiate this login flow with the following, passing the Android context to [`initLoginFlow`](https://lithiumtech.github.io/li-android-sdk-core/lithium/community/android/sdk/manager/LiSDKManager.html#initLoginFlow-android.content.Context-):

```
LiSDKManager.getInstance().initLoginFlow(context);
```

To use LithiumSSO to authenticate the user in the background, pass the SSO token generated using the instructions in [Authentication Overview﻿](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview), along wiht the Android context to [`initLoginFlow`](https://lithiumtech.github.io/li-android-sdk-core/lithium/community/android/sdk/manager/LiSDKManager.html#initLoginFlow-android.content.Context-java.lang.String-): 

```
LiSDKManager.getInstance().initLoginFlow(context, ssoToken);
```

## Authenticate with SDK Core
When authenticating with SDK Core, you'll use the `initLoginFlow` methods on `LiAuthManager`. To authenticate and start a login flow with the SDK Core package (i.e. without using the Support UI) use one of the following options: 

For Lithium Registration, use this: 

```
LiClientManager.getInstance().getLiAuthManager().initLoginFlow(this); 
```

For LithiumSSO (or other SSO flows), pass the SSO token generated using the instructions in [Authentication Overview﻿](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) like this: 
```
LiClientManager.getInstance().getLiAuthManager().initLoginFlow(this, ssoToken);
```



The Community Android SDK supports browsing through Lithium Communities irrespective of being a logged-in or an anonymous guest. However, to participate in the community activities like posting a question or blog article, replying to a post, or giving kudos to a post, a user must be a signed-in, registered community member. 

The SDK supports Lithium Registration and LithiumSSO authentication options. After a user authenticates through one of these options and receives the corresponding access keys, the SDK makes calls to the Community REST APIs on behalf of the logged-in user using those keys.  

An anonymous user will receive a 401 error (Unauthorized) if the user attempts to perform an action that he or she does not have permission to do. We show an example of how to check for a 401 error and how to start the login flow when attempting to perform an unauthorized action in our [Tutorial](Tutorials) guide. 

As we've described in [Getting Started with the Community Android SDK](Getting-Started-with-the-Community-Android-SDK), the authentication flow is launched explicitly in your code. You may include it in your initialization code, or trigger the flow at some point after you have initialized the SDK, such as when the user attempts to perform an action like replying to a message or giving a kudo. See [Initializing the SDK](Initializing-the-SDK) for initialization instructions.

* [About authentication options](#about-authentication-options)
* [Authentication utility methods](#authentication-utility-methods)
* [Authentication UI](#authentication-ui)
* [How to authenticate](#how-to-authenticate)

## About authentication options

The Community Android SDK supports the following user authentication options:

* [Lithium Registration](#lithium-registration)
* [LithiumSSO token authentication](#lithiumsso-token-authentication)
* Custom SSO - Contact Lithium Services for custom SSO integrations

### Lithium Registration 

Lithium Registration is the most basic authentication method and is configured in Community Admin.
A Community user creates an account by providing an email, username, and password. Lithium stores all account information. Password management actions such as Forgot Password or Password Reset are done through the platform.

A username, email, and password are required when creating an account, although Lithium Services might have added additional, required registration fields requested by your Community team during launch. You can learn more about Lithium Registration in [Authentication Overview﻿](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) on the Lithium Developer Documentation Portal and [Set registration options](https://community.lithium.com/t5/General-system-setup/Set-registration-options/ta-p/108529) in the [Li Docs Knowledge Base](https://community.lithium.com/t5/Li-Docs/ct-p/communitydoc).

### LithiumSSO token authentication

LithiumSSO uses a token created using the Community API `LithiumSSOClient` class. (See [LithiumSSO token authentication](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=sso) in the Developer Documentation Portal for sample token-generation code.) After creating the token, store the token as a String in a variable. 

In addition to the SSO developer documentation mentioned above, also see [About Single Sign-On](https://community.lithium.com/t5/Single-Sign-On-SSO/About-Single-Sign-On-SSO/ta-p/108917) and [Configure SSO options](https://community.lithium.com/t5/Single-Sign-On-SSO/Configure-SSO-options/ta-p/108915) in the [Li Docs Knowledge Base](https://community.lithium.com/t5/Li-Docs/ct-p/communitydoc).

## Authentication utility methods

The SDK includes the following utility method on [`LiSDKManager`](https://lithiumtech.github.io/lia-sdk-android/lia-core/lithium/community/android/sdk/manager/LiSDKManager.html) for user authentication:

* `LiSDKManager.getInstance().isUserLoggedIn()` - Check whether the user is logged in

## Authentication UI

The Support UI login flow with Lithium Registration takes the user to the `LiLoginActivity` (`li_login_activity.xml)` where he or she enters a username and password. When using SSO with the Support UI, authentication occurs in the background.

## How to authenticate

You initiate the authentication/login flow using one of the `initLoginFlow` methods on `LiSDKManager`. If your community uses SSO, be sure to use a method that takes the SSO token.

When using Firebase Cloud Messaging, you must pass the device token ID used to register that device for notification. Do not pass a device token ID if using any other notification service -- Lithium will simply register the subscription event and your subscription service will handle the notification.

When using Firebase Cloud Messaging, authenticate using one of the following:

* [`initLoginFlow(android.content.Context context, LiDeviceTokenProvider liDeviceTokenProvider)`](https://lithiumtech.github.io/lia-sdk-android/lithium/community/android/sdk/manager/LiSDKManager.html#initLoginFlow-android.content.Context-)
* [`initLoginFlow(android.content.Context context, java.lang.String ssoToken, LiDeviceTokenProvider liDeviceTokenProvider)`](https://lithiumtech.github.io/lia-sdk-android/lithium/community/android/sdk/manager/LiSDKManager.html#initLoginFlow-android.content.Context-)

When using any other subscription notification service, authenticate using one of these:

* [`initLoginFlow(android.content.Context context)`](https://lithiumtech.github.io/lia-sdk-android/lithium/community/android/sdk/manager/LiSDKManager.html#initLoginFlow-android.content.Context-)
* [`initLoginFlow(android.content.Context context, java.lang.String ssoToken)`](https://lithiumtech.github.io/lia-sdk-android/lithium/community/android/sdk/manager/LiSDKManager.html#initLoginFlow-android.content.Context-)

The `lia-core` and `lia-ui` libraries use the same `initLoginFlow` methods.

### Lithium Registration examples
When using Lithium Registration, but not using Firebase for subscription notification, initiate the authentication flow like this:

```
LiSDKManager.getInstance().initLoginFlow(context);
```

When using Lithium Registration along with Firebase for subscription notification, initiate the authentication flow like this. If the device token ID is not passed, the SDK will not register the device for notification.

``` java
    LiSDKManager.getInstance().initLoginFlow(context, new LiDeviceTokenProvider() { 
        @Override 
        public String getDeviceId() { 
            return FirebaseInstanceId.getInstance().getToken(); 
        } 
    }); 
``` 

### LithiumSSO examples

When using LithiumSSO, but not using Firebase for subscription notification, simply pass the SSO token generated using the instructions in [LithiumSSO token authentication](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=sso), along with the Android context  like this: 

```java
LiSDKManager.getInstance().initLoginFlow(context, "<SSO Token>");
```

When using LithiumSSO along with Firebase for subscription notification, initiate the authentication flow like this. If the device token ID is not passed, the SDK will not register the device for notification.

```java
        LiSDKManager.getInstance().initLoginFlow(context, "<SSO_TOKEN>", new LiDeviceTokenProvider() { 
            @Override 
            public String getDeviceId() { 
                return FirebaseInstanceId.getInstance().getToken(); 
            } 
        }); 
``` 
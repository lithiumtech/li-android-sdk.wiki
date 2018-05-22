The Lithium Community Android SDK helps application developers integrate Lithium Community into Android applications, providing support for browsing boards, posting and interacting with messages, managing attachments, sending push notifications, and authenticating users. The library includes [API providers](https://github.com/lithiumtech/lia-sdk-android/wiki/Community-Android-SDK-API-reference) and custom API providers to interact with the Community API.

This page provides information about:

* [The SDK packages](#packages)
* [Compatibility](#compatibility)
* [License information](#license)
* [Our reference app](#reference-app)
* [Documentation and resources](#documentation-and-resources)

The SDK includes 
* [Core Library](https://github.com/lithiumtech/lia-sdk-android/tree/master/lia-core)  
* An optional [Support UI library](https://github.com/lithiumtech/lia-sdk-android/tree/master/lia-ui) 
to add Lithium community experiences to an existing native Android application. This UI provides customer support-focused components, such as browse-based navigation, keyword search, message posting, and message lists (both board-level and subscription-based), supporting Forum and Blog discussion styles. 
An example app integration is shown in 
* [Sample Demo](). 

For advanced integration scenarios, you can use the SDK to interact with the Lithium [Community API v1 & v2](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=docportalhome).

The Lithium Community Android SDK supports Lithium Registration, LithiumSSO, and custom SSO [authentication](https://github.com/lithiumtech/lia-sdk-android/wiki/Authenticating-a-user) implementations. See the Community [Authentication guides](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) on our Developer Documentation Portal for information about authentication options.

## Packages
The Community Android SDK includes both a core SDK library and the optional Support UI components package described above. How you use these libraries will depend on the goals of your application.

All native Lithium Community implementations using the Android SDK must use the `lia-core` library component. This library delivers the basic capabilities of authenticating and interacting with a community while adding support for third-party push notification providers.

The `lia-ui` Support UI component provides a general support experience with self-service components helping users post messages, search for solutions and content, and browse your community. This package provides the fastest path to using Lithium Community within your Android application.

| Modules | Provides |
| ------- | -------- |
| lia-core | Authentication<br>Inialization<br>API Providers<br>Custom API Providers<br>Push Notification Support (Firebase GCM) |
| lia-ui (optional)  | User and Subscriptions activities<br>Message List activity<br>Browse Navigation activity<br>Message View activity<br>Message Post activity<br>Keyword Search and Search Results activity<br>UI Components fragments |

The SDK is written in Java and is designed to bring Lithium Community functionality to your Android applications.

## Compatibility
The Community Android SDK packages are compatible with Android API level 19 (4.4) and above.

We recommend installing the SDK using [Gradle](https://gradle.org/)

## License
Except as otherwise noted, the Community Android SDK and the Lithium Community Reference app are licensed under the Apache 2.0 License.

Copyright 2018 Lithium Technologies

## Reference app
The [Community Android SDK reference application](https://github.com/lithiumtech/lia-sdk-android/tree/master/lia-demo) is a basic implementation of the Community Android SDK. The reference application shows the fastest way to get a Lithium Community backed application running quickly. 

## Documentation and resources

* [Getting Started with the Community Android SDK](https://github.com/lithiumtech/lia-sdk-android/wiki/Getting-Started-with-the-Community-Android-SDK) - provides a quick start for using the li-android-core-sdk package and an introduction to the Support UI components
* [Community Android SDK API reference](https://github.com/lithiumtech/lia-sdk-android/wiki/Community-Android-SDK-API-reference) - provides reference material for our provider and utility methods, and examples for using, customizing, and creating your own providers
* [Initializing the SDK](https://github.com/lithiumtech/lia-sdk-android/wiki/Initializing-the-SDK) - provides initialization examples
* [Authenticating a user](https://github.com/lithiumtech/lia-sdk-android/wiki/Authenticating-a-user) - describes the authentication options supported by the SDK
* [Setting up push notifications](https://github.com/lithiumtech/lia-sdk-android/wiki/Setting-up-push-notifications) - provides instructions for setting up push notifications for your Community integration
* [Tutorials](https://github.com/lithiumtech/lia-sdk-android/wiki/Tutorials) - provides tutorials on working with the API providers
* [li-android-sdk-core Javadoc](https://lithiumtech.github.io/lia-sdk-android/)


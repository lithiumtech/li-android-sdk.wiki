The Lithium Community Android SDK helps application developers integrate Lithium Community into Android applications. The SDK provides support for browsing boards, posting and interacting with messages, managing attachments, sending push notifications, and authenticating users. The library includes [APIs](Community-Android-SDK-API-reference) to interact with Community's APIs.

* [Getting Started](Getting-Started-with-the-Community-Android-SDK)
* [Community Android SDK modules](#community-android-sdk-modules)
* [Compatibility](#compatibility)
* [License information](#license)
* [Documentation and resources](#documentation-and-resources)

# Community Android SDK modules    

The Community Android SDK includes core, UI, and demo modules to support your Community integrations.

| Module | Description |
| ------ | ----------- |
| lia-core | This is the module that all native Lithium Community implementations will use. This library delivers the basic capabilities of authenticating and interacting with a community while adding support for third-party push notification providers. For advanced and/or custom integrations, you can use the SDK to interact with a Lithium community using the [Community API v1](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=commv1) & [Community API v2](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=commv2).<br>**Features**<br><ul><li>Authentication</li><li>Inialization</li><li>API Providers</li><li>Custom API Providers</li><li>Push Notification Support (Firebase GCM)</li></ul> |
| lia-ui (optional)  | This is an optional UI module that provides a general support experience with self-service components helping users post messages, search for solutions and content, and browse your community. This package provides the fastest path to using Lithium Community within your Android application. This UI provides customer support-focused components, including browse-based navigation, keyword search, message posting, and message lists (both board-level and subscription-based) for Forum and Blog discussion styles.<br>**Features**<br><ul><li>User and Subscriptions activities</li><li>Message List activity</li><li>Browse Navigation activity</li><li>Message View activity</li><li>Message Post activity</li><li>Keyword Search and Search Results activity</li><li>UI Component fragments</li></ul>  |
| lia-demo | This module is a sample application to test drive the Community Android SDKs capabilities. | &nbsp; |

The SDK is written in Java and is designed to bring Lithium Community functionality to your Android applications. How you use these modules will depend on the goals of your application.

The Lithium Community Android SDK also supports Lithium Registration, LithiumSSO, and custom SSO [authentication](Authenticating-a-user) implementations. See the Community [Authentication guides](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) on our Developer Documentation Portal for information about authentication options.

# Compatibility

The Community Android SDK packages are compatible with Android API level 19 (4.4) and above. We recommend using the SDK via [Gradle](https://gradle.org/). See [Getting Started](Getting-Started-with-the-Community-Android-SDK#adding-the-sdk-and-dependencies-to-your-project) for more details.

# License

Except where otherwise noted, the Community Android SDK and the Lithium Community Reference app are licensed under the Apache 2.0 License.

Copyright 2018 Lithium Technologies

# Documentation and resources

* [Getting Started with the Community Android SDK](Getting-Started-with-the-Community-Android-SDK) - provides a quick start guide
* [Community Android SDK API reference](Community-Android-SDK-API-reference) - provides reference material for the API, utility methods, and examples for using, customizing, and creating your own APIs
* [Initializing the SDK](Initializing-the-SDK) - provides initialization examples
* [Authenticating a user](Authenticating-a-user) - describes the authentication options supported by the SDK
* [Setting up push notifications](Setting-up-push-notifications) - provides instructions for setting up push notifications for your Community integration
* [Tutorials](Tutorials) - provides tutorials on working with the API providers
* [Javadoc](https://lithiumtech.github.io/lia-sdk-android/)


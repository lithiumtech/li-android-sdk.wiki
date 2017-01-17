The Lithium Community Android SDK helps application developers integrate Lithium Community into Android applications, providing support for browsing boards, posting and interacting with messages, managing attachments, sending push notifications, and authenticating users. The library includes API providers and custom API providers to interact with the Community API.

The SDK includes a UI library to add Lithium community experiences to an existing native Android application. This UI provides customer support-focused components, such as browse-based navigation, keyword search, message posting, and message lists (both board-level and subscription-based), supporting Forum and Blog discussion styles.

For advanced integration scenarios, you can use the SDK to interact with the Lithium [Community API v1 & v2](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=docportalhome).

The Lithium Community Android SDK supports Lithium Registration authentication, LithiumSSO, and custom SSO implementations. See the Community [Authentication guides](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) on our Developer Documentation Portal for information about authentication options.

## Packages
The Community Android SDK includes both a core SDK library and the optional UI components package described above. How you use these libraries will depend on the goals of your application.

All native Lithium Community implementations using the Android SDK must use the `lithium-core-sdk` library. This library delivers the basic capabilities of authenticating and interacting with a community while adding support for third-party push notification providers.

The `lithium-ui-components` package provides a general support experience with self-service components helping users post messages, search for solutions and content, and browse your community. This package provides the fastest path to using Lithium Community within your Android application.

| Package | Provides |
| ------- | -------- |
| lithium-core-sdk | Authentication<br>API Providers<br>Custom API Providers<br>Push Notification Support (Firebase GCM) |
| lithium-ui-components (optional)  | User and Subscriptions activities<br>Message List activity<br>Browse Navigation activity<br>Message View activity<br>Message Post activity<br>Keyword Search and Search Results activity<br>UI Components fragments |

## License
Except as otherwise noted, the Community Android SDK and the Lithium Community Reference app are licensed under the Apache 2.0 License.

Copyright 2017 Lithium Technologies

## Reference app
The Lithium Community Reference Application is a basic implementation of the Community Android SDK. The reference application shows the fastest way to get a Lithium Community backed application running quickly. You can download the reference app from Github.

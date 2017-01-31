The Lithium Community Android SDK supports Lithium Registration and LithiumSSO authentication options.

## Lithium Registration
Lithium Registration is the most basic authentication method. It is configured in Community Admin.

A community user creates an account by providing an email, username and password. All account information is stored by Lithium. Password management actions such as Forgot Password or Password Reset are done through the platform.

User name, email and password are required fields in order to create an account, although Lithium Services might have added registration fields requested by your Community team during launch. You can learn more about Lithium Registration in [Authentication Overview﻿](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=authoverview) on the Lithium Developer Documentation Portal.

As we describe in [Getting Started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK), authorization is included in your app initialization code, and uses the values for your app key (client ID), secret, and community URL as defined in `res/values/strings.xml`.

```xml
<string name="clientId">API App Key Goes Here</string>
<string name="clientSecret">App Secret Goes Here</string>
<string name="communityURL">URL to your Community Goes Here</string>
```

Although the authorization flow is launched upon initialization, the `LiAppCredentials` builder allows you to defer the login flow until the user actually taps the mechanism used to launch the Community in his or her Android device.

To defer the login, use `.setDeferredLogin(true)`. If you pass `false`, the user will be forced into the login flow (using the `LiLoginActivity`) immediately upon initialization regardless of whether they have chosen to go to the Community.

```java
// Create your initialization credentials
try {
    LiAppCredentials liAppCredentials = new LiAppCredentials.Builder()
            .setClientKey(getString(R.string.clientId))
            .setClientSecret(getString(R.string.clientSecret))
            .setCommunityUri(getString(R.string.communityURL))
            .setDeferredLogin(true).build();
    LiSDKManager.init(this, liAppCredentials);
} catch (MalformedURLException | URISyntaxException e) {
    Log.e("lithosphere", e.getMessage());
}
```

### Login UI
The Lithium Registration login flow uses `LiLoginActivity`. 
Layout file: `li_login_activity.xml`

## LithiumSSO token authentication

LithiumSSO uses a token created using the Community API `LithiumSSOClient` class. (See [LithiumSSO token authentication](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=sso) for sample token-generation code.) After creating the token, store the token in a variable. To learn more about Lithium SSO, see our [Administrator's Guide](https://community.lithium.com/t5/Single-Sign-On-SSO/About-Single-Sign-On-SSO/ta-p/108917) and our [article about configuration options](https://community.lithium.com/t5/Single-Sign-On-SSO/Configure-SSO-options/ta-p/108915) in Community Admin.

During SDK initialization, you will pass the token to `LiAppCredentials`.

```java
LiAppCredentials liAppCredentials = new LiAppCredentials.Builder("<SSO_TOKEN>")
```

The builder will use the `clientId`, `clientSecret`, and `communityURL` values defined in `/res/values/strings.xml` to perform authorization for the user to your Community.

With LithiumSSO, `setDeferredLogin` is ignored, as SSO is transparent to the user. `LiLoginActivity` is never launched, even if `.setDeferredLogin(true)` is included in the builder.

```java
// If the community supports SSO authorization, then AppCredentials is built using the SSO token.
try {
    LiAppCredentials liAppCredentials = new LiAppCredentials.Builder("<SSO_TOKEN>")
            .setClientKey(getString(R.string.clientId))
            .setClientSecret(getString(R.string.clientSecret))
            .setCommunityUri(getString(R.string.communityURL))
            .setDeferredLogin(true).build();
    LiSDKManager.init(this, liAppCredentials);
} catch (MalformedURLException | URISyntaxException e) {
    Log.e("lithosphere", e.getMessage());
}
```
No further action is required by the user in order to log into the Community.

In [Getting started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK#get-initialization-credentials), we describe how to create an API app key and secret and other required credentials in Community Admin. We need to pass these credentials during initialization to make the SDK available to your app. Initialization is required to use our core features and our Support UI components.

The SDK includes the following utility method on `LiSDKManager` for initialization:
* `LiSDKManager.isEnvironmentInitialized()` - Check whether the SDK has been initialized

Initialization steps include:
* [Adding your credentials](#adding-your-credentials)
* [Adding initialization code](#adding-initialization-code)
* [Syncing the app with Community](#syncing-the-app-with-community)

# Adding your credentials
Add the client ID, client secret, tenant ID, API proxy hostname, and app display name listed in **Community Admin > System > API Apps** to `/res/values/strings`. Also, add your community URL. These will be used by `LiAppCredentials` when you initialize the SDK.

```xml
<string name="clientId">PLACE YOUR COMMUNITY CLIENT ID HERE</string>
<string name="clientSecret">PLACE YOUR COMMUNITY CLIENT SECRET HERE</string>
<string name="communityURL">PLACE YOUR COMMUNITY URL HERE</string>
<string name="communityTenantId">PLACE COMMUNITY TENANT ID HERE</string>
<string name="apiProxyHostname">PLACE API PROXY HOSTNAME HERE</string>
<string name="apiProxyHostname">PLACE CLIENT APP NAME HERE</string>
```

# Adding initialization code
Every app that uses the Community Android SDK must initialize the SDK using `LiAppCredentials`. 

Here is an example of app initialization. It sets the client ID, secret, Community URL, tenant ID, and API proxy host on the `LiAppCredentials` builder. To initialize the SDK, would use something like the following snippet in the Main Activity or wherever other app dependencies are initialized.

**Note:** If you do not pass the Client App Name during initialization, it defaults to `communityId-sdk`.

```java
try {
    LiAppCredentials liAppCredentials = new LiAppCredentials.Builder()
            .setClientKey(getString(R.string.clientId))
            .setClientSecret(getString(R.string.clientSecret))
            .setCommunityUri(getString(R.string.communityURL))
            .setTenantId(getString(R.string.communityTenantId))
            .setApiProxyHost(getString(R.string.apiProxyHostname))
            .setClientAppName(getString(R.string.clientAppName)
            .build();
    LiSDKManager.init(this, liAppCredentials);
} catch (MalformedURLException | URISyntaxException | IllegalArgumentException e) {
    Log.e(LOG_TAG, "Couldn't initialize Lithium SDK");
}
```

# Syncing the app with Community

At some point after initialization and before making any REST calls (to the Community API?), you’ll need to sync with the Community server using:
 
`LiSDKManager.getInstance().syncWithCommunity(this);`
 
You can do this directly after initialization or in a different part of the app.

**Note:** If you are using a Community Andriod SDK version earlier than  1.2.5, synching with the Community is done as part of initialization and calling `syncWithCommunity()` is not required.
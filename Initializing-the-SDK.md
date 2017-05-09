In [Getting started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK#get-initialization-credentials), we describe how to create an API app key and secret and other required credentials in Community Admin. We need to pass these credentials during initialization to make the SDK available to your app. Initialization is required to use our core features and our Support UI components.

Initialization steps include:

* Adding your credentials
* Adding initialization code

# Adding your credentials
Add the client ID, client secret, tenant ID, and API proxy host name listed in **Community Admin > System > API Apps** to `/res/values/strings`. Also, add your community URL. These will be used by `LiAppCredentials` when you initialize the SDK.

```xml
<string name="clientId">PLACE YOUR COMMUNITY CLIENT ID HERE</string>
<string name="clientSecret">PLACE YOUR COMMUNITY CLIENT SECRET HERE</string>
<string name="communityURL">PLACE YOUR COMMUNITY URL HERE</string>
<string name="communityTenantId">PLACE COMMUNITY TENANT ID HERE</string>
<string name="apiProxyHostname">PLACE API PROXY HOSTNAME HERE</string>
```

# Adding initialization code

Every app that uses the Community Android SDK must initialize the SDK using `LiAppCredentials`. To initialize the SDK, use the following snippet in the Main Activity (or wherever other app dependencies are initialized).

```java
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
} }
```

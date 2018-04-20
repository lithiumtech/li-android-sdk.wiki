In [Getting started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK#get-initialization-credentials), we describe how to create an API app key and secret and other required credentials in Community Admin. We need to pass these credentials during initialization to make the SDK available to your app. Initialization is required to use our core features and our Support UI components.

The SDK includes the following utility method on `LiSDKManager` for initialization:

* `LiSDKManager.isInitialized()` - To check if the the SDK is initialized correctly

Initialization steps include:
* [Adding your credentials](#adding-your-credentials)
* [Adding initialization code](#adding-initialization-code)
* [Syncing the app with Community](#syncing-the-app-with-community)

# Adding your credentials
Add the client ID, client secret, tenant ID, API proxy hostname, and app display name listed in **Community Admin > System > API Apps** to `/res/values/strings`. Also, add your community URL. These will be used by `LiAppCredentials` when you initialize the SDK.

```xml
<string name="clientAppName">CommunityApiAppNameHere</string>
<string name="clientId">CommunityClientIdHere</string>
<string name="clientSecret">SecretKeyHere</string>
<string name="communityTenantId">qwerty</string>
<string name="communityURL">https://your.community.name.here</string>
```

# Adding initialization code
Every app that uses the Community Android SDK must initialize the SDK using `LiAppCredentials`. 

Here is an example of app initialization. To initialize the SDK, would use something like the following snippet in the Main Activity or wherever other app dependencies are initialized.

```java
try {
    LiAppCredentials credentials = new LiAppCredentials(
            getString(R.string.clientAppName),
            getString(R.string.clientId),
            getString(R.string.clientSecret),
            getString(R.string.communityTenantId),
            getString(R.string.communityURL),
            getInstanceId()); // check ahead for more information on `getInstanceId(): String`
    LiSDKManager.initialize(this, credentials);
    LiSDKManager.getInstance().syncWithCommunity(this);
} catch (LiInitializationException e) {
    Log.e(MainApplication.class.getSimpleName(), "Lithium SDK initialization failed.");
    e.printStackTrace();
}
```

#### Regarding `getInstanceId()`

A unique static identifier for this device. Use a GUID or Instance ID which is 'Single App' scoped with 'Install-reset' resettability and persistence. Example: `UUID.randomUUID().toString()` persisted in a Shared Preferences.

```java
String getInstanceId() {
    String instanceId;

    // get it from the shared preference
    SharedPreferences preferences = getSharedPreferences("default", MODE_PRIVATE);
    instanceId = preferences.getString(INSTANCE_ID, null);

    if (TextUtils.isEmpty(instanceId)) { // if it is null
        instanceId = UUID.randomUUID().toString();  // create a new instance id
        preferences.edit().putString(INSTANCE_ID, instanceId).apply(); // save it in shared preferences
    }

    return instanceId;
}
```

# Syncing the app with Community

At some point after initialization and before making any REST calls (to the Community API?), you’ll need to sync with the Community server using:
 
`LiSDKManager.getInstance().syncWithCommunity(this);`
 
You can do this directly after initialization or in a different part of the app.

**Note:** If you are using a Community Andriod SDK version earlier than  1.2.5, synching with the Community is done as part of initialization and calling `syncWithCommunity()` is not required.
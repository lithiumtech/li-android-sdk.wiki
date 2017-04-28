This quick-start guide gets you up and running with the Lithium Community Android SDK. In addition to following this guide, we recommend reviewing the [example app](https://github.com/lithiumtech/li-android-sdk-example) before starting SDK development.

This guide includes the following sections:

* [Requirements](#requirements)
* [Get authentication credentials](#get-authentication-credentials)
* [Add the SDK and dependencies to your project](#add-the-sdk-and-dependencies-to-your-project)
* [Build the Core SDK manually](#build-the-core-sdk-manually)
* [Initialize the SDK](#initialize-the-sdk)
* [Next Steps](#next-steps)

# Requirements
Before starting, this guide assumes you have:

* Access to a Lithium Community instance running version 17.1 or later
* A Community user account with the following permissions granted in Community Admin:  Manage API Apps 
* Android Studio 

# Get authentication credentials

To communicate with a Community instance, your app needs to have a client ID and secret. Your app will pass these credentials to your Lithium Community when you [initialize the SDK](#initialize-the-sdk). You create and manage credentials in **Community Admin > System > API Apps**.

When creating app credentials, you can also configure the following options:

* Supported discussion styles (blog and forum) - for the optional Support UI, limit the messages returned to one of the supported types
* Response limit for lists and threads (default 30 messages) - for the optional Support UI, configure the limit for messages returned in lists
* Push notification provider key - your [Firebase Cloud Messaging (FCM) key](https://firebase.google.com/docs/cloud-messaging)

**Note:** Credentials are environment-specific. We recommend generating credentials for your stage site during development. To point your app at your production community, generate credentials on your production Community instance and change the authentication credentials in `/res/values/strings.xml`, where you store your key and secret. (See [Adding your credentials](#adding-your-credentials) later in this document for details.)

**To generate credentials:**

1. Go to **Community Admin > System > API Apps**.
1. Click **Create Android App**.
1. Enter a **Display Name** for your app.
1. Enter an **Authorization Redirect URL**. 
    This is the redirect URL used for API authentication.For an Android integration, use the reverse of your community URL. For example, if your community URL is lithium.community.com, the Authorization Redirect URL would be com.lithium.community://oauth2callback. 
1. (Optional) By default, UI components for both forums and blogs are included when you create the app. If you want to disable either the Forums or Blogs discussion styles, uncheck the associated **Enabled Discussion Styles** checkbox.  
1. (Optional) If desired, change the default **Response Limit**. The default is 30 per query. Note that this only is reflected in the SDK Components UI. This setting does not affect the API Providers.
1. (Optional) If using a push notification server, select the **Push Notification Adapter** type you are using.
1. (Optional) If using a push notification server, add your **Push Notification Server Key**. 
1. Click **Save**.

Your new app appears in the API Apps tab. Look at the Client ID and Client Secret columns to find your app's credentials. In addition, you'll see a tenant ID and API Proxy host name. You'll use these later when you initialize the SDK. Click **Edit** to edit the app configuration. Click **Delete** to delete your app.

<img src="https://raw.githubusercontent.com/wiki/lithiumtech/li-android-sdk-core/img/columnsInApiAppsTab.png" alt="Client ID, secret, tenant ID, and proxy host name" width="75%" height="75%">

# Add the SDK and dependencies to your project

If you haven't already, clone the `li-android-sdk-core` repository.  

The easiest way to add the Community Android SDK AARs to your project is to pull them from JCenter. Simply add JCenter to your build script, and then add the SDK package as dependencies. Alternatively, you can build and publish the AARs yourself (see steps in the next section).
  
**To add JCenter to the build script:**

In Android Studio, open the `build.gradle` file for your Android project (the is the top-level build file). The file should look similar to this:

```gradle
// Top-level build file where you can add configuration options common to all sub-projects/modules. buildscript { repositories { jcenter() // any other repositories required } dependencies { classpath 'com.android.tools.build:gradle:2.3.1'
 
        // NOTE: Do not place your application dependencies here; they belong
        // in the individual module build.gradle files
        classpath 'com.google.gms:google-services:3.0.0'
    }
}
 
allprojects {
    repositories {
        jcenter()
        // any other repositories required
    }
}
```

## Add the Community Android SDK packages as dependencies

1. In Android Studio, open the `build.gradle` file for your module.
1. Add the following libraries as dependencies:
    * `compile 'lithium.community.android.sdk:li-android-sdk-core:1.0'`
    * `compile 'lithium.community.android.sdk:li-android-sdk-ui:1.0'` (Optional. Only required if you will use the Support UI library.)
1. It should look like this:
    ```gradle
    dependencies {
        compile fileTree(dir: 'libs', include: ['*.jar'])
 
        compile 'lithium.community.android.sdk:li-android-sdk-core:1.0'
        compile 'lithium.community.android.sdk:li-android-sdk-ui:1.0'
        compile 'com.google.firebase:firebase-messaging:10.0.1'
        testCompile 'junit:junit:4.12'
        androidTestCompile 'com.android.support.test.espresso:espresso-core:2.2.2'
        androidTestCompile 'com.android.support.test:runner:0.5'
    }
    ```
1. Continue with [Initialize the SDK](#initialize-the-sdk).
 
# Build the Core SDK manually

These steps are an alternative to pulling the Core SDK and Support UI packages from JCenter. They describe how to build the Core SDK AAR, publish the AAR to the repository, and add required dependencies.

1. Clone the [li-android-sdk-core](https://github.com/lithiumtech/li-android-sdk-core) repository.
1. Open the project in Android Studio.
1. Run the build configuration (click **Run** in Android Studio).
    The core SDK AAR will publish to your local Maven repository (.m2).
1. In the project-level `build.gradle`, instruct Gradle, to look for the AARs in your local Maven repository. 
    Your build script will look like this: 
    ```
    buildscript {
        repositories {
            mavenLocal()
            jcenter()
        }
        dependencies {
            classpath 'com.android.tools.build:gradle:2.2.3'
     
            // NOTE: Do not place your application dependencies here; they belong
            // in the individual module build.gradle files
            classpath 'com.google.gms:google-services:3.0.0'
        }
    }
     
    allprojects {
        repositories {
            mavenLocal()
            jcenter()
        }
    }
     
    task clean(type: Delete) {
        delete rootProject.buildDir
    }
    ```
1. Open the `build.gradle` file for your module, and be sure that it contains the following task:
        ```
        uploadArchives {
            repositories {
                mavenDeployer {
                    repository(url: mavenLocal().url)
                }
            }
        }
        ```
1. Add the following dependencies to your module-level `build.gradle`:
    * compile 'lithium.community.android.sdk:li-android-sdk-core:1.0'
    * compile 'lithium.community.android.sdk:li-android-sdk-ui:1.0' (Optional. Only required if you will use the Support UI library.)
1. Open a terminal and run this task to publish the AARs into the repository: `./gradlew clean assembleRelease uploadArchives`
1. Continue with the steps in [Initialize the SDK](#initialize-the-sdk).

# Initialize the SDK
Earlier, we generated an API app key and secret in Community Admin. We need to pass these credentials to make the SDK available to your app. This is required to use our core features and our Support UI components.

Initialization steps include:
* [Adding your credentials](#adding-your-credentials)
* [Adding initialization code](#adding-initialization-code)

## Adding your credentials
Add the client ID, client secret, tenant ID, and API proxy host name listed in **Community Admin > System > API Apps** to `/res/values/strings`. Also, add your community URL. These will be used by `LiAppCredentials` when you [initialize the SDK](#initialize-the-sdk).

```xml
<string name="clientId">PLACE YOUR COMMUNITY CLIENT ID HERE</string>
<string name="clientSecret">PLACE YOUR COMMUNITY CLIENT SECRET HERE</string>
<string name="communityURL">PLACE YOUR COMMUNITY URL HERE</string>
<string name="communityTenantId">PLACE COMMUNITY TENANT ID HERE</string>
<string name="apiProxyHostname">PLACE API PROXY HOSTNAME HERE</string>
```

## Adding initialization code
Every app that uses the Community Android SDK must initialize the SDK using `LiAppCredentials`. To initialize the SDK, use the following snippet in the Main Activity (or wherever other app dependencies are initialized). 

This example shows initialization for communities using Lithium Registration (our basic username/password authentication method). See [Authentication with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Authentication-with-the-Community-Android-SDK) for more details.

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

# Start your project
Click **Run** to build your project.

# Next Steps
At this point, you're up and running with the Community Android SDK. From here we recommend:

* Checking out our [example app](https://github.com/lithiumtech/li-android-sdk-example) to see the SDK and our Support UI in action 
* Reading about our Core SDK and Support UI features:
    * [Setting up push notifications](https://github.com/lithiumtech/li-android-sdk-core/wiki/Connecting-Firebase-Cloud-Messaging)
    * [Community Android SDK UI Components](https://github.com/lithiumtech/li-android-sdk-ui/wiki/Community-Android-SDK-UI-components)
    * [Community Android SDK API providers](https://github.com/lithiumtech/li-android-sdk-core/wiki/Community-Android-SDK-API-providers)

These documents provide an overview of our UI and customization framework. Also, see the [li-android-sdk-core Javadoc](https://lithiumtech.github.io/li-android-sdk-core/) and [li-android-sdk-ui Javadoc](https://lithiumtech.github.io/li-android-sdk-ui/) packages for implementation details.

This quick-start guide gets you up and running with the Lithium Community Android SDK. In addition to following this guide, we recommend reviewing the [example app](https://github.com/lithiumtech/li-android-sdk-example) before starting SDK development.

This guide includes the following sections:

* [Prerequisites](#prerequisites)
* [Getting app credentials](#getting-app-credentials)
* [Adding the SDK and dependencies to your project](#adding-the-sdk-and-dependencies-to-your-project)
* [Building the Core SDK manually](#building-the-core-sdk-manually)
* [Initializing the SDK](#initializing-the-sdk)
* [Next Steps](#next-steps)

# Prerequisites
Before starting, this guide assumes you have:

* Access to a Lithium Community instance running version 18.4 or later
* A Community user account with the following permissions granted in Community Admin:  
    * Manage API Apps
* Android Studio 

# Getting app credentials

To communicate with a Community instance, your app needs to have a client ID and secret. Your app will pass these credentials to your Lithium Community when you [initialize the SDK](#initializing-the-sdk), along with a few other details including your Community URL, your Community tenant ID, and your API proxy host name. You create and manage credentials in **Community Admin > System > API Apps**.

When creating app credentials in Community Admin, you can also configure:

* Which discussion styles to support when using the Community Android SDK Support UI 
* The response limit for messages returned by LiQL queries used with the Support UI components
* Your notification provider and provider key, if using [Firebase Cloud Messaging (FCM)](https://firebase.google.com/docs/cloud-messaging)

**Important:** Credentials are environment-specific. We recommend generating app credentials in your stage site during development. To point your app at your production community, generate new credentials on your production Community instance, and then change the app credentials in `/res/values/strings.xml`, where credentials are stored. (See [Initializing the SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Initializing-the-SDK) for complete instructions.)

**To generate app credentials:**

1. Go to **Community Admin > System > API Apps**.
2. Click **Create Android App**.
3. Enter a **Display Name** for your app.
4. Enter an **Authorization Redirect URL**. 

    This is the redirect URL used for API authentication.For an Android integration, use the reverse of your community URL, appended with ://oauth2callback".  For example, if your community URL is lithium.community.com, the Authorization Redirect URL would be com.lithium.community://oauth2callback. 

1. (Optional) By default, Support UI components for both forums and blogs are added when you create the app. If you want to disable either the Forum or Blog discussion styles, uncheck the associated **Enabled Discussion Styles** checkbox.  
2. (Optional) If desired, change the default **Response Limit** of items returned from LiQL queries sent by Support UI components. The default is 30 per query. Note that this limit only is reflected in the Support UI components. This setting does not affect our [API Providers](https://github.com/lithiumtech/li-android-sdk-core/wiki/Community-Android-SDK-API-reference).
3. (Optional) If using Firebase Cloud Messaging, select the **Push Notification Adapter** type you are using.
4. (Optional) If using Firebase Cloud Messaging, add your **Push Notification Server Key**. 
5. Click **Save**.

Your new app appears in the API Apps tab. Your credentials, tenant ID, API proxy host, and Community URL are listed next to the app entry. Click **Edit** to edit the app configuration. Click **Delete** to delete your app.

<img src="https://raw.githubusercontent.com/wiki/lithiumtech/li-android-sdk-core/img/columnsInApiAppsTab.png" alt="Client ID, secret, tenant ID, and proxy host name" width="75%" height="75%">

# Adding the SDK and dependencies to your project

If you haven't already, clone the `li-android-sdk-core` repository.  

The easiest way to add the Community Android SDK AARs to your project is to pull them from JCenter. Simply add JCenter to your build script, and then add the SDK package as a dependency. Alternatively, you can build and publish the AARs yourself. (We provide steps for this in the next section).
  
**To add JCenter to the build script:**

In Android Studio, open the `build.gradle` file for your Android project (the is the top-level build file). The file should look similar to this:

```gradle
// Top-level build file where you can add configuration options common to all sub-projects/modules. 
buildscript { 
    repositories { 
        jcenter() 
        maven {
            url 'https://maven.google.com/'
            name 'Google'
        }
        // any other repositories required
    } 
    dependencies { 
        classpath 'com.android.tools.build:gradle:2.3.3'
        // NOTE: Do not place your application dependencies here; they belong
        // in the individual module build.gradle files
        classpath 'com.google.gms:google-services:3.2.0'
    }
}
 
allprojects {
    repositories {
        jcenter()
        maven {
            url 'https://maven.google.com/'
            name 'Google'
        }
        // any other repositories required
    }
}
```

## Add the Community Android SDK packages as dependencies

In Android Studio, open the `build.gradle` file for your module.

Add the following libraries as dependencies:
    * `compile 'lithium.community.android.sdk:li-android-sdk-core:1.3.0'`
    * `compile 'lithium.community.android.sdk:li-android-sdk-ui:1.3.0'` (Optional. Only required if you will use the Support UI library.)

The entry should look like this:
    ```gradle
    dependencies {
        compile fileTree(dir: 'libs', include: ['*.jar'])
 
        compile 'lithium.community.android.sdk:li-android-sdk-core:1.3.0' // add core SDK
        compile 'lithium.community.android.sdk:li-android-sdk-ui:1.3.0' // add UI SDK
        testCompile 'junit:junit:4.12'
        androidTestCompile 'com.android.support.test.espresso:espresso-core:2.2.2'
        androidTestCompile 'com.android.support.test:runner:0.5'
    }
    ```

Continue with [Initializing the SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Initializing-the-SDK).
 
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
1. Continue with the steps in [Initializing the SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Initializing-the-SDK).

# Initializing the SDK
In [Getting app credentials](#getting-app-credentials), we generated a client ID and secret in Community Admin. We need to pass these credentials during app initialization to make the SDK available to your app. This is required to use our core features and our Support UI components.

Initialization steps include:
* Adding your credentials
* Adding initialization code

We describe these steps in [Initializing the SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Initializing-the-SDK). Follow the instructions there, and then return to this guide.

# Start your project
Click **Run** to build your project.

# Next Steps
At this point, you're up and running with the Community Android SDK. From here we recommend:

* Checking out our [example app](https://github.com/lithiumtech/li-android-sdk-example) to see the SDK and our Support UI in action 
* Reading about our Core SDK and Support UI features:
    * [Setting up push notifications](https://github.com/lithiumtech/li-android-sdk-core/wiki/Connecting-Firebase-Cloud-Messaging)
    * [Community Android SDK UI Components](https://github.com/lithiumtech/li-android-sdk-ui/wiki/Community-Android-SDK-UI-components)
    * [Community Android SDK API providers](https://github.com/lithiumtech/li-android-sdk-core/wiki/Community-Android-SDK-API-reference)

These documents provide an overview of our UI and customization framework. Also, see the [li-android-sdk-core Javadoc](https://lithiumtech.github.io/li-android-sdk-core/) and [li-android-sdk-ui Javadoc](https://lithiumtech.github.io/li-android-sdk-ui/) packages for implementation details.

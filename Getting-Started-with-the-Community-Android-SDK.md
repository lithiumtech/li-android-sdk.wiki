This guide gets you up and running with a Community integration using the Lithium Community Android SDK. The first sections are required for all Community Android SDK integrations. We provide an optional section for getting started with our out-of-the-box SDK UI components.

This guide includes the following sections:

* [Requirements](#requirements)
* [Get authorization credentials (Required)](#get-authorization-credentials)
* [Create an Android Project (Required)](#create-an-android-project)
* [Add the SDK to your project (Required)](#add-the-sdk-to-your-project)
* [Add dependencies (Required)](#add-dependencies)
* [Initialize the SDK (Required)](#initialize-the-sdk)
* [Get started with the SDK UI components](#get-started-with-the-sdk-ui-components)
* [Next Steps](next-steps)

## Requirements
Before starting, this guide assumes you have:

* Access to a Lithium Community instance running version 17.1 or later
* A Community user account with the **Manage API Apps** permission granted
* Android Studio

## Get authorization credentials

**(Required)** To communicate with a Community instance, your app needs to have an App key and secret. Your app will pass these credentials to your Lithium Community when you initialize the SDK. You create and manage credentials in **Community Admin > System > API Apps**.

When creating app credentials, you can also configure the following options:

* Supported discussion styles (blog and forum) - for the optional Support UI, limit the messages returned to one of the supported types
* Response limit for lists and threads (default 30 messages) - for the optional Support UI, configure the limit for messages returned in lists
* Push notification provider key - your [Firebase Google Cloud Messaging (GCM) key](https://firebase.google.com/docs/cloud-messaging)

**Note:** Credentials are environment-specific. We recommend generating credentials for your stage site during development. To point your app at your production community, generate credentials on your production Community instance and change the authorization credentials in `/res/values/strings.xml`, where you store your key and secret. (See [Adding your credentials](#adding-your-credentials) later in this document for details.)

**To generate credentials:**

1. Go to **Community Admin > System > API Apps**.
1. Click **Create**.
1. Enter a **Display Name** for your app.
1. Enter an **Authorization Redirect URL**.<br>
**Note:** This field is generally used when registering a new Community app (as opposed to a Community Android integration). At the time of Beta release, this field is required even when registering or editing a Community Android SDK app. This is a bug that will be addressed in an upcoming release.
1. In the **App Type** drop-down menu, select Android.
1. Select the **Options** check box to open additional, optional settings.
1. (Optional) If desired, choose whether to exclude blogs or forums from the Support UI components library. To exclude a discussion style, leave the associated **Discussion Styles** checkbox unselected. To include the discussion style, select the checkbox. By default, Support UI components for both forums and blogs are included when you create the app.
1. (Optional) If desired, change the default **Response Limit**. The default is 30 per query. Note that this only applies to queries used by the Support UI components. This setting does not affect the API Providers.
1. (Optional) Add your **Push Notification Server Key** if using Firebase Cloud Messaging Server (Firebase GCM).
1. Click **Save**.
Your new app appears in the API Apps tab. Look at the **App Secret** and **API App Key** columns to find your app's credentials.

<img src="https://s3-us-west-2.amazonaws.com/lithium-android-sdk/docs/img/apiAppsTabClientIdSecret.png" alt="App key and secret" width="75%" height="75%">

Click **Edit** to edit the app configuration. Click **Delete** to delete your app.

## Create an Android project

**(Required)** Open Android Studio and create a new Android project.

For simplicity, we're going to create a no-frills app for Phone and Tablet devices. Choose to add an **Empty Activity**. Name your project whatever you like and ensure that you set Minimum SDK to API 19: Android 4.4 (Kit Kat).

## Add the SDK to your project
**(Required)** Download and unpack the SDK resources to your computer.

The package contains two Android Archive (AAR) files:
* li-android-sdk-core-1.0.aar - Our core Community Android SDK building blocks
* li-androind-sdk-ui-1.0aar - Our out-of-the-box Support UI activities and fragments

Add these AAR files in the `/apps/libs` folder for the application in your local file system.

Next, verify that they have been added to your project in Android Studio.

* Switch from Android view into Project view.

<img src="https://s3-us-west-2.amazonaws.com/lithium-android-sdk/docs/img/confirmLibsPlacement.png" alt="Android Project View" width="30%" height="30%">

* Open the `libs` folder.

<img src="https://s3-us-west-2.amazonaws.com/lithium-android-sdk/docs/img/libsDirAndroidStudio.png" alt="Verify that the SDK appears in your project" width="30%" height="30%">

## Add dependencies
**(Required)** We need to add the SDK AARs as well as third-party tools as dependencies for the project.

In Android Studio, switch back to **Android View**.

Under **Gradle Scripts**, open the `build.gradle` for your project. It will be named something like `build.gradle (Project: MyApplication)`.

Add the following line in `allprojects` section of `build.gradle`.

```gradle
flatDir {
  dirs 'libs'
}
```
It should look like this:

```gradle
allprojects {
   repositories {
      jcenter()
      flatDir {
        dirs 'libs'
      }
   }
}
```
Next, we tell the app to compile these dependencies.

Open the `build.gradle` file for the module. It will be named something like `build.gradle (Module.app)`.

Add the following to the `dependencies` section:

```gradle
//lithium-sdk libraries
compile(name:'li-core-sdk-1.0', ext:'aar')
compile(name:'li-sdk-ui-components-1.0', ext:'aar')
//Third party depedencies required for
compile 'com.android.support:customtabs:25.1.0'
compile 'com.squareup.okhttp3:okhttp:3.5.0'
compile 'com.android.support:appcompat-v7:25.1.0'
compile 'com.android.support:design:25.1.0'
compile 'com.android.support:support-v4:25.1.0'
compile 'com.android.support:recyclerview-v7:25.1.0'
compile 'com.google.code.gson:gson:2.8.0'
compile 'com.squareup.picasso:picasso:2.5.2'
```
It should look like this:

```gradle
dependencies {
    compile fileTree(include: ['*.jar'], dir: 'libs')
    androidTestCompile('com.android.support.test.espresso:espresso-core:2.2.2', {
        exclude group: 'com.android.support', module: 'support-annotations'
    })
    compile 'com.android.support:appcompat-v7:25.0.1'
    testCompile 'junit:junit:4.12'
    //lithium-sdk libraries
    compile(name:'li-android-sdk-core-1.0', ext:'aar')
    compile(name:'li-android-sdk-ui-1.0', ext:'aar')
    //Third party depedencies required for
    compile 'com.android.support:customtabs:25.1.0'
    compile 'com.squareup.okhttp3:okhttp:3.5.0'
    compile 'com.android.support:appcompat-v7:25.1.0'
    compile 'com.android.support:design:25.1.0'
    compile 'com.android.support:support-v4:25.1.0'
    compile 'com.android.support:recyclerview-v7:25.1.0'
    compile 'com.google.code.gson:gson:2.8.0'
    compile 'com.squareup.picasso:picasso:2.5.2'
}
```

## Initialize the SDK
**(Required)** Earlier, we generated an API app key and secret in Community Admin. We need to pass these credentials to make the SDK available to your app. This is required in order to use our core features and our Support UI components.

Initialization steps include:
* [Adding your credentials](#adding-your-credentials)
* [Adding initialization code](#adding-initialization-code)

### Adding your credentials
Take the API App Key and App Secret you generated in Community Admin and add them to `/res/values/strings.xml`. These will be used by `LiAppCredentials` when you initialize the SDK.

```xml
<string name="clientId">API App Key Goes Here</string>
<string name="clientSecret">App Secret Goes Here</string>
<string name="communityURL">URL to your Community Goes Here</string>
```
### Adding initialization code
Every app that uses the Community Android SDK must initialize the SDK using `LiAppCredentials`. To initialize the SDK, add one of the following snippets in the Main Activity (or wherever other app dependencies are initialized). The snippets differ depending on the authentication option implemented for your community.

#### Initialization snippet for communities using Lithium Registration
This example shows initialization for communities using [Lithium Registration](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=sessionauth) (our basic username/password authentication method).

```java
// Create your intialization credentials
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

#### Initialization snippet for SSO-enabled communities
This example shows how to pass a LithiumSSO token to `LiAppCredentials` constructor when initializing the core SDK. [LithiumSSO token authentication](https://community.lithium.com/t5/Developer-Documentation/bd-p/dev-doc-portal?section=sso) describes how to create the token and provides sample token-generation code.

After initialization, the SDK attempts to sign in the current user with the SSO token provided.

To learn more about Lithium SSO, see our [Administrator's Guide](https://community.lithium.com/t5/Single-Sign-On-SSO/About-Single-Sign-On-SSO/ta-p/108917) and our [article about configuration options](https://community.lithium.com/t5/Single-Sign-On-SSO/Configure-SSO-options/ta-p/108915) in Community Admin.

```java
// If the community supports SSO authorization, then `AppCredentials` is built using the SSO token.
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

## Get started with the SDK UI components
**(Optional)**

**Important:** In order to customize the components in `li-android-sdk-ui`, you must define certain style attributes as described in [Add required elements to your theme](#add-required-elements-to-your-theme).

This section of the guide shows an example of how to start our Support UI. We'll show you how to add code to start the Support UI flow and add required elements to your theme needed by the default UI.

This walkthrough creates a button to launch our UI.

We're going to build our credentials and perform initialization when the user taps a "Help and Support" button on our `MainActivity` (the app's Home page). The button will take the user to the `LiSupportHomeActivity` provided in the `li-android-sdk-ui` package.

**Note:**The following steps assume you've completed the steps shown previously in [Initialize the SDK](#initialize-the-sdk).

### Launch the UI
This example illustrates how to launch the UI, including:

* Drawing the MainActivity
* Creating a button in the UI to trigger `LiSupportHomeActivity.class`
* Creating and executing an intent to invoke `LiSupportHomeActivity.class`
* Building initialization credentials and initialize the app

**Note:** The initialization we show here uses Lithium Registration.

```java
public class MainActivity extends AppCompatActivity {

    // Create the intent for the LiSupportHomeActivity.
    // This is the activity to render when the user taps the Help and Support button on the MainActivity.
    // Build the intent for LiSupportHomeActivity.class
    private void startHelpAndSupport() {
        Intent i = new Intent(this, LiSupportHomeActivity.class);
        this.startActivity(i);
    }

    // Draw MainActivity.
    // A Help and Support button in the layout that takes the user to LiSupportHomeActivity.
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        // Create a Help and Support button
        Button help_and_support = (Button) findViewById(R.id.help_and_support);
        help_and_support.setOnClickListener(new View.OnClickListener() {

            // Execute the intent
            // Make a callback to invoke the LiSupportHomeActivity when the user touches the button.
            // App initialization called here. Note that credentials are built differently when using SSO.
            @Override
            public void onClick(View view) {
                startHelpAndSupport();
            }
        });

        // Create the intialization credentials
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
    }
}
```

### Add UI Elements
The `onCreate` we created in `MainActivity.java` creates a `help_and_support` button, but we need to define that button in the UI.

First, we'll create a text string for the button title.

Open `res/values/strings.xml` and add this:

```xml
<string name="help_and_support_button_text">Help and Support</string>
```

Now, we'll add the button to the layout used with `MainActivity`. Open `/res/layout/activity_main.xml`.

Replace the default TextView element with the following Button element:

```xml
<!-- Button to go to Help & Support page (LiSupportHomeActivity) -->
<Button
    android:layout_width="wrap_content"
    android:layout_height="wrap_content"
    android:id="@+id/help_and_support"
    android:text="@string/help_and_support_button_text"/>
```

### Add required elements to your theme
In order to customize and theme the Community Android SDK UI, you *must* define these style attributes in the app's `style.xml`.

Add the following to `/res/values/styles.xml`:

```xml
<resources>

    <!-- Base application theme. Creates the base theme. Used by SDK UI and Core-->
    <style name="AppTheme" parent="Theme.AppCompat.Light.DarkActionBar">
        <!-- Customize your theme here. -->
        <item name="colorPrimary">@color/colorPrimary</item>
        <item name="colorPrimaryDark">@color/colorPrimaryDark</item>
        <item name="colorAccent">@color/colorAccent</item>

        <!--Attributes used by the core SDK-->
        <item name="li_theme_loginTabCloseIcon">@android:drawable/ic_delete</item>
        <item name="li_theme_popupOverlay">@style/AppTheme.PopupOverlay</item>
        <item name="li_theme_appBarOverlay">@style/AppTheme.AppBarOverlay</item>

        <!--Attributes for the Support UI components-->
        <item name="li_theme_articleConversationStyleIcon">@drawable/ic_forum_black</item>
        <item name="li_theme_articleDoneIcon">@drawable/ic_done_black</item>
        <item name="li_theme_articlePinnedIcon">@drawable/ic_thumb_tack</item>
        <item name="li_theme_askQuestBubbleIcon">@drawable/ic_chat_bubble_black_24dp</item>
        <item name="li_theme_uploadPhotoIcon">@android:drawable/ic_menu_camera</item>
        <item name="li_theme_shareMessageIcon">@android:drawable/ic_menu_share</item>
        <item name="li_theme_browseListCategoryIcon">@drawable/ic_folder_black</item>
        <item name="li_theme_browseListBoardIcon">@drawable/ic_forum_black</item>
        <item name="li_theme_browseHeaderArrow">@drawable/ic_keyboard_arrow_right_black</item>
        <item name="li_theme_messageKudoBtnIcon">@drawable/ic_thumb_up_black</item>
        <item name="li_theme_messageReplyBtnIcon">@drawable/ic_reply_black</item>
        <item name="li_theme_messageAcceptBtnIcon">@drawable/ic_done_black</item>
        <item name="li_theme_newReplyTxtColor">@color/li_theme_newReplyTxtColor</item>
        <item name="li_theme_newReplyTxtSize">@dimen/li_theme_articleList_newReplyFontSize</item>
        <item name="li_theme_messageUserAvatarIcon">@drawable/ic_person_black</item>
        <item name="li_theme_askQSelectedImageRemoveIcon">@drawable/ic_remove_circle_black</item>
        <item name="li_theme_messageUnAcceptBtnIcon">@drawable/ic_clear_black</item>
        <item name="li_theme_askQPostQuestionBtn">@drawable/ic_send_white</item>
        <item name="li_theme_askQuestSelectedBoardColor">@color/li_theme_askQuestSelectedBoardColor</item>
        <item name="li_theme_errorLoginBtnTextColor">@color/li_theme_errorLoginBtnTextColor</item>
        <item name="li_theme_articleListPinnedTxtColor">@color/li_theme_articleListPinnedTxtColor</item>
        <item name="li_theme_articleListResolvedTxtColor">@color/li_theme_articleListResolvedTxtColor</item>
        <item name="li_theme_articleListDetailsTxtSize">11sp</item>
        <item name="li_theme_background">@android:color/secondary_text_dark</item>
    </style>

    <!-- Do not use the default Android Action Bar or Default title -->
    <style name="AppTheme.NoActionBar">
        <item name="windowActionBar">false</item>
        <item name="windowNoTitle">true</item>
    </style>

    <!--  -->
    <style name="AppTheme.PopupOverlay" parent="ThemeOverlay.AppCompat.Light" />

    <style name="AppTheme.AppBarOverlay" parent="ThemeOverlay.AppCompat.Dark.ActionBar" />

</resources>
```

At this point, you can build and run your app.

The Help and Support button on screen launches a flow to browse the community, post messages, search for content, and view your activity.

## Next Steps
At this point, you're up and running with the Community Android SDK. From here we recommend reading:

* [Community Android SDK UI Components](https://github.com/lithiumtech/li-android-sdk-ui/wiki/Community-Android-SDK-UI-components)
* [Community Android SDK API providers](https://github.com/lithiumtech/li-android-sdk-core/wiki/Community-Android-SDK-API-providers)

These documents provide an overview of our UI and customization framework. Also, see the Javadoc for the `li-android-sdk-core` and `li-android-sdk-ui` packages for implementation details.

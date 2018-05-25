The `li-android-sdk-ui` package (the Support UI) is an optional UI library that includes a support-focused Community workflow. It includes a set of activities and fragments supporting message lists, message posting, community browsing and navigation, and keyword search.

The Support UI components package requires the [`li-android-sdk-core`](https://github.com/lithiumtech/li-android-sdk-core) library, and is compatible with Android Level 19 (4.4) and above.

See [Community Android SDK UI components](https://github.com/lithiumtech/android-sdk-ui-components/wiki/Community-Android-SDK-UI-components) for descriptions of our activities and fragments.

Find Javadoc [here](https://lithiumtech.github.io/li-android-sdk-ui/).

# Get the Support UI package

If you have not already done so, clone the `li-android-sdk-ui package`. Follow the instructions for adding the SDK project and dependencies in [Getting Started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK#add-the-sdk-and-dependencies-to-your-project). If you choose to build the AARs yourself instead of pulling them from JCenter – as described in the guide – add the following as dependencies, required by the Support UI, in the `build.gradle` file for your module:

* compile 'com.android.support:customtabs:25.1.0'
* compile 'com.squareup.picasso:picasso:2.5.2'

# Getting Started with the Support UI

The following example shows how to start our Support UI. It is similar to what you'll see in our [example app](https://github.com/lithiumtech/li-android-sdk-example). We recommend reviewing our example app before starting SDK development.

The code in this example creates a button to start the Support UI flow. We also show you where to add required elements to your theme needed by the Support UI. We'll build our credentials and perform initialization when the user taps a "Help and Support" button on our `MainActivity` (the app's Home page). The button will take the user to the `LiSupportHomeActivity` provided in the Support UI library.

**Note:** The following steps assume that you have generated your OAuth credentials in Community Admin and that the SDK has been initialized. See [Getting Started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK) for instructions. 

# Launch the UI 

The following code shows how to launch the UI, including:

* Drawing the `MainActivity`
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
             LiAppCredentials liAppCredentials = new LiAppCredentials.Builder()
                 .setClientKey(getString(R.string.clientId))
                 .setClientSecret(getString(R.string.clientSecret))
                 .setCommunityUri(getString(R.string.communityURL))
                 .setTenantId(getString(R.string.communityTenantId))
                 .setApiProxyHost(getString(R.string.apiProxyHostname)).build();
                 LiSDKManager.init(this, liAppCredentials);
        } catch (MalformedURLException | URISyntaxException e) {
            Log.e("lithosphere", e.getMessage());
        }
    }
}
```

# Add UI Elements 
The `onCreate` we created in `MainActivity.java` creates a `help_and_support` button, but we need to define that button in the UI.

First, we'll create a text string for the button title. Open `res/values/strings.xml` and add this:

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

## Add required elements to your theme

In order to customize and theme the Support UI, you must define these style attributes in the app's `style.xml`. 
Add the following to `/res/values/styles.xml`:

```xml
<resources>
 
    <!-- Base application theme. Creates the base theme. Used by SDK UI and Core-->
    <style name="AppTheme" parent="Theme.AppCompat.Light.DarkActionBar">
        <!-- Customize your theme here. -->
        <item name="colorPrimary">@color/colorPrimary</item>
        <item name="colorPrimaryDark">@color/colorPrimaryDark</item>
        <item name="colorAccent">@color/colorAccent</item>
 
        <!--Attributes for Lithium CoreSDK-->
        <item name="li_theme_popupOverlay">@style/AppTheme.PopupOverlay</item>
        <item name="li_theme_appBarOverlay">@style/AppTheme.AppBarOverlay</item>
 
        <!--Attributes for Lithium SDK UI Components-->
        <item name="li_theme_articleConversationStyleIcon">@drawable/ic_forum_black</item>
        <item name="li_theme_articleDoneIcon">@drawable/ic_done_black</item>
        <item name="li_theme_articlePinnedIcon">@drawable/ic_thumb_tack</item>
        <item name="li_theme_askQuestBubbleIcon">@drawable/ic_chat_bubble_black</item>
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
        <item name="li_theme_articleListDetailsTxtSize">@dimen/li_theme_articleListDetailsTxtSize</item>
        <item name="li_theme_background">@android:color/secondary_text_dark</item>
        <item name="li_theme_backbutton">@drawable/ic_arrow_back_black</item>
        <item name="li_theme_search_text_hint_color">@color/text_hint_color</item>
        <item name="li_theme_search_text_color">@android:color/white</item>   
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

# Next Steps
See [Community Android SDK UI components](https://github.com/lithiumtech/android-sdk-ui-components/wiki/Community-Android-SDK-UI-components) for descriptions of our activities and fragments.


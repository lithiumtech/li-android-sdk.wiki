The Lithium Community Android SDK supports Firebase Cloud Messaging (FCM) for push notifications. 

This guide assumes:

* You already have a Firebase project for your native Android application
* You have connected the Firebase Console to Play Store Console
* You have contacted Lithium via [asdkonboarding@lithium.com](mailto:asdkonboarding@lithium.com) to request enabling push notifications in your community configuration
* You have created an Android API App in Community Admin (See [Getting Started with the Community Android SDK](Getting-Started-with-the-Community-Android-SDK#getting-app-credentials))

This guide includes the following: 

* [Requesting push notification configuration](#requesting-push-notification-configuration)
* [Linking Firebase to Lithium Community](#linking-firebase-to-lithium-community)
* [Registering your native app with Community](#registering-your-native-app-with-community)
* [Customizing the notification layout](#customizing-the-notification-layout) 

### Requesting push notification configuration

To enable push notifications on your community, Lithium executes certain configuration tasks. Before continuing with this guide please send an email to [asdkonboarding@lithium.com](mailto:asdkonboarding@lithium.com) to enable push notification. This is a one-time step.

### Linking Firebase to Lithium Community

This section describes how to create the bridge between Firebase and your Community application so that Firebase directs notifications from Community to your native app. You'll need to generate a server key in Firebase, and add that server key to Community Admin.

**To generate the key:**

1. In the Firebase console, go to **Settings > Cloud Messaging** for your app.
1. Look for the **Server Key**.<br>
    <img src="https://s3-us-west-2.amazonaws.com/lithium-android-sdk/docs/img/firebaseConsoleLegacyServerKey.png" alt="Legacy Server Key Field" width="75%" height="75%"><br>
1. Log into Community and open **Community Admin > System > API Apps**.
1. Click **Edit** to edit your app configuration (or click **Create** if you have not yet set up your app in Community Admin).
1. In the **Push Notification Server Key** field, enter the server key from the Firebase Console.
    <img src="https://s3-us-west-2.amazonaws.com/lithium-android-sdk/docs/img/pushNotificaionFieldCommAdmin.png" alt="Push Notification Server Key Field" width="55%" height="55%">  
1. Click **Save**.
    Firebase push notifications are now enabled for your Community integration.

### Registering your native app with Community

You must register your native app (using a Firebase refresh token) with Community in order for Community notifications to be delivered. To do this, create an Android Service that extends [FirebaseInstanceIdService](https://firebase.google.com/docs/reference/android/com/google/firebase/iid/FirebaseInstanceIdService) to receive token refresh events.

The Firebase application will call [getToken()](https://firebase.google.com/docs/reference/android/com/google/firebase/iid/FirebaseInstanceIdService.html#onTokenRefresh()) and the new device token should be registered with the Community. You can see an example of this service (LiFirebaseInstanceIdService) in the [demo application](https://github.com/lithiumtech/lia-sdk-android/blob/master/lia-demo/src/main/java/com/lithium/community/android/example/services/LiFirebaseInstanceIdService.java).

```java 
public class LiaFirebaseInstanceIdService extends FirebaseInstanceIdService {
    @Override
    public void onTokenRefresh() { // Called by the firebase application
        // If you want to send messages to this application instance or
        // manage this apps subscriptions on the community, send the
        // Instance ID token to the app server.
        registerWithCommunity();
    }

    /**
     * Persist token to LIAs Notification service.
     */
    private void registerWithCommunity() {
        String token = FirebaseInstanceId.getInstance().getToken();
        try {
            new LiNotificationProviderImpl().onIdRefresh(token, this);
        } catch (LiRestResponseException e) {
            Log.e("LiSDK", "Could not save deviceid to the Notification service.");
            e.printStackTrace();
        }
    }
}
```

You must also register the service in the Manifest XML. Register the service in the AndroidManifest.

```xml
<service android:name="com.lithium.community.android.example.services.LiFirebaseInstanceIdService">
    <intent-filter>
        <action android:name="com.google.firebase.INSTANCE_ID_EVENT" />
    </intent-filter>
</service>
```

### Receiving and customizing push notifications

The default notification service displays a notification on the Android device and opens your native application. Alternatively, you can customize the layout and what activity is displayed when the user taps the notification.

To customize the notification override the default `FirebaseMessagingService`. The default implementation packaged with the SDK is [LiFirebaseMessagingService](https://github.com/lithiumtech/lia-sdk-android/blob/master/lia-core/src/main/java/com/lithium/community/android/notification/LiFirebaseMessagingService.java) and another custom implementation can be found in the demo app ([RefAppNotificationService](https://github.com/lithiumtech/lia-sdk-android/blob/master/lia-demo/src/main/java/com/lithium/community/android/example/services/RefAppNotificationService.java)).

The following example overrides the default behavior. It takes the user to the `LiConversationActivity` when the user taps the notification.
 
To complete the customization, we override the default service in the Manifest XML:

```xml
        <service
            android:name=".services.RefAppNotificationService"
            android:isolatedProcess="false">
            <intent-filter>
                <action android:name="com.google.firebase.MESSAGING_EVENT" />
            </intent-filter>
        </service>

        <!-- Remove the above Firebase Messaging Service to use SDKs default implementation -->
        
        <!--<service
            android:name="com.lithium.community.android.notification.LiFirebaseMessagingService"
            android:isolatedProcess="false"
            tools:node="remove">
            <intent-filter>
                <action android:name="com.google.firebase.MESSAGING_EVENT" />
            </intent-filter>
        </service>-->
```

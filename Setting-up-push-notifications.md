
The Lithium Community Android SDK supports Firebase Cloud Messaging (FCM) for push notifications. 

This guide assumes:

* You already have a Firebase project for your native Android app
* You have connected the Firebase Console to Play Store Console
* You have contacted Lithium via [asdkonboarding@lithium.com](mailto:asdkonboarding@lithium.com) to request push notification configuration
* You have created your app configuration in Community Admin (See [Getting Started with the Community Android SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Getting-Started-with-the-Community-Android-SDK#getting-app-credentials))

This guide includes the following: 

* [Requesting push notification configuration](#requesting-push-notification-configuration)
* [Linking Firebase to Lithium Community](#linking-firebase-to-lithium-community)
* [Registering your native app with Community](#registering-your-native-app-with-community)
* [Customizing the notification layout](#customizing-the-notification-layout) 

# Requesting push notification configuration
To enabling push notifications, Lithium must perform certain configuration tasks. Before starting push notification tasks in this guide, send an email to [asdkonboarding@lithium.com](mailto:asdkonboarding@lithium.com) requesting push notification enablement. 

# Linking Firebase to Lithium Community
This section describes how to create the bridge between Firebase and your Community application so that Firebase directs notifications from Community to your native app. You'll need to generate a server key in Firebase, and add that server key to Community Admin.

**To generate the key:**

1. In the Firebase console, go to **Settings > Cloud Messaging** for your app.
1. Look for the **Legacy Server Key**.
    <img src="https://s3-us-west-2.amazonaws.com/lithium-android-sdk/docs/img/firebaseConsoleLegacyServerKey.png" alt="Legacy Server Key Field" width="75%" height="75%">
1. Log into Community and open **Community Admin > System > API Apps**.
1. Click **Edit** to edit your app configuration (or click **Create** if you have not yet set up your app in Community Admin).
1. Select the **Options** checkbox.
1. In the **Push Notification Server Key** field, enter the legacy server key from the Firebase Console.
    <img src="https://s3-us-west-2.amazonaws.com/lithium-android-sdk/docs/img/pushNotificaionFieldCommAdmin.png" alt="Push Notification Server Key Field" width="55%" height="55%">  
1. Click **Save**.
    Firebase push notifications are now enabled for your Community integration.

# Registering your native app with Community

You must register your native app (using a Firebase refresh token) with Community in order for Community notifications to be delivered. To do this, create an Android Service that extends [FirebaseInstanceIdService](https://firebase.google.com/docs/reference/android/com/google/firebase/iid/FirebaseInstanceIdService) to receive token refresh events. You can see an example service (LiFirebaseInstanceIdService) in our [example application](https://github.com/lithiumtech/li-android-sdk-example). You must also register the service in the Manifest XML. (We'll show you an example of this later.)

Your application will call [getToken()](https://firebase.google.com/docs/reference/android/com/google/firebase/iid/FirebaseInstanceIdService.html#onTokenRefresh()) to register itself with Community. 

Here is an example of what to add to your service. In this example, we get the refresh token and send it to the Community using [LiNotificationProviderImpl](https://lithiumtech.github.io/li-android-sdk-core/lithium/community/android/sdk/notification/LiNotificationProvider.html).

```java 
/**
 * Persist token to Notification service.
 *
 * Modify this method to associate the FCM InstanceID token with any server-side account
 * maintained by your application.
 *
 */
private void registerWithCommunity() {
    // Get updated InstanceID token.
    String refreshedToken = FirebaseInstanceId.getInstance().getToken();
    try {
 
        new LiNotificationProviderImpl().onIdRefresh(refreshedToken, LiPushNotificationProvider.FIREBASE);
    } catch (LiRestResponseException e) {
        Log.e("LiSDK", "Could not post token (device id) to Notification service.");
    }
}
```

After the service is created, add the service in the Manifest XML to register the service with Android. You can see an example of this in our [example application](https://github.com/lithiumtech/li-android-sdk-example).

```xml
<service android:name=".LiFirebaseInstanceIdService">
    <intent-filter>
        <action android:name="com.google.firebase.INSTANCE_ID_EVENT" />
    </intent-filter>
</service>
```

# Customizing the notification layout

The default notification service displays a notification on the Android device, and opens your native application. Alternatively, you can customize the layout and what activity displays when the user taps the notification.
To customize the notification from Community, override the default FirebaseMessagingService ([LiFirebaseMessagingService](https://lithiumtech.github.io/li-android-sdk-core/lithium/community/android/sdk/notification/LiFirebaseMessagingService.html)) from the [li-android-sdk-core](https://lithiumtech.github.io/li-android-sdk-core/), and then override the default service in the Manifest XML. (We'll show you how to override in the XML later in this guide.)

The following example overrides the default behavior. It takes the user to the LiConversationActivity when the user taps the notification.

```java
public class RefAppNotificationService extends FirebaseMessagingService {
 
    private static final String TAG = "RefAppNotificationService";
    @Override
    public void onMessageReceived(RemoteMessage remoteMessage) {
        Map<String, String> map = remoteMessage.getData();
        String notificationSrc = map.get("source");
        if (notificationSrc != null && notificationSrc.equals("community")) {
            LiNotificationPayload notificationPayload= new LiNotificationPayload();
            notificationPayload.setFromId(map.get("fromId"));
            notificationPayload.setFromName(map.get("fromName"));
            notificationPayload.setType(map.get("type"));
            notificationPayload.setMessage(map.get("message"));
            showCommunityNotification(this, notificationPayload);
        }
        else {
            //TODO this is the space where the developer will have his other notification layout setup
        }
    }
 
    private void showCommunityNotification(Context context, LiNotificationPayload notificationPayload) {
        String contentText;
        String alertTitle;
        String type = notificationPayload.getType();
        String fromName = notificationPayload.getFromName();
        String message = notificationPayload.getMessage();
        String messageID;
        if (type.equals("kudos")) {
            contentText = String.format(getString(R.string.li_message_kudo_notif_content_text),
                    fromName );
            alertTitle = getString(R.string.li_message_kudo_notif_alert_text);
            messageID = new JsonParser().parse(message).getAsJsonObject()
                    .get("eventSummary").getAsJsonObject().get("entityId").getAsString();
        }
        else if(type.equals("solutions")) {
            contentText = String.format(getString(R.string.li_message_solution_notif_content_text),
                    fromName );
            alertTitle = getString(R.string.li_message_solution_notif_alert_text);
            messageID = new JsonParser().parse(message).getAsJsonObject()
                    .get("eventSummary").getAsJsonObject().get("topicUid").getAsString();
        }
        else {
            contentText = String.format(getString(R.string.li_message_messages_notif_content_text),
                    fromName);
            alertTitle = getString(R.string.li_message_messages_notif_alert_text);
            messageID = new JsonParser().parse(message).getAsJsonObject()
                    .get("eventSummary").getAsJsonObject().get("topicUid").getAsString();
        }
 
        NotificationCompat.Builder mBuilder =
                new NotificationCompat.Builder(context)
                        .setContentTitle(alertTitle)
                        .setContentText(contentText);
        mBuilder.setDefaults(Notification.DEFAULT_SOUND);
        mBuilder.setAutoCancel(true);
        mBuilder.setSmallIcon(R.mipmap.ic_launcher);
        Intent notificationIntent = new Intent(this, LiConversationActivity.class);
        notificationIntent.putExtra(LiSDKConstants.UPDATE_TOOLBAR_TITLE, true);
        notificationIntent.putExtra(LiSDKConstants.SELECTED_MESSAGE_ID, Long.valueOf(messageID));
        PendingIntent contentIntent = PendingIntent.getActivity(this, 0, notificationIntent,
                PendingIntent.FLAG_UPDATE_CURRENT);
        mBuilder.setContentIntent(contentIntent);
        Notification notif = mBuilder.build();
 
        NotificationManager mNotificationManager =
                (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
        mNotificationManager.notify(1, notif);
 
    }
}
```
 
To complete the customization, we override the default service in the Manifest XML:

```xml
<!-- remove the default firebase messaging service -->
<service
    android:name="lithium.community.android.sdk.notification.LiFirebaseMessagingService"
    android:isolatedProcess="false"
    tools:node="remove">
    <intent-filter>
        <action android:name="com.google.firebase.MESSAGING_EVENT" />
    </intent-filter>
</service>
<!-- registering custom messaging service -->
<service
    android:name=".RefAppNotificationService"
    android:isolatedProcess="false">
    <intent-filter>
        <action android:name="com.google.firebase.MESSAGING_EVENT" />
    </intent-filter>
</service>
```

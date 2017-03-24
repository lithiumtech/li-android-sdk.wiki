# Version 1.0.2
* Added a new API provider: [getMarkAbuseClient(String messageId, String userId, String body)](https://github.com/lithiumtech/li-android-sdk-core/wiki/Community-Android-SDK-API-providers#api-provider-index)
* Changed the authentication flow 
    * You no longer pass the SSO token to the `LiAppCredentials` builder during authentication
    * You no longer use `setDeferredLogin` the `LiAppCredentials` builder during authentication
* Changed how to begin the login flow without using the UI package (li-androind-sdk-ui). See [https://github.com/lithiumtech/li-android-sdk-core/wiki/Authentication-with-the-Community-Android-SDK](https://github.com/lithiumtech/li-android-sdk-core/wiki/Authentication-with-the-Community-Android-SDK) for example.
* Removed the `allowBackup` attribute from package manifest (AndroidManifest.xml)



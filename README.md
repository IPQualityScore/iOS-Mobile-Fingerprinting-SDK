# IPQualityScore Mobile Fingerprinting SDK
This SDK package allows for device fingerprinting on iOS 14.0 or later. It collects non-sensitive data about the user's device and in-app behaviour, only when called with the functions detailed below.

## Setup
The SDK is distributed via Swift Package Manager.

#### 1. Configure Authentication
Before adding the SDK, you need to configure authentication to access the private repository.

Create or edit the `~/.netrc` file in your home directory and add the following:

```
machine downloads.ipqualityscore.com
    login YOUR_IPQS_EMAIL
    password YOUR_SDK_API_KEY
```

Replace `YOUR_IPQS_EMAIL` with your IPQS account email and `YOUR_API_KEY` with your Mobile SDK API key. You can obtain one by creating an app on [your mobile dashboard](https://www.ipqualityscore.com/user/mobile).

**Note**: The `~/.netrc` file should have restricted permissions. Set them with `chmod 600 ~/.netrc`.

#### 2. Add the SDK via Swift Package Manager

1. In Xcode, go to **File > Add Package Dependencies...**
2. Enter the repository URL: `https://github.com/ipqualityscore/iOS-Mobile-Fingerprinting-SDK`.
3. Select the version you want to use (we recommend using the latest release).
4. Click **Add Package**.

#### 3. Add Info.plist Values
If you don't have an `Info.plist` file:

1. Navigate to Project > Target > Info.
2. Add a new line and paste "LSApplicationQueriesSchemes" into the key value (Xcode will change this to "Queried URL Schemas").
3. If not done automatically, set the type to array.
4. Expand the newly added line to expose the array values.
5. An empty value will already be created with type "string".
6. Paste "undecimus" into the empty value.
7. Add a new line with the value "cydia".
8. Repeat the above step for "sileo", "zbra", "filza", and "activator".

If you already have an `Info.plist` file, right click on it, select Open As > Source, and paste the following:
```xml
    <key>LSApplicationQueriesSchemes</key>
    <array>
        <string>undecimus</string>
        <string>sileo</string>
        <string>zbra</string>
        <string>filza</string>
    </array>
```

## Usage
- Get your Mobile SDK API key from [here](https://www.ipqualityscore.com/user/mobile).
- Add `import IPQualityScore` to the import list at the top of any file in which you want to call the API functions.

### Setting the API Key
- `MobileTracker.apiKey = "YOUR_API_KEY";`.
- This only has to be done once per session.

### Mobile Fingerprinting
```swift
// You can optionally add custom variables (i.e. from your app's user data) to the request for future data filtering
MobileTracker.addCustomVariable("userID", value: "1234");
MobileTracker.addCustomVariable("userName", value: "IPQualityDude");

// call the mobile fingerprint request
MobileTracker.mobileTracker(success: {(result) in
    // From here you can access any of the items in the object
    print(result.message);
}, failure: {(error) in
    print("mobileTracker Error: \(error.localizedDescription)");
})
```

For a detailed breakdown of the response parameters, see [here](https://www.ipqualityscore.com/documentation/mobile-device-fingerprinting-sdk/ios-sdk).

### Email Validation Lookup
```swift
// Insert any email you want to test below
MobileTracker.verifyEmail("INSERT_TEST_EMAIL@EXAMPLE.COM") { result in
    // From here you can access any of the items in the object
    print(result.message);
} failure: { error in
    print("emailValidation Error: \(error)");
}
```

For a detailed breakdown of the response parameters, see [here](https://www.ipqualityscore.com/documentation/email-validation-api/response-parameters).

### IP Address Reputation Lookup
```swift
// You can get the IP address from the Mobile Fingerprint response
MobileTracker.verifyIPaddress("INSERT_TEST_IP_ADDRESS_HERE") { result in
    // From here you can access any of the items in the object
    print(result.message);
} failure: { error in
    print("verifyIPAddress Error: \(error)");
}
```

For a detailed breakdown of the response parameters, see [here](https://www.ipqualityscore.com/documentation/proxy-detection-api/response-parameters).

### Phone Number Validation Lookup
```swift
// Insert any phone number to test below
MobileTracker.verifyPhone("INSERT_TEST_PHONE_NUMBER_HERE") { result in
    // From here you can access any of the items in the object
    print(result.message);
} failure: { error in
    print("verifyPhone Error: \(error)");
}
```

For a detailed breakdown of the response parameters, see [here](https://www.ipqualityscore.com/documentation/phone-number-validation-api/response-parameters).

**Country hint.** The SDK sends a `country` hint alongside the number so that national-format numbers resolve correctly. By default the hint is the device's locale region (for example `US`); when `askLocationPermission` is enabled and the user has granted location access, the country of the device's current location is prepended (for example `MX,US`). Numbers that already carry a country code should be passed with a leading `+` (for example `+447911123456`) — for those the automatic hint is omitted so the number is parsed as international.

To supply your own hint instead, call `MobileTracker.setCountryString(countryList: "GB,DE")` before `verifyPhone`. A non-empty value is sent as-is and replaces the automatic hint; pass `""` to return to automatic behaviour. This applies to both `verifyPhone` and `verifyPhoneObjC`.

### Error handling
Every lookup calls exactly one of `success` or `failure`, on the main thread. `failure` receives:
- `IPQSError.httpStatus(code)` when the server answers with a non-2xx status (also logged as `REWSC-<code>`),
- `IPQSError.invalidResponse` when the response is not an HTTP response,
- `IPQSError.emptyResponse` when the server answers 2xx with no body (also logged as `RDRN`),
- a `URLError` for connectivity/transport failures,
- a `DecodingError` when the body is not the expected JSON.

In Swift, pattern-match on `IPQSError`. From Objective-C (`...ObjC` variants) each of these arrives as an `NSError`; use `localizedDescription` rather than casting to the Swift enum.

### Configurations
The following settings configure the behaviour of IPQS (all are false or null by default):
- `askLocationPermission : Bool` - When set to FALSE, IPQS will not collect the user's location regardless of permissions granted to the app. When set to TRUE, IPQS will request to obtain the user's location and collect it if the permission is granted. This variable is set to FALSE by default.
    - If not already managing location permissions, you will need to add a usage description to your info.plist.
    - Add a new line with the key NSLocationWhenInUseUsageDescription
    - Set the type to string, and add a description for why your app needs access the user's location
    - You can also paste the following into your info.plist's source code

```xml
    <key>NSLocationWhenInUseUsageDescription</key>
    <string>Your reasoning for using location</string>
```
 
- `askLocalNetworkPermission : Bool` - When set to FALSE, IPQS will not collect information on the local network, which will affect the quality of the Score in some cases. When set to TRUE, IPQS will ask the user for local network devices permission. This variable is set to FALSE by default.

- `checkClipboard : Bool` - When set to FALSE, IPQS will not paste from the user's clipboard, which may affect the detection of some fraudulent behaviours. When set to TRUE, IPQS will check the user's clipboard as soon as the mobileTracker function is invoked, which will cause iOS to show a toast message at the top of the screen, informing the user of the event.

- `captureAdvertisingID : Bool` - When set to FALSE, IPQS will not attempt to capture the devices advertising ID. When set to TRUE, IPQS will request permission to access the device's advertising ID and collect it if permission is granted'.
    - Requires the device to have `Allow Apps to Request to Track` set to true in `Settings -> Privacy -> Tracking`
    - Requires a usage description in your `info.plist`.
    - Add a new line with the key NSUserTrackingUsageDescription.
    - Set the type to string, and add a description for why your app needs access the device's advertising ID.
    - You can also paste the following into your `info.plist`:

```xml
    <key>NSUserTrackingUsageDescription</key>
    <string>Your reasoning for using location</string>
```

- `customEndpoint : String` - When not set, remains null and directs to the default endpoint. To get a custom endpoint, please refer to our documentation online and get with support to set one up for your custom needs.

- `setCountryString(countryList:)` - Optional explicit country hint for phone lookups; see *Phone Number Validation Lookup* above.

## Troubleshooting
- IPQS error code: REWSC-\<status\>
    - The server answered with a non-2xx HTTP status; the same code is delivered to the `failure` callback as `IPQSError.httpStatus`. A 404 means the request reached an endpoint that does not exist (for example a misconfigured `customEndpoint`). An invalid or missing API key does **not** produce this code — the server answers 200 with `success: false` and an explanatory `message`.
- IPQS error code: RDRN
    - The server answered successfully but with an empty body; delivered to `failure` as `IPQSError.emptyResponse`.

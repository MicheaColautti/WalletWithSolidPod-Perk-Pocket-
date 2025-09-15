### GUIDE TO RUN CODE ON PYHISCAL DEVICE


Uninstall the Current NDK (26.3.11579264): (OR YOUR VERSION IF YOU HAVE IT)

```bash
sdkmanager --uninstall "ndk;26.3.11579264" 
```

Install a Stable NDK Version (for example, NDK 27):

```bash
sdkmanager --install "ndk;27.0.12077973"
```

Set the Environment Variable to Point to the New NDK:

```bash
export ANDROID_NDK_HOME=$HOME/Library/Android/sdk/ndk/27.0.12077973
```


Clean and Rebuild Your Flutter Project:

```bash
flutter clean
flutter run
```


### If still it does not work

1. Update the Project’s local.properties

Inside your Flutter project, there is an android/local.properties file that specifies paths for the Android SDK, NDK, etc. You need to update the NDK path there.



Open android/local.properties in your favorite editor and change the line that starts with ndk.dir= to:

```bash
ndk.dir=/Users/micheacolautti/Library/Android/sdk/ndk27.0.12077973
```



Update the Gradle Configuration

Change the NDK version in your android/app/build.gradle.kts file to match the installed version. Locate the line that sets android.ndkVersion (around line 16) and update it:

```bash
android {
    // Other configurations...
    ndkVersion = "27.0.12077973"
    // ...
}
```

Clean and Rebuild Your Flutter Project:

```bash
flutter clean
flutter run
```


### INCLUDE LIBRARY:

Run this command:

With Flutter:

```bash
flutter pub add mobile_scanner
```
IN pubscpe.yaml

```bash 
dependencies:
  mobile_scanner: ^6.0.7
```


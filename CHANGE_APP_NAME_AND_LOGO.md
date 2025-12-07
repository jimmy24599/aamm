# How to Change Application Name and Logo

This guide explains how to customize the application name and logo/icon for your Linphone build.

## Changing the Application Name

The application name is controlled by the CMake variable `LINPHONEAPP_APPLICATION_NAME`. You can change it in two ways:

### Method 1: Modify CMakeLists.txt (Permanent Change)

Edit `/Users/apple/Downloads/linphone/CMakeLists.txt` at line 74:

```cmake
set(LINPHONEAPP_APPLICATION_NAME "YourAppName" CACHE STRING "Application name" )
```

Replace `"YourAppName"` with your desired application name.

### Method 2: Pass as CMake Parameter (Temporary/Build-time Change)

When configuring your build, pass the variable:

```bash
cmake -DLINPHONEAPP_APPLICATION_NAME="YourAppName" ...
```

**Note:** The application name is automatically used in:
- **macOS**: `Info.plist` (CFBundleName, CFBundleDisplayName)
- **Linux**: Desktop entry file (Name field)
- **Windows**: Resource file (ProductName, FileDescription)

## Changing the Application Logo/Icon

You need to replace icon files for each platform:

### macOS Icon

1. **Location**: `cmake/install/macos/linphone.icns`
2. **Action**: Replace this file with your own `.icns` file
3. **Requirements**: 
   - Must be named `linphone.icns` (or update `Info.plist.in` line 18 if you want a different name)
   - Should contain multiple icon sizes (16x16, 32x32, 128x128, 256x256, 512x512, 1024x1024)
   - You can create an `.icns` file from PNG images using tools like `iconutil` on macOS

**To create an .icns file:**
```bash
# Create an iconset directory structure
mkdir MyIcon.iconset
# Add your PNG files with appropriate names:
# icon_16x16.png, icon_16x16@2x.png, icon_32x32.png, etc.
# Then convert:
iconutil -c icns MyIcon.iconset
```

### Windows Icon

1. **Location**: `Linphone/data/icon.ico`
2. **Action**: Replace this file with your own `.ico` file
3. **Requirements**:
   - Must be a valid `.ico` file
   - Should contain multiple sizes (16x16, 32x32, 48x48, 256x256)
   - The file is referenced in `cmake/install/windows/appDetailsWindows.rc.in` at line 1

### Linux Icons

1. **Location**: `Linphone/data/icon/hicolor/`
2. **Action**: Replace the PNG files in each size directory:
   - `16x16/apps/icon.png`
   - `22x22/apps/icon.png`
   - `24x24/apps/icon.png`
   - `32x32/apps/icon.png`
   - `64x64/apps/icon.png`
   - `128x128/apps/icon.png`
   - `256x256/apps/icon.png`
   - `512x512/apps/icon.png`
   - `1024x1024/apps/icon.png`

3. **Requirements**:
   - Each size directory should contain an `apps/icon.png` file
   - The icon name is referenced in `cmake/install/linux/linphone.desktop.cmake` at line 7

## Additional Notes

- After changing the application name, you may also want to update:
  - `APPLICATION_VENDOR` in `Linphone/application_info.cmake` (line 5)
  - `APPLICATION_DESCRIPTION` in `Linphone/application_info.cmake` (line 1)
  - `APPLICATION_ID` in `Linphone/application_info.cmake` (line 2) - currently uses `com.belledonnecommunications.${LINPHONEAPP_EXECUTABLE_NAME}`

- The executable name is controlled by `LINPHONEAPP_EXECUTABLE_NAME` in `CMakeLists.txt` (line 75), which defaults to `"linphone"`. If you change this, you'll also need to update icon file names accordingly.

- After making changes, rebuild the application for the changes to take effect.


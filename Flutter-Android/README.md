# Flutter, Android Studio&ensp;<img alt="Flutter" src="../assets/flutter.svg" height="28">

> **We're assuming you have Java set up**. If not, refer the [Java setup](../Java/README.md) page

## Installing Android Studio <img alt="Android Studio" src="../assets/android-studio.svg" height="25">

The most convenient way to install and manage JetBrains IDEs like Android Studio, IntelliJ is via their [**JetBrains Toolbox**](https://www.jetbrains.com/toolbox-app/) app. It makes it easier to update/downgrade versions of your various JetBrains IDEs as well as see all your projects for those IDEs in one place

- Download the Toolbox tarball (`.tar.gz`) for Linux from their downloads. It contains the `jetbrains-toolbox` AppImage executable file. Extract contents of the tarball (or just that AppImage) into `~/Applications` folder:

  ```sh
  # Create the Applications folder if it doesn't exist
  mkdir -p ~/Applications
  # Extract contents from tarball and copy to that folder
  tar xf ~/Downloads/jetbrains-toolbox*.tar.gz -C ~/Applications
  ```

- Go to the location where you extracted Toolbox AppImage folder and run the `jetbrains-toolbox` AppImage:

  > On Ubuntu, you might need to [install FUSE to run AppImage](https://askubuntu.com/a/1451171): `sudo apt install libfuse2`

  ```sh
  cd ~/Applications
  ./jetbrains-toolbox
  ```

- Accept terms and select `Android Studio` to install it. It should automatically download, install, configure Android Studio IDE as well as create a Desktop entry. The JetBrains Toolbox app installs IDEs in the `~/.local/share/JetBrains/Toolbox/apps/` folder

- The wizard will install: **Android SDK**, **Android Platform**, Android Virtual Device (**AVD**)
  - The Android SDK is installed within `~/Android/Sdk/` folder
  - By default, Android Studio stores all user settings in a versioned folder like `~/.config/Google/AndroidStudio2023.3/` and uses similar cache folder like `~/.local/share/Google/AndroidStudio2023.3/`

- Install the `Dart` and `Flutter` plugins available for Android Studio and restart the IDE

- If you wish to be able to launch Android Studio from terminal via `studio` as well as the platform tools like `adb`, `fastboot` etc., add them to your `PATH` in the Shell profile file (`~/.zshrc` or `~/.bashrc`):

  ```sh
  export PATH=$PATH:$HOME/.local/share/JetBrains/Toolbox/apps/android-studio/bin
  export PATH=$PATH:$HOME/Android/Sdk/platform-tools
  ```

  After saving, restart your Shell to load changes: `exec $(which $SHELL)`

## Installing Flutter <img alt="Flutter" src="../assets/flutter.svg" height="25">

Following the official [Flutter Linux installation docs](https://docs.flutter.dev/get-started/install/linux/android):

- Install the [`Flutter`](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter) extension in VSCode. Then, from Command Pallete (`Ctrl Shift P`), select `Flutter: New Project`. It will prompt you to locate the Flutter SDK. Since you don't have an existing Flutter SDK, select `Download SDK`. You can set the install location to something like `~/FlutterSdk`. The latest Flutter SDK will be cloned into `~/FlutterSdk/flutter/` folder.
  - If that doesn't work, just download the Flutter SDK zip from the [`Download and Install`](https://docs.flutter.dev/get-started/install/linux/android#175-tab-panel) section and extract it's contents into your desired location as `tar -cJf ~/Downloads/flutter_linux*.tar.xz YOUR_LOCATION`

  - If you want a specific Flutter SDK version, you'll have to download it from their [SDK Archive](https://docs.flutter.dev/release/archive) and extract it into desired location

- Add the location of **Flutter SDK's binaries** (like `flutter`, `dart`) to your `PATH` by adding these lines in your Shell config file (`~/.zshrc` or `~/.bashrc`):

  ```sh
  export PATH=$PATH:$HOME/FlutterSdk/flutter/bin
  ```

  Then, restart your shell: `exec $(which $SHELL)`

- Install the **Linux toolchain** packages:

  ```sh
  # For Ubuntu/Debian (apt):
  sudo apt-get update -y && sudo apt-get upgrade -y;
  sudo apt install -y \
   curl git unzip xz-utils zip \
   libglu1-mesa libc6:amd64 libstdc++6:amd64 lib32z1 libbz2-1.0:amd64 \
   ninja-build pkg-config libgtk-3-dev

  # Equivalent packages for Fedora (dnf):
  sudo dnf up -y
  sudo dnf install -y \
   curl git zip unzip xz-devel \
   clang cmake ninja-build pkgconf-pkg-config gtk3-devel mesa-libGLU \
   glibc libstdc++ bzip2-libs ncurses-libs egl-utils
  ```

- Install the **latest Android `cmdline-tools`**:
  - Open Android Studio
  - In the `New Project` startup, select `More Actions` > `SDK Manager` > `Android SDK` > `SDK Tools` > `Android SDK Command-line Tools (latest)`
  - Hit `Apply`

- Accept **Android licenses**:

  ```sh
  # Enter `y` to agree for each prompt
  flutter doctor --android-licenses
  ```

- Disable analytics (optional):

  ```sh
  flutter config --disable-analytics
  dart --disable-analytics
  ```

- Finally, check the `flutter doctor -v` output. It should contain all tickmarks and look like:

  ```txt
  [✓] Flutter (Channel stable, 3.24.4, on Fedora Linux 40 (Workstation Edition) 6.11.5-200.fc40.x86_64, locale en_US.UTF-8)
      • Flutter version 3.24.4 on channel stable at /home/kumar/FlutterSdk/flutter
      • Upstream repository https://github.com/flutter/flutter.git
      • Framework revision 603104015d (7 days ago), 2024-10-24 08:01:25 -0700
      • Engine revision db49896cf2
      • Dart version 3.5.4
      • DevTools version 2.37.3

  [✓] Android toolchain - develop for Android devices (Android SDK version 35.0.0)
      • Android SDK at /home/kumar/Android/Sdk
      • Platform android-35, build-tools 35.0.0
      • Java binary at: /home/kumar/.local/share/JetBrains/Toolbox/apps/android-studio/jbr/bin/java
      • Java version OpenJDK Runtime Environment (build 21.0.3+-12282718-b509.11)
      • All Android licenses accepted.

  [✓] Chrome - develop for the web
      • Chrome at google-chrome

  [✓] Linux toolchain - develop for Linux desktop
      • clang version 18.1.8 (Fedora 18.1.8-1.fc40)
      • cmake version 3.28.2
      • ninja version 1.12.1
      • pkg-config version 2.1.1

  [✓] Android Studio (version 2024.2)
      • Android Studio at /home/kumar/.local/share/JetBrains/Toolbox/apps/android-studio
      • Flutter plugin version 82.0.3
      • Dart plugin can be installed from:
        🔨 https://plugins.jetbrains.com/plugin/6351-dart
      • Java version OpenJDK Runtime Environment (build 21.0.3+-12282718-b509.11)

  [✓] VS Code (version 1.94.2)
      • VS Code at /usr/share/code
      • Flutter extension version 3.98.0

  [✓] Connected device (2 available)
      • Linux (desktop) • linux  • linux-x64      • Fedora Linux 40 (Workstation Edition) 6.11.5-200.fc40.x86_64
      • Chrome (web)    • chrome • web-javascript • Google Chrome 130.0.6723.69

  [✓] Network resources
      • All expected network resources are available.

  • No issues found!
  ```

- When you create new Flutter project in Android Studio, select the Flutter SDK path as `~/FlutterSdk/flutter`

---

## Enable VM acceleration (optional but recommended)

Linux-based systems support virtual machine acceleration via **KVM** (Kernel-based Virtual Machine). Refer to the official Android Developer documentation on [Configure hardware acceleration for the Android Emulator](https://developer.android.com/studio/run/emulator-acceleration?utm_source=android-studio).

The [Configure VM acceleration on Linux](https://developer.android.com/studio/run/emulator-acceleration?utm_source=android-studio#vm-linux) section only covers Ubuntu/Debian-based distros. You can also check Ubuntu's [KVM installation docs](https://help.ubuntu.com/community/KVM/Installation). If you're on **Fedora**, see the [Fedora Quick Docs page for Virtualization](https://docs.fedoraproject.org/en-US/quick-docs/virtualization-getting-started/).

- Check that your **CPU supports virtualization**:

  ```sh
  # Look for virtualization support (Intel VT-x or AMD-V)
  lscpu | grep -i virtualization

  # Should print flags containing vmx (Intel) or svm (AMD)
  grep -E '^flags.*(vmx|svm)' /proc/cpuinfo
  ```

- For **Fedora**, view available packages in the `Virtualization` package group:

  ```sh
  dnf group info virtualization
  ```

  It's output would will look like:

  ```txt
  Group: Virtualization
  Description: These packages provide a graphical virtualization environment.
  Mandatory Packages:
    virt-install
  Default Packages:
    libvirt-daemon-config-network
    libvirt-daemon-kvm
    qemu-kvm
    virt-manager
    virt-viewer
  Optional Packages:
    guestfs-tools
    python3-libguestfs
    virt-top
  ```

- For **Ubuntu**, run quick checks:

  ```sh
  # Output should say /dev/kvm exists
  sudo apt install cpu-checker
  kvm-ok

  # Output should be more than 1
  egrep -c '(vmx|svm)' /proc/cpuinfo
  ```

- Install the KVM/virtualization packages:

  ```sh
  # For Fedora (dnf) - includes mandatory, default, and optional packages
  sudo dnf group install --with-optional virtualization
  # For Ubuntu (apt)
  sudo apt install qemu-kvm libvirt-daemon-system libvirt-clients bridge-utils
  ```

- Start and enable the `libvirtd` service to load on boot (if using `libvirt`/`virt-manager`):

  ```sh
  sudo systemctl start libvirtd
  sudo systemctl enable libvirtd
  ```

- Verify that the KVM kernel modules are loaded:

  ```sh
  lsmod | grep kvm
  kvm_amd               262144  0
  kvm                  1531904  1 kvm_amd
  irqbypass              16384  1 kvm
  ccp                   192512  1 kvm_amd
  ```

---

## Upgrading Flutter

Referring the [Flutter docs](https://docs.flutter.dev/release/upgrade):

```sh
# Upgrading Flutter SDK
flutter upgrade
```

For upgrading dependencies in a particular project:

```sh
# Identify out-of-date package dependencies and get advice on updating them
flutter pub outdated
# Update to the latest compatible versions of all the dependencies in pubspec.yaml
flutter pub upgrade
```

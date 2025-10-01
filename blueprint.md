# XTREME CODE App Blueprint

## Overview

A Flutter application that functions as a media player, similar to IPTV Smarters Pro. The application will allow users to browse and play video content after logging in.

## Features

*   **Login Screen:** Allows users to enter their service credentials (Name, Username, Password, and URL).
*   **Home Screen:** Displays a list of media types (Live TV, Movies, Series).
*   **Category Screen:** Shows the available categories for a selected media type.
*   **Content List Screen:** Fetches and displays a list of content for the selected category.
*   **Video Player Screen:** Plays video content with basic controls. Uses the powerful `vlc_player_flutter` to support a wide range of formats (including MKV, MP4, TS, etc.).
*   **Settings Screen:** Provides application settings, such as a logout option.
*   **Styling:** Uses the `google_fonts` package for custom fonts and has a consistent color scheme.
*   **State Management:** Uses the `provider` package to manage the `ApiService` state across the application.

## Current Plan

*   **DONE:** All previous steps.
*   **NEXT:** Add the `vlc_player_flutter` dependency.
*   Update `android/app/build.gradle` to set `minSdkVersion` to 21, as required by the VLC player.
*   Update `lib/content_list_screen.dart` to dynamically use the `container_extension` from the API when constructing video URLs.
*   Replace the existing `VideoPlayerScreen` in `lib/main.dart` with a new implementation that uses `VlcPlayer` and `VlcPlayerController`.

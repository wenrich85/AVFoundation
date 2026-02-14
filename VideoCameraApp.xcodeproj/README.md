# Video Memo Recorder

A SwiftUI-based iOS application for recording, managing, and playing back video memos with titles and notes.

## Features

- 📹 **Record Video Memos**: Capture video with audio using the device camera
- 📝 **Add Context**: Title and notes for each video memo
- 🎬 **Playback**: Built-in video player with full controls
- ✏️ **Edit Metadata**: Update titles and notes after recording
- 🗂️ **Organized List**: View all memos with duration, date, and preview information
- 💾 **Persistent Storage**: Videos and metadata saved to device storage
- 🗑️ **Easy Management**: Swipe to delete or remove from detail view

## Requirements

- iOS 15.0+
- Xcode 14.0+
- Swift 5.7+
- Camera and microphone access

## Architecture

This app follows the **MVVM (Model-View-ViewModel)** architecture pattern:

### Model
- `VideoMemo.swift` - Data model representing a video memo with metadata

### View
- `MemoListView.swift` - Main list of all video memos
- `CameraView.swift` - Recording interface with camera preview
- `VideoPlayerView.swift` - Playback and editing interface
- `CameraPreviewView.swift` - UIKit bridge for camera preview
- `ContentView.swift` - Default SwiftUI content view

### ViewModel
- `VideoMemoViewModel.swift` - Business logic and state management

### Service
- `CameraService.swift` - Camera configuration and video recording

## Key Technologies

- **SwiftUI** - Modern declarative UI framework
- **AVFoundation** - Camera capture and video recording
- **AVKit** - Video playback
- **Combine** - Reactive programming with `@Published` properties
- **FileManager** - Local file storage
- **Codable** - JSON serialization for metadata persistence

## Installation

1. Clone the repository
2. Open `VideoCameraApp.xcodeproj` in Xcode
3. Build and run on a physical device (camera required)

## Usage

### Recording a Video
1. Tap the **+** button in the top right
2. Grant camera and microphone permissions if prompted
3. Tap the red record button to start recording
4. Tap the square stop button to end recording
5. Enter a title and optional notes
6. Tap **Save** to store the video memo

### Viewing Videos
1. Tap any video memo in the list
2. Video will be ready for playback
3. Use the built-in player controls

### Editing Metadata
1. Open a video memo
2. Tap **Edit** in the toolbar
3. Modify the title or notes
4. Tap **Save** to update

### Deleting Videos
- **From List**: Swipe left on any memo and tap **Delete**
- **From Detail**: Tap the trash icon in the toolbar

## Permissions

The app requires the following permissions:

- **Camera** - To record video
- **Microphone** - To capture audio

Add these keys to your `Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>This app needs camera access to record video memos</string>
<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access to record audio with video memos</string>
```

## File Storage

- Videos are stored in the app's Documents directory with unique UUID filenames
- Metadata is saved as JSON in `videoMemos.json`
- Video format: `.mov` (QuickTime)

## Code Structure

```
VideoCameraApp/
├── Models/
│   └── VideoMemo.swift
├── Views/
│   ├── MemoListView.swift
│   ├── CameraView.swift
│   ├── VideoPlayerView.swift
│   ├── CameraPreviewView.swift
│   └── ContentView.swift
├── ViewModels/
│   └── VideoMemoViewModel.swift
├── Services/
│   └── CameraService.swift
└── VideoCameraAppApp.swift
```

## License

This project is available for educational and personal use.

## Future Enhancements

- [ ] Front/back camera toggle
- [ ] Video filters and effects
- [ ] Share videos
- [ ] Cloud sync
- [ ] Categories/tags
- [ ] Search functionality
- [ ] Video trimming
- [ ] Thumbnail generation

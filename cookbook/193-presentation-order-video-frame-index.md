# 193 — Index video frames in presentation order, not nominal FPS

**Tags:** AVAssetReader, CMTime, presentation timestamp, variable frame rate, B frames, frame identity, DoNotDisplay, edit lists

**Extracted from:** Stills From Video / ScreenshotFromVideos (2026-12-09); solution recorded 2026-12-02.

## Problem

Multiplying time by nominal frame rate does not identify a source picture in variable-rate video.
A held frame occupies a time interval, compressed samples can arrive in decode order, and empty
edits or trailing audio can occupy time with no video picture. A thumbnail's approximate request
time is also not proof of which frame was returned.

## Pattern

Build an explicit index of valid displayed sample timestamps on the asset timeline. Read
compressed samples with `AVAssetReaderTrackOutput(outputSettings: nil)`, expand timing for buffers
containing multiple samples, omit invalid and `DoNotDisplay` samples, then sort by presentation
time and assign ordinals. Publish the index only after the reader reports completed.

Adapted core; `appendDisplayedTimes` is the production helper, not a one-timestamp-per-buffer shortcut:

```swift
var times: [CMTime] = []
defer { if reader.status == .reading { reader.cancelReading() } }
while true {
    try Task.checkCancellation()
    guard let buffer = output.copyNextSampleBuffer() else { break }
    try appendDisplayedTimes(from: buffer, to: &times)
}
try Task.checkCancellation()
switch reader.status {
case .completed: break
case .cancelled: throw CancellationError()
default: throw reader.error ?? ReadError.incomplete
}
guard !times.isEmpty else { throw ReadError.noDisplayedFrames }
times.sort()
let frames = times.enumerated().map {
    Frame(ordinal: $0.offset, presentationTime: $0.element)
}
```

Keep rational `CMTime` values through matching. Resolve a playhead to the most recent frame
within an actual media segment; don't invent a frame in an empty edit. Verify exported pixels
against the selected index entry, not merely the requested time. A nil buffer alone is not EOF
success: cancellation or decoding failure must not publish a partial index.

## Limits and evidence

Timestamp sorting alone cannot uniquely distinguish different pictures sharing an equal PTS.
That case needs a backend-specific identity/tie policy and qualification. Do not deduplicate
timestamps or assume this example solves it. Track selection and edit mapping also need fixtures.

The December 2 record reports 146 matching timestamps/pixel IDs across numbered native fixtures,
including variable timing, a held frame, late start and reordered H.264. Interrupted reads
discarded partial results; an edited composition checked a gap and trailing audio. No media
tests were rerun for extraction, and this result does not imply all MKV/backend cases passed.

- Source: `/Users/sim/ProgrammingProjects/1-macOS/ScreenshotFromVideos/01_Project/ScreenshotFromVideos/Core/SourceFrameIndex.swift`
- Tests: `/Users/sim/ProgrammingProjects/1-macOS/ScreenshotFromVideos/scripts/tests/RangeIndexTests.swift`
- Record: `/Users/sim/ProgrammingProjects/1-macOS/ScreenshotFromVideos/docs/sessions/2026-12-02.md`

Complements [#15](15-native-video-analysis.md): scene scoring and source-picture identity are
separate concerns.

# 188 — List image previews: downsample with ImageIO and cost-cap the NSCache

**Tags:** NSCache, totalCostLimit, countLimit, CGImageSourceCreateThumbnailAtIndex, kCGImageSourceThumbnailMaxPixelSize, downsample, thumbnail, memory leak, Image IO, footprint, NSImage(data:)

**Extracted from:** ClipSmart / Aloft (2026-12-09)

## The problem

A list row showed `Image(nsImage: NSImage(data: bytes))`, cached per item in a bare
`NSCache<NSString, NSImage>()` "because NSCache evicts under memory pressure". After 27 days with
~490 image items the app's footprint was **14 GB**: 5.3 GB in `Image IO` regions (one full-resolution
decode per image row ever shown), plus GBs of malloc. At 87% system pressure NSCache had **not**
evicted; macOS compressed and swapped instead. Rows were ≤150 pt tall, so >95% of those pixels were
never visible.

## Why

- `NSImage(data:)` / `contentsOf:` decode at **full pixel size** the first time they're drawn.
  A 6000×3400 screenshot is about 80 MB decoded.
- An NSCache with no `totalCostLimit`/`countLimit` (or objects stored without `cost:`) is effectively
  unbounded. Pressure-based eviction is not something to rely on.

## The fix

Decode a thumbnail sized for the row with ImageIO, and store it with a pixel-byte cost under a real cap.

```swift
enum ThumbnailCache {
    static let maxPixelSize = 1024                 // ≥ 2× the row's largest display size
    private static let cache: NSCache<NSString, NSImage> = {
        let c = NSCache<NSString, NSImage>()
        c.totalCostLimit = 256 * 1024 * 1024        // bytes of decoded pixels
        c.countLimit = 300
        return c
    }()

    static func thumbnail(forKey key: String, data: Data?, url: URL?) -> NSImage? {
        if let hit = cache.object(forKey: key as NSString) { return hit }
        let srcOpts = [kCGImageSourceShouldCache: false] as CFDictionary
        guard let src = data.map({ CGImageSourceCreateWithData($0 as CFData, srcOpts) })
                ?? url.map({ CGImageSourceCreateWithURL($0 as CFURL, srcOpts) }),
              let src,
              let cg = CGImageSourceCreateThumbnailAtIndex(src, 0, [
                  kCGImageSourceCreateThumbnailFromImageAlways: true,  // ignore tiny embedded thumbs
                  kCGImageSourceCreateThumbnailWithTransform: true,    // apply EXIF orientation
                  kCGImageSourceThumbnailMaxPixelSize: maxPixelSize,   // never upscales
                  kCGImageSourceShouldCacheImmediately: true           // decode now, off-render
              ] as CFDictionary) else { return nil }
        let image = NSImage(cgImage: cg, size: NSSize(width: cg.width, height: cg.height))
        cache.setObject(image, forKey: key as NSString, cost: cg.bytesPerRow * cg.height)
        return image
    }
}
```

Keep `.resizable()` on the `Image` (see #04: a cache miss must never render at native size). The
row's aspect ratio math still works because the thumbnail keeps the source aspect.

## Verify

- `footprint PID` (no attach permission needed for your own process). Watch the `Image IO` and
  `Malloc Large` lines, before and after scrolling the whole list. In Aloft it went from 14 GB to
  about 150 MB.
- Unit tests: a 4000×3000 source gives a 1024 px long side; 200×100 is not upscaled; EXIF 6 swaps
  width and height; undecodable bytes return nil; the cost limit holds ≥ 50 worst-case thumbnails.
- For a full-size view (QuickLook, detail pane), decode on demand and don't cache it with the rows.

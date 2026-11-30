import Foundation
import Vision
import AppKit

// OCR an image file with macOS Vision, printing text with bounding boxes.
// Usage: swift ocr.swift <image> [--boxes]

let args = CommandLine.arguments
guard args.count >= 2 else {
    FileHandle.standardError.write("usage: ocr.swift <image> [--boxes]\n".data(using: .utf8)!)
    exit(1)
}
let path = args[1]
let withBoxes = args.contains("--boxes")

guard let img = NSImage(contentsOfFile: path) else {
    FileHandle.standardError.write("cannot load image\n".data(using: .utf8)!)
    exit(2)
}
var rect = CGRect(x: 0, y: 0, width: img.size.width, height: img.size.height)
guard let cg = img.cgImage(forProposedRect: &rect, context: nil, hints: nil) else {
    FileHandle.standardError.write("cannot rasterize image\n".data(using: .utf8)!)
    exit(3)
}

let request = VNRecognizeTextRequest { (req, err) in
    if let err = err {
        FileHandle.standardError.write("error: \(err)\n".data(using: .utf8)!)
        exit(4)
    }
    guard let results = req.results as? [VNRecognizedTextObservation] else { return }
    let H = cg.height
    for obs in results {
        guard let top = obs.topCandidates(1).first else { continue }
        let b = obs.boundingBox
        // Flip Y so values are top-down like the image.
        let Hc = CGFloat(H)
        let yTop = Int(round((1 - b.origin.y - b.height) * Hc))
        let x = Int(round(b.origin.x * CGFloat(cg.width)))
        let w = Int(round(b.width * CGFloat(cg.width)))
        let h = Int(round(b.height * Hc))
        if withBoxes {
            print("x=\(x) y=\(yTop) w=\(w) h=\(h)\t\(top.string)")
        } else {
            print(top.string)
        }
    }
}
request.recognitionLevel = VNRequestTextRecognitionLevel.accurate
request.recognitionLanguages = ["ja-JP", "en-US"]
request.usesLanguageCorrection = false

let handler = VNImageRequestHandler(cgImage: cg, options: [:])
do {
    try handler.perform([request])
} catch {
    FileHandle.standardError.write("perform error: \(error)\n".data(using: .utf8)!)
    exit(5)
}

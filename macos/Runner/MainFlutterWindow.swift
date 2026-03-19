import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    self.backgroundColor = .clear
    self.isOpaque = false
    self.hasShadow = false

    // Add a native view behind Flutter (as background)
    let backgroundView = NSView(frame: windowFrame)
    backgroundView.wantsLayer = true
    backgroundView.layer?.backgroundColor = NSColor.systemBlue.cgColor

    // Create a label
    let label = NSTextField(labelWithString: "Native UI")
    label.frame = NSRect(x: windowFrame.width / 2 - 100, y: windowFrame.height / 2 - 20, width: 200, height: 40)
    label.font = NSFont.systemFont(ofSize: 24, weight: .bold)
    label.textColor = .white
    label.alignment = .center
    backgroundView.addSubview(label)

    // Add background first
    self.contentView?.addSubview(backgroundView, positioned: .below, relativeTo: nil)

    // Make Flutter view smaller (200x200) to see native background
    flutterViewController.view.frame = NSRect(x: windowFrame.width / 2 - 100, y: windowFrame.height / 2 - 100, width: 200, height: 200)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}

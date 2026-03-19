import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
override func awakeFromNib() {
  let flutterViewController = FlutterViewController()
  let windowFrame = self.frame

  // 创建容器
  let containerView = NSView(frame: windowFrame)

  // ===== 原生背景 =====
  let backgroundView = NSView(frame: windowFrame)
  backgroundView.wantsLayer = true
  backgroundView.layer?.backgroundColor = NSColor.systemBlue.cgColor

  // Label
  let label = NSTextField(labelWithString: "Native UI")
  label.frame = NSRect(
    x: windowFrame.width / 2 - 100,
    y: windowFrame.height / 2 - 20,
    width: 200,
    height: 40
  )
  label.font = NSFont.systemFont(ofSize: 24, weight: .bold)
  label.textColor = .white
  label.alignment = .center
  backgroundView.addSubview(label)

  // ===== Flutter =====
  self.contentViewController = flutterViewController

  // 设置 Flutter view 尺寸（缩小）
  flutterViewController.view.frame = NSRect(
    x: windowFrame.width / 2 - 100,
    y: windowFrame.height / 2 - 100,
    width: 500,
    height: 500
  )

  // ===== 分层添加 =====
  containerView.addSubview(backgroundView)
  containerView.addSubview(flutterViewController.view)

  self.contentView = containerView

  // 透明窗口（可选）
  self.backgroundColor = .clear
  self.isOpaque = false
  self.hasShadow = false

  RegisterGeneratedPlugins(registry: flutterViewController)

  super.awakeFromNib()
}
}

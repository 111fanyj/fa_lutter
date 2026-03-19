import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    super.awakeFromNib()

    let windowFrame = self.frame

    // ================================
    // 1️⃣ 创建 Flutter VC（但不直接当 root）
    // ================================
    let flutterViewController = FlutterViewController()

    // ================================
    // 2️⃣ 自己管理 rootView（关键）
    // ================================
    let rootView = NSView(frame: self.contentView!.bounds)
    rootView.wantsLayer = true
    self.contentView = rootView

    // ================================
    // 3️⃣ 原生背景
    // ================================
    let backgroundView = NSView(frame: rootView.bounds)
    backgroundView.wantsLayer = true
    backgroundView.layer?.backgroundColor = NSColor.systemBlue.cgColor

    // label
    let label = NSTextField(labelWithString: "Native UI")
    label.frame = NSRect(
      x: rootView.bounds.width / 2 - 100,
      y: rootView.bounds.height / 2 - 20,
      width: 200,
      height: 40
    )
    label.font = NSFont.systemFont(ofSize: 24, weight: .bold)
    label.textColor = .white
    label.alignment = .center

    backgroundView.addSubview(label)
    rootView.addSubview(backgroundView)

    // ================================
    // 4️⃣ 添加 Flutter View（悬浮）
    // ================================
    let flutterView = flutterViewController.view
    flutterView.frame = NSRect(
      x: rootView.bounds.width / 2 - 100,
      y: rootView.bounds.height / 2 - 100,
      width: 400,
      height: 400
    )

    // 防止自动拉伸覆盖
    flutterView.autoresizingMask = []

    rootView.addSubview(flutterView)

    // ================================
    // 5️⃣ Window 设置透明（可选）
    // ================================
    self.isOpaque = false
    self.backgroundColor = .clear
    self.hasShadow = false

    // ================================
    // 6️⃣ 注册 Flutter 插件
    // ================================
    RegisterGeneratedPlugins(registry: flutterViewController)
  }
}
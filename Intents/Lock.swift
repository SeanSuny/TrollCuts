// Created by udevs
// 中文化精简版：仅保留锁定屏幕功能

import AppIntents

struct LockAppIntent: AppIntent {
	static let title: LocalizedStringResource = "锁定屏幕"

	static let description = IntentDescription(
		"立即锁定设备屏幕。",
		categoryName: "设备"
	)

	func perform() async throws -> some IntentResult {
		let handle = dlopen(FW_ManagedConfiguration, RTLD_LAZY)
		if handle != nil {
			MCProfileConnection.shared().lockDevice()
			dlclose(handle)
		} else {
			throw NSError(domain: "TrollCuts", code: 99, userInfo: [NSLocalizedDescriptionKey: String(format: "无法加载 %@", FW_ManagedConfiguration)] )
		}
		return .result()
	}
}

// Created by udevs
// 中文化精简版：重启设备

import AppIntents

struct RebootAppIntent: AppIntent {
	static let title: LocalizedStringResource = "重启设备"

	static let description = IntentDescription(
		"重启设备。",
		categoryName: "设备"
	)

	func perform() async throws -> some IntentResult {
		let handle = dlopen(FW_FrontBoardServices, RTLD_LAZY)
		if handle != nil {
			FBSSystemService.shared().reboot()
			dlclose(handle)
		} else {
			throw NSError(domain: "TrollCuts", code: 99, userInfo: [NSLocalizedDescriptionKey: String(format: "无法加载 %@", FW_FrontBoardServices)] )
		}
		return .result()
	}
}

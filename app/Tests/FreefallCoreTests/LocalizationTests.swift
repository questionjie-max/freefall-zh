import Testing
@testable import FreefallCore

@Suite struct LocalizationTests {
    @Test func chineseResourcesLoadAndFallBackToEnglish() {
        #expect(L10n.text("Continue", language: "zh-Hans") == "继续")
        #expect(L10n.text("Settings", language: "zh-Hans") == "设置")
        #expect(L10n.text("Continue", language: "en") == "Continue")
        #expect(L10n.text("No such localization key", language: "zh-Hans") == "No such localization key")
    }

    @Test func supportedChineseLanguageTagsAreNormalized() {
        for language in ["zh", "zh-Hans", "zh-Hans-CN", "zh_CN", "zh-cn", "zh-SG"] {
            #expect(L10n.text("Continue", language: language) == "继续", "\(language)")
        }
        #expect(L10n.text("Continue", language: "zh-Hant") == "Continue")
        #expect(L10n.text("Continue", language: "fr") == "Continue")
    }

    @Test func formattedTextKeepsArgumentsInOrder() {
        #expect(L10n.formatted("Port %d is taken by another program.", language: "en",
                              arguments: [8765]) == "Port 8765 is taken by another program.")
        #expect(L10n.formatted("Step %d of %d: %@", language: "zh-Hans",
                              arguments: [2, 3, "语音"]) == "第 2 步，共 3 步：语音")
        #expect(L10n.formatted("Freefall could not reach the brain after %d tries (%@). Check Settings > Brain, or ask again to try once more.",
                              language: "zh-Hans", arguments: [4, "timeout"]).contains("4 次"))
        #expect(L10n.formatted("Downloading %d%%", language: "zh-Hans", arguments: [42]) == "正在下载 42%")
        #expect(L10n.formatted("%@ (%@ model)", language: "zh-Hans",
                              arguments: ["OpenRouter", "Google"]) == "OpenRouter（Google 模型）")
    }

    @Test func dynamicUiStringsAreTranslated() {
        let translations = [
            "Runs on this Mac with Ollama, no key needed": "在这台 Mac 上通过 Ollama 运行，无需密钥",
            "Uses your own Codex CLI (codex login), no API key": "使用你自己的 Codex CLI（codex login），无需 API 密钥",
            "A scripted model for a first look: no key, no network": "用于初步体验的脚本模型：无需密钥，不联网",
            "scroll down": "向下滚动",
            "next tab": "下一个标签页",
            "zoom in": "放大",
            "open Safari": "打开 Safari",
            "again": "再来一次",
            "Blocked for safety": "因安全原因已阻止",
            "Hear": "听见",
            "⌃ control": "⌃ 控制键",
            "No microphone audio": "没有麦克风音频",
            "Another agent is acting": "另一个智能体正在操作",
            "Cannot create the acting lock": "无法创建操作锁",
            "Screen paused: a password field is focused": "屏幕已暂停：密码框已聚焦",
        ]
        for (key, value) in translations {
            #expect(L10n.text(key, language: "zh-Hans") == value, "\(key)")
        }
        let place = L10n.formatted("port %d", language: "zh-Hans", arguments: [8765])
        #expect(place == "端口 8765")
        let listener = L10n.formatted(
            "Another program is using %@, so Freefall did not connect to it. Quit that program, or to use a brain you started yourself, turn off Start the brain automatically in Settings > Brain.",
            language: "zh-Hans", arguments: [place])
        #expect(listener.contains("端口 8765") && listener.contains("设置 > 大脑"))
    }

    @Test func chineseNoticesFitTheOverlayLimit() {
        let notice = CompanionNotice.fit("Freefall 无法在多次重试后连接大脑，请检查设置或再次提问", limit: 20)
        #expect(notice.count <= 20)
        #expect(notice.hasSuffix("…"))
        #expect(CompanionNotice.fit("正在思考") == "正在思考")
    }
}

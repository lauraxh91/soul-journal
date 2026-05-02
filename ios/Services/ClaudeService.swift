import Foundation

class ClaudeService: ObservableObject {
    @Published var apiKey: String {
        didSet { UserDefaults.standard.set(apiKey, forKey: "claude_api_key") }
    }

    private let model = "claude-sonnet-4-6"

    init() {
        apiKey = UserDefaults.standard.string(forKey: "claude_api_key") ?? ""
    }

    // MARK: - Core request

    func send(_ prompt: String) async throws -> String {
        guard !apiKey.isEmpty else { throw ServiceError.noKey }

        let url = URL(string: "https://api.anthropic.com/v1/messages")!
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        req.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
        req.httpBody = try JSONSerialization.data(withJSONObject: [
            "model": model,
            "max_tokens": 512,
            "messages": [["role": "user", "content": prompt]]
        ])

        let (data, res) = try await URLSession.shared.data(for: req)
        guard (res as? HTTPURLResponse)?.statusCode == 200 else { throw ServiceError.api }
        return try JSONDecoder().decode(ClaudeResponse.self, from: data)
            .content.first?.text.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }

    // MARK: - Daily insight

    func dailyInsight(profile: UserProfile) async throws -> String {
        let hour = Calendar.current.component(.hour, from: Date())
        let tod = hour < 12 ? "morning" : hour < 17 ? "afternoon" : "evening"
        let f = DateFormatter(); f.dateFormat = "EEEE"
        let day = f.string(from: Date())

        return try await send("""
        You are a gentle, nurturing soul guide for \(profile.name). Here is who they are:
        \(profile.aiContext)

        Write a single short, beautiful, personal opening insight for this \(tod) (\(day)). \
        Speak directly to \(profile.name)\u{2019}s specific journey — reference what they\u{2019}re working through, \
        gently challenge their inner critic (\u{201C}\(profile.innerCritic)\u{201D}), and speak to their desire to feel more \
        \(profile.desires.first ?? "at peace"). Warm, poetic, softly direct. 2\u{2013}4 sentences. \
        No hashtags, bullets, or greeting. Just flowing prose addressed to them.
        """)
    }

    // MARK: - Section reflections

    func morningReflection(profile: UserProfile, who: String, building: String, receive: String, moods: [String]) async throws -> String {
        let ctx = [
            moods.isEmpty ? nil : "Mood: \(moods.joined(separator: ", "))",
            who.isEmpty ? nil : "Who they are today: \(who)",
            building.isEmpty ? nil : "Building: \(building)",
            receive.isEmpty ? nil : "Open to receiving: \(receive)"
        ].compactMap { $0 }.joined(separator: "\n")

        return try await send("""
        You are a gentle soul guide for \(profile.name). Here is who they are:
        \(profile.aiContext)

        Based on their morning journal entries, write a warm, personal 2\u{2013}3 sentence reflection. \
        Acknowledge what they wrote. Name something brave or true you see in it. Offer one soft nudge \
        that speaks specifically to their journey (working through: \(profile.heartTheme)). \
        Keep in mind their tendency to \(profile.attachmentStyle.lowercased()) when scared.

        Their entries:
        \(ctx.isEmpty ? "(Nothing filled in yet \u{2014} gently encourage them to begin.)" : ctx)
        """)
    }

    func eveningReflection(profile: UserProfile, unsaid: String, abandon: String, didWell: String) async throws -> String {
        let ctx = [
            unsaid.isEmpty ? nil : "What they didn\u{2019}t say: \(unsaid)",
            abandon.isEmpty ? nil : "Where they abandoned themselves: \(abandon)",
            didWell.isEmpty ? nil : "What they did well: \(didWell)"
        ].compactMap { $0 }.joined(separator: "\n")

        return try await send("""
        You are a gentle soul guide for \(profile.name). Here is who they are:
        \(profile.aiContext)

        Based on their evening journal entries, write a warm 2\u{2013}3 sentence closing reflection. \
        Honour what they felt. Witness where they struggled without judgment. Celebrate what they did well \
        \u{2014} especially if they\u{2019}re being self-critical (watch for their inner critic: \u{201C}\(profile.innerCritic)\u{201D}). \
        Close with a gentle line to help them rest tonight.

        Their entries:
        \(ctx.isEmpty ? "(Nothing filled in yet \u{2014} encourage reflection before sleep.)" : ctx)
        """)
    }

    func weeklyReflection(profile: UserProfile, spectrum: String, becoming: String, love: String, commitment: String) async throws -> String {
        let ctx = [
            spectrum.isEmpty ? nil : "This week: \(spectrum)",
            becoming.isEmpty ? nil : "Becoming: \(becoming)",
            love.isEmpty ? nil : "Love feels like: \(love)",
            commitment.isEmpty ? nil : "Commits to: \(commitment)"
        ].compactMap { $0 }.joined(separator: "\n")

        return try await send("""
        You are a gentle soul guide for \(profile.name). Here is who they are:
        \(profile.aiContext)

        Based on their Sunday weekly reflection, write 3\u{2013}4 sentences. Reflect the growth you see, \
        name a pattern worth noticing (especially around their tendency to \(profile.attachmentStyle.lowercased())), \
        and send them into the next week with warmth and one anchoring truth specific to their desire to feel more \
        \(profile.desires.joined(separator: " and ")).

        Their reflections:
        \(ctx.isEmpty ? "(Nothing filled in yet \u{2014} write a gentle Sunday encouragement.)" : ctx)
        """)
    }

    enum ServiceError: Error { case noKey, api }
}

private struct ClaudeResponse: Codable {
    let content: [ClaudeContent]
}
private struct ClaudeContent: Codable {
    let text: String
}

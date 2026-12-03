import WidgetKit
import SwiftUI

struct PocketMatesEntry: TimelineEntry {
    let date: Date
    let badge: String
    let title: String
    let subtitle: String
}

struct PocketMatesProvider: TimelineProvider {
    private let suiteName = "group.com.poketmates.app"

    func placeholder(in context: Context) -> PocketMatesEntry {
        PocketMatesEntry(
            date: Date(),
            badge: "DAILY VOCAB",
            title: "Resilient",
            subtitle: "തളരാത്ത മനസ്സുള്ള • She stayed resilient."
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (PocketMatesEntry) -> Void) {
        completion(loadEntry())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<PocketMatesEntry>) -> Void) {
        let entry = loadEntry()
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 2, to: Date()) ?? Date()
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }

    private func loadEntry() -> PocketMatesEntry {
        let defaults = UserDefaults(suiteName: suiteName)
        let badge = defaults?.string(forKey: "pm_widget_badge") ?? "DAILY VOCAB"
        let title = defaults?.string(forKey: "pm_widget_title") ?? "Resilient"
        let subtitle = defaults?.string(forKey: "pm_widget_subtitle") ?? "തളരാത്ത മനസ്സുള്ള • She stayed resilient."
        return PocketMatesEntry(date: Date(), badge: badge, title: title, subtitle: subtitle)
    }
}

struct PocketMatesWidgetEntryView: View {
    var entry: PocketMatesProvider.Entry

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color(red: 0.10, green: 0.13, blue: 0.22), Color(red: 0.06, green: 0.09, blue: 0.16)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            VStack(alignment: .leading, spacing: 6) {
                Text("POKETMATES • \(entry.badge)")
                    .font(.caption2.bold())
                    .foregroundColor(Color.yellow)
                Text(entry.title)
                    .font(.headline.bold())
                    .foregroundColor(.white)
                    .lineLimit(2)
                Text(entry.subtitle)
                    .font(.caption)
                    .foregroundColor(Color(white: 0.80))
                    .lineLimit(2)
            }
            .padding(12)
        }
    }
}

@main
struct PocketMatesWidget: Widget {
    let kind: String = "PocketMatesWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: PocketMatesProvider()) { entry in
            PocketMatesWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("PoketMates Daily Learning")
        .description("Daily Vocabulary Shuffler & PSC Core Bits.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

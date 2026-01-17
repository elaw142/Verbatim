import WidgetKit
import SwiftUI

// Timeline provider for the widget
struct WordProvider: TimelineProvider {
    func placeholder(in context: Context) -> WordEntry {
        WordEntry(
            date: Date(),
            word: Word(
                word: "Serendipity",
                partOfSpeech: "noun",
                definition: "The faculty of making happy discoveries by chance",
                example: "A happy accident",
                pronunciation: "ser-uhn-dip-i-tee"
            )
        )
    }
    
    func getSnapshot(in context: Context, completion: @escaping (WordEntry) -> Void) {
        Task {
            do {
                let word = try await WordService.shared.getTodayWord()
                let entry = WordEntry(date: Date(), word: word)
                completion(entry)
            } catch {
                let fallback = Word(
                    word: "Loading...",
                    partOfSpeech: "noun",
                    definition: "Fetching today's word",
                    example: nil,
                    pronunciation: nil
                )
                completion(WordEntry(date: Date(), word: fallback))
            }
        }
    }
    
    func getTimeline(in context: Context, completion: @escaping (Timeline<WordEntry>) -> Void) {
        Task {
            do {
                let word = try await WordService.shared.getTodayWord()
                let entry = WordEntry(date: Date(), word: word)
                
                // Update at midnight tomorrow
                let calendar = Calendar.current
                let tomorrow = calendar.startOfDay(for: Date().addingTimeInterval(86400))
                
                let timeline = Timeline(entries: [entry], policy: .after(tomorrow))
                completion(timeline)
            } catch {
                let fallback = Word(
                    word: "Error",
                    partOfSpeech: "noun",
                    definition: "Failed to load word",
                    example: nil,
                    pronunciation: nil
                )
                let entry = WordEntry(date: Date(), word: fallback)
                let timeline = Timeline(entries: [entry], policy: .after(Date().addingTimeInterval(3600)))
                completion(timeline)
            }
        }
    }
}

struct WordEntry: TimelineEntry {
    let date: Date
    let word: Word
}

// Lock Screen Widget View
struct WordOfTheDayWidgetLockScreenView: View {
    let entry: WordEntry
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(entry.word.word)
                .font(.headline)
                .lineLimit(1)
            
            Text(entry.word.definition)
                .font(.caption)
                .lineLimit(2)
                .opacity(0.8)
        }
        .containerBackground(.fill.tertiary, for: .lock)
    }
}

// Home Screen Widget View
struct WordOfTheDayWidgetHomeView: View {
    let entry: WordEntry
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Word of the Day")
                    .font(.caption)
                    .opacity(0.7)
                
                Text(entry.word.word)
                    .font(.title2)
                    .fontWeight(.bold)
                    .lineLimit(1)
            }
            
            Divider()
            
            VStack(alignment: .leading, spacing: 6) {
                if !entry.word.partOfSpeech.isEmpty {
                    Text(entry.word.partOfSpeech)
                        .font(.caption)
                        .opacity(0.6)
                }
                
                Text(entry.word.definition)
                    .font(.caption)
                    .lineLimit(3)
            }
        }
        .padding()
        .containerBackground(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1, green: 0.4, blue: 0.8),
                    Color(red: 0.3, green: 0.6, blue: 0.9)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            for: .widget
        )
    }
}

@main
struct WordOfTheDayWidget: Widget {
    let kind: String = "WordOfTheDayWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: WordProvider()) { entry in
            if #available(iOS 17.0, *) {
                ZStack {
                    WordOfTheDayWidgetHomeView(entry: entry)
                }
                .containerBackground(.fill.secondary, for: .widget)
            } else {
                WordOfTheDayWidgetHomeView(entry: entry)
            }
        }
        .configurationDisplayName("Word of the Day")
        .description("Your daily word with definition and example.")
        .supportedFamilies([.systemSmall, .systemMedium, .lock])
    }
}

#Preview(as: .systemMedium) {
    WordOfTheDayWidget()
} timeline: {
    WordEntry(
        date: Date(),
        word: Word(
            word: "Mellifluous",
            partOfSpeech: "adjective",
            definition: "Sweet or musical; pleasant to hear",
            example: "The mellifluous voice of the singer captivated everyone.",
            pronunciation: "muh-lif-loo-uhs"
        )
    )
}

import Foundation

class WordService {
    static let shared = WordService()
    
    private let userDefaults = UserDefaults(suiteName: "group.com.wordoftheday.app")
    private let merriam_webster_api_key: String
    private let baseURL = "https://www.dictionaryapi.com/api/v3/references/collegiate/json"
    
    override init() {
        self.merriam_webster_api_key = WordService.loadAPIKey()
        super.init()
    }
    
    private static func loadAPIKey() -> String {
        // Try to load from Secrets.plist
        if let path = Bundle.main.path(forResource: "Secrets", ofType: "plist"),
           let dict = NSDictionary(contentsOfFile: path) as? [String: Any],
           let apiKey = dict["MERRIAM_WEBSTER_API_KEY"] as? String,
           !apiKey.isEmpty && apiKey != "PASTE_YOUR_API_KEY_HERE" {
            return apiKey
        }
        
        // Fallback if Secrets.plist not found or empty
        print("⚠️ Warning: Secrets.plist not found or API key not set. Using demo data.")
        return ""
    }
    
    private var cachedWord: Word?
    private var cachedDate: Date?
    
    // MARK: - Public Methods
    
    func getTodayWord() async throws -> Word {
        // Check if we have a cached word from today
        if let cached = cachedWord, Calendar.current.isDateInToday(cachedDate ?? Date.distantPast) {
            return cached
        }
        
        // Try to load from UserDefaults first
        if let saved = loadWordFromDefaults(), Calendar.current.isDateInToday(getLastFetchDate()) {
            self.cachedWord = saved
            return saved
        }
        
        // Fetch from API
        let word = try await fetchWordFromAPI()
        saveWordToDefaults(word)
        self.cachedWord = word
        self.cachedDate = Date()
        
        return word
    }
    
    // MARK: - Private Methods
    
    private func fetchWordFromAPI() async throws -> Word {
        // Use demo data if API key is not set
        if merriam_webster_api_key.isEmpty {
            return generateDemoWord()
        }
        
        // Get a random word or use word of the day
        let words = ["serendipity", "eloquent", "ephemeral", "ubiquitous", "mellifluous", "wanderlust"]
        let randomWord = words.randomElement() ?? "serendipity"
        
        let urlString = "\(baseURL)/\(randomWord)?key=\(merriam_webster_api_key)"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        // Check for valid HTTP response
        guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        // Try to decode the response
        do {
            let entries = try JSONDecoder().decode([MerriamWebsterEntry].self, from: data)
            if let entry = entries.first {
                return parseEntryToWord(entry, word: randomWord)
            }
        } catch {
            print("API decode error: \(error)")
            // Fall back to demo data if API fails
            return generateDemoWord()
        }
        
        throw URLError(.cannotDecodeRawData)
    }
    
    private func parseEntryToWord(_ entry: MerriamWebsterEntry, word: String) -> Word {
        let partOfSpeech = entry.fl ?? "noun"
        
        var definition = "No definition available"
        if let defArray = entry.def, let firstDef = defArray.first, let sseq = firstDef.sseq {
            // Navigate through the nested structure to find the first text definition
            for block in sseq {
                for item in block {
                    if let dt = item.dt, let texts = dt.first {
                        for text in texts {
                            if let t = text.t, !t.isEmpty {
                                definition = t.replacingOccurrences(of: "{", with: "").replacingOccurrences(of: "}", with: "")
                                break
                            }
                        }
                    }
                }
            }
        }
        
        let pronunciation = entry.hwi?.prs?.first?.mw ?? ""
        
        return Word(
            word: word.capitalized,
            partOfSpeech: partOfSpeech,
            definition: definition,
            example: "Check the app for usage examples",
            pronunciation: pronunciation
        )
    }
    
    private func generateDemoWord() -> Word {
        let demoWords = [
            Word(
                word: "Serendipity",
                partOfSpeech: "noun",
                definition: "The faculty of making happy discoveries by chance",
                example: "Finding that old photo was pure serendipity.",
                pronunciation: "ser-uhn-dip-i-tee"
            ),
            Word(
                word: "Eloquent",
                partOfSpeech: "adjective",
                definition: "Fluent or persuasive in speaking or writing",
                example: "Her eloquent speech moved the entire audience.",
                pronunciation: "el-uh-kwuhnt"
            ),
            Word(
                word: "Ephemeral",
                partOfSpeech: "adjective",
                definition: "Lasting for a very short time",
                example: "The beauty of cherry blossoms is ephemeral, lasting only weeks.",
                pronunciation: "ih-fem-er-uhl"
            ),
            Word(
                word: "Ubiquitous",
                partOfSpeech: "adjective",
                definition: "Present, appearing, or found everywhere",
                example: "Smartphones have become ubiquitous in modern society.",
                pronunciation: "yoo-bik-wi-tuhs"
            ),
            Word(
                word: "Mellifluous",
                partOfSpeech: "adjective",
                definition: "Sweet or musical; pleasant to hear",
                example: "The mellifluous voice of the singer captivated the audience.",
                pronunciation: "muh-lif-loo-uhs"
            ),
            Word(
                word: "Wanderlust",
                partOfSpeech: "noun",
                definition: "A strong desire to travel and explore the world",
                example: "Her wanderlust drove her to visit five countries in one year.",
                pronunciation: "wan-der-luhst"
            )
        ]
        
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        return demoWords[dayOfYear % demoWords.count]
    }
    
    private func saveWordToDefaults(_ word: Word) {
        guard let defaults = userDefaults else { return }
        
        if let encoded = try? JSONEncoder().encode(word) {
            defaults.set(encoded, forKey: "todayWord")
            defaults.set(Date(), forKey: "lastFetchDate")
        }
    }
    
    private func loadWordFromDefaults() -> Word? {
        guard let defaults = userDefaults,
              let data = defaults.data(forKey: "todayWord") else { return nil }
        
        return try? JSONDecoder().decode(Word.self, from: data)
    }
    
    private func getLastFetchDate() -> Date {
        userDefaults?.object(forKey: "lastFetchDate") as? Date ?? Date.distantPast
    }
}

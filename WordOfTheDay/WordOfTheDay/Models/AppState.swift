import Foundation

class AppState: ObservableObject {
    @Published var currentWord: Word?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let wordService = WordService.shared
    
    func loadTodayWord() {
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let word = try await wordService.getTodayWord()
                DispatchQueue.main.async {
                    self.currentWord = word
                    self.isLoading = false
                }
            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = "Failed to load word: \(error.localizedDescription)"
                    self.isLoading = false
                }
            }
        }
    }
}

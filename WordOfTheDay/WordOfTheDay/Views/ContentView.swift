import SwiftUI

struct ContentView: View {
    @StateObject private var appState = AppState()
    @State private var showingDefinition = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background gradient
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.1, green: 0.4, blue: 0.8),
                        Color(red: 0.3, green: 0.6, blue: 0.9)
                    ]),
                    startPoint: .topLeadingCorner,
                    endPoint: .bottomTrailingCorner
                )
                .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    // Header
                    VStack(spacing: 8) {
                        Text("Word of the Day")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text(Date().formatted(date: .abbreviated, time: .omitted))
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .padding(.top, 20)
                    
                    Spacer()
                    
                    if appState.isLoading {
                        ProgressView()
                            .tint(.white)
                    } else if let word = appState.currentWord {
                        // Word Card
                        VStack(alignment: .leading, spacing: 16) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(word.word)
                                    .font(.system(size: 36, weight: .bold))
                                    .foregroundColor(.white)
                                
                                HStack(spacing: 12) {
                                    Text(word.partOfSpeech)
                                        .font(.subheadline)
                                        .foregroundColor(.white.opacity(0.7))
                                    
                                    if let pronunciation = word.pronunciation {
                                        Text("·")
                                            .foregroundColor(.white.opacity(0.5))
                                        
                                        Text(pronunciation)
                                            .font(.caption)
                                            .foregroundColor(.white.opacity(0.7))
                                    }
                                }
                            }
                            
                            Divider()
                                .background(.white.opacity(0.3))
                            
                            VStack(alignment: .leading, spacing: 12) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Definition")
                                        .font(.caption)
                                        .foregroundColor(.white.opacity(0.7))
                                        .textCase(.uppercase)
                                    
                                    Text(word.definition)
                                        .font(.body)
                                        .foregroundColor(.white)
                                        .lineLimit(nil)
                                }
                                
                                if let example = word.example {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Example")
                                            .font(.caption)
                                            .foregroundColor(.white.opacity(0.7))
                                            .textCase(.uppercase)
                                        
                                        Text("\"\(example)\"")
                                            .font(.body)
                                            .italic()
                                            .foregroundColor(.white.opacity(0.9))
                                    }
                                }
                            }
                        }
                        .padding(20)
                        .background(.white.opacity(0.15))
                        .cornerRadius(16)
                        .padding(.horizontal, 20)
                    } else if let error = appState.errorMessage {
                        VStack(spacing: 16) {
                            Image(systemName: "exclamationmark.circle")
                                .font(.system(size: 48))
                                .foregroundColor(.white)
                            
                            Text("Oops!")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Text(error)
                                .font(.body)
                                .foregroundColor(.white.opacity(0.8))
                                .multilineTextAlignment(.center)
                            
                            Button(action: { appState.loadTodayWord() }) {
                                Text("Try Again")
                                    .font(.headline)
                                    .foregroundColor(.blue)
                                    .padding(.horizontal, 30)
                                    .padding(.vertical, 10)
                                    .background(.white)
                                    .cornerRadius(8)
                            }
                        }
                        .padding(20)
                    }
                    
                    Spacer()
                    
                    // Refresh Button
                    Button(action: { appState.loadTodayWord() }) {
                        HStack {
                            Image(systemName: "arrow.clockwise")
                            Text("Refresh")
                        }
                        .font(.headline)
                        .foregroundColor(.blue)
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .background(.white)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            }
            .onAppear {
                appState.loadTodayWord()
            }
            .navigationTitle("Word of the Day")
        }
    }
}

#Preview {
    ContentView()
}

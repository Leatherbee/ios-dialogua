import SwiftData
import Foundation

@MainActor
class MultipleChoiceViewModel: ObservableObject {
    @Published var questions: [MultipleChoiceWithImageQuestion] = []
    private var context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    /// Ambil quizzes dari SwiftData untuk satu level
    func loadQuizzes(for levelId: UUID) {
        do {
            let descriptor = FetchDescriptor<Level>(
                predicate: #Predicate<Level> { $0.id == levelId }
            )
            
            if let level = try context.fetch(descriptor).first {
                let sortedQuizzes = level.quizzes.sorted {
                    $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending
                }
                
                // Convert SwiftData Quizzes → MultipleChoiceWithImageQuestion
                self.questions = sortedQuizzes.map { quiz in
                    let options = quiz.options.map { option in
                        MultipleChoiceWithImageOption(
                            text: option.optionText
                        )
                    }
                    
                    let correctOptionId = quiz.options.first(where: { $0.isCorrect })?.id
                    
                    // Ambil gambar pertama dari media (kalau ada)
                    let imageUrl = quiz.media.first?.url ?? ""
                    
                    return MultipleChoiceWithImageQuestion(
                        imageName: imageUrl,
                        prompt: quiz.question,
                        options: options,
                        correctOptionId: correctOptionId ?? quiz.options.first?.id ?? UUID()
                    )
                }
            } else {
                self.questions = []
            }
            
        } catch {
            print("❌ Error loading quizzes:", error)
            self.questions = []
        }
    }
}

import SwiftUI

@main
struct BookShelfWithSkillsAndAgentApp: App {
    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            RootTabView(container: container)
        }
    }
}

import SwiftUI

@main
struct MenubarPomoApp: App {
    @StateObject private var timerModel = TimerModel()

    var body: some Scene {
        MenuBarExtra(timerModel.formattedTime) {
            MenuView(timerModel: timerModel)
        }
        .menuBarExtraStyle(.window)

        Settings {
            SettingsView {
                timerModel.updateDurations()
            }
        }
    }
}

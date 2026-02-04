import SwiftUI

struct MenuView: View {
    @ObservedObject var timerModel: TimerModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(timerModel.sessionType.rawValue)
                    .font(.headline)
                Spacer()
                Text(timerModel.formattedTime)
                    .font(.system(.title3, design: .monospaced))
            }

            HStack(spacing: 8) {
                Button(timerModel.isRunning ? "Pause" : "Start") {
                    timerModel.isRunning ? timerModel.pause() : timerModel.start()
                }
                Button("Reset") {
                    timerModel.reset()
                }
                Button("Skip") {
                    timerModel.skip()
                }
            }

            Divider()

            HStack {
                Text("Work: \(timerModel.workMinutes) min")
                Spacer()
                Text("Break: \(timerModel.breakMinutes) min")
            }
            .font(.caption)

            SettingsLink(label: {
                Text("Settings")
            })

            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
        }
        .padding(12)
        .frame(width: 260)
    }
}

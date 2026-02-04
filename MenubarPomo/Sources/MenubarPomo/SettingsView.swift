import SwiftUI

struct SettingsView: View {
    @AppStorage("workMinutes") private var workMinutes: Int = 25
    @AppStorage("breakMinutes") private var breakMinutes: Int = 5

    let onUpdate: () -> Void

    var body: some View {
        Form {
            Stepper(value: $workMinutes, in: 10...90, step: 5) {
                Text("Work minutes: \(workMinutes)")
            }
            Stepper(value: $breakMinutes, in: 5...30, step: 5) {
                Text("Break minutes: \(breakMinutes)")
            }
            Text("Changes apply when the timer is stopped.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .frame(width: 320)
        .onChange(of: workMinutes) { _, _ in
            onUpdate()
        }
        .onChange(of: breakMinutes) { _, _ in
            onUpdate()
        }
    }
}

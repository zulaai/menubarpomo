import Foundation
import SwiftUI

@MainActor
final class TimerModel: ObservableObject {
    enum SessionType: String {
        case work = "Work"
        case breakTime = "Break"
    }

    @Published var sessionType: SessionType = .work
    @Published var remainingSeconds: Int
    @Published var isRunning = false

    @AppStorage("workMinutes") var workMinutes: Int = 25
    @AppStorage("breakMinutes") var breakMinutes: Int = 5

    private var timer: Timer?

    init() {
        remainingSeconds = workMinutes * 60
    }

    var formattedTime: String {
        let minutes = max(0, remainingSeconds) / 60
        let seconds = max(0, remainingSeconds) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    func start() {
        guard !isRunning else { return }
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self else { return }
            tick()
        }
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }

    func reset() {
        pause()
        remainingSeconds = currentSessionMinutes * 60
    }

    func skip() {
        pause()
        switchSession()
        start()
    }

    func updateDurations() {
        if !isRunning {
            remainingSeconds = currentSessionMinutes * 60
        }
    }

    private var currentSessionMinutes: Int {
        sessionType == .work ? workMinutes : breakMinutes
    }

    private func tick() {
        guard remainingSeconds > 0 else {
            switchSession()
            return
        }
        remainingSeconds -= 1
    }

    private func switchSession() {
        pause()
        sessionType = sessionType == .work ? .breakTime : .work
        remainingSeconds = currentSessionMinutes * 60
    }
}

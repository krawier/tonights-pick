import AVFoundation

final class SoundService {
    static let shared = SoundService()
    private var player: AVAudioPlayer?

    private init() {
        // play even when the iPhone is on silent
        try? AVAudioSession.sharedInstance().setCategory(.playback)
    }

    func play(_ name: String) {
        guard let url = Bundle.main.url(forResource: name, withExtension: "wav") else { return }
        player = try? AVAudioPlayer(contentsOf: url)
        player?.play()
    }
}
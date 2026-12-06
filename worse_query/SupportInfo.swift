import Foundation
import UIKit

// MARK: - Supported iOS releases (v2.0 enforced allowlist)
//
// WorkTweaks v2.0 only runs on the exact iOS builds listed below.
// At launch the app reads the device's build number and compares it
// against this list: a match opens the app, anything else lands on
// the "not supported" screen. The same table is shown in License &
// Credits and on the unsupported screen, so what the app says and
// what it enforces can never drift apart.

struct SupportedRelease: Identifiable {
    /// e.g. "iOS 27.0.1"
    let version: String
    /// e.g. "24A446"
    let build: String
    /// e.g. "Bug Fix Patch"
    let notes: String
    /// e.g. "September 28, 2026"
    let releaseDate: String
    /// True when only a subset of features is supported on this
    /// build (App Data + Airlift). iOS 17, iOS 18 and iOS 26 are partial.
    let partial: Bool

    var id: String { build }

    init(version: String, build: String, notes: String, releaseDate: String, partial: Bool = false) {
        self.version = version
        self.build = build
        self.notes = notes
        self.releaseDate = releaseDate
        self.partial = partial
    }
}

enum SupportInfo {
    /// The allowlist — user-specified for v2.0, used verbatim.
    /// Public betas share builds with developer betas, so each
    /// unique build appears once with both names in its notes.
    /// iOS 17, iOS 18 and iOS 26 are partially supported: App Data and
    /// Airlift only. iOS 27 is fully supported.
    ///
    /// Every iOS 16 build (20*) is in this table as well, so the
    /// app opens there in the same partial mode as iOS 17
    /// instead of relying on the version-range fallback: the
    /// 16–27 range is what the app is built for.
    static let supportedReleases: [SupportedRelease] = [
        // iOS 16 — partial (App Data + Airlift), like iOS 17/18/26.
        // Every Developer Beta, Public Beta, RC, factory build and final
        // release is listed explicitly so the allowlist never blocks a
        // legitimate iOS 16 device. Build order matters: betas first, then
        // RC/final, so the chronological `compareBuilds` ordering used by
        // the deploy gates is correct.
        SupportedRelease(version: "iOS 16.0 Beta 1", build: "20A5287p", notes: "Developer Beta 1", releaseDate: "June 6, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0 Beta 2", build: "20A5302i", notes: "Developer Beta 2", releaseDate: "June 22, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0 Beta 3", build: "20A5312g", notes: "Developer Beta 3", releaseDate: "July 6, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0 Beta 3 Update", build: "20A5312j", notes: "Developer Beta 3 Update", releaseDate: "July 11, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0 Beta 4", build: "20A5328l", notes: "Developer Beta 4", releaseDate: "July 27, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0 Beta 5", build: "20A5339d", notes: "Developer Beta 5", releaseDate: "August 8, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0 Beta 6", build: "20A5349b", notes: "Developer Beta 6", releaseDate: "August 15, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0 Beta 7", build: "20A5356a", notes: "Developer Beta 7", releaseDate: "August 23, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0 Beta 8", build: "20A5358a", notes: "Developer Beta 8", releaseDate: "August 30, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0", build: "20A357", notes: "iPhone 14 — factory build", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 16.0", build: "20A362", notes: "Final Release", releaseDate: "September 12, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0.1", build: "20A371", notes: "iPhone 14 — factory build", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 16.0.2", build: "20A380", notes: "", releaseDate: "September 22, 2022", partial: true),
        SupportedRelease(version: "iOS 16.0.3", build: "20A392", notes: "", releaseDate: "October 10, 2022", partial: true),
        SupportedRelease(version: "iOS 16.1 Beta 1", build: "20B5045d", notes: "Developer Beta 1", releaseDate: "September 14, 2022", partial: true),
        SupportedRelease(version: "iOS 16.1 Beta 2", build: "20B5050f", notes: "Developer Beta 2", releaseDate: "September 20, 2022", partial: true),
        SupportedRelease(version: "iOS 16.1 Beta 3", build: "20B5056e", notes: "Developer Beta 3", releaseDate: "September 27, 2022", partial: true),
        SupportedRelease(version: "iOS 16.1 Beta 4", build: "20B5064c", notes: "Developer Beta 4", releaseDate: "October 4, 2022", partial: true),
        SupportedRelease(version: "iOS 16.1 Beta 5", build: "20B5072b", notes: "Developer Beta 5", releaseDate: "October 11, 2022", partial: true),
        SupportedRelease(version: "iOS 16.1 RC", build: "20B79", notes: "Release Candidate", releaseDate: "October 18, 2022", partial: true),
        SupportedRelease(version: "iOS 16.1", build: "20B82", notes: "Final Release", releaseDate: "October 24, 2022", partial: true),
        SupportedRelease(version: "iOS 16.1.1", build: "20B101", notes: "", releaseDate: "November 9, 2022", partial: true),
        SupportedRelease(version: "iOS 16.1.2", build: "20B110", notes: "", releaseDate: "November 30, 2022", partial: true),
        SupportedRelease(version: "iOS 16.2 Beta 1", build: "20C5032e", notes: "Developer Beta 1", releaseDate: "October 25, 2022", partial: true),
        SupportedRelease(version: "iOS 16.2 Beta 2", build: "20C5043e", notes: "Developer Beta 2", releaseDate: "November 8, 2022", partial: true),
        SupportedRelease(version: "iOS 16.2 Beta 3", build: "20C5049e", notes: "Developer Beta 3", releaseDate: "November 15, 2022", partial: true),
        SupportedRelease(version: "iOS 16.2 Beta 4", build: "20C5058d", notes: "Developer Beta 4", releaseDate: "December 1, 2022", partial: true),
        SupportedRelease(version: "iOS 16.2", build: "20C65", notes: "Final Release", releaseDate: "December 13, 2022", partial: true),
        SupportedRelease(version: "iOS 16.3 Beta 1", build: "20D5024e", notes: "Developer Beta 1", releaseDate: "December 14, 2022", partial: true),
        SupportedRelease(version: "iOS 16.3 Beta 2", build: "20D5035i", notes: "Developer Beta 2", releaseDate: "January 10, 2023", partial: true),
        SupportedRelease(version: "iOS 16.3", build: "20D47", notes: "Final Release", releaseDate: "January 23, 2023", partial: true),
        SupportedRelease(version: "iOS 16.3.1", build: "20D67", notes: "", releaseDate: "February 13, 2023", partial: true),
        SupportedRelease(version: "iOS 16.4 Beta 1", build: "20E5212f", notes: "Developer Beta 1", releaseDate: "February 16, 2023", partial: true),
        SupportedRelease(version: "iOS 16.4 Beta 2", build: "20E5223e", notes: "Developer Beta 2", releaseDate: "February 28, 2023", partial: true),
        SupportedRelease(version: "iOS 16.4 Beta 3", build: "20E5229e", notes: "Developer Beta 3", releaseDate: "March 7, 2023", partial: true),
        SupportedRelease(version: "iOS 16.4 Beta 4", build: "20E5239b", notes: "Developer Beta 4", releaseDate: "March 21, 2023", partial: true),
        SupportedRelease(version: "iOS 16.4 RC", build: "20E246", notes: "Release Candidate", releaseDate: "March 21, 2023", partial: true),
        SupportedRelease(version: "iOS 16.4", build: "20E247", notes: "Final Release", releaseDate: "March 27, 2023", partial: true),
        SupportedRelease(version: "iOS 16.4.1", build: "20E252", notes: "", releaseDate: "April 7, 2023", partial: true),
        SupportedRelease(version: "iOS 16.4.1", build: "20E772520a", notes: "Revised build (security)", releaseDate: "May 1, 2023", partial: true),
        SupportedRelease(version: "iOS 16.5 Beta 1", build: "20F5028e", notes: "Developer Beta 1", releaseDate: "March 28, 2023", partial: true),
        SupportedRelease(version: "iOS 16.5 Beta 2", build: "20F5039e", notes: "Developer Beta 2", releaseDate: "April 11, 2023", partial: true),
        SupportedRelease(version: "iOS 16.5 Beta 3", build: "20F5050f", notes: "Developer Beta 3", releaseDate: "April 25, 2023", partial: true),
        SupportedRelease(version: "iOS 16.5 Beta 4", build: "20F5059a", notes: "Developer Beta 4", releaseDate: "May 9, 2023", partial: true),
        SupportedRelease(version: "iOS 16.5 RC", build: "20F65", notes: "Release Candidate", releaseDate: "May 11, 2023", partial: true),
        SupportedRelease(version: "iOS 16.5", build: "20F66", notes: "Final Release", releaseDate: "May 18, 2023", partial: true),
        SupportedRelease(version: "iOS 16.5.1", build: "20F75", notes: "", releaseDate: "June 21, 2023", partial: true),
        SupportedRelease(version: "iOS 16.6 Beta 1", build: "20G5026e", notes: "Developer Beta 1", releaseDate: "May 19, 2023", partial: true),
        SupportedRelease(version: "iOS 16.6 Beta 2", build: "20G5042c", notes: "Developer Beta 2", releaseDate: "May 31, 2023", partial: true),
        SupportedRelease(version: "iOS 16.6 Beta 3", build: "20G5058d", notes: "Developer Beta 3", releaseDate: "June 13, 2023", partial: true),
        SupportedRelease(version: "iOS 16.6 Beta 4", build: "20G5070a", notes: "Developer Beta 4", releaseDate: "July 5, 2023", partial: true),
        SupportedRelease(version: "iOS 16.6", build: "20G75", notes: "Final Release", releaseDate: "July 24, 2023", partial: true),
        SupportedRelease(version: "iOS 16.6.1", build: "20G81", notes: "", releaseDate: "September 7, 2023", partial: true),
        SupportedRelease(version: "iOS 16.7 RC", build: "20H18", notes: "Release Candidate", releaseDate: "September 12, 2023", partial: true),
        SupportedRelease(version: "iOS 16.7", build: "20H19", notes: "Final Release", releaseDate: "September 21, 2023", partial: true),
        SupportedRelease(version: "iOS 16.7.1", build: "20H30", notes: "", releaseDate: "October 10, 2023", partial: true),
        SupportedRelease(version: "iOS 16.7.2", build: "20H115", notes: "", releaseDate: "December 19, 2023", partial: true),
        SupportedRelease(version: "iOS 16.7.3", build: "20H232", notes: "", releaseDate: "January 22, 2024", partial: true),
        SupportedRelease(version: "iOS 16.7.4", build: "20H240", notes: "", releaseDate: "February 16, 2024", partial: true),
        SupportedRelease(version: "iOS 16.7.5", build: "20H307", notes: "", releaseDate: "March 5, 2024", partial: true),
        SupportedRelease(version: "iOS 16.7.6", build: "20H320", notes: "", releaseDate: "March 26, 2024", partial: true),
        SupportedRelease(version: "iOS 16.7.7", build: "20H330", notes: "", releaseDate: "April 29, 2024", partial: true),
        SupportedRelease(version: "iOS 16.7.8", build: "20H343", notes: "", releaseDate: "May 13, 2024", partial: true),
        SupportedRelease(version: "iOS 16.7.9", build: "20H348", notes: "", releaseDate: "July 29, 2024", partial: true),
        SupportedRelease(version: "iOS 16.7.10", build: "20H350", notes: "", releaseDate: "August 7, 2024", partial: true),
        SupportedRelease(version: "iOS 16.7.11", build: "20H360", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 16.7.12", build: "20H370", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 16.7.13", build: "20H380", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 16.7.14", build: "20H390", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 16.7.15", build: "20H391", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 16.7.16", build: "20H392", notes: "", releaseDate: "August 2025", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 1", build: "22A5282m", notes: "Developer Beta 1", releaseDate: "June 10, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 2", build: "22A5297f", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "June 24, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 3", build: "22A5307f", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "July 8, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 3 Update", build: "22A5307i", notes: "Developer Beta 3 Update / Public Beta 2", releaseDate: "July 15, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 4", build: "22A5316j", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "July 23, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 4 Update", build: "22A5316k", notes: "Developer Beta 4 Update / Public Beta 3", releaseDate: "July 26, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 5", build: "22A5326f", notes: "Developer Beta 5 / Public Beta 4", releaseDate: "August 5, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 6", build: "22A5338b", notes: "Developer Beta 6 / Public Beta 5", releaseDate: "August 12, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 7", build: "22A5346a", notes: "Developer Beta 7 / Public Beta 6", releaseDate: "August 20, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0 Beta 8", build: "22A5350a", notes: "Developer Beta 8 / Public Beta 7", releaseDate: "August 28, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0", build: "22A3354", notes: "Release Candidate / Final Release", releaseDate: "September 16, 2024", partial: true),
        SupportedRelease(version: "iOS 18.0.1", build: "22A3370", notes: "", releaseDate: "October 3, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1 Beta 1", build: "22B5007p", notes: "Developer Beta 1", releaseDate: "July 29, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1 Beta 2", build: "22B5023e", notes: "Developer Beta 2", releaseDate: "August 12, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1 Beta 3", build: "22B5034e", notes: "Developer Beta 3", releaseDate: "August 28, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1 Beta 4", build: "22B5045g", notes: "Developer Beta 4", releaseDate: "September 17, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1 Beta 4", build: "22B5045h", notes: "Developer Beta 4 (revised)", releaseDate: "September 17, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1 Beta 5", build: "22B5054e", notes: "Developer Beta 5 / Public Beta 1", releaseDate: "September 23, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1 Beta 6", build: "22B5069a", notes: "Developer Beta 6 / Public Beta 2", releaseDate: "October 7, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1 Beta 7", build: "22B5075a", notes: "Developer Beta 7 / Public Beta 3", releaseDate: "October 14, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1 RC", build: "22B82", notes: "Release Candidate", releaseDate: "October 21, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1", build: "22B83", notes: "Final Release", releaseDate: "October 28, 2024", partial: true),
        SupportedRelease(version: "iOS 18.1.1", build: "22B91", notes: "", releaseDate: "November 19, 2024", partial: true),
        SupportedRelease(version: "iOS 18.2 Beta 1", build: "22C5109p", notes: "Developer Beta 1", releaseDate: "October 23, 2024", partial: true),
        SupportedRelease(version: "iOS 18.2 Beta 2", build: "22C5125e", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "November 4, 2024", partial: true),
        SupportedRelease(version: "iOS 18.2 Beta 3", build: "22C5131e", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "November 11, 2024", partial: true),
        SupportedRelease(version: "iOS 18.2 Beta 4", build: "22C5142a", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "November 20, 2024", partial: true),
        SupportedRelease(version: "iOS 18.2 RC", build: "22C150", notes: "Release Candidate", releaseDate: "December 5, 2024", partial: true),
        SupportedRelease(version: "iOS 18.2 RC 2", build: "22C151", notes: "Release Candidate 2", releaseDate: "December 9, 2024", partial: true),
        SupportedRelease(version: "iOS 18.2", build: "22C152", notes: "Final Release", releaseDate: "December 11, 2024", partial: true),
        SupportedRelease(version: "iOS 18.2.1", build: "22C161", notes: "", releaseDate: "January 6, 2025", partial: true),
        SupportedRelease(version: "iOS 18.3 Beta 1", build: "22D5034e", notes: "Developer Beta 1", releaseDate: "December 16, 2024", partial: true),
        SupportedRelease(version: "iOS 18.3 Beta 2", build: "22D5040d", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "January 7, 2025", partial: true),
        SupportedRelease(version: "iOS 18.3 Beta 3", build: "22D5055b", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "January 16, 2025", partial: true),
        SupportedRelease(version: "iOS 18.3 RC", build: "22D60", notes: "Release Candidate", releaseDate: "January 21, 2025", partial: true),
        SupportedRelease(version: "iOS 18.3", build: "22D63", notes: "Final Release", releaseDate: "January 27, 2025", partial: true),
        SupportedRelease(version: "iOS 18.3", build: "22D64", notes: "Revised build (February 3)", releaseDate: "February 3, 2025", partial: true),
        SupportedRelease(version: "iOS 18.3.1", build: "22D72", notes: "", releaseDate: "February 10, 2025", partial: true),
        SupportedRelease(version: "iOS 18.3.1", build: "22D8075", notes: "iPhone 16e factory build", releaseDate: "February 19, 2025", partial: true),
        SupportedRelease(version: "iOS 18.3.2", build: "22D82", notes: "", releaseDate: "March 11, 2025", partial: true),
        SupportedRelease(version: "iOS 18.3.2", build: "22D8082", notes: "Revised build", releaseDate: "March 11, 2025", partial: true),
        SupportedRelease(version: "iOS 18.4 Beta 1", build: "22E5200s", notes: "Developer Beta 1", releaseDate: "February 21, 2025", partial: true),
        SupportedRelease(version: "iOS 18.4 Beta 2", build: "22E5216h", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "March 3, 2025", partial: true),
        SupportedRelease(version: "iOS 18.4 Beta 3", build: "22E5222f", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "March 10, 2025", partial: true),
        SupportedRelease(version: "iOS 18.4 Beta 4", build: "22E5232a", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "March 17, 2025", partial: true),
        SupportedRelease(version: "iOS 18.4 RC", build: "22E239", notes: "Release Candidate", releaseDate: "March 24, 2025", partial: true),
        SupportedRelease(version: "iOS 18.4 RC 2", build: "22E240", notes: "Release Candidate 2", releaseDate: "March 28, 2025", partial: true),
        SupportedRelease(version: "iOS 18.4", build: "22E241", notes: "Final Release", releaseDate: "March 31, 2025", partial: true),
        SupportedRelease(version: "iOS 18.4.1", build: "22E252", notes: "", releaseDate: "April 16, 2025", partial: true),
        SupportedRelease(version: "iOS 18.5 Beta 1", build: "22F5042g", notes: "Developer Beta 1", releaseDate: "April 2, 2025", partial: true),
        SupportedRelease(version: "iOS 18.5 Beta 2", build: "22F5053f", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "April 14, 2025", partial: true),
        SupportedRelease(version: "iOS 18.5 Beta 3", build: "22F5053j", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "April 21, 2025", partial: true),
        SupportedRelease(version: "iOS 18.5 Beta 4", build: "22F5068a", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "April 28, 2025", partial: true),
        SupportedRelease(version: "iOS 18.5 RC", build: "22F75", notes: "Release Candidate", releaseDate: "May 6, 2025", partial: true),
        SupportedRelease(version: "iOS 18.5", build: "22F76", notes: "Final Release", releaseDate: "May 12, 2025", partial: true),
        SupportedRelease(version: "iOS 18.6 Beta 1", build: "22G5054d", notes: "Developer Beta 1", releaseDate: "June 16, 2025", partial: true),
        SupportedRelease(version: "iOS 18.6 Beta 2", build: "22G5064d", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "June 30, 2025", partial: true),
        SupportedRelease(version: "iOS 18.6 Beta 3", build: "22G5073b", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "July 14, 2025", partial: true),
        SupportedRelease(version: "iOS 18.6 RC", build: "22G84", notes: "Release Candidate", releaseDate: "July 21, 2025", partial: true),
        SupportedRelease(version: "iOS 18.6", build: "22G86", notes: "Final Release", releaseDate: "July 29, 2025", partial: true),
        SupportedRelease(version: "iOS 18.6.1", build: "22G90", notes: "", releaseDate: "August 14, 2025", partial: true),
        SupportedRelease(version: "iOS 18.6.2", build: "22G100", notes: "", releaseDate: "August 20, 2025", partial: true),
        SupportedRelease(version: "iOS 18.7 RC", build: "22H20", notes: "Release Candidate", releaseDate: "September 9, 2025", partial: true),
        SupportedRelease(version: "iOS 18.7", build: "22H31", notes: "Final Release (security-only devices)", releaseDate: "September 29, 2025", partial: true),
        SupportedRelease(version: "iOS 18.7.2 RC", build: "22H123", notes: "Release Candidate", releaseDate: "October 28, 2025", partial: true),
        SupportedRelease(version: "iOS 18.7.2", build: "22H124", notes: "", releaseDate: "November 5, 2025", partial: true),
        SupportedRelease(version: "iOS 18.7.3 RC", build: "22H217", notes: "Release Candidate", releaseDate: "December 3, 2025", partial: true),
        SupportedRelease(version: "iOS 18.7.4", build: "22H218", notes: "", releaseDate: "January 26, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.5", build: "22H311", notes: "", releaseDate: "February 11, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.6", build: "22H320", notes: "", releaseDate: "March 4, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.7", build: "22H333", notes: "", releaseDate: "March 24, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.7", build: "22H340", notes: "Revised build (April 1)", releaseDate: "April 1, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.8", build: "22H352", notes: "", releaseDate: "April 22, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.9", build: "22H355", notes: "", releaseDate: "May 11, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.10 RC", build: "22H373", notes: "Release Candidate", releaseDate: "August 10, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.10", build: "22H374", notes: "", releaseDate: "August 17, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.11", build: "22H384", notes: "", releaseDate: "October 26, 2026", partial: true),
        SupportedRelease(version: "iOS 18.7.12", build: "22H390", notes: "", releaseDate: "November 9, 2026", partial: true),
        // iOS 26 — partial (App Data + Airlift). Betas and RCs listed first so
        // compareBuilds ordering (chronological) is correct.
        SupportedRelease(version: "iOS 26.0 Beta 1", build: "23A5260n", notes: "Developer Beta 1", releaseDate: "June 9, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 1 Revised", build: "23A5260u", notes: "Developer Beta 1 (revised)", releaseDate: "June 13, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 2", build: "23A5276f", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "June 23, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 3", build: "23A5287g", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "July 7, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 4", build: "23A5297i", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "July 22, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 4 Revised", build: "23A5297m", notes: "Developer Beta 4 (revised)", releaseDate: "July 24, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 4 Revised 2", build: "23A5297n", notes: "Developer Beta 4 (revised 2)", releaseDate: "July 25, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 5", build: "23A5308g", notes: "Developer Beta 5 / Public Beta 4", releaseDate: "August 5, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 6", build: "23A5318c", notes: "Developer Beta 6 / Public Beta 5", releaseDate: "August 11, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 6 Revised", build: "23A5318f", notes: "Developer Beta 6 (revised)", releaseDate: "August 14, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 7", build: "23A5326a", notes: "Developer Beta 7 / Public Beta 6", releaseDate: "August 18, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 8", build: "23A5330a", notes: "Developer Beta 8 / Public Beta 7", releaseDate: "August 25, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 Beta 9", build: "23A5336a", notes: "Developer Beta 9 / Public Beta 8", releaseDate: "September 2, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0 RC", build: "23A340", notes: "Release Candidate", releaseDate: "September 9, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0", build: "23A341", notes: "Final Release", releaseDate: "September 15, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0", build: "23A345", notes: "iPhone 17 factory build", releaseDate: "September 18, 2025", partial: true),
        SupportedRelease(version: "iOS 26.0.1", build: "23A355", notes: "iOS 26 only", releaseDate: "September 29, 2025", partial: true),
        SupportedRelease(version: "iOS 26.1 Beta 1", build: "23B5044l", notes: "Developer Beta 1", releaseDate: "September 22, 2025", partial: true),
        SupportedRelease(version: "iOS 26.1 Beta 2", build: "23B5059e", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "October 6, 2025", partial: true),
        SupportedRelease(version: "iOS 26.1 Beta 3", build: "23B5064e", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "October 13, 2025", partial: true),
        SupportedRelease(version: "iOS 26.1 Beta 4", build: "23B5073a", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "October 20, 2025", partial: true),
        SupportedRelease(version: "iOS 26.1 RC", build: "23B82", notes: "Release Candidate", releaseDate: "October 28, 2025", partial: true),
        SupportedRelease(version: "iOS 26.1", build: "23B85", notes: "iOS 26 only", releaseDate: "November 3, 2025", partial: true),
        SupportedRelease(version: "iOS 26.2 Beta 1", build: "23C5027f", notes: "Developer Beta 1", releaseDate: "November 4, 2025", partial: true),
        SupportedRelease(version: "iOS 26.2 Beta 2", build: "23C5033h", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "November 12, 2025", partial: true),
        SupportedRelease(version: "iOS 26.2 Beta 3", build: "23C5044b", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "November 17, 2025", partial: true),
        SupportedRelease(version: "iOS 26.2 RC", build: "23C52", notes: "Release Candidate", releaseDate: "December 3, 2025", partial: true),
        SupportedRelease(version: "iOS 26.2 RC 2", build: "23C54", notes: "Release Candidate 2", releaseDate: "December 8, 2025", partial: true),
        SupportedRelease(version: "iOS 26.2", build: "23C55", notes: "iOS 26 only", releaseDate: "December 12, 2025", partial: true),
        SupportedRelease(version: "iOS 26.2.1", build: "23C71", notes: "iOS 26 only", releaseDate: "January 26, 2026", partial: true),
        SupportedRelease(version: "iOS 26.3 Beta 1", build: "23D5089e", notes: "Developer Beta 1", releaseDate: "December 15, 2025", partial: true),
        SupportedRelease(version: "iOS 26.3 Beta 2", build: "23D5103d", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "January 12, 2026", partial: true),
        SupportedRelease(version: "iOS 26.3 Beta 3", build: "23D5114d", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "January 26, 2026", partial: true),
        SupportedRelease(version: "iOS 26.3 RC", build: "23D125", notes: "Release Candidate", releaseDate: "February 4, 2026", partial: true),
        SupportedRelease(version: "iOS 26.3", build: "23D127", notes: "iOS 26 only", releaseDate: "February 11, 2026", partial: true),
        SupportedRelease(version: "iOS 26.3.1", build: "23D8133", notes: "iOS 26 only", releaseDate: "March 4, 2026", partial: true),
        SupportedRelease(version: "iOS 26.4 Beta 1", build: "23E5207q", notes: "Developer Beta 1", releaseDate: "February 16, 2026", partial: true),
        SupportedRelease(version: "iOS 26.4 Beta 2", build: "23E5218e", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "February 23, 2026", partial: true),
        SupportedRelease(version: "iOS 26.4 Beta 3", build: "23E5223f", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "March 2, 2026", partial: true),
        SupportedRelease(version: "iOS 26.4 Beta 3 v2", build: "23E5223k", notes: "Developer Beta 3 (revised)", releaseDate: "March 5, 2026", partial: true),
        SupportedRelease(version: "iOS 26.4 Beta 4", build: "23E5234a", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "March 9, 2026", partial: true),
        SupportedRelease(version: "iOS 26.4 RC", build: "23E244", notes: "Release Candidate", releaseDate: "March 18, 2026", partial: true),
        SupportedRelease(version: "iOS 26.4", build: "23E246", notes: "iOS 26 only", releaseDate: "March 24, 2026", partial: true),
        SupportedRelease(version: "iOS 26.4.1", build: "23E254", notes: "iOS 26 only", releaseDate: "April 8, 2026", partial: true),
        SupportedRelease(version: "iOS 26.4.2", build: "23E261", notes: "iOS 26 only", releaseDate: "April 22, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5 Beta 1", build: "23F5043g", notes: "Developer Beta 1", releaseDate: "March 30, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5 Beta 1 v2", build: "23F5043k", notes: "Developer Beta 1 (revised)", releaseDate: "April 3, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5 Beta 2", build: "23F5054d", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "April 13, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5 Beta 2 Revised", build: "23F5054h", notes: "Developer Beta 2 (revised)", releaseDate: "April 13, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5 Beta 3", build: "23F5059e", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "April 20, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5 Beta 4", build: "23F5069b", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "April 27, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5 RC", build: "23F75", notes: "Release Candidate", releaseDate: "May 4, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5", build: "23F77", notes: "Release Candidate 2 / Final Release", releaseDate: "May 11, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5.1", build: "23F81", notes: "iPhone 17 family only", releaseDate: "June 1, 2026", partial: true),
        SupportedRelease(version: "iOS 26.5.2", build: "23F84", notes: "iOS 26 only", releaseDate: "June 29, 2026", partial: true),
        SupportedRelease(version: "iOS 26.6 Beta 1", build: "23G5028e", notes: "Developer Beta 1", releaseDate: "May 26, 2026", partial: true),
        SupportedRelease(version: "iOS 26.6 Beta 2", build: "23G5043d", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "June 15, 2026", partial: true),
        SupportedRelease(version: "iOS 26.6 Beta 3", build: "23G5052d", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "June 29, 2026", partial: true),
        SupportedRelease(version: "iOS 26.6 Beta 4", build: "23G5057c", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "July 6, 2026", partial: true),
        SupportedRelease(version: "iOS 26.6 Beta 5", build: "23G5065a", notes: "Developer Beta 5 / Public Beta 4", releaseDate: "July 13, 2026", partial: true),
        SupportedRelease(version: "iOS 26.6", build: "23G71", notes: "iOS 26 only", releaseDate: "July 27, 2026", partial: true),
        SupportedRelease(version: "iOS 26.6.1 RC", build: "23G82", notes: "Release Candidate", releaseDate: "August 10, 2026", partial: true),
        SupportedRelease(version: "iOS 26.6.1", build: "23G83", notes: "iOS 26 only", releaseDate: "August 17, 2026", partial: true),
        SupportedRelease(version: "iOS 26.6.2", build: "23G90", notes: "iOS 26 only", releaseDate: "September 8, 2026", partial: true),
        SupportedRelease(version: "iOS 26.7.2", build: "23H128", notes: "Final Release (Security)", releaseDate: "October 26, 2026", partial: true),
        SupportedRelease(version: "iOS 27.0 Beta 1", build: "24A5355q", notes: "Developer Beta 1", releaseDate: "June 8, 2026"),
        SupportedRelease(version: "iOS 27.0 Beta 2", build: "24A5370h", notes: "Developer Beta 2 / Public Beta 1", releaseDate: "June 22, 2026"),
        SupportedRelease(version: "iOS 27.0 Beta 3", build: "24A5380h", notes: "Developer Beta 3 / Public Beta 2", releaseDate: "July 6, 2026"),
        SupportedRelease(version: "iOS 27.0 Beta 4", build: "24A5390f", notes: "Developer Beta 4 / Public Beta 3", releaseDate: "July 20, 2026"),
        SupportedRelease(version: "iOS 27.0 Beta 5", build: "24A5408d", notes: "Developer Beta 5 / Public Beta 4", releaseDate: "August 10, 2026"),
        SupportedRelease(version: "iOS 27.0 Beta 6", build: "24A5418b", notes: "Developer Beta 6 / Public Beta 5", releaseDate: "August 17, 2026"),
        SupportedRelease(version: "iOS 27.0 Beta 7", build: "24A5424a", notes: "Developer Beta 7 / Public Beta 6", releaseDate: "August 24, 2026"),
        SupportedRelease(version: "iOS 27.0 Beta 8", build: "24A5430a", notes: "Developer Beta 8 / Public Beta 7", releaseDate: "August 31, 2026"),
        SupportedRelease(version: "iOS 27.0 RC", build: "24A435", notes: "Release Candidate", releaseDate: "September 9, 2026"),
        SupportedRelease(version: "iOS 27.0", build: "24A437", notes: "Final Release", releaseDate: "September 14, 2026"),
        SupportedRelease(version: "iOS 27.0.1", build: "24A446", notes: "Bug Fix Patch", releaseDate: "September 28, 2026"),
        SupportedRelease(version: "iOS 27.1", build: "24B91034", notes: "iPhone Duo only", releaseDate: ""),
        SupportedRelease(version: "iOS 27.2 Beta 1", build: "24B5084k", notes: "Developer Beta", releaseDate: "September 16, 2026"),
        SupportedRelease(version: "iOS 27.2 Beta 2", build: "24B5089g", notes: "Developer Beta", releaseDate: "September 21, 2026"),
        SupportedRelease(version: "iOS 27.2 Beta 3", build: "24B5099f", notes: "Developer Beta", releaseDate: "October 5, 2026"),
        SupportedRelease(version: "iOS 27.2 Beta 4", build: "24B5110a", notes: "Developer Beta", releaseDate: "October 13, 2026"),
        SupportedRelease(version: "iOS 27.2 RC", build: "24B115", notes: "Release Candidate", releaseDate: "October 19, 2026"),
        SupportedRelease(version: "iOS 27.2", build: "24B119", notes: "Final Release", releaseDate: "October 26, 2026"),
        SupportedRelease(version: "iOS 27.2.1", build: "24B156", notes: "Bug Fix Patch", releaseDate: ""),
        SupportedRelease(version: "iOS 27.3 Beta 1", build: "24C5037i", notes: "Developer + Public Beta", releaseDate: "November 3, 2026"),
    ]

    /// The device's marketing iOS version, e.g. "27.0.1".
    static var deviceVersion: String {
        UIDevice.current.systemVersion
    }

    /// The device's iOS build number, e.g. "24A446"
    /// (sysctl kern.osversion — the same string Apple's build
    /// train uses, so it can be matched against the allowlist).
    static var deviceBuild: String {
        var size = 0
        sysctlbyname("kern.osversion", nil, &size, nil, 0)
        guard size > 0 else { return "" }
        var buffer = [CChar](repeating: 0, count: size)
        sysctlbyname("kern.osversion", &buffer, &size, nil, 0)
        return String(cString: buffer)
    }

    /// The device's iOS major version, e.g. 16, 17, 18, 26, 27.
    /// iOS 16 is the lowest version this app runs on (the
    /// deployment target is 16.0), and the same binary has to
    /// behave correctly from 16 up to 27 — see the
    /// `ios16-27-support` notes in the README.
    static var deviceMajorVersion: Int {
        ProcessInfo.processInfo.operatingSystemVersion.majorVersion
    }

    /// True on every iOS release this app is built for: 16 … 27.
    /// The allowlist below stays the primary check (it names
    /// every known build); this range keeps a build that Apple
    /// shipped after the table was written — or a re-signed
    /// build string — from landing on the "not supported"
    /// screen when the OS itself is in range. The feature gates
    /// (Normal Deploy on 26+, Airlift, PosterBoard) still
    /// decide which tools a device is offered.
    static var isVersionInSupportedRange: Bool {
        (16...27).contains(deviceMajorVersion)
    }

    /// The allowlist entry matching this device, if any.
    /// iOS 17 builds match the Airlift table too (fix round 10,
    /// Task G): the App Data scan via Airlift needs the app to
    /// launch on iOS 17 as partially supported, instead of
    /// showing the unsupported screen. Every 17 row is partial,
    /// so the app opens in its App Data + Airlift-only mode.
    /// iOS 16 and an unlisted 18/26/27 build fall back to a
    /// synthetic partial entry, so the launch gate covers the
    /// whole 16–27 range.
    static var matchedRelease: SupportedRelease? {
        supportedReleases.first { $0.build == deviceBuild }
            ?? airliftIOS17Releases.first { $0.build == deviceBuild }
            ?? (isVersionInSupportedRange ? genericRelease : nil)
    }

    /// The stand-in entry for a 16–27 build that is not listed
    /// by name (every iOS 16 build, or a build newer than this
    /// table). It is partial on purpose: only the tools whose own
    /// gate is open run, exactly as for an unlisted iOS 17 build.
    static var genericRelease: SupportedRelease {
        SupportedRelease(
            version: "iOS \(deviceVersion)",
            build: deviceBuild.isEmpty ? "—" : deviceBuild,
            notes: "Listed by version range (16 – 27)",
            releaseDate: "",
            partial: true
        )
    }

    /// Every build the app launches on — the main table plus
    /// the iOS 17 rows. License & Credits lists this table, so
    /// what the app says and what it enforces can never drift
    /// apart.
    static var displayedReleases: [SupportedRelease] {
        airliftIOS17Releases + supportedReleases
    }

    /// True only when the device's build is on the allowlist.
    static var isSupported: Bool {
        matchedRelease != nil
    }

    /// True when the device's build is on the allowlist but only
    /// partially supported (App Data + Airlift). iOS 17, iOS 18 and iOS 26.
    static var isPartiallySupported: Bool {
        matchedRelease?.partial == true
    }

    /// "iOS 27.0.1 (24A446)" — for status lines and the
    /// unsupported screen.
    static var deviceSummary: String {
        "iOS \(deviceVersion) (\(deviceBuild))"
    }

    // MARK: - Deploy method availability (v8.0)
    //
    // Deploy package has exactly two methods, each gated to its
    // own iOS range. The main launch gate above (isSupported)
    // now also opens for iOS 17 (fix round 10, Task G — the
    // App Data scan via Airlift needs the app to launch there);
    // these rows and gates only decide which Deploy method a
    // device is offered.
    //
    //   Normal — iOS 26.0 (23A341) to iOS 27.3 beta 1 (24C5037i).
    //     worse_query is patched in iOS 27.3 beta 2 (24C5049d).
    //   Airlift — iOS 17 / 18 / 26 / 27, with iOS 27 capped at
    //     max 27.2 beta 2 (24B5089g).
    //
    // iOS 17 rows (below) come verbatim from the user-provided
    // v80-ios17-versions.md — betas 17.0b1 21A5248v through
    // 17.7.1 RC 21H216, releases 17.0 21A329 through 17.7.2
    // 21H221, multi-build versions expanded to one row per
    // build. iOS 18/26/27 rows are the supportedReleases table
    // above (already in v7.0) — no new tables for them.

    /// The iOS 17 builds Airlift supports. Kept apart from
    /// supportedReleases on purpose: iOS 17 is NOT a fully
    /// supported version, it only gets App Data + Airlift
    /// (partial) — and matchedRelease above matches it so the
    /// app launches there instead of showing the unsupported
    /// screen. One row per unique build (an RC and its final
    /// release share a build, so they merge into one row with
    /// both names in the notes, like the table above).
    static let airliftIOS17Releases: [SupportedRelease] = [
        SupportedRelease(version: "iOS 17.0 Beta 1", build: "21A5248v", notes: "Developer Beta 1", releaseDate: "June 5, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0 Beta 2", build: "21A5268h", notes: "Developer Beta 2", releaseDate: "June 21, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0 Beta 3", build: "21A5277h", notes: "Developer Beta 3", releaseDate: "July 5, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0 Beta 3", build: "21A5277j", notes: "Reissue", releaseDate: "July 11, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0 Beta 4", build: "21A5291h", notes: "Developer Beta 4", releaseDate: "July 25, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0 Beta 4", build: "21A5291j", notes: "Reissue", releaseDate: "July 31, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0 Beta 5", build: "21A5303d", notes: "Developer Beta 5", releaseDate: "August 8, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0 Beta 6", build: "21A5312c", notes: "Developer Beta 6", releaseDate: "August 15, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0 Beta 7", build: "21A5319a", notes: "Developer Beta 7", releaseDate: "August 22, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0 Beta 8", build: "21A5326a", notes: "Developer Beta 8", releaseDate: "August 29, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0", build: "21A326", notes: "iPhone 15 — factory-installed build", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.0", build: "21A327", notes: "iPhone 15 — factory-installed build", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.0", build: "21A329", notes: "Release Candidate / Final Release — Non-iPhone 15", releaseDate: "September 12, 2023", partial: true),
        SupportedRelease(version: "iOS 17.0", build: "21A331", notes: "iPhone 15 — release build", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.0.1", build: "21A340", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.0.2", build: "21A350", notes: "iPhone 15", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.0.2", build: "21A351", notes: "Non-iPhone 15", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.0.3", build: "21A360", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.1 Beta 1", build: "21B5045h", notes: "Developer Beta 1", releaseDate: "September 27, 2023", partial: true),
        SupportedRelease(version: "iOS 17.1 Beta 2", build: "21B5056e", notes: "Developer Beta 2", releaseDate: "October 3, 2023", partial: true),
        SupportedRelease(version: "iOS 17.1 Beta 3", build: "21B5066a", notes: "Developer Beta 3", releaseDate: "October 10, 2023", partial: true),
        SupportedRelease(version: "iOS 17.1", build: "21B74", notes: "Release Candidate / Final Release — Non-iPhone 15", releaseDate: "October 17, 2023", partial: true),
        SupportedRelease(version: "iOS 17.1 RC 2", build: "21B77", notes: "Release Candidate", releaseDate: "October 20, 2023", partial: true),
        SupportedRelease(version: "iOS 17.1", build: "21B80", notes: "iPhone 15", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.1.1", build: "21B91", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.1.2", build: "21B101", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.2 Beta 1", build: "21C5029g", notes: "Developer Beta 1", releaseDate: "October 26, 2023", partial: true),
        SupportedRelease(version: "iOS 17.2 Beta 2", build: "21C5040g", notes: "Developer Beta 2", releaseDate: "November 9, 2023", partial: true),
        SupportedRelease(version: "iOS 17.2 Beta 3", build: "21C5046c", notes: "Developer Beta 3", releaseDate: "November 14, 2023", partial: true),
        SupportedRelease(version: "iOS 17.2 Beta 4", build: "21C5054b", notes: "Developer Beta 4", releaseDate: "November 28, 2023", partial: true),
        SupportedRelease(version: "iOS 17.2", build: "21C62", notes: "Release Candidate / Final Release", releaseDate: "December 5, 2023", partial: true),
        SupportedRelease(version: "iOS 17.2.1", build: "21C66", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.3 Beta 1", build: "21D5026f", notes: "Developer Beta 1", releaseDate: "December 12, 2023", partial: true),
        SupportedRelease(version: "iOS 17.3 Beta 2", build: "21D5036c", notes: "Developer Beta 2", releaseDate: "January 3, 2024", partial: true),
        SupportedRelease(version: "iOS 17.3 Beta 3", build: "21D5044a", notes: "Developer Beta 3", releaseDate: "January 9, 2024", partial: true),
        SupportedRelease(version: "iOS 17.3", build: "21D50", notes: "Release Candidate / Final Release", releaseDate: "January 17, 2024", partial: true),
        SupportedRelease(version: "iOS 17.3.1", build: "21D61", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.4 Beta 1", build: "21E5184i", notes: "Developer Beta 1", releaseDate: "January 25, 2024", partial: true),
        SupportedRelease(version: "iOS 17.4 Beta 1", build: "21E5184k", notes: "Reissue", releaseDate: "January 30, 2024", partial: true),
        SupportedRelease(version: "iOS 17.4 Beta 2", build: "21E5195e", notes: "Developer Beta 2", releaseDate: "February 6, 2024", partial: true),
        SupportedRelease(version: "iOS 17.4 Beta 3", build: "21E5200d", notes: "Developer Beta 3", releaseDate: "February 13, 2024", partial: true),
        SupportedRelease(version: "iOS 17.4 Beta 4", build: "21E5209b", notes: "Developer Beta 4", releaseDate: "February 20, 2024", partial: true),
        SupportedRelease(version: "iOS 17.4 RC", build: "21E217", notes: "Release Candidate", releaseDate: "February 27, 2024", partial: true),
        SupportedRelease(version: "iOS 17.4", build: "21E219", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.4.1", build: "21E236", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.4.1", build: "21E237", notes: "Revised build", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.5 Beta 1", build: "21F5048f", notes: "Developer Beta 1", releaseDate: "April 2, 2024", partial: true),
        SupportedRelease(version: "iOS 17.5 Beta 2", build: "21F5058e", notes: "Developer Beta 2", releaseDate: "April 16, 2024", partial: true),
        SupportedRelease(version: "iOS 17.5 Beta 3", build: "21F5063f", notes: "Developer Beta 3", releaseDate: "April 23, 2024", partial: true),
        SupportedRelease(version: "iOS 17.5 Beta 4", build: "21F5073b", notes: "Developer Beta 4", releaseDate: "April 30, 2024", partial: true),
        SupportedRelease(version: "iOS 17.5", build: "21F79", notes: "Release Candidate / Final Release", releaseDate: "May 7, 2024", partial: true),
        SupportedRelease(version: "iOS 17.5.1", build: "21F90", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.6 Beta 1", build: "21G5052e", notes: "Developer Beta 1", releaseDate: "June 17, 2024", partial: true),
        SupportedRelease(version: "iOS 17.6 Beta 2", build: "21G5061c", notes: "Developer Beta 2", releaseDate: "July 1, 2024", partial: true),
        SupportedRelease(version: "iOS 17.6 Beta 3", build: "21G5066d", notes: "Developer Beta 3", releaseDate: "July 9, 2024", partial: true),
        SupportedRelease(version: "iOS 17.6 Beta 4", build: "21G5075a", notes: "Developer Beta 4", releaseDate: "July 16, 2024", partial: true),
        SupportedRelease(version: "iOS 17.6 RC", build: "21G79", notes: "Release Candidate", releaseDate: "July 23, 2024", partial: true),
        SupportedRelease(version: "iOS 17.6", build: "21G80", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.6.1", build: "21G93", notes: "", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.6.1", build: "21G101", notes: "Revised build", releaseDate: "", partial: true),
        SupportedRelease(version: "iOS 17.7", build: "21H16", notes: "Release Candidate / Final Release — Last iPhone model still receiving features", releaseDate: "September 9, 2024", partial: true),
        SupportedRelease(version: "iOS 17.7.1", build: "21H216", notes: "Release Candidate / Final Release", releaseDate: "October 21, 2024", partial: true),
        SupportedRelease(version: "iOS 17.7.2", build: "21H221", notes: "Last iPhone", releaseDate: "", partial: true),
    ]

    /// Why a Deploy method is not offered on this device.
    enum DeployGate {
        case available
        case belowMinimum
        case aboveMaximum
        case unknownBuild
    }

    /// Normal Deploy (worse_query): iOS 26.0 .. iOS 27.3 beta 1.
    static var normalDeployGate: DeployGate {
        let build = deviceBuild
        guard !build.isEmpty else { return .unknownBuild }
        if let idx = supportedReleases.firstIndex(where: { $0.build == build }) {
            let lo = supportedReleases.firstIndex(where: { $0.build == "23A341" }) ?? 0
            let hi = supportedReleases.firstIndex(where: { $0.build == "24C5037i" }) ?? supportedReleases.count
            if idx < lo { return .belowMinimum }
            if idx > hi { return .aboveMaximum }
            return .available
        }
        // Not a listed build: decide by build-train order.
        // Below iOS 26.0 is below the minimum; above
        // iOS 27.3 beta 1 (worse_query patched in beta 2) is
        // above the maximum.
        if compareBuilds(build, "23A341") == .orderedAscending { return .belowMinimum }
        if compareBuilds(build, "24C5037i") == .orderedDescending { return .aboveMaximum }
        return .available
    }

    /// Deploy via Airlift: iOS 17 / 18 / 26 / 27, iOS 27 capped
    /// at max 27.2 beta 2 (24B5089g).
    static var airliftDeployGate: DeployGate {
        let build = deviceBuild
        guard !build.isEmpty else { return .unknownBuild }
        if airliftIOS17Releases.contains(where: { $0.build == build }) { return .available }
        if let idx = supportedReleases.firstIndex(where: { $0.build == build }) {
            // iOS 18 (22*) and iOS 26 (23*) are fully in range;
            // every listed iOS 17 (21*) row is in the table above.
            if build.hasPrefix("21") || build.hasPrefix("22") || build.hasPrefix("23") { return .available }
            // iOS 27 (24*): table order decides — the 27.2 beta 2
            // row is the cap. (Table order is chronological, which
            // matters here: 27.2 RC/final builds sort before the
            // betas lexicographically but come after them.)
            let cap = supportedReleases.firstIndex(where: { $0.build == "24B5089g" }) ?? supportedReleases.count
            return idx <= cap ? .available : .aboveMaximum
        }
        // Not a listed build: decide by train. 21*/22*/23* are
        // iOS 17/18/26 (available); 24* is iOS 27, capped at
        // 27.2 beta 2; anything newer is above the maximum.
        if build.hasPrefix("21") || build.hasPrefix("22") || build.hasPrefix("23") { return .available }
        // iOS 16 builds (20*) resolve over the same Airlift
        // tunnel on iOS 16.0 and later — the FFI needs the
        // pairing file and VPN only.
        if build.hasPrefix("20") { return .available }
        if build.hasPrefix("24") {
            if compareBuilds(build, "24A5355q") == .orderedAscending { return .belowMinimum }
            return compareBuilds(build, "24B5089g") == .orderedDescending ? .aboveMaximum : .available
        }
        return .aboveMaximum
    }

    static var normalDeployAvailable: Bool { normalDeployGate == .available }
    static var airliftDeployAvailable: Bool { airliftDeployGate == .available }

    // MARK: - PosterBoard method availability (v8.0)
    //
    // Normal writes through the worse_query escape, so it
    // shares Normal Deploy's range: iOS 26.0 .. iOS 27.3 beta 1.
    // worse_query is patched in iOS 27.3 beta 2 (24C5049d).
    //
    // Via Airlift used to be capped the same way AND still
    // needed the local escape to resolve the PosterBoard
    // container and read the store version first — on iOS 17/18
    // the container could neither be resolved nor read, so
    // there was nothing to stage into. Since fix round 8 the
    // container is resolved over the Airlift tunnel and the
    // store version is read from the package at import time,
    // so its range is Deploy via Airlift's (iOS 17/18/26/27,
    // iOS 27 capped at 27.2 beta 2). When the escape gate is
    // above its maximum, both PosterBoard gates are closed
    // and the page shows the honest blocked state.

    /// Normal PosterBoard import (worse_query path):
    /// iOS 26.0 .. iOS 27.3 beta 1.
    static var posterBoardEscapeGate: DeployGate { normalDeployGate }

    /// PosterBoard import via Airlift: iOS 17 / 18 / 26 / 27,
    /// iOS 27 capped at 27.2 beta 2 — the same range as Deploy
    /// via Airlift. It used to start at iOS 26.0 because the
    /// container and store version were resolved through the
    /// local escape first; since fix round 8 the container is
    /// resolved over the Airlift tunnel (al_find_app_container)
    /// and the store version is read from the package's
    /// container layout at import time, so iOS 17/18 are in
    /// range too. On 27.3 beta 2+ the gate is above its
    /// maximum and the page shows the honest blocked state.
    static var posterBoardAirliftGate: DeployGate {
        airliftDeployGate
    }

    static var posterBoardEscapeAvailable: Bool { posterBoardEscapeGate == .available }
    static var posterBoardAirliftAvailable: Bool { posterBoardAirliftGate == .available }

    /// Apple build-train order: year digits, train letter,
    /// finals (no letter suffix — RC / final releases) sort
    /// AFTER the betas of the same train letter, then build
    /// number, then the beta suffix letter. So 24B115 (27.2 RC)
    /// sorts after 24B5089g (27.2 beta 2), and 24A435 (27.0 RC)
    /// after the 27.0 betas but before every 24B build.
    /// Unparseable strings fall back to a plain comparison.
    static func compareBuilds(_ lhs: String, _ rhs: String) -> ComparisonResult {
        func key(_ s: String) -> (Int, String, Int, Int, String)? {
            guard let re = try? NSRegularExpression(pattern: #"^(\d+)([A-Z])(\d+)([a-z]?)$"#),
                  let m = re.firstMatch(in: s, range: NSRange(s.startIndex..., in: s)),
                  m.numberOfRanges == 5 else { return nil }
            func group(_ i: Int) -> String {
                let r = m.range(at: i)
                guard r.location != NSNotFound, let range = Range(r, in: s) else { return "" }
                return String(s[range])
            }
            return (Int(group(1)) ?? 0, group(2), group(4).isEmpty ? 1 : 0, Int(group(3)) ?? 0, group(4))
        }
        guard let l = key(lhs), let r = key(rhs) else {
            return lhs.compare(rhs)
        }
        if l.0 != r.0 { return l.0 < r.0 ? .orderedAscending : .orderedDescending }
        if l.1 != r.1 { return l.1 < r.1 ? .orderedAscending : .orderedDescending }
        if l.2 != r.2 { return l.2 < r.2 ? .orderedAscending : .orderedDescending }
        if l.3 != r.3 { return l.3 < r.3 ? .orderedAscending : .orderedDescending }
        if l.4 != r.4 { return l.4 < r.4 ? .orderedAscending : .orderedDescending }
        return .orderedSame
    }
}

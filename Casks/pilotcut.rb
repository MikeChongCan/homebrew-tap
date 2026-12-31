cask "pilotcut" do
  version "0.10.43,227"
  sha256 "822c2a75b3840232319796faa4e081278a936ec69cc73d178c975b38c96baac5"

  url "https://downloads.pilotcut.com/mac-releases/PilotCut-#{version.csv.second}.zip"
  name "PilotCut"
  desc "Video editor"
  homepage "https://www.pilotcut.com/"

  livecheck do
    url "https://downloads.pilotcut.com/mac-releases/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "PilotCut.app"

  zap trash: [
    "~/Library/Application Scripts/com.pilotcut.PilotCut.PilotCutPreviewExtension",
    "~/Library/Application Scripts/com.pilotcut.PilotCut.PilotCutThumbnailExtension",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.pilotcut.pilotcut.sfl*",
    "~/Library/Application Support/com.pilotcut.PilotCut",
    "~/Library/Application Support/PilotCut",
    "~/Library/Application Support/pilotcut-video-editor",
    "~/Library/Caches/com.crashlytics.data/com.pilotcut.PilotCut",
    "~/Library/Caches/com.pilotcut.PilotCut",
    "~/Library/Caches/com.rockiestar.pilotcut",
    "~/Library/Containers/com.pilotcut.PilotCut.PilotCutPreviewExtension",
    "~/Library/Containers/com.pilotcut.PilotCut.PilotCutThumbnailExtension",
    "~/Library/HTTPStorages/com.pilotcut.PilotCut",
    "~/Library/HTTPStorages/com.pilotcut.PilotCut.binarycookies",
    "~/Library/Logs/PilotCut",
    "~/Library/Preferences/com.pilotcut.PilotCut.plist",
    "~/Library/WebKit/com.pilotcut.PilotCut",
  ]
end

cask "pilotcut" do
  version "0.10.37,219"
  sha256 "e26ad633f9c8fc5af0e59fad07f2a721b61765eb67f8989ca54eb21064ebf565"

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

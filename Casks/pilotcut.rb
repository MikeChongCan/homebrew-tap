cask "pilotcut" do
  version "0.10.35,216"
  sha256 "b14927e318c4cd7a852088d59ec636369039dbab12eda7cd3ad9714cb3354cbe"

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

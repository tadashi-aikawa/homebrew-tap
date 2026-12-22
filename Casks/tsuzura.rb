cask "tsuzura" do
  version "0.10.0"
  sha256 "2b2889031fe056b1b16fddb520cbe3e87511cf21604dd5b97efed1f35b211d54"

  url "https://github.com/tadashi-aikawa/tsuzura/releases/download/v#{version}/TSUZURA-#{version}.zip"
  name "TSUZURA"
  desc "Vimのキー操作でファイルを扱うmacOS用ファイルエクスプローラー"
  homepage "https://github.com/tadashi-aikawa/tsuzura"

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "TSUZURA.app"

  # 自己署名の未公証アプリのため、導入後に quarantine を外す。
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/TSUZURA.app"]
  end

  zap trash: "~/Library/Preferences/com.tadashi-aikawa.tsuzura.plist"

  caveats <<~EOS
    TSUZURA は自己署名の未公証アプリです。
    初回起動がブロックされた場合は、システム設定の「プライバシーとセキュリティ」で「このまま開く」を選んでください。
  EOS
end

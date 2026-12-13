cask "tsuzura" do
  version "0.5.0"
  sha256 "0fb2c3be0178aa79d1f777f62f0f74140106bc75bae354b9fd7c874f47a50c3a"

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
